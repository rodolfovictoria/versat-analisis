# Procedimientos clave — análisis profundo

Selección de ~50 procedimientos/triggers/funciones del negocio, leídos completos del T-SQL descifrado. Catálogo completo de una línea en INDICE.md; índice máquina en index.json.

---

## Módulo CONTABILIDAD (con_*) — Procedimientos clave

Análisis profundo de los 8 procedimientos/grupos más importantes del negocio, leídos completos del T-SQL descifrado.

---

### 1. `con_AsentarCMPPeriodo` — El motor de asentado (posting)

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

### 2. `con_operacionescierreperiodoautomaticas` — Cierre automático de cuentas transitorias (la 699)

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

### 3. `con_cierrecuentasnom` — Cierre de cuentas nominales (fin de ejercicio)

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

### 4. `con_ValuarSaldosUnidad` (+ `con_valuacionunidad`) — Valuación por tasa de cambio

**Parámetros:** `@Unidad int`, `@Usuario int`, `@tasaanterior numeric(38,10)`, `@idcta int`

Reexpresa los saldos ante un cambio de la tasa de cambio (fluctuación cambiaria). Hay dos capas:
- `con_valuacionunidad`: **orquestador** — toma la tasa de cierre (última de `gen_tasacambio` anterior a fin de período, o tasa plan constante de `con_MonedaEjerciciotasaconstante` según `con_configgeneral.ImportartasaPlanReal`) y las cuentas de fluctuación configuradas (`con_configcuentasfluctuacion`); `con_valuacionunidadejercicio` hace lo mismo para activos/pasivos con `con_configcuentasfluctuacionAP`.
- `con_ValuarSaldosUnidad`: **calcula** — factor = `@tasaanterior − 1`; multiplica los saldos de cuentas (excluyendo cuentas controladas por subsistemas y cuentas de gasto/etapa) y los saldos de gastos por centro/subelemento, generando el comprobante de valuación contra las cuentas de ingreso/gasto por fluctuación.

**Reversión:** `con_Reversionvaluacionunidad` genera el comprobante inverso y lo enlaza en `con_comprobantevaluacion.idcomprobanterevervaluacion`. `con_InvertirSaldosUnidad` es otra operación distinta: invierte el signo de todos los saldos (cambio de naturaleza deudora/acreedora), no una valuación.

**Por qué importa:** en un ERP cubano con doble moneda (MN/MLC) y tasas que cambian, la valuación es una operación mensual crítica; el diseño separa el cálculo (factor) de la contabilización (comprobante + cuentas de fluctuación configurables por unidad y moneda).

---

### 5. `con_ExportarConso` — Exportación para consolidación

**Parámetros:** `@unidad int = null`, `@fecha varchar(30)`, `@pcierre bit = 0`, `@AUSA int = 1`

Genera los datos que la unidad envía a la empresa consolidadora: saldos acumulados (apertura + anterior + débitos + haber del período) por cuenta, centro y subelemento, solo de comprobantes asentados (estado 5, o > 1 si `@IncCmpOk`).

**Detalle clave:** contiene una **lista fija de cuentas a excluir** (`@CuentaAU`): `696, 168, 218, 219, 437, 221, 225, 226, 220, 222, 923, 451, 515, 516` — son las cuentas de operaciones **intercompañía / uso autoritario** que se eliminan en la consolidación (la 696 es la contraparte de la 699: "operaciones entre dependencias"). También exporta saldos de CxC/CxP por entidad y trabajador (`@SaldoCxCP`) y por análisis.

**Por qué importa:** muestra que la consolidación no es una simple suma: hay eliminación de operaciones internas codificada en el procedimiento. `con_ExportarERP` / `con_ExportarERPSaldo` son variantes del mismo patrón para integración con ERP externos.

---

### 6. `con_cerrarperiodo` — Mecánica del cierre de período

**Parámetros:** `@idperiodo int`, `@fecha datetime = null`

Muy simple y por eso revelador:
1. Guarda el período actual en `con_periodoprocesado` (historial de períodos procesados).
2. Pone `procesado = 0` en `con_subsistema` (los subsistemas —inventarios, nóminas, etc.— deben re-enviar/procesar en el nuevo período).
3. Avanza `con_periodo` (y `cos_periodo`) al período siguiente; si el período nuevo no tiene ejercicio, **vacía** ambas tablas.

**Por qué importa:** el "período de procesamiento" es el candado temporal de todo el módulo: el trigger `con_ins_comprobanteoperacion` rechaza comprobantes con fecha anterior a él. El cierre es mensual de rutina; el cierre *de ejercicio* lo hacen los comprobantes de los puntos 2 y 3.

---

### 7. `con_OtrasoperacionesCierre` — Operaciones de cierre configurables

**Parámetros:** `@Unidad int`, `@Usuario int`, `@asentar bit = 0`

Genera el comprobante *"Otras Operaciones de Cierre"* a partir de la tabla de configuración **`con_operacioncierre`** (origen → destino, con condición `cuando`: 1 = solo si saldo deudor, 2 = solo si saldo acreedor). Traspasa cada saldo de la cuenta origen a la destino agrupando por signo.

**Por qué importa:** es la pieza "programable" del cierre: el contador define pares origen→destino sin tocar código. Junto con el cierre de transitorias (punto 2) y el de nominales (punto 3), forma el tríptico del cierre de ejercicio.

---

### 8. `con_comprobante_sumactrl` + `con_comprobante_chequeo` — Validación y sumas de control

- **`con_comprobante_sumactrl(@ID)`**: calcula el *checksum* del comprobante — suma por posición de máscara los dígitos de las claves de cuenta (`gen_mascara`/`con_clasificador`), guarda la cadena en `con_comprobante.sumaclave` y los totales débito/crédito; repite para los anexos de gasto por centro (`cos_clasificador`). Es la "suma de control" que permite detectar alteraciones o errores de digitación.
- **`con_comprobante_chequeo(@Comprobante, @Estado out)`**: validación de negocio completa (recorre las combinaciones cuenta/centro/subelemento del comprobante, verifica anexos de gasto) y deja el estado y el mensaje en `con_comprobanteoperacion`.

**Nota:** ambos procedimientos son llamados por `con_comprobante_validar` y `con_comprobante_asentar`, que **no están** en este lote de 143 archivos (no existen con prefijo `con_` en `procedimientos_descifrados/`). El pipeline completo es: *chequeo → sumactrl → validar → asentar*, pero las dos últimas etapas viven fuera del alcance revisado.

---

### HALLAZGOS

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

---

## Procedimientos clave — Módulo COSTOS Y PROCESOS (cos_*, prd_*, pdv_*)

Análisis profundo de los 8 procedimientos más importantes del módulo, con
parámetros, flujo paso a paso, tablas que tocan y por qué importan.
Inventario completo: `cos.json` (138 objetos catalogados).

Convención rápida: `cos_ac_*` = submódulo **Ajuste de Cierre** (cierre mensual
de producción en proceso: producción equivalente, costo unitario, existencias,
ajustes/cancelaciones, destinos). `cos_*` sin `ac` = contabilidad de costos
general (centros, subelementos, traspasos, reportes).

---

### 1. dbo.cos_registrogasto_asentar — el motor que convierte gasto en saldo

**Tipo:** procedure · **Parámetros:** `@Registro int` (idregistro de cos_registrogasto)

**Qué hace.** Es el puente entre la contabilidad general y la de costos. Cuando
el comprobante que lleva un registro de gasto llega a estado **4 (Terminado)**,
este procedimiento vuelca los pases de gasto del registro a las tablas de
saldos de costos (`cos_saldo`, y `cos_saldoMO` si hay moneda original).

**Paso a paso:**
1. Localiza el comprobante, la cuenta, la unidad y el estado actual a través
   de `con_comprobanteoperacion → con_comprobante → con_pase → con_registroanexo`
   filtrando por `@Registro`.
2. Solo actúa si el estado es 4 (Terminado).
3. Crea en `cos_saldo` las filas (centro, cuenta, unidad, débito 0, crédito 0,
   saldo 0) que aún no existan para los centros del registro.
4. Actualiza `cos_saldo`: suma a **débito** los importes > 0 de `cos_pasecentro`,
   a **crédito** los importes < 0, y a **saldo** la suma neta — todo por
   centro-cuenta-unidad.
5. Repite 3-4 en `cos_saldoMO` si el comprobante tiene moneda original
   (`con_comprobanteMO`).

**Tablas:** `cos_registrogasto`, `cos_pasecentro`, `cos_saldo`, `cos_saldoMO`,
`con_comprobanteoperacion`, `con_pase`, `con_registroanexo`, `con_comprobanteMO`.

**Por qué importa.** Sin este procedimiento los gastos asentados en
contabilidad jamás aparecerían en los saldos de costos. Es el punto exacto
donde el dato "cae" del subsistema contable al de costos; su gemelo
`cos_registrogasto_act` es el lado captura (registra/acumula el pase de gasto
del centro y su subelemento antes de asentar).

---

### 2. dbo.cos_cierrecuentasproc — cierre de ejercicio de las cuentas de proceso (700)

**Tipo:** procedure · **Parámetros:** `@Unidad`, `@Subsistema`, `@Usuario`,
`@Asentar` (bit: 1 = asienta el comprobante generado)

**Qué hace.** Al finalizar el ejercicio, traslada los saldos de las
cuentas-etapa de producción en proceso a sus cuentas de proceso destino,
generando **un comprobante contable completo** (con pases, registros anexos de
gasto, pases de centro y pases de subelemento), lo valida y opcionalmente lo
asienta.

**Paso a paso:**
1. Toma de `cos_saldo` los saldos ≠ 0 de las cuentas que son etapas
   (`cos_etapa`) de cuentas de proceso (`cos_cuentaproceso`), por separado en
   MN (`tipomoneda = 1`, moneda contable) y MLC (`tipomoneda = 2`, alterna),
   excluyendo los saldos que ya están en la cuenta destino (`s.idcuenta <>
   cp.idetapa`).
2. Excluye los centros que tienen aperturas subordinadas en la unidad
   (join con `cos_aperturasub`/`cos_apertura`).
3. Invierte los saldos (`saldo = -1 * saldo`) y genera las filas de destino
   sumando por cuenta-etapa destino (`cp.idetapa`).
4. Exige el subelemento de cierre de `cos_elementotrasp` para MN y MLC; si
   falta, aborta con error explícito.
5. Crea `con_comprobante` ("Cierre de cuentas de procesos al finalizar el
   Ejercicio."), su `con_comprobanteoperacion`, los `con_pase` (positivos y
   negativos por separado), los `con_registroanexo` con el 'Operador de Gastos',
   los `cos_registrogasto`, los `cos_pasecentro` y los `cos_pasesubelemento`
   (usando el subelemento de cierre).
