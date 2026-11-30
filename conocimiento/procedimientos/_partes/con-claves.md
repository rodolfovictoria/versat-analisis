# Módulo CONTABILIDAD (con_*) — Procedimientos clave

Análisis profundo de los 8 procedimientos/grupos más importantes del negocio, leídos completos del T-SQL descifrado.

---

## 1. `con_AsentarCMPPeriodo` — El motor de asentado (posting)

**Parámetros:** `@idusuario int`, `@unidad int = null`

Es el corazón del módulo: toma los comprobantes en **estado 4** (registrados/validados) y los **asienta** (los vuelca a los saldos), pasando cada uno a **estado 5** (asentado).

**Paso a paso:**
1. Recolecta en `#tmpcmp` los comprobantes de `con_comprobanteoperacion` con `idestado = 4` del período de procesamiento (opcionalmente de una sola unidad).
2. **Saldos de cuentas (`con_saldo`):** crea la fila de saldo en cero para cada combinación cuenta×unidad que aún no exista; luego agrega los pases (`con_pase`) por cuenta y unidad — débitos = suma de importes > 0, créditos = suma de importes < 0 — y actualiza `debitos`, `creditos` y `saldo`.
3. **Saldos de centros de costo (`cos_saldo`):** lo mismo pero por centro×cuenta×unidad, usando `cos_pasecentro` unido a `con_pase` vía `con_registroanexo`.
4. **Moneda extranjera:** si el comprobante tiene marca en `con_comprobanteMO`, repite los pasos 2–3 en `con_saldoMO` / `cos_saldomo`.
5. Marca cada comprobante en estado 5 **uno por uno con un cursor** ordenado por `numero` (hay un bloque comentado que hacía el `UPDATE` masivo con triggers deshabilitados — lo cambiaron a cursor para no saltarse los triggers de `con_comprobanteoperacion`).
6. Registra en `con_compusuario` qué usuario asentó cada comprobante y devuelve la lista de comprobantes (para que el cliente actualice el CRC).

**Por qué importa:** todo lo que no pase por aquí no existe en los saldos. Los triggers (`con_ins_pase`, `con_mod_comprobanteoperacion`, etc.) usan `idestado = 5` como candado: un comprobante asentado no se puede tocar. El asentado es irreversible por diseño.

---

## 2. `con_operacionescierreperiodoautomaticas` — Cierre automático de cuentas transitorias (la 699)

**Parámetros:** `@Unidad int`, `@Usuario int`, `@id int = 0 output`

Este es el procedimiento que **cierra la 699** (y cualquier otra cuenta transitoria). No hay lógica especial para la 699 por clave: la condición es estar registrada en la tabla de configuración **`con_cuentatrans`** (cuentas transitorias).

**Paso a paso:**
1. Llama a `con_cuentasaltrans(@unidad, 0, 0, 0)` → lista de cuentas transitorias **con saldo ≠ 0**.
2. Si hay alguna, crea el comprobante *"Cerrando cuentas transitorias con saldo."* en estado 1 (borrador).
3. Inserta un pase por cada cuenta con importe = **−1 × saldo** (la deja en cero).
4. Si la suma de los saldos no cuadra a cero (diferencia por redondeo o naturaleza), inserta un pase compensatorio en la **cuenta de ingreso/gasto por redondeo** configurada en `con_configcuentasRedondeo` para la unidad y moneda contable — con anexo de gasto (centro + subelemento) si es gasto.
5. Ejecuta `con_comprobante_sumactrl` (sumas de control) y `con_comprobante_validar`; si la validación da estado < 3, aborta con el mensaje de validación.

**Por qué importa:** confirma el modelo operativo que Rodolfo ya conoce del caso R y V: la 699 es una **cuenta puente** entre subsistemas (marcada como controlada por otro subsistema en `con_subsistemacta` y como transitoria en `con_cuentatrans`) y el sistema la **saldaba automáticamente al cierre** con este comprobante. La "pérdida del detalle de entidad" al reclasificar manualmente tiene sentido aquí: el sistema espera que la 699 se vacíe sola en el cierre, no que se reclasifique a mano a la 700.

---

## 3. `con_cierrecuentasnom` — Cierre de cuentas nominales (fin de ejercicio)

**Parámetros:** `@Unidad int`, `@Usuario int`, `@asentar bit = 0`, `@ID int = 0 out`

