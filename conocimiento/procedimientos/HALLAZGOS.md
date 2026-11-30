# HALLAZGOS — Estudio del código descifrado Versat-Sarasola

Compilación de lo sorprendente, lo que corrige conocimiento previo y la documentación
del grupo de triggers CDC (no catalogados uno por uno). Fuente: T-SQL descifrado de
`WITH ENCRYPTION`, BD RYV, 2026-10-24.

---

## 1. Triggers CDC de auditoría (3.390 objetos) — descripción como grupo

**Patrón:** `dbo.cdc_<TABLA>_<INSERT|UPDATE|DELETE>` — un trigger `AFTER` por tabla y por
operación (~1.130 tablas × 3 eventos), ~157 líneas cada uno, todos con la misma plantilla.

**Qué hacen:**
1. Capturan contexto de la sesión: `program_name` y `hostname` desde `master..sysprocesses`,
   `system_user`, fecha/hora.
2. Determinan el tipo de evento (I/U/D) con los cursores `inserted`/`deleted`.
3. **Solo auditan si el programa NO es la propia app** (`if charindex('VERSAT', @PrgName) = 0`):
   registran cambios hechos por acceso directo/externo a la BD; los cambios de la app
   Delphi llevan su propia pista de auditoría por otro canal.
4. Identifican columnas PK, calculan checksum de la fila y escriben el registro de auditoría
   (tabla, PK, usuario, PC, programa, fecha, tipo de evento).

**Implicación práctica:** cualquier escritura directa a las tablas (scripts, imports) queda
trazada con usuario y máquina; y la app nunca dispara estos triggers sobre sí misma.

---

## 2. Correcciones y precisiones al conocimiento previo

1. **La 699 no está hardcodeada en el código.** Es configuración: la tabla
   `con_cuentatrans` define las cuentas transitorias y `con_operacionescierreperiodoautomaticas`
   genera el comprobante "Cerrando cuentas transitorias con saldo" que las vacía al cierre.
   El sistema está diseñado para que la 699 se salde sola; la reclasificación manual 699→700
   es operativa del cliente, no del diseño.
2. **El modelo de costos no tiene columna de entidad.** `cos_pasecentro` transporta solo
   `idcentro + importe` (y `cos_pasesubelemento` el subelemento). El detalle de entidad no
   tiene a dónde viajar en el traspaso 699→700: la solución adoptada (subcentros de costo por
   entidad) encaja exactamente con este diseño.
3. **La 699 tampoco vive en los SPs de Inventarios/Facturación.** El viaje
   documento→comprobante es: Delphi inserta documento + `inv_documentocta` (validado por
   trigger) → validación a estado 3 → `inv_asiento` (pre-asiento generado por la app) →
   `con_*` genera el comprobante. La factura nunca contabiliza directo: va por
   `fac_documentoinv` + `fac_obligacion`.
4. **Planificación tiene su propio mayor paralelo** (`pln_MyCuentas/Centros/SubElementos`)
   separado de la contabilidad, y las proformas de captura **sí guardan `identidad`**: el
   presupuesto conserva la dimensión entidad aunque la contabilidad la pierda.
5. **Finanzas no contabiliza directo.** Genera `fin_asiento` vinculados a pases/comprobantes
   de Contabilidad; `fin_operacion` es inmutable (trigger bloquea UPDATE/DELETE).
6. **Estados de comprobante:** 4 = registrado/validado, 5 = asentado. El asentado
   (`con_AsentarCMPPeriodo`) vuelca a `con_saldo`/`cos_saldo` (+ gemelas MO) y es el candado
   irreversible del módulo (los 58 triggers `con_ins_*`/`con_elim_*`/`con_mod_*` prohíben tocar
   comprobantes asentados, borrar saldos a mano e inactivar elementos en uso).
7. **`mb_` no es "misceláneo": es Medios Básicos** (activos fijos, 176 objetos, ciclo
   documental completo).
8. **Doble estilo de nombres = dos épocas:** `minusculas_con_guion` = código original por
   módulo; `CamelCase` (`Fac_*`, `Nom_*`, `Formatea*`) = capa posterior de utilidades/reportes.
9. **Seguridad real en la app, no en la BD:** `subroleTieneAcceso` tiene el chequeo comentado
   (siempre vacío); contraseñas de `gen_cnxexterna` reversibles y visibles vía
   `Gen_HextoString`; SQL dinámico con concatenación en reportes (`gen_BucarCnxExterna`,
   `get_Rep*`/`batch*` de nómina); `GetDireccionIP` usa `xp_cmdshell`.
10. **Reportería sobre agregados, no sobre pases:** `opt_CargaInicial` reconstruye ~20 tablas
    `opt_*` con agregados de comprobantes asentados (MN y MO); los 169 `rep_*` leen esas
    tablas. Explica el rendimiento de los reportes.