6. Ejecuta `con_comprobante_sumactrl` y `con_comprobante_validar`; si el
   comprobante no valida (estado < 3), aborta mostrando el comentario.
7. Si `@asentar = 1`, pone el comprobante en estado 4 y ejecuta
   `con_comprobante_asentar`; si no llega a estado 5, aborta.

**Tablas:** `cos_saldo`, `cos_etapa`, `cos_cuentaproceso`, `cos_elementotrasp`,
`con_comprobante`, `con_comprobanteoperacion`, `con_pase`,
`con_registroanexo`, `cos_registrogasto`, `cos_pasecentro`,
`cos_pasesubelemento`, `gen_moneda`, `con_cuentamoneda`.

**Por qué importa.** Es el cierre anual de la 700 (producción en proceso):
el único lugar donde el sistema **crea** contabilidad desde costos (al revés
del flujo normal). Los errores aquí dejan el ejercicio descuadrado; por eso
valida y permite generar el comprobante sin asentarlo para revisión.

---

### 3. dbo.cos_ac_CostoUnitarioProducto — cálculo del costo unitario por producción equivalente

**Tipo:** procedure · **Parámetros:** `@idProductoUnidad int`,
`@ProdEquiv numeric(18,2)` (producción equivalente capturada en el cierre),
`@CostUniMN`/`@CostUniMLC` decimal(18,5) OUTPUT

**Qué hace.** Calcula el costo unitario del producto en MN y MLC con el método
de **unidades equivalentes**: costo total de producción ÷ (producción
terminada + existencia inicial + producción equivalente en proceso).

**Paso a paso:**
1. Localiza unidad, unidad de medida y cuentas del producto-unidad
   (`cos_ac_productounidad → cos_ac_grupoproducto → cos_ac_producto`,
   configuración de cuentas de proceso MN/MLC).
2. Para cada producto del surtido (`cos_ac_productosurtido`) obtiene del
   módulo de inventarios (funciones `dbo.inv_*`):
   - `V1 = inv_PTEntradaPeriodo` — producción terminada entrada en el período;
   - `V2 = inv_ExistenciaEjercicio` — existencia al período anterior;
   - `V3 = inv_DestinosEjercicio` — salidas a destinos (calculado pero
     **excluido** de la suma final, está comentado).
3. Importes: `@SaldoInicio` = suma de `cos_SaldoCentroCuenta` en el período
   **anterior** de las cuentas-etapa de la cuenta de proceso; `@SaldoReg` =
   `cos_OperacionesCentroCuentaPeriodo` del período **actual** en la cuenta de
   registro de gasto.
4. `@Vtotal = V1 + V2 + @ProdEquiv`; `@ITotal = SaldoInicio + SaldoReg`;
   `@CostoUnit = @ITotal / @Vtotal` (si `@Vtotal <> 0`), por separado en MN
   y MLC. Devuelve también el resultado como `select`.

**Tablas:** `cos_ac_productounidad`, `cos_ac_grupoproducto`,
`cos_ac_productosurtido`, `cos_ac_configcuentaproceso`, `cos_etapa`,
`con_cuentamoneda`, `gen_moneda`, `inv_categoria`.

**Por qué importa.** Es el corazón matemático del cierre de costos de
producción: convierte el gasto acumulado de la 700 en un costo por unidad que
luego se usa para valuar la producción terminada y ajustar la existencia en
proceso. Su gemelo de consulta `cos_ac_CierreProceso` obtiene solo los saldos
de las cuentas de proceso (sin calcular) para la pantalla del cierre.

---

### 4. dbo.cos_costoventas (+ dbo.cos_costoventaspartidas) — el costo de ventas (810)

**Tipo:** procedure · **Parámetros:** `@Periodo`, `@Unidad`, `@Area`,
`@IncCmpOk`, `@tasa` (conversión), `@IdGrupo`

**Qué hace.** Reporte del **costo de ventas** del período: por cada
subelemento de gasto muestra la columna **Periodo** (movimiento del mes) y la
columna **Acum** (acumulado del ejercicio hasta fin del período), filtrado por
área (clave de `gen_area`), unidad o grupo de unidades, con conversión por
tasa.

**Paso a paso:**
1. Resuelve el conjunto de unidades (`#unidades`): todas las activas, las de
   un grupo, o una sola.
2. `#SaldoPer`: suma `cos_pasecentro.importe` por subelemento uniendo
   `cos_pasesubelemento → cos_pasecentro → con_registroanexo → con_pase →
   con_comprobanteoperacion → con_comprobante`, con
   `co.idperiodo = @Periodo` y `(co.idestado = 5)` — o, si `@IncCmpOk = 1`,
   también comprobantes no asentados pero válidos (`idestado > 1`).
3. `#SaldoHF`: lo mismo pero acumulado del ejercicio
   (`p.idejercicio = @Ejercicio` y `p.inicio < @FechaFin`).
4. Cruza con `cos_subelementogasto`/`cos_elementogasto` y devuelve una fila
   por subelemento con `Periodo`, `Acum` (divididos por `@tasa`) y la marca
   `Grupo` (1 si el código empieza con '9' — ingresos).

**Variante:** `cos_costoventaspartidas` es idéntica pero agrupa por **partida**
de gasto (`sg.idpartida`) en vez de por subelemento.

**Tablas:** `cos_pasesubelemento`, `cos_pasecentro`, `cos_subelementogasto`,
`cos_elementogasto`, `con_registroanexo`, `con_pase`,
`con_comprobanteoperacion`, `con_comprobante`, `gen_periodo`.

**Por qué importa.** Es el reporte que responde "cuánto costó vender": el
flujo 699 → 700 → 810 termina aquí. El par Periodo/Acum es el formato que
pide la contabilidad cubana para el estado de costo de ventas.

---

### 5. dbo.cos_operaciones — reporte base de operaciones de costos

**Tipo:** procedure · **Parámetros:** `@Unidad`, `@FechaInic`, `@FechaFin`,
`@IncCmpOk`, `@Periodo = null`

**Qué hace.** Es **el** reporte operativo del módulo: todos los movimientos
de gasto del período (o rango de fechas), agregados por cuenta, centro y
subelemento, con agregación jerárquica por máscara de cuenta y por jerarquía
de claves de centro.

**Paso a paso:**
1. Lee `gen_mascara` para construir los niveles de agregación de la clave
   contable.
2. `#TabOpPer`: movimientos de `cos_pasecentro` con comprobantes **asentados**
   (`idestado = 5`); si `@IncCmpOk = 1` añade además los no asentados pero
   válidos (`idestado > 1`). Soporta `@Periodo = -1` (todo menos el período
   de cierre).
3. Agrega por jerarquía: une cada cuenta con su cuenta "padre" según la
   máscara (`charindex(ctas.clave, clave) = 1`) y cada centro con su centro
   padre por prefijo de clave.
4. Agrupa por cuenta/centro/subelemento **y signo del importe** (débito y
   crédito por separado) y devuelve claves y descripciones.

**Variantes:** `cos_operacionesagr` (agregado por unidad de agrupación),
`cos_operacionesagr_desglosado` (desglose por unidad del grupo),
`cos_operacionesagregacion` (formato de tabla para consolidación
multi-unidad). El espejo de saldos es `cos_saldosagr` (+ desglosado y
agregación).

**Tablas:** `cos_pasecentro`, `cos_pasesubelemento`, `con_registroanexo`,
`con_pase`, `con_comprobanteoperacion`, `con_comprobante`, `gen_mascara`,
`con_cuenta`, `cos_centro`.

**Por qué importa.** Casi todos los reportes de gasto del módulo beben de
esta lógica; es la definición operativa de "qué se gastó, dónde y en qué"
para un período.

---

### 6. dbo.cos_estadodeproceso — el pivote "estado del proceso"

**Tipo:** procedure · **Parámetros:** `@Cuenta` (cuenta de proceso, ej. 700),
`@Unidad`, `@Area`, `@Periodo`, `@IncCmpOk`, `@tasa`, `@IdGrupo`

**Qué hace.** Construye el **estado del proceso**: una tabla pivote con una
columna por cada **etapa** de la cuenta de proceso y una fila por **centro de
costo de primer nivel**, mostrando saldos (y operaciones) por etapa. Como el
número de etapas varía por cuenta, genera la tabla con **SQL dinámico**.

**Paso a paso:**
1. Determina los centros de primer nivel asociados a la cuenta
   (`cos_cuentasasociadas`), o todos si `@Area = 0`.
2. Calcula `#SaldosFin` (saldos del período) y `#Operaciones`/`#OperacionesPos`
   (movimientos), convertidos por `@tasa`.
3. Descubre las etapas de la cuenta (`cos_etapa where idcuenta = @Cuenta`
   con saldo ≠ 0) y crea dinámicamente la tabla `#cos_estadoproceso` con
   columnas `S<clave>` por etapa más `Total`.
4. Inserta una fila por centro y la fila `Total`; luego, en un bucle con
   `EXEC(@Texto)`, rellena cada celda con la suma del saldo de la etapa.
5. Calcula la columna `Total` como suma de las etapas y devuelve la tabla
   ordenada por clave.

**Tablas:** `cos_cuentasasociadas`, `cos_etapa`, `cos_saldo`,
`cos_pasecentro`, `cos_centro`, `con_cuenta`, `gen_area`.

**Por qué importa.** Es el reporte de control del proceso productivo: de un
vistazo muestra en qué etapa de la 700 está parado el costo de cada centro.
El SQL dinámico lo hace frágil ante claves de etapa con caracteres
especiales — punto a vigilar.

---

### 7. dbo.cos_ins_traspaso (+ dbo.cos_traspasoelementopuro) — reglas de los traspasos entre centros

**Tipo:** trigger `FOR INSERT, UPDATE` sobre `dbo.cos_traspaso`

**Qué hace.** Blindaje de integridad del **traspaso de gastos entre centros**
(el mecanismo 699 → 700): valida cada fila insertada o modificada en
`cos_traspaso` con siete reglas, abortando la transacción si alguna falla:

1. El subelemento MN debe pertenecer al **elemento de traspaso**
   (`cos_elementotrasp`).
2. El subelemento MN debe estar **activo**.
3. El subelemento MN debe ser de **moneda nacional** (`monnac = 1`).
4. El subelemento MLC debe pertenecer al elemento de traspaso.
5. El subelemento MLC debe estar activo.
6. El subelemento MLC debe ser de **moneda convertible** (`monnac = 0`).
7. El porciento de traspaso no puede ser **negativo**.

**Su contraparte de consulta**, `dbo.cos_traspasoelementopuro` (procedure con
`@Periodo, @Unidad, @IncCmpOk, @Cuenta, @Centro`), devuelve los pases de
traspaso ya aplicados de un centro y cuenta en el período, por subelemento e
importe.

