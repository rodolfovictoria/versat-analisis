# Módulo FINANZAS — procedimientos clave (análisis profundo)

Módulo `fin` del ERP Versat-Sarasola. Total catalogado en `fin.json`: **335 objetos** (195 procedures, 138 triggers, 2 views).
Convención general de documentos: `fin_documento` es la cabecera de todo (nrodoc, estado, idregdoc → `fin_regdocum`, idactividad, idunidad, fechaemision, fechaprocesam, validado); cada tipo de documento añade su detalle en una tabla satélite (`fin_docpago`, `fin_docletra`, `fin_obligmn/mlc`, etc.). Las contabilizaciones viven en `fin_contrapartida` (detalle contable, tablas `fin_dc*`) y el diario en `fin_operacion` / `fin_operaciondoc` / `fin_asiento` (+ satélites `fin_asientodeposito`, `fin_asientodocumento`, `fin_asientogasto`, `fin_asientoentidad`, `fin_asientotrabajador`, `fin_asientofinanciamiento`, `fin_asientocontabadicional`).

Estados de documento observados: 1 = edición, 2 = confirmado/vigente, 3 = liquidado/amortizado, 4 = procesado/revalorizado, 5 = vencido.

---

## 1. `dbo.fin_salvardocpago` — crear/actualizar un documento de pago

**Archivo:** `dbo.fin_salvardocpago.sql` — tipo: procedure.

**Qué hace:** es el punto de entrada para registrar cobros y pagos (cheques, transferencias, efectivo). Si `@idbd` no existe en `fin_documento`, hace INSERT de la cabecera (`NroDoc, Estado, Descripcion, IdRegDoc, Validado, IdActividad, IdUnidad, FechaEmision, fechaprocesam`) y del detalle en `fin_DocPago (IdDocumento, Importe, IdDeposito, EntregadoA)`; si ya existe, hace UPDATE de ambas tablas. Devuelve el id en `@idbd OUTPUT`.

**Parámetros:** `@idbd OUTPUT`, `@iddocpagocanc` (id del pago anterior si este documento lo renueva/cancela), `@Id_RegDocum` (tipo de documento según `fin_regdocum`), `@estado`, `@Nro_Doc`, `@validado`, `@fechaemision`, `@fechaprocesam`, `@importe`, `@iddeposito` (cuenta de banco/caja de donde sale o entra el dinero), `@descripcion`, `@idactividad`, `@entregadoa`, `@idunidad`.

**Tablas que toca:** `fin_documento`, `fin_docpago`, `fin_docrenovado`.

**Paso a paso:**
1. Si el documento no existe → inserta cabecera con `OUTPUT inserted.iddocumento` y captura el id.
2. Inserta el detalle de pago con importe, depósito y a quién se entregó.
3. Si `@iddocpagocanc <> 0`, inserta en `fin_docrenovado (iddocumento, idnuevodoc)` el vínculo "pago viejo → pago nuevo" (renovación de documentos de pago).
4. Si existe → actualiza cabecera y detalle.

**Por qué importa:** es el procedimiento "salvar" canónico del módulo — todos los `fin_salvar*` siguen este mismo patrón cabecera+detalle / insert-o-update. Además implementa la renovación de pagos (un pago que sustituye a otro queda encadenado en `fin_docrenovado`), que es la base de la trazabilidad de reemisiones de cheques.

---

## 2. `dbo.fin_salvarobligfactura` — crear/actualizar una obligación de pago (cuenta por pagar)

**Archivo:** `dbo.fin_salvarobligfactura.sql` — tipo: procedure.

**Qué hace:** registra una obligación de pago a un proveedor/entidad o trabajador por factura, con doble moneda (MN y MLC). Inserta la cabecera en `fin_documento`, el vínculo en `fin_obligacion (iddocumento, idsubsistema, idconcepto)`, y los importes en `fin_obligmn` (moneda nacional) y/o `fin_obligmlc` (moneda libremente convertible, con tasa e `importemc`). Además asocia entidad o trabajador, fecha de recepción, contrato y fecha de vencimiento.

**Parámetros:** `@idbd OUTPUT`, `@nrodoc`, `@estado`, `@descripcion`, `@idregdoc`, `@validado`, `@idactividad`, `@idunidad`, `@fechaemision`, `@fecharecibida`, `@fechaprocesam`, `@fechavencimiento`, `@idsubsistema`, `@importemn`/`@idMonedaMN`, `@importemlc`/`@importemlcmc`/`@idMonedaMLC`/`@idTasa`, `@idcuentamn`, `@idcuentamlc`, `@identtrab`, `@isentidad` (1=entidad, 0=trabajador), `@idconcepto`, `@contrato`.