11. **El ERP nació distribuido:** `gen_OprPaquete`/`gen_PaquetesnoConfirmados` sincronizan
    unidades contables offline (paquetes numerados con acuse de recibo).
12. **Dualidad monetaria:** pares de tablas/procedimientos MN/MLC en todo el sistema, más
    procedimientos `_uf` de unificación (legado CUC/CUP) en nómina.
13. **Nomenclador interno:** `con_ExportarConso` lista cuentas intercompañía a eliminar en
    consolidación (696, 437, 218…): 696/699 son cuentas internas, no operativas.

---

## 3. Hallazgos por módulo (extraídos de los análisis)


### Contabilidad

#### Convenciones de nombres
- **Prefijos de procedimiento:** `ins_` = insertar/crear, `mod_` = modificar, `elim_` = eliminar, `Opr` = operación CRUD genérica (con `@idOp`: 0 = insert, 1 = update, otro = delete), `Sel` = consulta/lectura, `Get` = lectura puntual. Los reportes usan el nombre del reporte (`balancecomprobacion`, `submayores`, `gananciaoperdida`).
- **Triggers con nombre = tabla + acción:** `con_ins_<tabla>` (validaciones al insertar/actualizar), `con_elim_<tabla>` (guarda de borrado), `con_mod_<tabla>` (guarda de modificación), `con_insmod_<tabla>` (validación en insert+update), `con_insupd_<tabla>` (insert+update sobre tablas de configuración). Son **reglas de negocio**, no auditoría (los de auditoría son los `cdc_*`, fuera de alcance).
- **Sufijo `MO`** = Moneda Original/extranjera: toda tabla de saldos tiene su gemela `MO` (`con_saldo`/`con_saldoMO`, `cos_saldo`/`cos_saldomo`).
- **Prefijo `cos_`** = tablas del subsistema de Costos (centros de costo, anexos de gasto), usadas intensivamente por Contabilidad.
- **Estados del comprobante** (`con_comprobanteoperacion.idestado`): 1 = borrador/registrado, 4 = validado/listo para asentar, 5 = asentado (candado total: los triggers bloquean cualquier modificación o borrado).

#### Tablas núcleo del módulo
- **Documento:** `con_comprobante` (cabecera) + `con_comprobanteoperacion` (datos operativos: fecha, estado, período, número) + `con_pase` (líneas: cuenta × importe con signo).
- **Saldos:** `con_saldo` / `con_saldoMO` (por cuenta×unidad), `cos_saldo` / `cos_saldomo` (por centro×cuenta×unidad).
- **Plan de cuentas:** `con_cuenta` (clave jerárquica) + `con_cuentanat` (datos naturales) + `con_apertura`/`con_aperturasubordinada` (niveles por máscara) + `con_cuentamoneda`.
- **Análisis:** `con_cuentaanal`, `con_elementoanalisis`, `con_elementodescon` (elementos "desconocidos", creados al vuelo).
- **Configuración de negocio:** `con_cuentatrans` (cuentas transitorias), `con_operacioncierre` (pares origen→destino del cierre), `con_configcuentasfluctuacion` / `...AP` (cuentas de fluctuación cambiaria), `con_configcuentasRedondeo`, `con_cuentasganper` (cuentas de ganancias/pérdidas), `con_configcomp` (cuenta de resultados), `con_subsistemacta` (cuentas controladas por otros subsistemas), `con_transagr` (traducción para agregación), `con_asientoautom`/`con_asientocta`/`con_grupocriterios` (asientos automáticos).

