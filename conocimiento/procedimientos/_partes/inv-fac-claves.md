# INVENTARIOS + FACTURACIÓN — Procedimientos clave (análisis profundo)

Alcance: 179 objetos descifrados (`dbo.inv_*`: 100, `dbo.fac_*`: 79). Catálogo completo en `inv-fac.json`.
Convenciones de estado verificadas en el código:
- `inv_documento.idestado`: **1 = con error, 2 = ok (procesado), 3 = confirmado**.
- `fac_factura.idestado`: **1 = en proceso/activa, 3 = en confirmación, 6 = confirmada** (el cierre de periodo exige 6).

---

## 1. `dbo.inv_validardocumentocompra` — validación de un documento de compra

**Qué hace, paso a paso:**
1. Delega primero en `inv_validardocumentoalm` (validación base de almacén: existencias, cuentas, etc.) y lee la configuración de la unidad (`inv_configgeneral`: `obligcompra`, `usamn`, `usamlc`, `partida`).
2. **Cuadre de recargos y descuentos**: compara el recargo/descuento total del documento (`inv_documentocomp`) contra la suma de los recargos/descuentos distribuidos por movimiento (`inv_movimientocmp.importerec`, positivos = recargo, negativos = descuento), en MN y en MLC por separado. Si difieren → `inv_inserror` + `@Estado = 1`.
3. **Bultos** (si la unidad trabaja por partidas): exige que cada movimiento tenga sus cantidades/pesos asignados a números de bulto (`inv_movimientobulto`), que se usen todos los números de bulto del documento y que no se mezclen métodos de distribución.
4. **Obligaciones**: si la configuración exige crear la obligación desde Inventarios (`obligcompra`) y el documento la pide (`crearoblig`), verifica que exista la fila en `inv_obligacion`; luego **cruza importes** entre el documento de inventario y la obligación creada en Finanzas (`fin_documento` + `fin_obligacion` / `fin_obligpenddocum`), con conversión por tasa de cambio e IVA según la moneda en uso. Si no cuadran → error.
5. Al final actualiza `inv_documento.idestado` con el resultado.

**Parámetros:** `@Documento int`, `@Estado int output`, `@Almacenero bit = 0`.
**Tablas que toca:** `inv_documento`, `inv_documentocomp`, `inv_documentocompmlc`, `inv_movimiento`, `inv_movimientocmp`, `inv_movimientocmpmlc`, `inv_movimientobulto`, `inv_documentoServ`, `inv_obligacion`, `fin_documento`, `fin_obligacion`, `fin_obligpenddocum`, `fin_concepto`, `fin_docentidad`, `gen_tasacambio`, `inv_configgeneral`.
**Por qué importa:** es el **portero del documento de compra**: sin pasar esta validación el documento no llega a confirmado (estado 3) y por tanto no mueve existencias ni genera asiento. Demuestra el patrón del sistema: la app Delphi inserta el documento en borrador y el SP valida y cambia el estado.

## 2. `dbo.inv_conciliarsaldos` — conciliación inventario ↔ contabilidad

**Qué hace, paso a paso:**
1. Determina las **cuentas controladas** por inventario: las amarradas a almacenes (`inv_cuentasalm`), custodios (`inv_cuentascust`) y desgaste (`inv_cuentadesgaste`) de la unidad.
2. Toma los documentos de inventario **confirmados** (estado 3) del periodo y los posteriores al periodo (para el saldo de cierre).
3. Calcula el **saldo según Inventarios** por cuenta, en tres bloques:
   - documentos de **carga inicial** identificados por GUID de `inv_regdocum` (`{1CBEE9ED-…}` almacén, `{9C9C4D69-…}` custodio, `{DF888D8E-…}` desgaste);
   - operaciones del periodo y posteriores, valorizadas desde `inv_movimiento`/`inv_movimientomlc` contra `inv_existencia` (cuentas `idcuentamn`/`idcuentamlc` de la existencia).
4. Calcula el **saldo según Contabilidad** leyendo los pases de `con_comprobanteoperacion`/`con_comprobante` filtrados por las cuentas controladas.
5. Devuelve ambas series por cuenta para comparar (el reporte muestra las diferencias).

**Parámetros:** `@Unidad int`, `@FechaInic`, `@FechaFin smalldatetime`.
**Tablas que toca:** `inv_cuentasalm`, `inv_cuentascust`, `inv_cuentadesgaste`, `inv_documento`, `inv_concepto`, `inv_regdocum`, `inv_movimiento`, `inv_movimientomlc`, `inv_existencia`, `inv_existenciaalm`, `inv_existenciacust`, `inv_existenciadesgaste`, `inv_asiento`, `con_comprobante`, `con_comprobanteoperacion`, `gen_almacen`, `gen_custodio`.
**Por qué importa:** es la prueba de fuego del puente inventario→contabilidad: si un documento confirmado no generó su comprobante (o lo generó mal), aquí aparece la diferencia. Confirma que **el comprobante real se genera en el módulo de Contabilidad** (`con_*`) leyendo los documentos de inventario, no en estos SP.