**Tablas:** `cos_traspaso`, `cos_subelementogasto`, `cos_elementotrasp`;
consulta: `cos_pasesubelemento`, `cos_pasecentro`, `con_pase`.

**Por qué importa.** El traspaso es donde vive el caso del cliente R y V
(pérdida del detalle de entidad al reclasificar 699 → 700): el modelo de
`cos_pasecentro` solo lleva **centro + importe** (el subelemento va en
`cos_pasesubelemento`), sin columna de entidad — por diseño el detalle de
entidad no tiene a dónde viajar en el pase. Las tablas `cos_origentraspaso`,
`cos_destinotraspaso` y `cos_nodotraspaso` definen la red origen→destino del
traspaso.

---

### 8. dbo.cos_ac_CierreProceso — saldos de cuentas de proceso para el cierre

**Tipo:** procedure · **Parámetros:** `@idProductoUnidad int`, `@IncCMPOK int`

**Qué hace.** Dado un producto-unidad, devuelve los **saldos de sus cuentas
de proceso en MN y MLC** para el período activo: es la lectura de "cuánto
gasto acumulado tiene este producto en la 700" que alimenta la pantalla y los
cálculos del cierre.

**Paso a paso:**
1. Obtiene de `cos_ac_productounidad` las cuentas de proceso MN/MLC, el
   centro y la unidad del producto.
2. Expande cada cuenta de proceso a sus **cuentas-etapa** (`cos_etapa`)
   activas, separadas por tipo de moneda (`gen_moneda.tipomoneda`: 1 = MN,
   2 = MLC) vía `con_cuentamoneda`.
3. Suma `dbo.cos_SaldoCentroCuenta(@idcentro, idcuenta, @idunidad,
   @idPeriodoActivo, @IncCMPOK)` sobre todas las etapas y devuelve
   `SaldoMN`, `SaldoMLC`.

**Tablas:** `cos_ac_productounidad`, `cos_ac_grupoproducto`,
`cos_ac_configcuentaproceso`, `cos_etapa`, `con_cuentamoneda`, `gen_moneda`,
`con_cuenta`.

**Por qué importa.** Es el "termómetro" del cierre: todo ajuste de
producción en proceso parte de estos dos números. Reutiliza las funciones de
saldo del módulo general, lo que confirma que el submódulo `ac` no duplica la
contabilidad de costos sino que la **lee**.

---

### HALLAZGOS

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

---

## INVENTARIOS + FACTURACIÓN — Procedimientos clave (análisis profundo)

Alcance: 179 objetos descifrados (`dbo.inv_*`: 100, `dbo.fac_*`: 79). Catálogo completo en `inv-fac.json`.
Convenciones de estado verificadas en el código:
- `inv_documento.idestado`: **1 = con error, 2 = ok (procesado), 3 = confirmado**.
- `fac_factura.idestado`: **1 = en proceso/activa, 3 = en confirmación, 6 = confirmada** (el cierre de periodo exige 6).

---

### 1. `dbo.inv_validardocumentocompra` — validación de un documento de compra

**Qué hace, paso a paso:**
1. Delega primero en `inv_validardocumentoalm` (validación base de almacén: existencias, cuentas, etc.) y lee la configuración de la unidad (`inv_configgeneral`: `obligcompra`, `usamn`, `usamlc`, `partida`).
2. **Cuadre de recargos y descuentos**: compara el recargo/descuento total del documento (`inv_documentocomp`) contra la suma de los recargos/descuentos distribuidos por movimiento (`inv_movimientocmp.importerec`, positivos = recargo, negativos = descuento), en MN y en MLC por separado. Si difieren → `inv_inserror` + `@Estado = 1`.
3. **Bultos** (si la unidad trabaja por partidas): exige que cada movimiento tenga sus cantidades/pesos asignados a números de bulto (`inv_movimientobulto`), que se usen todos los números de bulto del documento y que no se mezclen métodos de distribución.
4. **Obligaciones**: si la configuración exige crear la obligación desde Inventarios (`obligcompra`) y el documento la pide (`crearoblig`), verifica que exista la fila en `inv_obligacion`; luego **cruza importes** entre el documento de inventario y la obligación creada en Finanzas (`fin_documento` + `fin_obligacion` / `fin_obligpenddocum`), con conversión por tasa de cambio e IVA según la moneda en uso. Si no cuadran → error.
5. Al final actualiza `inv_documento.idestado` con el resultado.

**Parámetros:** `@Documento int`, `@Estado int output`, `@Almacenero bit = 0`.
**Tablas que toca:** `inv_documento`, `inv_documentocomp`, `inv_documentocompmlc`, `inv_movimiento`, `inv_movimientocmp`, `inv_movimientocmpmlc`, `inv_movimientobulto`, `inv_documentoServ`, `inv_obligacion`, `fin_documento`, `fin_obligacion`, `fin_obligpenddocum`, `fin_concepto`, `fin_docentidad`, `gen_tasacambio`, `inv_configgeneral`.
**Por qué importa:** es el **portero del documento de compra**: sin pasar esta validación el documento no llega a confirmado (estado 3) y por tanto no mueve existencias ni genera asiento. Demuestra el patrón del sistema: la app Delphi inserta el documento en borrador y el SP valida y cambia el estado.

### 2. `dbo.inv_conciliarsaldos` — conciliación inventario ↔ contabilidad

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

### 3. `dbo.inv_InsertarCuentasInv` — amarre almacén/custodio → cuentas contables

**Qué hace, paso a paso:** recibe una **cadena con formato** (`AlmCust|codigo|idCategoria|…|clave|desg|entidad|…|saldo`) parseada por posición con `|`:
1. Valida que la cuenta (`clave`) exista en `con_cuenta`; si no, lanza `THROW 60001`.
2. Si es almacén (`AlmCust=1`): inserta en `inv_cuentasalm` (almacén, cuenta, saldo de apertura, categoría); si la categoría es 4 (consignación), además crea el vínculo en `inv_cuentasconsig` con la entidad.
3. Si es custodio: inserta en `inv_cuentascust` (o la variante de desgaste).
**Parámetros:** `@cadena varchar(1000)`.
**Tablas que toca:** `con_cuenta`, `gen_almacen`, `gen_custodio`, `gen_entidad`, `inv_cuentasalm`, `inv_cuentascust`, `inv_cuentasconsig`, `inv_cuentadesgaste`.
**Por qué importa:** es **el tornillo que une el inventario con la contabilidad**: cada almacén declara, por categoría, en qué cuenta contable vive su existencia. Sin este amarre, las validaciones (`inv_validarexistenciaalm`) rechazan los documentos ("cuentas no declaradas como cuentas de inventario").

### 4. `dbo.inv_agregacion` — consolidación de movimientos entre unidades contables

**Qué hace, paso a paso:**
1. Recibe listas de grupos de unidades (`@Grupounidos`, `@Gruposseparados` separados por `/`) o, si `@CargaIni=1`, todas las unidades activas.
2. Toma los documentos confirmados (estado 3) del periodo en esas unidades, **excluyendo** el tipo de documento `{0085ADFC-…}` (documentos internos que no se agregan).
3. Suma movimientos por (almacén, categoría, producto) convirtiendo cantidades a la UM de la existencia (`gen_conversion`) e importes por tasa de cambio, más recargos/servicios (`inv_movimientocmp`).
4. Emite el resultado con **GUID de agregación**: `{3E3C45BF-…}` para entradas (tipo=1), `{C79917B7-…}` para salidas (tipo=-1); en modo carga inicial emite `{1CBEE9ED-…}` con solo cantidades positivas.
5. Devuelve también los almacenes exportados y las UM, y la cuenta contable de cada existencia.

**Parámetros:** `@Grupounidos/@Gruposseparados nvarchar(1000)`, `@fechaini/@fechafin`, `@CargaIni int = 0`.
**Tablas que toca:** `gen_unidadagrupada`, `gen_unidadcontable`, `inv_documento`, `inv_documentoalm`, `inv_concepto`, `inv_regdocum`, `inv_movimiento`, `inv_movimientomlc`, `inv_movimientocmp`, `inv_existencia`, `inv_existenciaalm`, `gen_conversion`, `gen_tasacambio`, `con_cuenta`.
**Por qué importa:** es el mecanismo de **consolidación entre empresas/unidades** del grupo: los movimientos se exportan tipificados por GUID para que la unidad receptora los importe como documentos. El GUID `{0085ADFC-…}` excluido sistemáticamente sugiere documentos de ajuste interno no consolidables.

### 5. `dbo.Fac_PrecioProm` — precio promedio para facturar

**Qué hace, paso a paso:**
1. Determina la unidad del almacén y los decimales de precio de `fac_ConfigGeneral`; toma como fecha de corte la del último documento de inventario del almacén.
2. Suma la **existencia actual** (`inv_existencia` + `inv_existenciaalm`) más los movimientos de documentos en estado 2 (ok) de tipos de documento de **entrada** (`r.tipo=1` o GUIDs de entrada/consignación/transferencia recibida).
3. Devuelve cantidad, importes MN/MLC y el **precio promedio = importe / cantidad** redondeado a los decimales configurados (0 si cantidad = 0).

**Parámetros:** `@idAlm`, `@idProd`, `@idCat`.
**Tablas que toca:** `gen_almacen`, `fac_ConfigGeneral`, `inv_documento`, `inv_documentoalm`, `inv_concepto`, `inv_regdocum`, `inv_movimiento`, `inv_movimientomlc`, `inv_existencia`, `inv_existenciaalm`.
**Por qué importa:** es **el precio de costo que usa la factura** al vender: costo promedio ponderado (existencia + entradas confirmadas). `fac_getpreciocostoinicial`/`fac_preciocostoinicial` leen en cambio el campo `preciocostoi` guardado en la existencia (costo inicial del periodo). La venta por debajo/encima de este costo dispara distintas cuentas contables (`fac_configtipodebajocosto` / `fac_configtipoensimacosto`).

### 6. `dbo.fac_ReservarPFactura` — reserva de existencias desde prefactura

**Qué hace, paso a paso:**
1. Lee las líneas de la prefactura (`fac_prefactura` + `fac_pfdetallebs` + `fac_pfdetallebsi`) con su almacén, producto, categoría y UM.
2. Las cruza con `inv_existencia`/`inv_existenciaalm`, convierte cantidades a la UM de la existencia (`gen_conversion`) y suma lo ya reservado en `inv_existenciareserva`.
3. Hace `MERGE` en `inv_existenciareserva`: si `@dias > 0` inserta/actualiza la reserva (por existencia, usuario, fecha y comentario "Prefactura: N de fecha: …"); si `@dias = 0` la **elimina** (libera).
4. Si se está reservando, valida que la suma reservada no supere la existencia; si algún producto queda sin disponibilidad, lanza `THROW 60001` con la lista.