#### Lógica que matiza conocimiento previo
1. **La 699 no aparece por clave en ningún procedimiento.** La "cuenta 699 transitoria" es un *dato de configuración*, no lógica: lo que el código conoce es la tabla `con_cuentatrans` (cuentas marcadas como transitorias) y `con_cuentasaltrans` las lista con saldo. El cierre automático (`con_operacionescierreperiodoautomaticas`) las salda a todas por igual. Esto confirma lo visto en el caso R y V: el sistema está diseñado para que la 699 **se vacíe sola al cierre**; reclasificarla a mano a la 700 va contra el diseño.
2. **La 696 (contraparte) solo aparece hardcodeada** en la lista de exclusión de `con_ExportarConso` para la consolidación — es decir, el código trata a las 696/699 como cuentas de operaciones internas a eliminar al consolidar, no como cuentas operativas normales.
3. **El "asiento automático" no es contabilización automática de documentos.** `con_asientoautom` + trigger `con_asientoautom_mod` es una tabla de *plantillas* de asientos (pares de cuentas con criterios) validada por trigger; la generación de comprobantes desde otros subsistemas ocurre vía `con_comprobanteoperacion` con `idsubsistema` distinto. No hay en este lote un "motor de contabilización automática" con ese nombre: la integración entre subsistemas se hace por cuentas controladas (`con_subsistemacta`) y traducción de claves (`con_claveagr`/`con_transagr`).
4. **`con_saldoApertura` contiene saldos hardcodeados** (caja, banco, CxC con importes reales) — es un fixture de prueba/demostración, no lógica de producción. No usarlo como referencia de datos.
5. **Faltan dos eslabones del pipeline:** `con_comprobante_validar` y `con_comprobante_asentar` son invocados por media docena de procedimientos pero no existen en este lote (ni con prefijo `con_`). Si se documenta el flujo completo de validación/asentado, hay que buscarlos en otro prefijo.
6. **Los triggers `con_ins_*`/`con_elim_*`/`con_mod_*` son el verdadero "manual de reglas"**: prohíben operar cuentas inactivas, mezclar unidades, tocar comprobantes asentados, borrar saldos a mano, inactivar elementos analizados en cuentas activas, etc. Cualquier integración que escriba directo a `con_pase`/`con_saldo` debe pasar por esas reglas o recibirá RAISERROR.
7. **Doble moneda en todas partes:** cada operación de saldos, cierre y valuación existe en versión MN y MO/MLC (`tipomoneda = 1/2`, subelementos `cos_elementotrasp`). La valuación usa tasa de cierre real o tasa plan según `con_configgeneral.ImportartasaPlanReal`.
8. **Los "talones" (`con_OprTalon*`, `con_SelTalon*`)** son un mini-motor de plantillas de cálculo (filas × columnas × celdas con expresiones y dependencias) — el generador de informes/estados financieros configurables del módulo, no documentos contables.

### Costos y Procesos

#### Convenciones de nombres
- **`cos_ac_prcSel*` / `cos_ac_prcOpr*`**: parejas SELECT / CRUD generadas por
  un patrón fijo para las pantallas Delphi del cierre. `prcSel` = consulta
  (parámetro `@iddb` = un registro, `@Owner` = padre en maestro-detalle);
  `prcOpr` = alta/baja/modificación con `@idOp`: **0 = insertar, 1 = modificar,
  2 = eliminar con borrado en cascada de hijos** y `@iddb OUTPUT` con el
  identity generado. Hay 34 `prcSel` y 26 `prcOpr`.
- **`cos_ins_*` / `cos_elim_*` / `cos_mod_*`**: triggers de validación e
  integridad sobre las tablas maestras (no hacen el insert: lo **validan** o
  lo **propagan en cascada**). `cos_ins_saldo`/`cos_ins_saldoMO` son la
  garantía de "solo saldos en centros de último nivel".
- **`cos_*agr*`**: familia de **agregación/consolidación** multi-unidad
  (operaciones, saldos; con variantes `_desglosado` y `agregacion`) apoyada en
  `cos_agr_centroagregador`, `cos_agr_gruposubelemento`,
  `cos_agr_subelementoagregador`.
- **`prd_*`**: submódulo de **órdenes de producción/servicio y facturación**
  (`prd_Ordenes`, `prd_OrdenServicio`, `prd_OrdenCliente`,
  `prd_OrdenesFactura`) — no es costos, es gestión de órdenes facturables.
- **`pdv_*`**: punto de venta (POS): `pdv_ventas_para_agregacion` extrae
  ventas de `pdv_Ventas`/`pdv_VentasProductos` para consolidar.

#### Tablas núcleo del módulo
- **Captura del gasto:** `cos_registrogasto` (cabecera por pase contable) →
  `cos_pasecentro` (centro + importe) → `cos_pasesubelemento` (subelemento).
  Todo gasto de costos cuelga de un `con_pase` vía `con_registroanexo`.
- **Saldos:** `cos_saldo` (centro × cuenta × unidad: débito, crédito, saldo) y
  `cos_saldoMO` (moneda original). Solo centros hoja (trigger).
- **Maestros:** `cos_centro` (clave jerárquica por prefijo), `cos_apertura` /
  `cos_aperturasub` (niveles por unidad), `cos_subelementogasto` (con
  `monnac`), `cos_etapa` (etapas de cuenta de gasto/proceso),
  `cos_cuentaproceso`, `cos_elementotrasp`.
- **Cierre (`ac`):** `cos_ac_configuracion` (ejercicio/período activo,
  conceptos de ajuste), `cos_ac_productounidad`,
  `cos_ac_productocostounitario`, `cos_ac_cierreregistro*`,
  `cos_ac_existencias`/`existalmacen`/`existperiodo`, `cos_ac_ajustcanc*`.

#### Lógica que confirma o completa conocimiento previo
- **Confirmado — la 700 exige centro de costo:** `cos_ins_saldo` y
  `cos_ins_saldoMO` hacen `ROLLBACK` si el centro no es de último nivel
  ("Solo se guardan saldos de centros último nivel"). Es una regla de BD,
  no solo de UI.