**Tablas que toca:** `fin_documento`, `fin_obligacion`, `fin_obligmn`, `fin_obligmlc`, `fin_docentidad`, `fin_doctrabajador`, `fin_docrecibido`, `fin_doccontrato`, `fin_obligacion_fecha_vencim`.

**Paso a paso (insert):** cabecera → `fin_obligacion` → `fin_obligmn` solo si `@importemn <> 0` → `fin_obligmlc` solo si `@importemlc <> 0` (guarda `idtasa` e `importemc`, el equivalente en moneda de cuenta) → entidad o trabajador según `@isentidad` → `fin_docrecibido` si hay fecha de recepción → `fin_doccontrato` si hay contrato → `fin_obligacion_fecha_vencim` si hay vencimiento. El UPDATE replica la misma lógica con insert/update/delete condicionales por tramo de moneda (borra el tramo MN si el importe queda en 0).

**Por qué importa:** es el corazón de las cuentas por pagar del sistema. Confirma el diseño bimoneda nativo (MN/MLC como dos tramos paralelos con tasa), y que toda obligación "cuelga" de una entidad o de un trabajador — nunca de ambos. Los reportes `fin_repoestadobligentidad`, `fin_listaobligaciones` y el submayor de CxP leen estas tablas.

---

## 3. `dbo.fin_cambioctaoblig` — reclasificar la cuenta contable de una obligación (con variación cambiaria)

**Archivo:** `dbo.fin_cambioctaoblig.sql` — tipo: procedure.

**Qué hace:** mueve una obligación (o su pendiente de documento) de una cuenta contable a otra generando los asientos de ajuste correspondientes: un asiento reversa la imputación original y otro crea la nueva, ambos vinculados al documento en `fin_asientodocumento`, arrastrando entidad y trabajador (`fin_asientoentidad`, `fin_asientotrabajador`). Si la moneda es extranjera, calcula la variación cambiaria (signo según naturaleza deudora/acreedora). Al final actualiza `fin_obligmn/mlc` (o `fin_obligpenddocummn/mlc`) y marca el documento con `estado = 4` (revalorizado) si estaba en 2 o 3.

**Parámetros:** `@iddoc`, `@operdoc` (operación contable donde se generan los asientos), `@criterio`, `@importe`/`@importemc`, `@paseorig`/`@pasedest` (pases contables origen/destino), `@ctaorig`/`@ctadest`, `@natorig`/`@natdest` (naturaleza de las cuentas), `@moneda`, `@Unidad`, `@guid`, `@tiempo`.

**Tablas que toca:** `fin_asiento`, `fin_asientodocumento`, `fin_asientoentidad`, `fin_asientotrabajador`, `fin_idsSalida`, `fin_obligmn`, `fin_obligmlc`, `fin_obligpenddocummn`, `fin_obligpenddocummn`→`fin_obligpenddocummlc`, `fin_docentidad`, `fin_doctrabajador`, `fin_documento`, `gen_moneda`.

**Paso a paso:**
1. Si `@moneda <> 0` y hay operación contable: obtiene la tasa de la obligación MLC.
2. Calcula la variación (`@variacion`) según el signo de `@importemc * naturaleza`.
3. Inserta el asiento origen (reversa: importe × naturaleza × −1) y el asiento destino, registrando ambos en `fin_idsSalida` (cola de salida para replicación/sincronización, identificada por `@guid`/`@tiempo`).
4. Vincula ambos asientos al documento y replica entidad/trabajador.
5. Actualiza la cuenta en `fin_obligmn/mlc` o en las pendientes de documento, y pone `estado = 4`.

**Por qué importa:** demuestra que las reclasificaciones contables en Versat **nunca son un UPDATE directo de la cuenta**: siempre generan el par de asientos de ajuste (auditoría completa), y que `fin_idsSalida` es una cola de cambios para replicar a otras instancias. El estado 4 funciona como "documento revalorizado/reprocesado".

---

## 4. `dbo.fin_calculointeres` — cálculo diario de intereses de créditos/remesas

**Archivo:** `dbo.fin_calculointeres.sql` — tipo: procedure.