## 3. `dbo.inv_InsertarCuentasInv` — amarre almacén/custodio → cuentas contables

**Qué hace, paso a paso:** recibe una **cadena con formato** (`AlmCust|codigo|idCategoria|…|clave|desg|entidad|…|saldo`) parseada por posición con `|`:
1. Valida que la cuenta (`clave`) exista en `con_cuenta`; si no, lanza `THROW 60001`.
2. Si es almacén (`AlmCust=1`): inserta en `inv_cuentasalm` (almacén, cuenta, saldo de apertura, categoría); si la categoría es 4 (consignación), además crea el vínculo en `inv_cuentasconsig` con la entidad.
3. Si es custodio: inserta en `inv_cuentascust` (o la variante de desgaste).
**Parámetros:** `@cadena varchar(1000)`.
**Tablas que toca:** `con_cuenta`, `gen_almacen`, `gen_custodio`, `gen_entidad`, `inv_cuentasalm`, `inv_cuentascust`, `inv_cuentasconsig`, `inv_cuentadesgaste`.
**Por qué importa:** es **el tornillo que une el inventario con la contabilidad**: cada almacén declara, por categoría, en qué cuenta contable vive su existencia. Sin este amarre, las validaciones (`inv_validarexistenciaalm`) rechazan los documentos ("cuentas no declaradas como cuentas de inventario").

## 4. `dbo.inv_agregacion` — consolidación de movimientos entre unidades contables

**Qué hace, paso a paso:**
1. Recibe listas de grupos de unidades (`@Grupounidos`, `@Gruposseparados` separados por `/`) o, si `@CargaIni=1`, todas las unidades activas.
2. Toma los documentos confirmados (estado 3) del periodo en esas unidades, **excluyendo** el tipo de documento `{0085ADFC-…}` (documentos internos que no se agregan).
3. Suma movimientos por (almacén, categoría, producto) convirtiendo cantidades a la UM de la existencia (`gen_conversion`) e importes por tasa de cambio, más recargos/servicios (`inv_movimientocmp`).
4. Emite el resultado con **GUID de agregación**: `{3E3C45BF-…}` para entradas (tipo=1), `{C79917B7-…}` para salidas (tipo=-1); en modo carga inicial emite `{1CBEE9ED-…}` con solo cantidades positivas.
5. Devuelve también los almacenes exportados y las UM, y la cuenta contable de cada existencia.

**Parámetros:** `@Grupounidos/@Gruposseparados nvarchar(1000)`, `@fechaini/@fechafin`, `@CargaIni int = 0`.
**Tablas que toca:** `gen_unidadagrupada`, `gen_unidadcontable`, `inv_documento`, `inv_documentoalm`, `inv_concepto`, `inv_regdocum`, `inv_movimiento`, `inv_movimientomlc`, `inv_movimientocmp`, `inv_existencia`, `inv_existenciaalm`, `gen_conversion`, `gen_tasacambio`, `con_cuenta`.
**Por qué importa:** es el mecanismo de **consolidación entre empresas/unidades** del grupo: los movimientos se exportan tipificados por GUID para que la unidad receptora los importe como documentos. El GUID `{0085ADFC-…}` excluido sistemáticamente sugiere documentos de ajuste interno no consolidables.

## 5. `dbo.Fac_PrecioProm` — precio promedio para facturar

**Qué hace, paso a paso:**
1. Determina la unidad del almacén y los decimales de precio de `fac_ConfigGeneral`; toma como fecha de corte la del último documento de inventario del almacén.
2. Suma la **existencia actual** (`inv_existencia` + `inv_existenciaalm`) más los movimientos de documentos en estado 2 (ok) de tipos de documento de **entrada** (`r.tipo=1` o GUIDs de entrada/consignación/transferencia recibida).
3. Devuelve cantidad, importes MN/MLC y el **precio promedio = importe / cantidad** redondeado a los decimales configurados (0 si cantidad = 0).

**Parámetros:** `@idAlm`, `@idProd`, `@idCat`.
**Tablas que toca:** `gen_almacen`, `fac_ConfigGeneral`, `inv_documento`, `inv_documentoalm`, `inv_concepto`, `inv_regdocum`, `inv_movimiento`, `inv_movimientomlc`, `inv_existencia`, `inv_existenciaalm`.
**Por qué importa:** es **el precio de costo que usa la factura** al vender: costo promedio ponderado (existencia + entradas confirmadas). `fac_getpreciocostoinicial`/`fac_preciocostoinicial` leen en cambio el campo `preciocostoi` guardado en la existencia (costo inicial del periodo). La venta por debajo/encima de este costo dispara distintas cuentas contables (`fac_configtipodebajocosto` / `fac_configtipoensimacosto`).