- **Completa el caso R y V (pérdida de la entidad en 699→700):** el pase de
  costos (`cos_pasecentro`) solo transporta `idcentro + importe` (+ subelemento
  en `cos_pasesubelemento`); **no existe columna de entidad** en el modelo de
  costos. Por eso al reclasificar manualmente el detalle de entidad "no viaja":
  no hay a dónde viajar. La solución adoptada (subcentros por entidad) encaja
  exactamente con este modelo.
- **Doble moneda estructural:** no es un reporte: `cos_subelementogasto.monnac`
  separa subelementos MN/MLC, las cuentas de proceso van en pares
  (`idctaprocesoMN`/`idctaprocesoMLC`), el cierre calcula costo unitario en
  ambas, y `cos_saldoMO` guarda la moneda original. `gen_moneda.tipomoneda`
  (1 = MN, 2 = MLC) es el discriminador.
- **El cierre `ac` no mueve contabilidad, el cierre `cos_` sí:**
  `cos_ac_*` calcula y registra ajustes de producción en proceso;
  `cos_cierrecuentasproc` es el único que **genera un comprobante contable**
  real (con validación y asiento opcional).
- **`cos_saldocero`**: existe una tabla de centros-cuentas "marcados para
  saldo cero" y un reporte (`cos_ReporteSaldoCero`) que detecta los que no
  cerraron en cero — mecanismo de control de cierre no documentado antes.
- **`cos_ejecucioncomprob`**: hay un concepto de "secuencia de ejecución" de
  comprobantes (`cos_SaldoCentroSecuencia`) distinto del período contable —
  probablemente presupuesto vs. real o corridas de cálculo; pendiente de
  confirmar contra el módulo de presupuestos.

### Inventarios y Facturación

#### Convenciones de nombres
- **Prefijo de módulo + snake_case**: `inv_` (inventarios), `fac_` (facturación). CRUD de configuración en facturación con patrón fijo: `fac_prcOpr<X>` (operaciones: `@idOp` 0=insertar, 1=modificar, 2=eliminar) y `fac_prcSel<X>` (lecturas), espejo de las clases Delphi (`TConceptoVenta`, etc.; `fac_prcOprMonedaCuenta`/`fac_prcSelMonedaCuenta` despachan por `@Classname`).
- **Validaciones**: `inv_validardocumento<tipo>` (carga, compra, venta, transferencia, venta a trabajadores) y `inv_validarinventario<ámbito>`; todas devuelven `@Estado` y registran errores con `inv_inserror`.
- **Reportes**: `inv_movim*`, `inv_exist*`, `inv_resumen*`, `inv_balance*`, `inv_submayores`, `fac_Comercial*`, `fac_VentaR*`.
- **Doble moneda sistemática**: casi toda tabla de importes tiene su gemela `*mlc` (`inv_movimientomlc`, `inv_documentomlc`, `fac_detallebs` con importes MN/MLC); los SP validan y cuadran ambas.
- **Cadenas con formato** como pseudo-parámetros estructurados (`|` en `inv_InsertarCuentasInv`, `/` en `inv_agregacion`, `,` en `inv_movimalm`): la app Delphi serializa listas en un varchar.

#### Tablas núcleo por módulo
- **Inventarios**: `inv_documento` (cabecera, `idestado` 1/2/3, `idconcepto`), `inv_movimiento` (+`inv_movimientomlc`, `inv_movimientocmp`), `inv_existencia` (+`inv_existenciaalm`/`inv_existenciacust`/`inv_existenciadesgaste`), `inv_concepto` (concepto operativo → `idregdocum` + `idcategoria`), `inv_regdocum` (tipos de documento con **GUID**), `inv_documentocta` (contrapartidas), `inv_documentoalm`/`inv_documentocust` (ubicación), `inv_cuentasalm`/`inv_cuentascust` (amarre contable), `inv_asiento` (pre-asiento por movimiento, solo lectura desde estos SP), `inv_existenciareserva`.
- **Facturación**: `fac_factura` (estados 1/3/6), `fac_prefactura`, `fac_detallebs` (+`fac_detallebsi` productos / `fac_detallebss` servicios / `fac_detallebslote`), `fac_documentoinv` (puente factura→documento de inventario), `fac_obligacion` (puente factura→finanzas), `fac_contrato*` (contratos y validación contra ellos), familia `fac_config*` (configuración contable por tipo de factura, adeudos, aranceles, monedas, impresión).