**Parámetros:** `@idprefactura int`, `@dias int = 0`.
**Tablas que toca:** `fac_prefactura`, `fac_pfdetallebs`, `fac_pfdetallebsi`, `inv_existencia`, `inv_existenciaalm`, `inv_existenciareserva`, `gen_conversion`, `gen_producto`.
**Por qué importa:** implementa la **reserva "blanda" de inventario** para el ciclo comercial: la prefactura aparta existencia sin moverla (no genera documento de inventario), y la reserva se libera al facturar o al poner días = 0. Es el puente entre el área comercial y el almacén.

### 7. Guardianes del puente contable (triggers)

#### 7a. `dbo.fac_mod_Estado_fac_factura` — no confirmar factura sin respaldo
Al actualizar `fac_factura`, si se intenta llevarla a estado 3 (confirmación):
- exige que la **obligación en Finanzas** (`fac_obligacion` → `fin_documento`) esté confirmada (`f.estado=1`);
- exige que los **documentos de inventario** vinculados (`fac_documentoinv` → `inv_documento`) estén confirmados (estado 3).
Si no, `RAISERROR` + `ROLLBACK`. **Es la compuerta**: la factura solo se confirma cuando sus efectos en inventario y en finanzas ya existen y están confirmados.

#### 7b. `dbo.inv_documentocta_insert` — contrapartidas válidas
En cada INSERT/UPDATE de `inv_documentocta` (las cuentas débito/crédito del documento):
- exige que las cuentas (MN y MLC) sean de **último nivel** (`con_aperturasubordinada`/`con_apertura`);
- prohíbe usar como contrapartida cuentas **controladas por subsistemas** (`con_subsistemacta`), salvo para tres tipos de documento identificados por GUID (`F59B9A09-…`, `0085ADFC-…`, `79CFCE74-…`).
Su gemelo `dbo.inv_documentodesgctagasto_ins` aplica la misma regla a las cuentas de gasto de documentos de desgaste (`inv_documentodesgctagasto`).

**Tablas que tocan:** `fac_factura`, `fac_obligacion`, `fin_documento`, `fac_documentoinv`, `inv_documento`, `inv_documentocta`, `inv_documentodesgctagasto`, `inv_concepto`, `inv_regdocum`, `con_apertura`, `con_aperturasubordinada`, `con_subsistemacta`.
**Por qué importan:** blindan a nivel de BD que **ningún documento llegue a la contabilidad con cuentas inválidas** y que la factura no se confirme "en el aire".

---

### HALLAZGOS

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

---

## Módulo FINANZAS — procedimientos clave (análisis profundo)

Módulo `fin` del ERP Versat-Sarasola. Total catalogado en `fin.json`: **335 objetos** (195 procedures, 138 triggers, 2 views).
Convención general de documentos: `fin_documento` es la cabecera de todo (nrodoc, estado, idregdoc → `fin_regdocum`, idactividad, idunidad, fechaemision, fechaprocesam, validado); cada tipo de documento añade su detalle en una tabla satélite (`fin_docpago`, `fin_docletra`, `fin_obligmn/mlc`, etc.). Las contabilizaciones viven en `fin_contrapartida` (detalle contable, tablas `fin_dc*`) y el diario en `fin_operacion` / `fin_operaciondoc` / `fin_asiento` (+ satélites `fin_asientodeposito`, `fin_asientodocumento`, `fin_asientogasto`, `fin_asientoentidad`, `fin_asientotrabajador`, `fin_asientofinanciamiento`, `fin_asientocontabadicional`).

Estados de documento observados: 1 = edición, 2 = confirmado/vigente, 3 = liquidado/amortizado, 4 = procesado/revalorizado, 5 = vencido.

---

### 1. `dbo.fin_salvardocpago` — crear/actualizar un documento de pago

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

### 2. `dbo.fin_salvarobligfactura` — crear/actualizar una obligación de pago (cuenta por pagar)

**Archivo:** `dbo.fin_salvarobligfactura.sql` — tipo: procedure.

**Qué hace:** registra una obligación de pago a un proveedor/entidad o trabajador por factura, con doble moneda (MN y MLC). Inserta la cabecera en `fin_documento`, el vínculo en `fin_obligacion (iddocumento, idsubsistema, idconcepto)`, y los importes en `fin_obligmn` (moneda nacional) y/o `fin_obligmlc` (moneda libremente convertible, con tasa e `importemc`). Además asocia entidad o trabajador, fecha de recepción, contrato y fecha de vencimiento.

**Parámetros:** `@idbd OUTPUT`, `@nrodoc`, `@estado`, `@descripcion`, `@idregdoc`, `@validado`, `@idactividad`, `@idunidad`, `@fechaemision`, `@fecharecibida`, `@fechaprocesam`, `@fechavencimiento`, `@idsubsistema`, `@importemn`/`@idMonedaMN`, `@importemlc`/`@importemlcmc`/`@idMonedaMLC`/`@idTasa`, `@idcuentamn`, `@idcuentamlc`, `@identtrab`, `@isentidad` (1=entidad, 0=trabajador), `@idconcepto`, `@contrato`.

**Tablas que toca:** `fin_documento`, `fin_obligacion`, `fin_obligmn`, `fin_obligmlc`, `fin_docentidad`, `fin_doctrabajador`, `fin_docrecibido`, `fin_doccontrato`, `fin_obligacion_fecha_vencim`.

**Paso a paso (insert):** cabecera → `fin_obligacion` → `fin_obligmn` solo si `@importemn <> 0` → `fin_obligmlc` solo si `@importemlc <> 0` (guarda `idtasa` e `importemc`, el equivalente en moneda de cuenta) → entidad o trabajador según `@isentidad` → `fin_docrecibido` si hay fecha de recepción → `fin_doccontrato` si hay contrato → `fin_obligacion_fecha_vencim` si hay vencimiento. El UPDATE replica la misma lógica con insert/update/delete condicionales por tramo de moneda (borra el tramo MN si el importe queda en 0).

**Por qué importa:** es el corazón de las cuentas por pagar del sistema. Confirma el diseño bimoneda nativo (MN/MLC como dos tramos paralelos con tasa), y que toda obligación "cuelga" de una entidad o de un trabajador — nunca de ambos. Los reportes `fin_repoestadobligentidad`, `fin_listaobligaciones` y el submayor de CxP leen estas tablas.

---

### 3. `dbo.fin_cambioctaoblig` — reclasificar la cuenta contable de una obligación (con variación cambiaria)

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

### 4. `dbo.fin_calculointeres` — cálculo diario de intereses de créditos/remesas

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

### 5. `dbo.fin_insertaremesa` — crear una remesa de crédito (obligación con el presupuesto)

**Archivo:** `dbo.fin_insertaremesa.sql` — tipo: procedure.

**Qué hace:** crea una remesa (cuota/compromiso) de un crédito bancario: primero genera el `fin_documento` con el tipo de registro documental correcto — "Remesa solicitada" (GUID `{7F7990D4-...}`) si el crédito es de ingreso, "Remesa otorgada" (GUID `{81841C91-...}`) si es de egreso — bajo la actividad "Creditos Bancarios" y con la fecha de procesamiento de la unidad; luego inserta la remesa en `fin_remesa` con número, fechas de aprobación y amortización, importes MN/MLC, intereses acumulados y tasa. Devuelve el id del documento.

**Parámetros:** `@credito`, `@numero`, `@fechaprobacion`, `@fechamortizacion`, `@importe`, `@importependamort = 0`, `@interesacum = 0`, `@importependamortmc = 0`, `@interesacummc = 0`, `@idtasa = null`.

**Tablas que toca:** `fin_credito`, `fin_tipocredito`, `fin_regdocum`, `fin_configgeneral`, `fin_actividad`, `fin_documento`, `fin_remesa`.

**Por qué importa:** confirma la arquitectura "remesa" del sistema: el crédito bancario (`fin_credito`) se ejecuta en remesas (`fin_remesa`), cada una con su propio documento financiero, su fecha de amortización y su tasa. Los triggers `fin_remesa_update` (cambia el estado 1→2→3→4/5 automáticamente), `fin_remesaprorroga_estado` y `fin_remesavencida_estado` completan la máquina de estados. Los reportes `fin_repocreditoamort/aprob/disp/submayor` leen este ciclo.

---

### 6. `dbo.fin_diferenciabanco` — errores del banco pendientes de liquidar (conciliación bancaria)

**Archivo:** `dbo.fin_diferenciabanco.sql` — tipo: procedure.

**Qué hace:** para la conciliación bancaria de una cuenta, lista los **errores del banco aún no liquidados**: por cada `fin_errorbanco` calcula `importeerror − sum(correcciones aplicadas en fin_correccionbanco hasta la fecha)` y devuelve solo los que tienen diferencia > 0, con su estado de cuenta, débito/crédito y descripción. Si se pasa `@estadocta`/`@fecha`, filtra por fecha; si son null, trae todo lo pendiente de la cuenta.

**Parámetros:** `@deposito`, `@estadocta = null`, `@fecha = null`.

**Tablas que toca:** `fin_errorbanco`, `fin_estadocta`, `fin_correccionbanco`.

**Por qué importa:** es el núcleo operativo de la conciliación bancaria en Versat, junto a `fin_OperCtaBanco` (operaciones en tránsito no incluidas en el estado de cuenta), `fin_OperCtaBancoDocs`, `fin_OperEstCta` (detalle de operaciones del estado), `fin_SaldoEstCta` (saldo del último estado), `fin_AperturaBanco` (apertura) y `fin_correccBanco` (correcciones aplicadas). El modelo es: **error del banco → correcciones parciales → diferencia pendiente**, exactamente el flujo de conciliar discrepancias con el banco.

---

### 7. `dbo.fin_valuaciondocumento` — inscribir un documento en la revaluación cambiaria

**Archivo:** `dbo.fin_valuaciondocumento.sql` — tipo: procedure.

**Qué hace:** registra un documento dentro de una **operación de valuación** (revaluación por cambio de tasa): busca si ya existe una operación de valuación para esa fecha, tipo de configuración y par de tasas (origen→destino) en `fin_operacion` + `fin_operacionvaluacion`; si no existe, la crea (tipo de operación 6); luego vincula el documento en `fin_operacionvaluaciondocumentos`. Devuelve el id de la operación.

**Parámetros:** `@idtasaorigen`, `@idtasadestino`, `@comprobante`, `@tipoconfiguracion`, `@unidad`, `@usuario`, `@iddocumento`, `@idoperaciondoc`, `@fecha`.