Genera el comprobante de cierre de ejercicio que **saldaba las cuentas de ingresos/egresos contra la cuenta de resultados**.

**Paso a paso:**
1. Exige configuración: cuenta de resultados (`con_configcomp.idcuentares`) y subelementos de cierre para MN y MLC (`cos_elementotrasp`).
2. Toma las claves de las cuentas de ganancias/pérdidas activas de `con_cuentasganper` y, para cada cuenta cuyo saldo ≠ 0 (incluyendo subcuentas por prefijo vía `charindex`), crea un pase con importe = **−1 × saldo**.
3. La diferencia total se registra en la **cuenta de resultados** como contrapartida (el resultado del ejercicio).
4. **Anexos de gasto:** para los pases de cuentas de gasto reconstruye el detalle por centro de costo (`cos_pasecentro`) y asigna subelementos MN/MLC; aborta si hay centros de nivel no-terminal con saldo.
5. Corre `con_comprobante_sumactrl` y `con_comprobante_validar`; si `@asentar = 1`, lo pasa a estado 4 y lo asienta con `con_comprobante_asentar` (procedimiento externo al prefijo `con_`, no incluido en este lote).

**Por qué importa:** es el comprobante más delicado del año (determina el resultado contable). Requiere doble moneda (MN/MLC) y el detalle de centros intacto — el mismo tipo de detalle (entidad/centro) que en el caso R y V se perdía al reclasificar.

---

## 4. `con_ValuarSaldosUnidad` (+ `con_valuacionunidad`) — Valuación por tasa de cambio

**Parámetros:** `@Unidad int`, `@Usuario int`, `@tasaanterior numeric(38,10)`, `@idcta int`

Reexpresa los saldos ante un cambio de la tasa de cambio (fluctuación cambiaria). Hay dos capas:
- `con_valuacionunidad`: **orquestador** — toma la tasa de cierre (última de `gen_tasacambio` anterior a fin de período, o tasa plan constante de `con_MonedaEjerciciotasaconstante` según `con_configgeneral.ImportartasaPlanReal`) y las cuentas de fluctuación configuradas (`con_configcuentasfluctuacion`); `con_valuacionunidadejercicio` hace lo mismo para activos/pasivos con `con_configcuentasfluctuacionAP`.
- `con_ValuarSaldosUnidad`: **calcula** — factor = `@tasaanterior − 1`; multiplica los saldos de cuentas (excluyendo cuentas controladas por subsistemas y cuentas de gasto/etapa) y los saldos de gastos por centro/subelemento, generando el comprobante de valuación contra las cuentas de ingreso/gasto por fluctuación.

**Reversión:** `con_Reversionvaluacionunidad` genera el comprobante inverso y lo enlaza en `con_comprobantevaluacion.idcomprobanterevervaluacion`. `con_InvertirSaldosUnidad` es otra operación distinta: invierte el signo de todos los saldos (cambio de naturaleza deudora/acreedora), no una valuación.

**Por qué importa:** en un ERP cubano con doble moneda (MN/MLC) y tasas que cambian, la valuación es una operación mensual crítica; el diseño separa el cálculo (factor) de la contabilización (comprobante + cuentas de fluctuación configurables por unidad y moneda).

---

## 5. `con_ExportarConso` — Exportación para consolidación

**Parámetros:** `@unidad int = null`, `@fecha varchar(30)`, `@pcierre bit = 0`, `@AUSA int = 1`

Genera los datos que la unidad envía a la empresa consolidadora: saldos acumulados (apertura + anterior + débitos + haber del período) por cuenta, centro y subelemento, solo de comprobantes asentados (estado 5, o > 1 si `@IncCmpOk`).

**Detalle clave:** contiene una **lista fija de cuentas a excluir** (`@CuentaAU`): `696, 168, 218, 219, 437, 221, 225, 226, 220, 222, 923, 451, 515, 516` — son las cuentas de operaciones **intercompañía / uso autoritario** que se eliminan en la consolidación (la 696 es la contraparte de la 699: "operaciones entre dependencias"). También exporta saldos de CxC/CxP por entidad y trabajador (`@SaldoCxCP`) y por análisis.

**Por qué importa:** muestra que la consolidación no es una simple suma: hay eliminación de operaciones internas codificada en el procedimiento. `con_ExportarERP` / `con_ExportarERPSaldo` son variantes del mismo patrón para integración con ERP externos.