#### Cómo viaja realmente un documento de inventario al comprobante contable
1. La app Delphi crea el documento en `inv_documento` (estado 1/2) con sus movimientos y sus contrapartidas en `inv_documentocta` (validadas por trigger: último nivel, no controladas por subsistemas salvo 3 GUID especiales).
2. El concepto (`inv_concepto`) aporta el tipo de documento (`inv_regdocum`, identificado por **GUID**, no por código) y la categoría; el almacén aporta la cuenta vía `inv_cuentasalm`.
3. Al validar (`inv_validardocumento*`), el documento pasa a estado 3 (confirmado); los movimientos ya generaron filas en `inv_asiento` (pre-asiento contable por movimiento — **ningún SP de este lote lo escribe; lo genera la app Delphi o un SP de otro módulo**).
4. El módulo de Contabilidad (`con_*`, fuera de este lote) lee documentos confirmados + `inv_documentocta`/`inv_asiento` y genera el `con_comprobante`. La prueba de que el viaje se completó es `inv_conciliarsaldos`, que compara saldos de inventario contra pases de `con_comprobante`.
5. La factura (`fac_factura`) no contabiliza directo: crea documentos de inventario vinculados (`fac_documentoinv`) y obligaciones en Finanzas (`fac_obligacion`); el trigger `fac_mod_Estado_fac_factura` impide confirmarla hasta que ambos estén confirmados. `fac_existectaindocinv` detecta documentos de inventario de la factura sin cuenta contable (bloquean la contabilización).

#### Lógica que completa conocimiento previo
- **La cuenta 699 transitoria no aparece en ningún SP de este lote** (búsqueda de `699` vacía): el puente 699↔700 del caso "R y V Instalaciones Eléctricas" se resuelve en el módulo de Contabilidad o en la app, no en inventarios/facturación. Los SP aquí solo exigen que las contrapartidas sean de último nivel y estén declaradas.
- **Los GUID de `inv_regdocum` son el verdadero tipificador** de documentos (compra `AF53A9CC-…`, venta `09E3D9CF-…`, transferencias `62146E17-…`/`B54BE368-…`, carga inicial `1CBEE9ED-…`, gasto/consumo `E581350F-…`/`DE500145-…`, producción terminada `26573A13-…`/`41A863B2-…`); los reportes filtran por GUID, no por códigos. Tres GUID (`F59B9A09-…`, `0085ADFC-…`, `79CFCE74-…`) tienen trato especial: permiten contrapartidas controladas por subsistemas y cambio de cuenta.
- **Doble validación en cascada**: los `inv_validardocumento*` específicos delegan en `inv_validardocumentoalm/cust/consig` (base, en otro lote de SP) y añaden reglas propias — patrón template-method en T-SQL.
- `inv_ReconPasesOnOff` es un stub que devuelve `'1'`: funcionalidad muerta o pendiente.
- La numeración es híbrida: consecutivos por grupo/ejercicio (`inv_GenNumCtrl`, trigger `fac_ins_numero_prefactura`) y un generador de IDs aleatorios por hash (`fac_GenerarNumConsecutivo`).

### Finanzas

#### Convenciones de nombres
- **Prefijos por intención**, muy consistentes: `fin_salvar*` = crear/actualizar (upsert cabecera+detalle, patrón idéntico en los 17); `fin_elimin*` = borrado físico condicionado (solo estado=1 y sin contrapartidas); `fin_detallecontrap*` = detalle tabular de 7 columnas para impresión de cada tipo de DC; `fin_repo*` = reportes (los de cobros/pagos llevan cabecera de comentario con el algoritmo); `fin_listado*/fin_lista*` = listados de selección; `fin_sel*` = selects simples; `fin_Opr*` = operador CRUD con `@idOp` (0=insert, 1=update, 2=delete); `fin_opr*` minúscula = movimientos de documentos bajo control; `fin_cambiocta*` = reclasificación contable con asientos de ajuste; `fin_inscfgpred*` = carga de configuración predeterminada.
- **Triggers con nombre `<tabla>_<regla>`**: `_importe` (importe ≥ 0, ~12 tablas DC), `_cuenta` (cuenta de último nivel), `_fecha` (normalización/orden cronológico), `_delete/_insert/_update` (protección), `_all`/`_noedit` (solo lectura, ~10 nomencladores). `fin_del_/fin_ins_/fin_upd_` son las formas abreviadas.
- **MN/MLC**: todo importe en moneda extranjera viaja en pareja (`importe`/`importemc`, `pagado`/`pagadomc`) más `idtasa`; las tablas se duplican (`fin_obligmn`/`fin_obligmlc`, `fin_obligpenddocummn`/`fin_obligpenddocummlc`). El bimoneda es estructural, no un añadido.
- **GUIDs como identificadores funcionales**: tipos de registro documental ("Remesa solicitada" `{7F7990D4-...}`, "Remesa otorgada" `{81841C91-...}`) y de contrapartida (crédito `{1E260150-...}`) se resuelven por GUID, no por id numérico — son estables entre instalaciones.