**Tablas que toca:** `fin_operacion`, `fin_operacionvaluacion`, `fin_operacionvaluaciondocumentos`.

**Por qué importa:** revela el mecanismo de revaluación cambiaria del sistema: las operaciones de valuación son operaciones contables de tipo 6 que agrupan documentos afectados por un cambio de tasa, identificadas por (fecha, configuración, tasa origen, tasa destino). Los procedimientos hermanos `fin_valuaciondeposito` y `fin_valuacioncredito` hacen lo mismo para depósitos y créditos; `fin_actualizartasadoc` propaga la nueva tasa a letras, obligaciones MLC y compra-venta de moneda; y `fin_seldocdeudasvaluar` selecciona las deudas en moneda extranjera a revaluar. En un sistema bimoneda (MN/MLC) con tasas móviles, este es el proceso de cierre cambiario.

---

### 8. `dbo.fin_repocobropagosubmayor` — submayor de cobros y pagos (CxC/CxP por cuenta y análisis)

**Archivo:** `dbo.fin_repocobropagosubmayor.sql` — tipo: procedure.

**Qué hace:** genera el submayor auxiliar de cobros y pagos para una cuenta, en un rango de fechas: toma de las obligaciones el nro. de documento, el importe al debe y su comprobante; de los pagos a obligaciones, el nro. de documento, el importe al haber y su comprobante; calcula el saldo inicial (debe − haber antes de la fecha inicial); y actualiza el "destino" para operaciones de entidades y de trabajadores. Es el mayor auxiliar de cuentas por cobrar/pagar.

**Parámetros:** `@unidad`, `@cuenta`, `@entidad = null`, `@trabajador = null`, `@desde`, `@hasta`, `@ingresoegreso`.

**Tablas que toca:** `con_cuenta`, obligaciones (`fin_obligmn`/`fin_obligmlc` y pendientes), pagos (`fin_docpago`), `fin_contrapartida`, `fin_documento`.

**Por qué importa:** es el reporte operativo central de CxC/CxP: el que usa el financiero para saber qué debe cada entidad/trabajador por cuenta. La familia `fin_repocobropago*` (13 reportes: edades, pendientes por cuenta/análisis/documento, pendientes de conciliación, realizados por entidad, por trabajador) es el bloque de reportes más grande del módulo y gira alrededor de estas mismas tablas.

---

### HALLAZGOS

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

---

## Nómina (nom) — Procedimientos clave

Análisis profundo de los procedimientos más importantes del módulo Nómina de Versat-Sarasola,
a partir del T-SQL descifrado (`WITH ENCRYPTION`). Fuente: `~/workspace/goals/versat/bd/procedimientos_descifrados/dbo.nom_*.sql`.

El catálogo completo de los 386 objetos está en `nom.json` (misma carpeta `_partes/`).

---

### 1. `dbo.nom_wzd_sueldista` — cálculo del pago de un sueldista (núcleo del cálculo)

Es el motor de cálculo de la nómina para trabajadores asalariados fijos ("sueldistas").
Los `wzd_*` son los "wizards" (asistentes) que la app Delphi invoca por cada trabajador al
confeccionar la nómina; hay variantes por tipo de pago: `nom_wzd_jornalero` (por jornal/horas),
`nom_wzd_p_salario`, `nom_wzd_ps_cpto` (por concepto, con tiempo no ausente), `nom_wzd_import_op_e_dep`
(operaciones entre dependencias) y `nom_wzd_Import_pago` / `nom_wzd_Import_descuentos` (importados).

**Parámetros de entrada:** id del documento, trabajador, puesto, concepto de pago, cuenta,
centro de costo, área, tiempo entrado, salario básico, fondo de tiempo, tarifa salarial,
base de tiempo, jornada, días, a cobrar y tasa de nómina. **Salidas:** `@iddb` (idlinea generada),
`@identrada1` (identrada de vacaciones).

**Paso a paso:**
1. Resuelve el criterio de contabilización del concepto para documentos tipo 1 (nómina) y la
   unidad del documento. Genera `idlinea` como `MAX(idlinea)+1` **global** (no por documento).
2. Inserta la línea base en `nom_documento_detalle_pago` con todos los totales en cero.
3. Inserta las **condiciones anormales** del puesto (`nom_puestostrb_canormales` activas).
4. Inserta las **bonificaciones** activas del trabajador en 5 pasadas según `idbasevalor`/`idaplica`:
   importe fijo (base 100), % sobre salario básico (aplica=1), % sobre a cobrar o a cobrar+CA
   (aplica 2/3), importe proporcional al a cobrar (base 3) y con tope (base 4). Suma el total
   desde la vista `nom_documento_Bonificaciones`.
5. Inserta las **penalizaciones** activas en 3 pasadas análogas (importe, % sobre básico, % sobre a cobrar).
6. Calcula `salacobrar = cobrar + bonif − penaliz − imp` y llama a `nom_pago_addretencion_mx`
   para aplicar las **retenciones programadas** del trabajador.
7. Congela los **impuestos empresariales** del concepto en `nom_documento_detalle_impempresarial`
   ("para conservar los impuestos aplicados aun después de modificar el concepto de pago").
8. Inserta la entrada de **acumulación de vacaciones** (tipo 1) en
   `nom_documento_detalle_subvacaciones` — "siempre se acumula algo, aunque se acumule cero".
9. Inserta los **impuestos salariales** activos del trabajador y calcula el total como
   `SUM(ROUND(n_valor * devengado / 100, 0))` — nótese el redondeo a **cero decimales**.
10. Actualiza los totales de la línea (`n_TotalRetenciones`, `n_TotalBonificaciones`,
    `n_TotalPenalizaciones`, `n_TotalImpSal`).

**Fórmulas canónicas del módulo** (usadas también en `nom_doc_detallepago_vw`):
- `Devengado = n_Cobrar + n_TotalBonificaciones + n_TotalCA − n_TotalPenalizaciones − n_TotalDescuentos`
- `Pagado = Devengado − n_TotalRetenciones − n_TotalImpSal + n_Liquidado`

**Por qué importa:** es EL cálculo de la nómina. Todo lo demás (asientos, reportes, pagos)
lee de las líneas que este procedimiento genera. Las variantes `nom_ajuste_*` replican esta
misma lógica para documentos de ajuste.

---

### 2. `dbo.nom_generar_asientos` — contabilización de la nómina hacia Contabilidad

Es el puente Nómina → Contabilidad. Genera los asientos primarios de un documento y los
consolida en `nom_asiento`. Tiene variantes: `_mx` (moneda extranjera, conserva tasa anexa e
importe en CUC), `_uf` (unificación monetaria), `_descargas` (descarga de retenciones),
`_doc_ret` (documento de retenciones) y `_doc_vac` (documento de vacaciones).

**Parámetros:** solo `@viddocumento`.

**Paso a paso:**
1. Limpia `nom_AsientosTmp` del documento (reintento seguro). Si es un ajuste (tipo 2),
   llama a `nom_eliminar_asientos_aporte` para revertir asientos de aporte previos.
2. Lee los flags de la unidad: `oblignom` (generar obligación de nómina por pagar),
   `ObligAporte` (obligaciones de aporte por impuestos empresariales).
3. Recorre con cursor los **conceptos de pago distintos** del documento (la configuración
   del concepto define la contabilización) y por cada uno genera débitos en `#Asientos_Primarios`:
   - **Dos operativas de débito:** (a) "pago por otra cuenta" (concepto sin subelemento de gasto:
     caso especial vacaciones, operación 2; y tipos 7/10 de operaciones entre dependencias, que
     usan `nom_concepto_otracuentadeb` + `nom_cta_anal_unidad`); (b) "Cuenta de Gasto − Centro
     de Costo" (débito a cuenta/centro/subelemento del pago).
   - Bonificaciones y condiciones anormales: débito por cuenta/centro/subelemento.
   - Impuestos empresariales: débito por el centro del trabajador (o por cuenta de débito propia).
   - Acumulación de vacaciones: débito del `n_ImporteAcumulado`; crédito a la cuenta de
     vacaciones (o a la del crédito del pago) y débito de la liquidación (`n_Liquidado`).
4. **Créditos comunes** (independientes del concepto):
   - El neto a pagar (`Pagado` de la vista) se acredita a la cuenta de crédito del concepto;
     si `oblignom=1`, va a la cuenta transitoria `IDCtaTransNom` (genera obligación en Finanzas).
   - **Retenciones:** cursor sobre `nom_documento_Retenciones`; por cada una resuelve la
     cuenta analizada por trabajador (`nom_cta_analtrab`, la crea si no existe) y acredita.
   - **Impuestos salariales:** crédito a cuenta de crédito o transitoria.
   - **Impuestos empresariales:** crédito a cuenta o transitoria según `ObligAporte`.
5. Invierte pases con signo negativo, convierte a moneda contable (`nom_update_moneda_contable`),
   resume debe/haber por cuenta-centro-subelemento-criterio en `nom_AsientosTmp` y consolida
   con `nom_build_asientos_structure` → `nom_asiento` (con pases de gasto por centro de costo).

**Por qué importa:** es la única vía por la que la nómina llega a la contabilidad. Los flags
`oblignom`/`ObligAporte` deciden si el pago y los aportes generan obligaciones en Finanzas
(cuentas transitorias) o van directo a las cuentas definitivas. `nom_vw_asientos` y
`nom_get_resumen_asientos` son la lectura de este resultado.

---

### 3. Motor de retenciones programadas: `nom_get_trabajadorretencion` + `nom_pago_addretencion` + `nom_applyprogram`

Las retenciones (descuentos por nómina: préstamos, pensiones, etc.) funcionan por **programas**
(`nom_prgretenciones`, p. ej. quincenal/mensual) y **cargas** por trabajador
(`nom_trabajador_retencion` → `nom_trabajadorretencion_imp` guarda el importe programado por programa).

**`nom_get_trabajadorretencion`** (cálculo, con cursor por cada retención activa del trabajador):
1. Importe programado en el programa activo (`prg_imp`), total programado en todos los programas.
2. Lo ya descontado en el **mes** de la fecha de procesamiento, en el **período de pago activo**
   y en la **fecha** de procesamiento (solo documentos tipos 1 y 2).
3. Si la unidad usa comportamiento automático (`ret_behaviour=1`): propone
   `prg_imp − descontado_en_período`, o el remanente del total si el mes no lo cubre; si no es
   automático, propone el programado tal cual.
4. **Tope:** la suma propuesta de todas las retenciones nunca supera el salario devengado
   (`@vsaldevengado`); recorta la última para no excederlo.
5. Devuelve solo las filas con `n_valor > 0`.