**Qué hace:** calcula los intereses devengados **día por día** de todas las remesas de crédito no amortizadas de una unidad, desde el día siguiente a `interescontabilizadohasta` (en `fin_configcredunidad`) hasta la fecha de procesamiento (`fin_configgeneral`). Usa un cursor por remesa y acumula en la tabla temporal `#interesremesa`. Es el insumo para contabilizar intereses en `fin_dcinteres`.

**Parámetros:** `@unidad int = 5`.

**Tablas que toca:** `fin_configcredunidad`, `fin_configgeneral`, `fin_dcremesa`, `fin_contrapartida`, `fin_documento`, `fin_operacion`, `fin_operaciondoc`, `fin_asiento`, `fin_criterio`, `fin_conceptocontrap`, `fin_asientodocumento`, `fin_remesa`, `fin_credito`, `fin_tipocredito`, `fin_tipocredcta`, `fin_remesaotorgada`, `fin_remesaprorroga`, `fin_remesavencida`, `fin_creditoentidad`, `con_cuenta`, `con_cuentanat`.

**Paso a paso:**
1. Determina `@fecini`: `interescontabilizadohasta + 1 día`; si no existe, el mínimo de `fechaemision` de documentos con DC de remesa en estado 2/4; si tampoco, la primera operación de la unidad.
2. Construye `#opercred`: por remesa, suma de importes de asientos vinculados a créditos (tipo de contrapartida = crédito, identificado por GUID `{1E260150-...}` en `fin_tipocontrapartida`), separando utilización y amortización por signo de `ingresoegreso`.
3. Bucle día a día (`@fecmov` → `@fecfin`): para cada remesa con `amortizado < utilizado`, elige la tasa vigente — si hay prórroga procesada antes del día y con `fecha_prorroga > @fecmov` usa la tasa de la próxima prórroga; si la remesa está vencida usa la tasa de mora (`fin_remesavencida`); si no, la de la última prórroga.
4. Calcula `round((utilizado − amortizado − distribuido) × tasa × 0.01 / 360, 2)` — interés diario simple sobre 360 días — más el interés "distribuido" de remesas de respaldo (`fin_remesaotorgada`, créditos que respaldan a otros).
5. Devuelve por remesa: número, documento, fecha, interés total, interés distribuido, entidad, cuenta de interés y moneda (solo filas con interés ≠ 0).

**Por qué importa:** es el cálculo financiero más sofisticado del módulo (bucle diario + cursor + tasas escalonadas por prórroga/vencimiento + remesas de respaldo). Revela el modelo de crédito cubano del sistema: **crédito → remesas** (cuotas), con prórrogas y vencimientos que cambian la tasa, y créditos "otorgados" que respaldan a otros. El campo `interescontabilizadohasta` evita recalcular lo ya contabilizado.

---

## 5. `dbo.fin_insertaremesa` — crear una remesa de crédito (obligación con el presupuesto)

**Archivo:** `dbo.fin_insertaremesa.sql` — tipo: procedure.

**Qué hace:** crea una remesa (cuota/compromiso) de un crédito bancario: primero genera el `fin_documento` con el tipo de registro documental correcto — "Remesa solicitada" (GUID `{7F7990D4-...}`) si el crédito es de ingreso, "Remesa otorgada" (GUID `{81841C91-...}`) si es de egreso — bajo la actividad "Creditos Bancarios" y con la fecha de procesamiento de la unidad; luego inserta la remesa en `fin_remesa` con número, fechas de aprobación y amortización, importes MN/MLC, intereses acumulados y tasa. Devuelve el id del documento.

**Parámetros:** `@credito`, `@numero`, `@fechaprobacion`, `@fechamortizacion`, `@importe`, `@importependamort = 0`, `@interesacum = 0`, `@importependamortmc = 0`, `@interesacummc = 0`, `@idtasa = null`.

**Tablas que toca:** `fin_credito`, `fin_tipocredito`, `fin_regdocum`, `fin_configgeneral`, `fin_actividad`, `fin_documento`, `fin_remesa`.

**Por qué importa:** confirma la arquitectura "remesa" del sistema: el crédito bancario (`fin_credito`) se ejecuta en remesas (`fin_remesa`), cada una con su propio documento financiero, su fecha de amortización y su tasa. Los triggers `fin_remesa_update` (cambia el estado 1→2→3→4/5 automáticamente), `fin_remesaprorroga_estado` y `fin_remesavencida_estado` completan la máquina de estados. Los reportes `fin_repocreditoamort/aprob/disp/submayor` leen este ciclo.