#### Tablas núcleo del módulo
1. `fin_documento` — cabecera universal de todo documento financiero.
2. `fin_contrapartida` + `fin_dc*` (dcremesa, dcobligacion, dcletra, dcinteres, dcfondocaja, dcctacont, dcctagasto, dcliquidoperant, dcoperant, dcanticipo, dccobropago) — detalle contable por tipo.
3. `fin_operacion` / `fin_operaciondoc` / `fin_asiento` (+ 7 satélites) — el diario: las operaciones agrupan documentos y generan asientos.
4. `fin_obligmn` / `fin_obligmlc` (+ pendientes de documento) — cuentas por pagar.
5. `fin_docpago`, `fin_docletra`, `fin_docanticipo`, `fin_documliquid`, `fin_chequecertif`, `fin_doccompventmon`, `fin_docreciboingreso` — documentos de tesorería.
6. `fin_credito` / `fin_remesa` (+ prórroga, vencida, otorgada, cargainicial) — créditos bancarios y sus cuotas.
7. `fin_estadocta` / `fin_estadoctaoper` / `fin_errorbanco` / `fin_correccionbanco` — conciliación bancaria.
8. `fin_deposito` / `fin_depositobanco` / `fin_depositocaja` / `fin_depositofondo` — cuentas de banco, caja y fondos.
9. `fin_concepto` / `fin_conceptocontrap` / `fin_conceptodocum` / `fin_actividad` / `fin_actividadconcep` — plan conceptual (qué conceptos puede usar cada actividad).
10. `fin_talonario` (+ `fin_talonfc`/`fin_talonfcfila` para flujo de caja) — talonarios de cheques/letras y plan de flujo.
11. `fin_arqueodeposito` (+ billetes, fondos) — arqueos de caja.
12. `fin_configgeneral` / `fin_configcredunidad` / `fin_configoblig` / `fin_configobligcuenta` — configuración por unidad (fecha de procesamiento, cuentas).
13. `fin_idsSalida` — cola de cambios (guid + tiempo) para replicación.

#### Lógica que contradice o completa conocimiento previo
- **Las reclasificaciones nunca son UPDATE directos** (`fin_cambioctaoblig` y familia): siempre generan el par de asientos reversa+nueva imputación. Si el caso R y V Instalaciones Eléctricas necesitara mover saldos entre cuentas, el patrón del sistema es este, no un update.
- **`fin_operacion` es inmutable**: el trigger `fin_operacion_update` hace rollback a cualquier UPDATE/DELETE ("Solo se permiten inserciones de registros"). El diario no se corrige, se contra-asienta.
- **Los estados de documento son una máquina de estados real**: `fin_remesa_update` transiciona 1→2→3→4/5 automáticamente según utilizado/amortizado/prórroga/vencimiento; `fin_remesaprorroga_estado` y `fin_remesavencida_estado` la alimentan.
- **`fin_documento.estado = 4` significa "revalorizado"** (lo pone `fin_cambioctaoblig` y lo lee `fin_calculointeres` como documento válido: `estado in (2,4)`).
- **Intereses sobre base 360** con tasas escalonadas (normal → prórroga → mora) y remesas de respaldo entre créditos (`fin_remesaotorgada`): el modelo de crédito es más rico de lo que sugería el nombre "remesa".
- **Cola de replicación**: `fin_idsSalida (id, guid, tiempo)` recibe los ids de asientos generados por reclasificaciones — hay sincronización entre instancias/BDs.
- **El módulo no contabiliza directamente en `con_*`**: genera `fin_asiento` vinculados a `con_pase`/`con_comprobante` (ver trigger `fin_asiento_insert`: valida unidad del asiento vs. unidad del comprobante). Finanzas produce el insumo y Contabilidad lo consume.
- **Submayores reconstruibles**: `fin_reconstruir_submayor_cliente_cuenta_todos_periodos` y `fin_reconstruir_submayor_obligaciones` regeneran los auxiliares desde las operaciones — los submayores son derivados, no fuente de verdad.
- Ningún archivo resultó ilegible: los 335 se leyeron completos (los más pequeños, ~200 bytes, son triggers `_all` de solo lectura).

### Nómina

(sin sección de hallazgos)

### Planificación

#### Convenciones de nombres (muy sistemáticas)
- **`pln_Opr*`** — CRUD con `@idOp` (0=insertar, 1=modificar, 2=eliminar); ~90 procedimientos, uno por entidad. El estándar de la app Delphi para mantenimiento de nomencladores.
- **`pln_Sel*`** — consultas de lectura (listas o detalle por id), espejo de cada `Opr`.
- **`pln_Rep*`** — reportes (~30): siempre construyen `#Temp` con columnas dinámicas `P<idperiodo>` por periodo vía cursor + `ALTER TABLE` + SQL dinámico.
- **`pln_Calcular*`** — cálculos del motor (agregaciones, restricciones, consumos).
- **`pln_Import*` / `pln_Exportar*`** — carga/descarga masiva (los Complementos de Excel de 32 bits atacan por aquí).
- **`pln_AgregarFila*`** — helpers que suman una fila de talón sobre balances confirmados (devuelven `@Total` + desglose por periodo).
- **`pln_pase*`** — posteo de pases al mayor de planificación (`paseMyCuentas/Centros/SubElementos`, `pasesCuentaEj/CentroEj`).
- **`pln_copy*`** — arrastre anual de configuraciones (salarios, impuestos, materiales).
- **Triggers** `pln_elim_*` / `pln_mod_*` / `pln_ins*` — reglas de integridad referencial "a mano" (no dejan borrar/modificar lo usado); `*duplicado` — unicidad (una sola proforma por producción/área/actividad/entidad+talón en el mismo plan).
- Inconsistencia de mayúsculas en nombres de tablas entre procedimientos (`pln_Planes` vs `pln_planes`): funciona por collation insensible a mayúsculas, pero revela muchos autores/años.