**`nom_pago_addretencion`** (y su variante `_mx`): ejecuta el cálculo anterior e inserta el
resultado en `nom_documento_detalle_retencion` con `idtipoentrada=5`, fecha de procesamiento,
moneda/tasa del documento e importe en moneda contable (`n_valormc`).

**`nom_applyprogram`** (modo interactivo): mismo cálculo vía `nom_getretencionestoapply`; si la
retención ya existe en la línea la **acumula** (`n_valor = n_valor + propuesto`), si no la inserta.
Luego actualiza `n_totalretenciones` de la línea.

**Por qué importa:** es el descuento automático por nómina con control de no sobregiro del
salario y con memoria de lo ya descontado en mes/período. Los submayores
(`nom_get_SubMRet*`, `nom_get_submayor_retenciones`) y la descarga (`nom_wzd_descarga_ret`)
operan sobre este detalle.

---

### 4. `dbo.nom_ajuste_sueldista` — ajuste de un pago ya calculado

Replica el cálculo de `nom_wzd_sueldista` pero dentro de un **documento de ajuste** (tipo 2):
crea una **nueva línea** copiando la original (`idlineaajustada` = línea origen) con los valores
corregidos (tiempo, salario, días, a cobrar) y recalcula bonificaciones, penalizaciones,
retenciones e impuestos empresariales. Usa el criterio contable de ajuste
(`nom_concepto_criteriocontabilizacion` con `idtipodocumento=2`).

Variantes: `nom_ajuste_jornalero` y `nom_ajuste_pago_libre` (idéntica lógica; el sueldista
además elige `nom_pago_addretencion_mx` vs `nom_pago_addretencion` según `@tasanomina`).
`nom_ajuste_retencion` ajusta una retención puntual; `nom_add_pagoindebido` genera el
**reintegro** (línea espejo con todos los importes en negativo).

**Por qué importa:** la nómina confirmada no se edita: se corrige con ajustes vinculados por
`idlineaajustada`. El trigger `nom_deleteHistoriaDoc` revierte el estado del documento ajustado
cuando se eliminan todos sus ajustes.

---

### 5. `dbo.nom_calculo_vacaciones` — fórmula de acumulación/liquidación de vacaciones

Procedimiento puramente aritmético (sin tablas), invocado durante el cálculo:

- `tiempo_vac = ROUND(días × porciento_acumulación / 100, 2)`; si el concepto no acumula
  tiempo → 0; tope en `vacumuldiastope` salvo que se permita acumular más tiempo.
- Según `vacumulimpkind`: **2** = no acumula (importe y liquidado en 0); **1** = acumula
  (`importe = ROUND(devengado × porciento / 100, 2)`, liquidado 0); **3** = acumula y liquida
  (importe = liquidado).

El acumulado vive en `nom_documento_detalle_subvacaciones` (`n_AcumulTiempo`, `n_AcumulImp`,
`idtipoentrada`: 1 = acumulación en nómina, 2 = ?, 3 = ajuste manual, 4 = carga inicial);
los reportes `nom_get_RepSubMVac` / `nom_get_SubMVac` son su submayor.

**Por qué importa:** las vacaciones en Cuba se acumulan como provisión (9.09% mensual típico)
y se liquidan al disfrutarlas; esta es la fórmula que alimenta esa provisión.

---

### 6. Ciclo de vida del período: `nom_iniciar_procesamiento`, `nom_act_periodospago`, `nom_cerrar_periodo`

- **`nom_iniciar_procesamiento`**: valida que la unidad tenga configuración general y períodos
  de pago definidos para el año; fija `inicio_proc=1`, `fechaprocesamiento` (fecha contable) y
  el período activo (el del mes); crea la fila en `con_subsistema` (procesado=0) y refresca
  cuentas controladas.
- **`nom_act_periodospago`**: avanza al período siguiente (encadena `periodo_fin + 1 =
  periodo_ini`); **bloquea** si quedan documentos sin confirmar (estado 1, excepto pre-nómina)
  o si no hay período posterior definido.
- **`nom_return_periodopago`**: retrocede un período con la misma guarda.
- **`nom_cerrar_periodo`**: marca `procesado=1` en `con_subsistema` para el subsistema Nómina
  (GUID `{1C603DAB-0348-4688-BE8C-50F5F79D458E}`), cerrando el período contable para nómina.

**Por qué importa:** el período de pago activo gobierna qué documentos se pueden crear,
qué retenciones aplican y qué fecha llevan los movimientos. Es el "reloj" del módulo.

---

### 7. Control presupuestario: `nom_check_ejec_gastos` / `nom_checksobrejecucion`

`nom_check_ejec_gastos` simula la contabilización del documento (genera asientos temporales
sin consolidar) y, por cada combinación cuenta–centro–subelemento, llama a
`pln_CHKGastosEjec` (del módulo Presupuesto) para comparar plan acumulado vs ejecutado +
importe de la nómina. Si `real + importe > plan` (y plan ≠ 0), registra la diferencia en la
tabla global `##GastoTmpLog`. `nom_checksobrejecucion` bloquea la confirmación si esa tabla
tiene filas; `nom_get_sobre_ejecucion_gastos` muestra el detalle.

**Por qué importa:** impide confirmar nóminas que excedan el presupuesto de gastos por
centro de costo — control previo, no posterior.

---

### 8. Flujo documental: pre-nómina → nómina (`nom_generar_prenominadoc`, `nom_generar_nominadoc`, `nom_dup_nominadoc`)

- `nom_generar_prenominadoc`: crea un documento tipo 4 copiando líneas de un origen
  (excluye pagos de vacaciones, operación 2).