## 6. `dbo.fac_ReservarPFactura` — reserva de existencias desde prefactura

**Qué hace, paso a paso:**
1. Lee las líneas de la prefactura (`fac_prefactura` + `fac_pfdetallebs` + `fac_pfdetallebsi`) con su almacén, producto, categoría y UM.
2. Las cruza con `inv_existencia`/`inv_existenciaalm`, convierte cantidades a la UM de la existencia (`gen_conversion`) y suma lo ya reservado en `inv_existenciareserva`.
3. Hace `MERGE` en `inv_existenciareserva`: si `@dias > 0` inserta/actualiza la reserva (por existencia, usuario, fecha y comentario "Prefactura: N de fecha: …"); si `@dias = 0` la **elimina** (libera).
4. Si se está reservando, valida que la suma reservada no supere la existencia; si algún producto queda sin disponibilidad, lanza `THROW 60001` con la lista.

**Parámetros:** `@idprefactura int`, `@dias int = 0`.
**Tablas que toca:** `fac_prefactura`, `fac_pfdetallebs`, `fac_pfdetallebsi`, `inv_existencia`, `inv_existenciaalm`, `inv_existenciareserva`, `gen_conversion`, `gen_producto`.
**Por qué importa:** implementa la **reserva "blanda" de inventario** para el ciclo comercial: la prefactura aparta existencia sin moverla (no genera documento de inventario), y la reserva se libera al facturar o al poner días = 0. Es el puente entre el área comercial y el almacén.

## 7. Guardianes del puente contable (triggers)

### 7a. `dbo.fac_mod_Estado_fac_factura` — no confirmar factura sin respaldo
Al actualizar `fac_factura`, si se intenta llevarla a estado 3 (confirmación):
- exige que la **obligación en Finanzas** (`fac_obligacion` → `fin_documento`) esté confirmada (`f.estado=1`);
- exige que los **documentos de inventario** vinculados (`fac_documentoinv` → `inv_documento`) estén confirmados (estado 3).
Si no, `RAISERROR` + `ROLLBACK`. **Es la compuerta**: la factura solo se confirma cuando sus efectos en inventario y en finanzas ya existen y están confirmados.

### 7b. `dbo.inv_documentocta_insert` — contrapartidas válidas
En cada INSERT/UPDATE de `inv_documentocta` (las cuentas débito/crédito del documento):
- exige que las cuentas (MN y MLC) sean de **último nivel** (`con_aperturasubordinada`/`con_apertura`);
- prohíbe usar como contrapartida cuentas **controladas por subsistemas** (`con_subsistemacta`), salvo para tres tipos de documento identificados por GUID (`F59B9A09-…`, `0085ADFC-…`, `79CFCE74-…`).
Su gemelo `dbo.inv_documentodesgctagasto_ins` aplica la misma regla a las cuentas de gasto de documentos de desgaste (`inv_documentodesgctagasto`).

**Tablas que tocan:** `fac_factura`, `fac_obligacion`, `fin_documento`, `fac_documentoinv`, `inv_documento`, `inv_documentocta`, `inv_documentodesgctagasto`, `inv_concepto`, `inv_regdocum`, `con_apertura`, `con_aperturasubordinada`, `con_subsistemacta`.
**Por qué importan:** blindan a nivel de BD que **ningún documento llegue a la contabilidad con cuentas inválidas** y que la factura no se confirme "en el aire".

---

## HALLAZGOS

### Convenciones de nombres
- **Prefijo de módulo + snake_case**: `inv_` (inventarios), `fac_` (facturación). CRUD de configuración en facturación con patrón fijo: `fac_prcOpr<X>` (operaciones: `@idOp` 0=insertar, 1=modificar, 2=eliminar) y `fac_prcSel<X>` (lecturas), espejo de las clases Delphi (`TConceptoVenta`, etc.; `fac_prcOprMonedaCuenta`/`fac_prcSelMonedaCuenta` despachan por `@Classname`).
- **Validaciones**: `inv_validardocumento<tipo>` (carga, compra, venta, transferencia, venta a trabajadores) y `inv_validarinventario<ámbito>`; todas devuelven `@Estado` y registran errores con `inv_inserror`.
- **Reportes**: `inv_movim*`, `inv_exist*`, `inv_resumen*`, `inv_balance*`, `inv_submayores`, `fac_Comercial*`, `fac_VentaR*`.
- **Doble moneda sistemática**: casi toda tabla de importes tiene su gemela `*mlc` (`inv_movimientomlc`, `inv_documentomlc`, `fac_detallebs` con importes MN/MLC); los SP validan y cuadran ambas.
- **Cadenas con formato** como pseudo-parámetros estructurados (`|` en `inv_InsertarCuentasInv`, `/` en `inv_agregacion`, `,` en `inv_movimalm`): la app Delphi serializa listas en un varchar.