#### Tablas núcleo del módulo
| Tabla | Rol |
|---|---|
| `pln_version` | Versión del presupuesto por ejercicio (etapas: 0=anteproyecto, 1=desagregación, 2=ejecución; flags `oficial`, `validada`) |
| `pln_Planes` | Plan = unidad × versión |
| `pln_Balance` + `BalanceProduccion/Area/Actividad/Captura` | Proforma (documento de captura); `estado` 1=editable, 2=confirmado |
| `pln_Talon` / `pln_FilaTalon` | Plantilla con filas tipadas (`tipo_fila`: 17=traspaso insumos, 20/10=distribución indirectos…) |
| `pln_FilaBalance*` / `pln_Desglose*` | Valores capturados y sus desgloses (cuenta, centro, subelemento, servicio, indicador, venta, material, mano de obra) |
| `pln_MyCuentas` / `pln_MyCentros` / `pln_MySubElementos` | **Mayor paralelo de planificación**: los pases consolidados (separado de la contabilidad) |
| `pln_PlanIndicador*` / `pln_RealIndicador*` | Plan y real de indicadores, por periodo y centro |
| `pln_Indicador` / `pln_ModoCalculado` / `pln_ModoAgr` | Definición de indicadores y sus modos (directo, calculado por fórmula, agregado) |
| `pln_ConceptoRest(+Agr)` / `pln_Modificacion*` / `pln_Notificacion*` | Límites presupuestarios y sus dos vías de actualización |
| `pln_ConfTraspaso*` / `pln_ConfDestino*` | Configuración de traspasos entre producciones y distribución de indirectos |
| `pln_configuracion` | Fila única global (trigger `pln_VerificaConfiguracion` lo garantiza) |
| `pln_ConfigTasaCambio` | Tasas plan por moneda y versión (multimoneda MN/MLC) |

#### Lógica que completa o matiza conocimiento previo
1. **Planificación lleva su propio mayor.** El módulo no escribe en la contabilidad: confirma proformas contra `pln_My*` (sus "pases") y lee el **ejecutado** desde contabilidad/nómina (`con_`, `cos_`, `nom_`) solo en reportes (`pln_EpigrafePorUnidad`, `pln_CHKGastosEjec`, `pln_RepPlanCtaEjec`). Esto explica por qué el caso del cliente R y V (pérdida de entidad al reclasificar 699→700 en contabilidad) no destruye el plan: **las proformas de captura sí guardan `identidad`** (`pln_BalanceCaptura.identidad`, `pln_EntidadAsoc`), así que el presupuesto conserva la dimensión entidad aunque la contabilidad la pierda.
2. **El ciclo de vida es versión→proforma→confirmación→pases.** Nada existe para el consolidado hasta `pln_ConfirmarBalance`; la clonación anual copia documentos, no saldos.
3. **Fórmulas como texto ejecutable.** Los indicadores calculados y las validaciones son expresiones T-SQL en texto evaluadas con `exec('select '+@exp)`; las dependencias se rastrean por `charindex('I'+codigo+';', dependencia)`. Potente pero frágil (un cambio de código de indicador rompería fórmulas si no fuera por los triggers `pln_mod_Indicador`/`pln_elim_Indicador`).
4. **Acoplamiento por temporales globales** (`##Temp1`, `##Temp2`, `##TemporalPlan`): varios procedimientos se pasan resultados por tablas temporales globales en vez de parámetros — funciona en sesiones Delphi dedicadas, pero es frágil ante ejecuciones concurrentes.
5. **Restos de CUC y multimoneda real.** Existe `pln_ChequeoParaEliminarCUC`, el flag `umvalor` marca filas en moneda extranjera, y `pln_AjustaTasas`/`pln_ValuarVersion` re-expresan versiones completas ante cambios de tasa — el módulo está diseñado para operar con MN/MLC en paralelo.
6. **El nomenclador SRG** (`pln_LlenarSRG`: sectores/ramas/grupos de la economía cubana) confirma que el presupuesto se estructura también por la clasificación ramal estatal, no solo por cuentas contables.

### General y misceláneos

### Convenciones de nombres: por qué hay dos estilos