---

## 6. `con_cerrarperiodo` — Mecánica del cierre de período

**Parámetros:** `@idperiodo int`, `@fecha datetime = null`

Muy simple y por eso revelador:
1. Guarda el período actual en `con_periodoprocesado` (historial de períodos procesados).
2. Pone `procesado = 0` en `con_subsistema` (los subsistemas —inventarios, nóminas, etc.— deben re-enviar/procesar en el nuevo período).
3. Avanza `con_periodo` (y `cos_periodo`) al período siguiente; si el período nuevo no tiene ejercicio, **vacía** ambas tablas.

**Por qué importa:** el "período de procesamiento" es el candado temporal de todo el módulo: el trigger `con_ins_comprobanteoperacion` rechaza comprobantes con fecha anterior a él. El cierre es mensual de rutina; el cierre *de ejercicio* lo hacen los comprobantes de los puntos 2 y 3.

---

## 7. `con_OtrasoperacionesCierre` — Operaciones de cierre configurables

**Parámetros:** `@Unidad int`, `@Usuario int`, `@asentar bit = 0`

Genera el comprobante *"Otras Operaciones de Cierre"* a partir de la tabla de configuración **`con_operacioncierre`** (origen → destino, con condición `cuando`: 1 = solo si saldo deudor, 2 = solo si saldo acreedor). Traspasa cada saldo de la cuenta origen a la destino agrupando por signo.

**Por qué importa:** es la pieza "programable" del cierre: el contador define pares origen→destino sin tocar código. Junto con el cierre de transitorias (punto 2) y el de nominales (punto 3), forma el tríptico del cierre de ejercicio.

---

## 8. `con_comprobante_sumactrl` + `con_comprobante_chequeo` — Validación y sumas de control

- **`con_comprobante_sumactrl(@ID)`**: calcula el *checksum* del comprobante — suma por posición de máscara los dígitos de las claves de cuenta (`gen_mascara`/`con_clasificador`), guarda la cadena en `con_comprobante.sumaclave` y los totales débito/crédito; repite para los anexos de gasto por centro (`cos_clasificador`). Es la "suma de control" que permite detectar alteraciones o errores de digitación.
- **`con_comprobante_chequeo(@Comprobante, @Estado out)`**: validación de negocio completa (recorre las combinaciones cuenta/centro/subelemento del comprobante, verifica anexos de gasto) y deja el estado y el mensaje en `con_comprobanteoperacion`.

**Nota:** ambos procedimientos son llamados por `con_comprobante_validar` y `con_comprobante_asentar`, que **no están** en este lote de 143 archivos (no existen con prefijo `con_` en `procedimientos_descifrados/`). El pipeline completo es: *chequeo → sumactrl → validar → asentar*, pero las dos últimas etapas viven fuera del alcance revisado.

---

## HALLAZGOS

### Convenciones de nombres
- **Prefijos de procedimiento:** `ins_` = insertar/crear, `mod_` = modificar, `elim_` = eliminar, `Opr` = operación CRUD genérica (con `@idOp`: 0 = insert, 1 = update, otro = delete), `Sel` = consulta/lectura, `Get` = lectura puntual. Los reportes usan el nombre del reporte (`balancecomprobacion`, `submayores`, `gananciaoperdida`).
- **Triggers con nombre = tabla + acción:** `con_ins_<tabla>` (validaciones al insertar/actualizar), `con_elim_<tabla>` (guarda de borrado), `con_mod_<tabla>` (guarda de modificación), `con_insmod_<tabla>` (validación en insert+update), `con_insupd_<tabla>` (insert+update sobre tablas de configuración). Son **reglas de negocio**, no auditoría (los de auditoría son los `cdc_*`, fuera de alcance).
- **Sufijo `MO`** = Moneda Original/extranjera: toda tabla de saldos tiene su gemela `MO` (`con_saldo`/`con_saldoMO`, `cos_saldo`/`cos_saldomo`).
- **Prefijo `cos_`** = tablas del subsistema de Costos (centros de costo, anexos de gasto), usadas intensivamente por Contabilidad.
- **Estados del comprobante** (`con_comprobanteoperacion.idestado`): 1 = borrador/registrado, 4 = validado/listo para asentar, 5 = asentado (candado total: los triggers bloquean cualquier modificación o borrado).