### Tablas núcleo por módulo
- **Inventarios**: `inv_documento` (cabecera, `idestado` 1/2/3, `idconcepto`), `inv_movimiento` (+`inv_movimientomlc`, `inv_movimientocmp`), `inv_existencia` (+`inv_existenciaalm`/`inv_existenciacust`/`inv_existenciadesgaste`), `inv_concepto` (concepto operativo → `idregdocum` + `idcategoria`), `inv_regdocum` (tipos de documento con **GUID**), `inv_documentocta` (contrapartidas), `inv_documentoalm`/`inv_documentocust` (ubicación), `inv_cuentasalm`/`inv_cuentascust` (amarre contable), `inv_asiento` (pre-asiento por movimiento, solo lectura desde estos SP), `inv_existenciareserva`.
- **Facturación**: `fac_factura` (estados 1/3/6), `fac_prefactura`, `fac_detallebs` (+`fac_detallebsi` productos / `fac_detallebss` servicios / `fac_detallebslote`), `fac_documentoinv` (puente factura→documento de inventario), `fac_obligacion` (puente factura→finanzas), `fac_contrato*` (contratos y validación contra ellos), familia `fac_config*` (configuración contable por tipo de factura, adeudos, aranceles, monedas, impresión).

### Cómo viaja realmente un documento de inventario al comprobante contable
1. La app Delphi crea el documento en `inv_documento` (estado 1/2) con sus movimientos y sus contrapartidas en `inv_documentocta` (validadas por trigger: último nivel, no controladas por subsistemas salvo 3 GUID especiales).
2. El concepto (`inv_concepto`) aporta el tipo de documento (`inv_regdocum`, identificado por **GUID**, no por código) y la categoría; el almacén aporta la cuenta vía `inv_cuentasalm`.
3. Al validar (`inv_validardocumento*`), el documento pasa a estado 3 (confirmado); los movimientos ya generaron filas en `inv_asiento` (pre-asiento contable por movimiento — **ningún SP de este lote lo escribe; lo genera la app Delphi o un SP de otro módulo**).
4. El módulo de Contabilidad (`con_*`, fuera de este lote) lee documentos confirmados + `inv_documentocta`/`inv_asiento` y genera el `con_comprobante`. La prueba de que el viaje se completó es `inv_conciliarsaldos`, que compara saldos de inventario contra pases de `con_comprobante`.
5. La factura (`fac_factura`) no contabiliza directo: crea documentos de inventario vinculados (`fac_documentoinv`) y obligaciones en Finanzas (`fac_obligacion`); el trigger `fac_mod_Estado_fac_factura` impide confirmarla hasta que ambos estén confirmados. `fac_existectaindocinv` detecta documentos de inventario de la factura sin cuenta contable (bloquean la contabilización).

### Lógica que completa conocimiento previo
- **La cuenta 699 transitoria no aparece en ningún SP de este lote** (búsqueda de `699` vacía): el puente 699↔700 del caso "R y V Instalaciones Eléctricas" se resuelve en el módulo de Contabilidad o en la app, no en inventarios/facturación. Los SP aquí solo exigen que las contrapartidas sean de último nivel y estén declaradas.
- **Los GUID de `inv_regdocum` son el verdadero tipificador** de documentos (compra `AF53A9CC-…`, venta `09E3D9CF-…`, transferencias `62146E17-…`/`B54BE368-…`, carga inicial `1CBEE9ED-…`, gasto/consumo `E581350F-…`/`DE500145-…`, producción terminada `26573A13-…`/`41A863B2-…`); los reportes filtran por GUID, no por códigos. Tres GUID (`F59B9A09-…`, `0085ADFC-…`, `79CFCE74-…`) tienen trato especial: permiten contrapartidas controladas por subsistemas y cambio de cuenta.
- **Doble validación en cascada**: los `inv_validardocumento*` específicos delegan en `inv_validardocumentoalm/cust/consig` (base, en otro lote de SP) y añaden reglas propias — patrón template-method en T-SQL.
- `inv_ReconPasesOnOff` es un stub que devuelve `'1'`: funcionalidad muerta o pendiente.
- La numeración es híbrida: consecutivos por grupo/ejercicio (`inv_GenNumCtrl`, trigger `fac_ins_numero_prefactura`) y un generador de IDs aleatorios por hash (`fac_GenerarNumConsecutivo`).