---

## 6. `dbo.fin_diferenciabanco` — errores del banco pendientes de liquidar (conciliación bancaria)

**Archivo:** `dbo.fin_diferenciabanco.sql` — tipo: procedure.

**Qué hace:** para la conciliación bancaria de una cuenta, lista los **errores del banco aún no liquidados**: por cada `fin_errorbanco` calcula `importeerror − sum(correcciones aplicadas en fin_correccionbanco hasta la fecha)` y devuelve solo los que tienen diferencia > 0, con su estado de cuenta, débito/crédito y descripción. Si se pasa `@estadocta`/`@fecha`, filtra por fecha; si son null, trae todo lo pendiente de la cuenta.

**Parámetros:** `@deposito`, `@estadocta = null`, `@fecha = null`.

**Tablas que toca:** `fin_errorbanco`, `fin_estadocta`, `fin_correccionbanco`.

**Por qué importa:** es el núcleo operativo de la conciliación bancaria en Versat, junto a `fin_OperCtaBanco` (operaciones en tránsito no incluidas en el estado de cuenta), `fin_OperCtaBancoDocs`, `fin_OperEstCta` (detalle de operaciones del estado), `fin_SaldoEstCta` (saldo del último estado), `fin_AperturaBanco` (apertura) y `fin_correccBanco` (correcciones aplicadas). El modelo es: **error del banco → correcciones parciales → diferencia pendiente**, exactamente el flujo de conciliar discrepancias con el banco.

---

## 7. `dbo.fin_valuaciondocumento` — inscribir un documento en la revaluación cambiaria

**Archivo:** `dbo.fin_valuaciondocumento.sql` — tipo: procedure.

**Qué hace:** registra un documento dentro de una **operación de valuación** (revaluación por cambio de tasa): busca si ya existe una operación de valuación para esa fecha, tipo de configuración y par de tasas (origen→destino) en `fin_operacion` + `fin_operacionvaluacion`; si no existe, la crea (tipo de operación 6); luego vincula el documento en `fin_operacionvaluaciondocumentos`. Devuelve el id de la operación.

**Parámetros:** `@idtasaorigen`, `@idtasadestino`, `@comprobante`, `@tipoconfiguracion`, `@unidad`, `@usuario`, `@iddocumento`, `@idoperaciondoc`, `@fecha`.

**Tablas que toca:** `fin_operacion`, `fin_operacionvaluacion`, `fin_operacionvaluaciondocumentos`.

**Por qué importa:** revela el mecanismo de revaluación cambiaria del sistema: las operaciones de valuación son operaciones contables de tipo 6 que agrupan documentos afectados por un cambio de tasa, identificadas por (fecha, configuración, tasa origen, tasa destino). Los procedimientos hermanos `fin_valuaciondeposito` y `fin_valuacioncredito` hacen lo mismo para depósitos y créditos; `fin_actualizartasadoc` propaga la nueva tasa a letras, obligaciones MLC y compra-venta de moneda; y `fin_seldocdeudasvaluar` selecciona las deudas en moneda extranjera a revaluar. En un sistema bimoneda (MN/MLC) con tasas móviles, este es el proceso de cierre cambiario.

---

## 8. `dbo.fin_repocobropagosubmayor` — submayor de cobros y pagos (CxC/CxP por cuenta y análisis)

**Archivo:** `dbo.fin_repocobropagosubmayor.sql` — tipo: procedure.

**Qué hace:** genera el submayor auxiliar de cobros y pagos para una cuenta, en un rango de fechas: toma de las obligaciones el nro. de documento, el importe al debe y su comprobante; de los pagos a obligaciones, el nro. de documento, el importe al haber y su comprobante; calcula el saldo inicial (debe − haber antes de la fecha inicial); y actualiza el "destino" para operaciones de entidades y de trabajadores. Es el mayor auxiliar de cuentas por cobrar/pagar.

**Parámetros:** `@unidad`, `@cuenta`, `@entidad = null`, `@trabajador = null`, `@desde`, `@hasta`, `@ingresoegreso`.

**Tablas que toca:** `con_cuenta`, obligaciones (`fin_obligmn`/`fin_obligmlc` y pendientes), pagos (`fin_docpago`), `fin_contrapartida`, `fin_documento`.