### Tablas núcleo del módulo
- **Documento:** `con_comprobante` (cabecera) + `con_comprobanteoperacion` (datos operativos: fecha, estado, período, número) + `con_pase` (líneas: cuenta × importe con signo).
- **Saldos:** `con_saldo` / `con_saldoMO` (por cuenta×unidad), `cos_saldo` / `cos_saldomo` (por centro×cuenta×unidad).
- **Plan de cuentas:** `con_cuenta` (clave jerárquica) + `con_cuentanat` (datos naturales) + `con_apertura`/`con_aperturasubordinada` (niveles por máscara) + `con_cuentamoneda`.
- **Análisis:** `con_cuentaanal`, `con_elementoanalisis`, `con_elementodescon` (elementos "desconocidos", creados al vuelo).
- **Configuración de negocio:** `con_cuentatrans` (cuentas transitorias), `con_operacioncierre` (pares origen→destino del cierre), `con_configcuentasfluctuacion` / `...AP` (cuentas de fluctuación cambiaria), `con_configcuentasRedondeo`, `con_cuentasganper` (cuentas de ganancias/pérdidas), `con_configcomp` (cuenta de resultados), `con_subsistemacta` (cuentas controladas por otros subsistemas), `con_transagr` (traducción para agregación), `con_asientoautom`/`con_asientocta`/`con_grupocriterios` (asientos automáticos).

### Lógica que matiza conocimiento previo
1. **La 699 no aparece por clave en ningún procedimiento.** La "cuenta 699 transitoria" es un *dato de configuración*, no lógica: lo que el código conoce es la tabla `con_cuentatrans` (cuentas marcadas como transitorias) y `con_cuentasaltrans` las lista con saldo. El cierre automático (`con_operacionescierreperiodoautomaticas`) las salda a todas por igual. Esto confirma lo visto en el caso R y V: el sistema está diseñado para que la 699 **se vacíe sola al cierre**; reclasificarla a mano a la 700 va contra el diseño.
2. **La 696 (contraparte) solo aparece hardcodeada** en la lista de exclusión de `con_ExportarConso` para la consolidación — es decir, el código trata a las 696/699 como cuentas de operaciones internas a eliminar al consolidar, no como cuentas operativas normales.
3. **El "asiento automático" no es contabilización automática de documentos.** `con_asientoautom` + trigger `con_asientoautom_mod` es una tabla de *plantillas* de asientos (pares de cuentas con criterios) validada por trigger; la generación de comprobantes desde otros subsistemas ocurre vía `con_comprobanteoperacion` con `idsubsistema` distinto. No hay en este lote un "motor de contabilización automática" con ese nombre: la integración entre subsistemas se hace por cuentas controladas (`con_subsistemacta`) y traducción de claves (`con_claveagr`/`con_transagr`).
4. **`con_saldoApertura` contiene saldos hardcodeados** (caja, banco, CxC con importes reales) — es un fixture de prueba/demostración, no lógica de producción. No usarlo como referencia de datos.
5. **Faltan dos eslabones del pipeline:** `con_comprobante_validar` y `con_comprobante_asentar` son invocados por media docena de procedimientos pero no existen en este lote (ni con prefijo `con_`). Si se documenta el flujo completo de validación/asentado, hay que buscarlos en otro prefijo.
6. **Los triggers `con_ins_*`/`con_elim_*`/`con_mod_*` son el verdadero "manual de reglas"**: prohíben operar cuentas inactivas, mezclar unidades, tocar comprobantes asentados, borrar saldos a mano, inactivar elementos analizados en cuentas activas, etc. Cualquier integración que escriba directo a `con_pase`/`con_saldo` debe pasar por esas reglas o recibirá RAISERROR.
7. **Doble moneda en todas partes:** cada operación de saldos, cierre y valuación existe en versión MN y MO/MLC (`tipomoneda = 1/2`, subelementos `cos_elementotrasp`). La valuación usa tasa de cierre real o tasa plan según `con_configgeneral.ImportartasaPlanReal`.
8. **Los "talones" (`con_OprTalon*`, `con_SelTalon*`)** son un mini-motor de plantillas de cálculo (filas × columnas × celdas con expresiones y dependencias) — el generador de informes/estados financieros configurables del módulo, no documentos contables.