- `nom_generar_nominadoc`: convierte la pre-nómina en nómina definitiva (tipo 1) copiando
  línea por línea con todos sus detalles (bonificaciones, CA, penalizaciones, descuentos,
  impuestos salariales, subvaca
...[truncated 7433 chars]

---

## Módulo PLANIFICACIÓN (pln) — Procedimientos clave

Análisis profundo de los 8 procedimientos (y funciones) más importantes del módulo,
leídos íntegros desde `~/workspace/goals/versat/bd/procedimientos_descifrados/`.

---

### 1. `dbo.pln_CopiarVersionNuevoEj` — el motor de clonación del presupuesto (procedure)

**Qué hace:** clona íntegra una versión del presupuesto hacia un **nuevo ejercicio fiscal**,
remapeando periodos y copiando configuración. Es el procedimiento más grande del módulo
(~230 líneas) y el corazón del ciclo presupuestario anual. Sus hermanos
`pln_CopiarVersion` (clon dentro del mismo ejercicio) y `pln_CopiarVersionEjecucion`
(clon hacia etapa de ejecución) comparten la misma maquinaria.

**Paso a paso:**
1. Crea la nueva `pln_version` en el ejercicio destino con la etapa indicada (`@IdEtapa`).
2. Clona `pln_Planes` (unidad↔versión) solo para unidades activas, guardando el mapa
   viejo→nuevo en `#PlanesOld`.
3. Clona `pln_Balance` y sus especializaciones (`BalanceCaptura` con entidad,
   `BalanceProduccion`, `BalanceArea`, `BalanceActividad`) con un cursor que reasigna IDs.
4. Clona en cascada, re-mapeando cada FK al ID nuevo: `FilaBalance` → `FilaBalPeriodo`
   → `FilaBalCta` → `FilaBalPartida` → `DesglosePartidas` → `DesgloseIngresos` →
   `DesgloseServicios(+Periodo)` → `DesgloseIndicadorGrupo(+Periodo)` →
   `FilaBalIndicador` → insumos (`FilaBalInsumos+Periodo`) → producción para insumos →
   deducciones de coproducto → costo deducido → ventas (`FilaBalVenta` + moneda/parte
   MLC/porciento + periodo) → materiales (normas, consumos, gastos, cuentas) → mano de
   obra (normas de tiempo, gastos unitarios, tiempos).
5. **Remapeo de periodos:** une `gen_periodo` origen y destino por `month(inicio)` y
   `day(inicio)`. Si la etapa destino es **0 (anteproyecto)**, colapsa todo al primer
   periodo del año (`sum(valor)`); si no, copia periodo a periodo.
6. Copia `pln_ConfigTasaCambio` (tasas plan), `pln_ParametrosNormaValor`, y arrastra la
   configuración anual vía `pln_copyConfImpMObra`, `pln_copyConfSalario`,
   `pln_copySalario`, `pln_copyConfMaterial`.
7. Todo dentro de una transacción (`set xact_abort on`).

**Por qué importa:** es el "año nuevo" del sistema. Sin él no hay forma de iniciar el
presupuesto del ejercicio siguiente. Detalle revelador: **clona las proformas
(documentos de captura) pero NO los pases consolidados** (`pln_MyCuentas`,
`pln_PlanIndicador`); esos se reconstruyen al confirmar cada balance
(`pln_ConfirmarBalance`) o con `pln_ReconstruyePresup`. Hay un comentario
`"Pendiente al nombre de la tabla que le de Contabilidad"` sobre las tasas: la
integración con el módulo contable quedó a medio nombrar.

**Tablas que toca:** `pln_version`, `pln_Planes`, `pln_Balance*`, `pln_FilaBalance*`,
`pln_Desglose*`, `pln_FilaBalVenta*`, `pln_FilaBalMaterial*`, `pln_FilaBalMObra*`,
`pln_ConfigTasaCambio`, `pln_ParametrosNormaValor`, `pln_ConfSalario`, `pln_ConfMaterial`.

---

### 2. `dbo.pln_CierreEjercicio` — cierre y apertura del ejercicio presupuestario (procedure)

**Qué hace:** (`@idejercicio`) crea la versión oficial **"Desagregación del Presupuesto"**
del próximo ejercicio. Es el procedimiento que el usuario ejecuta una vez al año.

**Paso a paso:**
1. Valida que existan **tasas plan** (`con_MonedaEjercicioTasaConstante`) para el próximo
   ejercicio si alguna unidad presupuesta en moneda no contable; si no, aborta con
   `raiserror`.
2. Si el próximo ejercicio aún no tiene versión oficial en etapa > 0:
   - Elige la versión fuente según el flag `pln_configuracion.versioncopia`: si es 0,
     la desagregación oficial vigente del año que cierra (etapa 2, sin periodo); si es 1,
     la versión oficial actual ("Importada del Presupuesto Maestro").
   - Ejecuta `pln_CopiarVersionNuevoEj` con etapa 1 y la marca `oficial=1`.
   - Actualiza las tasas de la nueva versión con las tasas constantes del nuevo ejercicio.
   - Si no hay versión fuente, crea una versión vacía en etapa 1 y oficial.

**Por qué importa:** implementa la política de "el presupuesto del año N+1 nace del
presupuesto vigente del año N". El flag `versioncopia` distingue dos realidades de
empresa cubana: la que desagrega el plan dentro de Versat (copia su propia
desagregación) y la que lo importa del Presupuesto Maestro estatal (copia la versión
oficial importada).

**Tablas:** `pln_version`, `pln_configuracion`, `pln_ConfigTasaCambio`,
`gen_ejercicio`, `con_MonedaEjercicioUnidad`, `con_MonedaEjercicioTasaConstante`.

---

### 3. `dbo.pln_ConfirmarBalance` — el "commit" del plan (procedure)

**Qué hace:** (`@iddb`, `@Op`, `@Dependientes out`) confirma una proforma (balance) y
**vuelca su contenido a los pases del plan**. Es el procedimiento operativo más
importante del día a día: nada de lo capturado en una proforma existe para el
presupuesto consolidado hasta que se confirma. Con `@Op=-1` desconfirma (revierte).

**Paso a paso:**
1. Determina el tipo de balance por `pln_talon.tipo`: 7=actividad, 6=área, 3–5=producción,
   resto=captura; lee su `estado` (1=editable, 2=confirmado). Si ya está en el estado
   pedido, sale sin hacer nada.
2. Extrae **pases de ingresos** (directos + desglosados por cuenta) y **pases de gasto**
   (directos + desglosados por cuenta/centro/subelemento), multiplicados por `@Op`
   (+1 confirma, −1 revierte).
3. Inserta las cuentas nuevas en `pln_MyCuentas` y acumula saldos; luego recorre los
   pases de gasto con cursor llamando a `pln_paseMyCentros` (que a su vez crea
   `pln_MyCentros` y `pln_MySubElementos`).
4. Extrae **pases de indicadores**: filas-indicador directas, desglosadas por centro, e
   indicadores con incidencia desde filas editadas/calculadas; más los indicadores de
   venta MN/MLC derivados de `pln_ConfProduccion`/`pln_ConfSurtido` según la moneda de
   cada venta.
5. Actualiza `pln_PlanIndicador.total`: **suma** si el indicador `totaliza=1`, o toma el
   valor (promedio/último) si no; actualiza periodos y centros-periodo.
6. Calcula `@Dependientes`: los indicadores **calculados** cuya fórmula menciona a los
   confirmados (búsqueda de `'I'+codigo+';'` en `dependencia`), para que la UI los
   recalcule en cascada.
7. Marca `estado=2` (o 1 al desconfirmar) y, al revertir, ejecuta `pln_EliminaPasesCero`.

**Por qué importa:** es la frontera entre "borrador" y "plan oficial". Todo el
andamiaje de `pln_My*` (el mayor paralelo de planificación) se alimenta aquí. El
mecanismo de `@Op` ±1 hace que confirmar/desconfirmar sea simétrico y reversible.

**Tablas:** `pln_balance*`, `pln_filabalance`, `pln_filabalcta`, `pln_filabalpartida`,
`pln_Desglose*`, `pln_FilaBalVenta*`, `pln_MyCuentas`, `pln_MyCentros`,
`pln_MySubElementos`, `pln_PlanIndicador*`, `pln_Indicador`, `pln_ModoCalculado`.

---

### 4. `dbo.pln_EvaluaIndicador` + `dbo.pln_ResultadoIndicador` — el motor de fórmulas (procedure + function)

**Qué hacen:** evalúan los **indicadores calculados**, el equivalente a las fórmulas de
celda de una hoja de cálculo dentro del ERP.

- `pln_ResultadoIndicador(@indicador, @version, @unidad)`: si el modo del indicador
  **no** es calculado, devuelve la suma del plan (`pln_PlanIndicador`); si **sí** es
  calculado, devuelve la **expresión** sin evaluar.
- `pln_EvaluaIndicador(@cod, @version, @unidad)`:
  1. Toma `expresion` y `dependencia` de `pln_ModoCalculado` para el indicador `@cod`.
  2. En bucle: busca los indicadores referenciados (`'I'+codigo+';'` dentro de
     `dependencia`), obtiene su valor con `pln_ResultadoIndicador`, y hace
     `REPLACE` en la expresión.
  3. Repite con las dependencias de segundo nivel hasta que no queden referencias
     (o corta el bucle).
  4. Ejecuta la expresión final con `exec('select '+@exp)` — **SQL dinámico**.

**Por qué importa:** es el motor de inteligencia del módulo: ratios, totales derivados
y validaciones cruzadas viven como texto en `pln_ModoCalculado.expresion`. El propio
código admite la deuda técnica (`-- Pendiente el reemplazo de la Condicional ?:; por
IIf(,,)`). Nota de seguridad: las expresiones se ejecutan como SQL dinámico, así que
solo usuarios privilegiados deben poder editarlas.

**Tablas:** `pln_Indicador`, `pln_ModoCalculado`, `pln_ModoIndicador`,
`pln_PlanIndicador`, `pln_Planes`.

---

### 5. `dbo.pln_TraspasoInsumos` — traspaso contable entre producciones (procedure)

**Qué hace:** (`@idprof_que_insume`, `@idunidad`) ejecuta el traspaso de insumos: una
producción consume como insumo la producción de otra, y el costo debe **salir de la
producción insumida y entrar en la que insume**, por periodo.

**Paso a paso:**
1. Lee los insumos declarados en el balance que insume (`pln_FilaBalInsumos`) y la
   configuración de traspaso (`pln_ConfTraspasoProduccion`: cuenta/centro/subelemento
   destino).
2. En la proforma que insume, crea la cuenta de gasto (`idsubctagastosmn`) y la partida
   correspondiente.
3. En cada producción insumida (versión oficial), crea si no existe la **fila tipo 17**
   (fila de traspaso) con su cuenta y partida.
4. Con un cursor por periodo: **rebaja** `volumen × costo plan` en el desglose de la
   insumida y **carga** el mismo importe en la que insume (`pln_DesglosePartidas`).
   El costo unitario sale del indicador de costo plan (`idIndicadorCostoPlan` de
   `pln_ConfProduccion`).
5. Recalcula totales de `pln_FilaBalPeriodo` y `pln_FilaBalance` en ambos lados.

**Por qué importa:** es la implementación del costeo por traspasos entre producciones
(encadenamiento productivo), típico de empresas con producción propia que se
autoabastece. El comentario del código lo dice todo: *"Puedo hacer insert en la que
insume porque si los traspasos no están ejecutados esta fila no existe"* — los
traspasos son acumulativos y re-ejecutables.

**Tablas:** `pln_FilaBalInsumos(+Periodo)`, `pln_ConfTraspasoProduccion`,
`pln_ConfProduccion`, `pln_DesglosePartidas`, `pln_FilaBalPartida`, `pln_FilaBalCta`,
`pln_FilaBalance`, `pln_balanceproduccion`.

---

### 6. `dbo.pln_Destinotraspasoarea` — distribución de gastos indirectos (procedure)

**Qué hace:** (`@idtraspaso`, `@idversion`, `@idunidad`) calcula **cómo se reparten los
gastos indirectos de un área** entre las producciones y actividades destino, por
periodo, devolviendo porcientos.

**Paso a paso:**
1. Lee la base de distribución de `pln_ConfTraspasoAreasdeGastos`: si `base=1`, solo
   considera los subelementos base MN/MA configurados; si no, todo el gasto del área.
2. Para cada destino (producciones vía `pln_ConfDestinoProduccion`, actividades vía
   `pln_ConfDestinoActividad`) suma el gasto real de sus desgloses en los periodos del
   traspaso.
3. Convierte cada suma en **porciento del total del periodo**
   (`valor = valor*100/valortotal`).

**Por qué importa:** es el prorrateo de gastos indirectos (las "áreas" son los centros
de gastos indirectos: administración, mantenimiento, etc.). Junto con
`pln_AjusteTraspasoGastosInd` (que cuadra lo rebajado vs lo distribuido) y
`pln_origentraspasoarea` (que determina el origen: cuentas/subelementos/periodos),
forma el ciclo completo de distribución secundaria de costos del módulo.

**Tablas:** `pln_ConfTraspasoAreasdeGastos`, `pln_ConfTraspasoAreasPeriodo`,
`pln_ConfDestinoTraspaso`, `pln_ConfDestinoProduccion`, `pln_ConfDestinoActividad`,
`pln_DesglosePartidas`, `pln_FilaBalPartida`.

---

### 7. `dbo.pln_CalcularConsumo` — del plan de producción al plan de compras (procedure)

**Qué hace:** (`@idVersion`) calcula el **plan de compras consolidado de materiales**
de la versión: cuánto hay que comprar de cada material.

**Paso a paso:**
1. Toma los balances confirmados (estado=2) de la versión.
2. Suma por material tres fuentes de consumo: `pln_OtrosConsMaterial` (consumos
   directos), `pln_NormaConsMaterial` (norma × nivel de actividad) y los consumos ya
   declarados por las unidades en `pln_PlanCompras`.
3. Sincroniza `pln_PlanCompras` a nivel empresarial (`idunidad is null`): elimina
   materiales que ya no se consumen, inserta los nuevos; la primera vez copia las
   existencias inicial/final y el desglose por proveedor desde las unidades.
4. Recalcula por material: `Necesidad = Consumo − ExistInicio + ExistFinal`.

**Por qué importa:** es el puente entre planificar producción y planificar compras
(MRP criollo): convierte normas técnicas de consumo en necesidades de compra
consolidadas a nivel de empresa, con existencias y proveedores. La fórmula de la
necesidad es el corazón logístico del procedimiento.

**Tablas:** `pln_PlanCompras`, `pln_NormaConsMaterial`, `pln_OtrosConsMaterial`,
`pln_FilaBalMaterial`, `pln_DesgProveedor`, `pln_balance*`, `pln_Planes`.

---

### 8. `dbo.pln_RestriccionesVigentes` — el sistema de límites presupuestarios (procedure)

**Qué hace:** (`@idejercicio`, `@idunidad`, `@idalcance`, `@estado`, ...) calcula las
**restricciones (límites) vigentes**: topes de gasto que la empresa/unidad no puede
exceder, combinando modificaciones y notificaciones oficiales.

**Paso a paso:**
1. Delega en `pln_ExtraeRestriccionesGrupo`, `pln_ExtraeRestriccionesUnidad` o
   `pln_ExtraeRestriccionesEntidad` según el alcance; cada una vuelca a las tablas
   temporales globales `##Temp1`/`##Temp2` los valores de `pln_filaModificacion` y
   `pln_filaNotificacion` (con su clasificación de límite) para los conceptos que
   tienen agregación (`pln_ConceptoRestAgr`).
2. Su variante `pln_RestriccionesVigentesEjec` añade además el **ejecutado** del periodo.
3. `pln_CalcularRestriccion*` (Unidad/Entidad/general) calculan el **planificado** del
   concepto desde balances confirmados; `pln_CalcularPlanEjecConceptoRest` devuelve el
   par planificado/ejecutado; `pln_AprobadoActualConcepto` resuelve el valor aprobado a
   una fecha aplicando la última modificación/notificación anterior a esa fecha.

**Por qué importa:** es el control presupuestario en sentido estricto (el "techo" que
no se puede pasar). El diseño refleja la realidad cubana: los límites llegan por dos
vías — **modificaciones** internas y **notificaciones oficiales** (del nivel superior)
— y el sistema las fusiona por fecha y clasificación. `pln_RpteUnidadesRestricciones`
reporta quién las incumple.

**Tablas:** `pln_ConceptoRest`, `pln_ConceptoRestAgr`, `pln_Modificacion*`,
`pln_Notificacion*`, `pln_FilaModificacion`, `pln_FilaNotificacion`,
`pln_FilaModeloNotif`, `pln_ClasificacionLimite`.

---

### HALLAZGOS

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

---

## Análisis profundo: módulos GENERAL y misceláneos (gen / mb / rep / misc)

Catálogo completo: `gen-misc.json` (643 objetos: 480 procedures, 93 triggers, 67 functions, 3 views).

### 1. Familia `Formatea*` — el núcleo transversal de máscaras

**Objetos:** `FormateaCta`, `FormateaCtaERP`, `FormateaCtaSpace`, `FormateaCtro`, `FormateaCtroERP`, `FormateaCtroSpace`, `FormateaAreaERP`, `FormateaProd`, `SubelementoERP` (9 funciones).

**Qué hace paso a paso** (`FormateaCta`, la canónica): recibe una clave "plana" (ej. `110101`), lee de `con_clasificador` + `gen_formato` + `gen_mascara` el separador y la longitud de cada segmento, y reconstruye la clave insertando el separador entre segmentos (ej. `1.10.10.1`). Las variantes `*ERP` usan un algoritmo distinto (bucle por posición, con `trim`), y las `*Space` rellenan con espacios en vez de separador.

**Parámetros:** `@clavein varchar(100)` → retorna `varchar(100)` formateado.

**Tablas que toca:** `con_clasificador`, `gen_formato`, `gen_mascara` (+ `cos_clasificador` para centros).

**Por qué importa:** es LA convención de presentación de códigos del ERP. Cuentas, centros de costo, áreas, productos y subelementos se guardan sin formato y se muestran formateados; toda la reportería y la UI dependen de estas funciones. Hay dos implementaciones paralelas (`FormateaCta` vs `FormateaCtaERP`) que hacen lo mismo con distinto algoritmo: señal de que el "ERP" (probablemente la capa nueva/web) reimplementó el formateo en vez de reutilizarlo.

### 2. `subroleTieneAcceso` — seguridad por roles (con trampa)

**Qué hace:** recibe `@usuario int, @role sysname`; crea `#tmprole`, y debería llenarla con `sp_helprolemember @role` para luego cruzar `gen_nivelacceso` → `gen_usuariopermiso` y devolver los `idunidad` a los que el usuario accede con ese rol.

**El detalle:** la línea `--insert #tmprole exec sp_helprolemember @role` está **comentada**. Con la tabla temporal vacía, el `SELECT` final siempre devuelve cero filas: la verificación de acceso por rol está desactivada en la práctica (o se movió a la app Delphi).

**Tablas:** `gen_nivelacceso`, `gen_usuariopermiso`.

**Por qué importa:** es el punto donde el control de acceso a nivel de BD fue "apagado" sin borrar el procedimiento. Cualquiera que audite permisos debe saber que este proc hoy no filtra nada.

### 3. `gen_oprMasterKey` — la llave maestra de SQL Server

**Qué hace paso a paso:** según `@opr`: 0 = `CREATE MASTER KEY ENCRYPTION BY PASSWORD` en `master`; 1 = `BACKUP MASTER KEY TO FILE`; 2 = `RESTORE`; 3 = cambio; 4 = drop. Todo vía `EXEC()` dinámico con la contraseña en texto claro como parámetro.

**Por qué importa:** revela que Versat usa cifrado a nivel de BD (Service Master Key / Database Master Key), coherente con que todos los objetos estén `WITH ENCRYPTION` y con columnas `varbinary` de claves en `sys_register`. Es infraestructura de instalación, no de operación diaria.

### 4. `opt_CargaInicial` — el motor de "optimización" (tablas precalculadas)

**Qué hace paso a paso:** borra y reconstruye ~20 tablas `opt_*` agregando los comprobantes **asentados** (`con_comprobanteoperacion.idestado = 5`): débito/crédito por cuenta, centro, subelemento, partida y elemento de gasto, por período y unidad; duplica todo el cálculo para moneda original (`*MO`, vía `con_comprobanteMO`); y llena `opt_cuenta_PeriodoOK` / `opt_centro_sub_PeriodoOK` con los pases en estados 3–4 (no asentados pero válidos).

**Tablas que toca (lectura):** `con_comprobanteoperacion`, `con_pase`, `con_comprobante`, `con_registroanexo`, `cos_registrogasto`, `cos_pasecentro`, `cos_pasesubelemento`, `cos_subelementogasto`, `cos_partida`, `cos_elementogasto`, `gen_periodo`, `gen_ejercicio`. **(Escritura):** `opt_cuenta_periodo`, `opt_centro_periodo`, `opt_cuenta_centro_periodo`, `opt_cuenta_centro_sub_periodo`, `opt_cuenta_sub_periodo`, `opt_cuenta_partida_periodo`, `opt_cuenta_elemento_periodo`, `opt_subelemento_periodo`, `opt_elemento_periodo`, `opt_partida_periodo` (+ variantes `MO`) y `opt_*_PeriodoOK`.

**Por qué importa:** es el corazón del rendimiento de reportes: los 169 `rep_*` leen estas tablas agregadas en vez de escanear millones de pases. `opt_ActualizarOptimizacion` + `opt_crearJob` (job de SQL Agent) mantienen el refresco. Los triggers `OPT_ins/upd/del_*` sincronizan los pases con estas tablas al momento.

### 5. `gen_OprPaquete` / `gen_PaquetesnoConfirmados` — sincronización entre unidades

**Qué hace paso a paso:** `gen_OprPaquete` (`@idOp`: 0 inserta, 1 actualiza, otro elimina) crea un paquete en `gen_paquete` con numeración automática `max(NroPaquete)+1` por tipo y unidad, excluyendo los ya recibidos (`gen_PaqueteRecibido`). `gen_PaquetesnoConfirmados` y `gen_ListaPaquetes` listan paquetes por estado (6/9 = por procesar, 5 = por confirmar). `gen_PaqueteAnterior` da el anterior de la secuencia (control de orden de aplicación).

**Tablas:** `gen_paquete`, `gen_PaqueteTipo`, `gen_PaqueteRecibido`.

**Por qué importa:** es el mecanismo de **replicación offline entre unidades contables**: se generan paquetes, se transportan (probablemente en archivos) y la unidad receptora los procesa y confirma. Diseño de ERP distribuido pre-siempre-conectado.

### 6. Consecutivos: `Log_Consecutivo`, `GetDocsRecCode`, `Nom_GetDocsCode`

**`Log_Consecutivo`** (función): arma un consecutivo compuesto a partir de una plantilla en `log_configgeneral.consecutivo`: cada carácter `P`/`D`/`I`/`M` se sustituye por el consecutivo de proyecto/departamento/tipo-solicitud/modo-expedición; el resto se copia literal. Numeración configurable por máscara.

**`GetDocsRecCode`** (procedure): calcula `MAX(cast(str_codigo as int))+1` sobre `nom_documento` (tipos 7 y 14) del año del `fechaprocesamiento` de la unidad; si no hay, hereda la longitud del año anterior. `Nom_GetDocsCode`, `Nom_GetPreDocsCode`, `Nom_GetAdjustDocsCode` hacen lo mismo para documentos, predocumentos y ajustes de nómina.

**Por qué importa:** dos filosofías conviven: consecutivos por plantilla (logística) y `MAX+1` por año/unidad (nómina, facturas vía trigger `numero_fac_factura`). El patrón `MAX+1` sin bloqueo es propenso a duplicados bajo concurrencia; la numeración "oficial" la imponen los triggers `*_numero_documento` al insertar.

### 7. `sys_oprregeister` / `sys_isregeister` — licenciamiento

**Qué hace:** `sys_oprregeister` hace `MERGE` en `sys_register` (`idsubsistema`, `keyreg`, `parameter`, `register` como `varbinary(max)`): instala/actualiza la licencia de cada subsistema. `sys_isregeister` verifica el registro y, de paso, detecta la instalación buscando en `sysSecurity` la traza de actualización "a la version: 2.10" y "Compilacion 220917". `sys_versatsystem` desactiva las trazas de SQL Server del sistema.

**Por qué importa:** confirma el modelo comercial: licencia por subsistema con clave binaria, versión 2.10.0.0 compilación 220917 (17-sep-2022). La auditoría de seguridad (`syssecurity`, tabla temporal con `FOR SYSTEM_TIME`) es inmutable por diseño: los triggers `wdu_syssecurity_Update/Delete` hacen `ROLLBACK` a cualquier intento de modificar o borrar trazas.

### 8. Motor de reportes `rep_*`: el "report builder" de talones

**Qué hace:** ~40 procedimientos `rep_Sel*/rep_Opr*` implementan un CRUD genérico (`@iddb out, @idOp`: 0=alta, 1=modifica, otro=elimina) sobre el metamodelo de reportes: `rep_talon` (plantilla) → `rep_filatalon`/`rep_columnatalon` → `rep_celdacalculada`, `rep_expresion`, `rep_validacion`. Los ~120 restantes son motores de cálculo: `rep_OperacionCuenta*` agregan saldos por cuenta/centro/elemento/partida/subelemento en período/ejercicio/rango; `rep_Plan*`/`rep_Real*`/`rep_Saldo*` comparan plan vs real; `rep_Vac_*`, `rep_Compras*`, `rep_Tasa_salarial` son reportes específicos.

**Tablas núcleo:** `gen_unidadcontable`, `gen_grupounidad`, `gen_unidadagrupada`, `gen_periodo`, `gen_ejercicio`, `cos_centro`, `cos_subelementogasto`, `pln_MyCentros`, `pln_MyCuentas`, `pln_Indicador`, `opt_centro_sub_periodoOK` (lee los agregados precalculados).

**Por qué importa:** es un generador de reportes **definido por datos** (talones), no reportes hardcodeados: el usuario arma filas/columnas/expresiones y el motor las evalúa. Patrón típico de ERPs que necesitan cientos de formatos oficiales sin recompilar.

---

## HALLAZGOS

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

---