**Por qué importa:** es el reporte operativo central de CxC/CxP: el que usa el financiero para saber qué debe cada entidad/trabajador por cuenta. La familia `fin_repocobropago*` (13 reportes: edades, pendientes por cuenta/análisis/documento, pendientes de conciliación, realizados por entidad, por trabajador) es el bloque de reportes más grande del módulo y gira alrededor de estas mismas tablas.

---

## HALLAZGOS

### Convenciones de nombres
- **Prefijos por intención**, muy consistentes: `fin_salvar*` = crear/actualizar (upsert cabecera+detalle, patrón idéntico en los 17); `fin_elimin*` = borrado físico condicionado (solo estado=1 y sin contrapartidas); `fin_detallecontrap*` = detalle tabular de 7 columnas para impresión de cada tipo de DC; `fin_repo*` = reportes (los de cobros/pagos llevan cabecera de comentario con el algoritmo); `fin_listado*/fin_lista*` = listados de selección; `fin_sel*` = selects simples; `fin_Opr*` = operador CRUD con `@idOp` (0=insert, 1=update, 2=delete); `fin_opr*` minúscula = movimientos de documentos bajo control; `fin_cambiocta*` = reclasificación contable con asientos de ajuste; `fin_inscfgpred*` = carga de configuración predeterminada.
- **Triggers con nombre `<tabla>_<regla>`**: `_importe` (importe ≥ 0, ~12 tablas DC), `_cuenta` (cuenta de último nivel), `_fecha` (normalización/orden cronológico), `_delete/_insert/_update` (protección), `_all`/`_noedit` (solo lectura, ~10 nomencladores). `fin_del_/fin_ins_/fin_upd_` son las formas abreviadas.
- **MN/MLC**: todo importe en moneda extranjera viaja en pareja (`importe`/`importemc`, `pagado`/`pagadomc`) más `idtasa`; las tablas se duplican (`fin_obligmn`/`fin_obligmlc`, `fin_obligpenddocummn`/`fin_obligpenddocummlc`). El bimoneda es estructural, no un añadido.
- **GUIDs como identificadores funcionales**: tipos de registro documental ("Remesa solicitada" `{7F7990D4-...}`, "Remesa otorgada" `{81841C91-...}`) y de contrapartida (crédito `{1E260150-...}`) se resuelven por GUID, no por id numérico — son estables entre instalaciones.

### Tablas núcleo del módulo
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

### Lógica que contradice o completa conocimiento previo
- **Las reclasificaciones nunca son UPDATE directos** (`fin_cambioctaoblig` y familia): siempre generan el par de asientos reversa+nueva imputación. Si el caso R y V Instalaciones Eléctricas necesitara mover saldos entre cuentas, el patrón del sistema es este, no un update.
- **`fin_operacion` es inmutable**: el trigger `fin_operacion_update` hace rollback a cualquier UPDATE/DELETE ("Solo se permiten inserciones de registros"). El diario no se corrige, se contra-asienta.
- **Los estados de documento son una máquina de estados real**: `fin_remesa_update` transiciona 1→2→3→4/5 automáticamente según utilizado/amortizado/prórroga/vencimiento; `fin_remesaprorroga_estado` y `fin_remesavencida_estado` la alimentan.
- **`fin_documento.estado = 4` significa "revalorizado"** (lo pone `fin_cambioctaoblig` y lo lee `fin_calculointeres` como documento válido: `estado in (2,4)`).
- **Intereses sobre base 360** con tasas escalonadas (normal → prórroga → mora) y remesas de respaldo entre créditos (`fin_remesaotorgada`): el modelo de crédito es más rico de lo que sugería el nombre "remesa".
- **Cola de replicación**: `fin_idsSalida (id, guid, tiempo)` recibe los ids de asientos generados por reclasificaciones — hay sincronización entre instancias/BDs.
- **El módulo no contabiliza directamente en `con_*`**: genera `fin_asiento` vinculados a `con_pase`/`con_comprobante` (ver trigger `fin_asiento_insert`: valida unidad del asiento vs. unidad del comprobante). Finanzas produce el insumo y Contabilidad lo consume.
- **Submayores reconstruibles**: `fin_reconstruir_submayor_cliente_cuenta_todos_periodos` y `fin_reconstruir_submayor_obligaciones` regeneran los auxiliares desde las operaciones — los submayores son derivados, no fuente de verdad.
- Ningún archivo resultó ilegible: los 335 se leyeron completos (los más pequeños, ~200 bytes, son triggers `_all` de solo lectura).