- **Minúsculas con guion bajo** (`gen_`, `mb_`, `rep_`, `con_`, `inv_`, `fac_`, `nom_`, `fin_`, `cos_`, `pln_`, `cos_`, `gct_`, `prc_`, `opt_`, `log_`, `drep_`): el código **original** del ERP. Prefijo = módulo, luego verbo (`Sel`/`Opr`/`ins`/`mod`/`elim`/`add`/`upd`) o tema. Tablas en el mismo estilo (`mb_documento`, `gen_paquete`).
- **CamelCase** (`Fac_`, `Nom_`, `Fin_`, `Inv_`, `Formatea*`, `Get*`, `Log_*`, `CtaBanco*`, `TRG_*`, `OPT_*`): capa **posterior**, escrita por otro equipo/época. Son helpers que viven *encima* de los módulos en minúscula: las funciones `Fac_*` leen tablas `fac_*`/`gen_*`/`inv_*` para armar el impreso de la factura; `Nom_GetDocsCode` numera documentos de `nom_documento`. Incluso hay híbridos (`dbo.fac_Comercial1`: prefijo viejo + resto CamelCase).
- **Regla práctica:** si empieza en minúscula con `_`, es lógica del módulo; si empieza en mayúscula, es utilidad transversal o de presentación/reportes agregada después.

### Tablas núcleo transversales (las que todo toca)

- `gen_unidadcontable`, `gen_grupounidad`, `gen_unidadagrupada` — la jerarquía empresa→grupo→unidad; casi todo filtra por `idunidad`.
- `gen_periodo`, `gen_ejercicio`, `con_periodo` — el calendario contable; cada módulo (`mb_periodo`, `gct_periodo`) espeja el suyo y lo valida contra contabilidad (`mb_EjerPerIgualContab`).
- `gen_area`, `cos_centro`, `cos_subelementogasto`, `con_cuenta` — las cuatro dimensiones analíticas (área / centro de costo / subelemento-partida-elemento / cuenta).
- `gen_formato`, `gen_mascara`, `con_clasificador` — el sistema de máscaras que gobierna el formato de todos los códigos (vía `Formatea*`).
- `gen_usuario`, `gen_nivelacceso`, `gen_usuariopermiso` — seguridad; `sysSecurity`/`gen_trazas` — auditoría inmutable.
- `opt_*` — la capa de agregados precalculados que alimenta los reportes.

### Lógica que contradice o completa conocimiento previo

1. **`mb_` no es "misceláneo": es Medios Básicos (activos fijos tangibles).** 176 objetos con su propio ciclo: documentos (compra/venta/traslados/cambios), depreciación/amortización, valor de reposición, inventarios físicos y contabilización (`mb_ImoCpmCambioGpo`, `mb_impcmpamort`). Es un submódulo completo, no utilidades sueltas.
2. **Las contraseñas de conexiones externas son reversibles y se muestran en claro.** `gen_cnxexterna.password` es `varbinary`, pero `gen_selCnxExterna`/`gen_BucarCnxExterna` la devuelven con `dbo.Gen_HextoString(password)` en texto plano. No es hash: es ofuscación reversible.
3. **`gen_BucarCnxExterna` concatena `@campo` directo al SQL dinámico** (`' where '+@campo+' = '...`): inyección SQL si el campo viene de la UI.
4. **`GetDireccionIP` usa `xp_cmdshell` + `ping`** para resolver la IP del cliente: requiere `xp_cmdshell` habilitado en el servidor (superficie de ataque innecesaria).
5. **El control de acceso por rol está desactivado en código** (`subroleTieneAcceso` con el `insert ... sp_helprolemember` comentado): la seguridad real vive en la app, no en la BD.
6. **`rep_*` confirma que los reportes leen `opt_*`, no las tablas base**: cualquier inconsistencia entre `opt_ActualizarOptimizacion` y los pases se traduce en reportes con datos viejos; el job de refresco es crítico.
7. **Versión fijada en código:** `gen_version` → `2.10.0.0`, `gen_compilacion` → `251028`, `gen_variante` → `220815`; el licenciamiento valida la traza de "Compilacion 220917". Todo apunta a build de octubre 2022.
8. **Unificación monetaria cubana visible en el esquema:** `gen_estadounificacion` (vista sobre `gen_cfgunificamoneda`), `mb_ConciliarCtasCUC`, columnas `valormn`/`valormlc` y `debitoMN/creditoMN/debitoMLC/creditoMLC` por todas partes: el ERP carga con la dualidad MN/CUC→MLC del ordenamiento monetario.
9. **Triggers `gen_acc_system_Delete` y `wdu_*` hacen inmutables las auditorías** (accesos y trazas de seguridad): ni siquiera un admin puede borrarlas sin deshabilitar el trigger (y `gen_cdc_update` registra en `sysSecurity` cuando alguien reactiva un trigger CDC, con el texto literal "SEGURIDAD DESACTIVADA PARA LA TABLA").
