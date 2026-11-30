# Procedimientos clave — Módulo COSTOS Y PROCESOS (cos_*, prd_*, pdv_*)

Análisis profundo de los 8 procedimientos más importantes del módulo, con
parámetros, flujo paso a paso, tablas que tocan y por qué importan.
Inventario completo: `cos.json` (138 objetos catalogados).

Convención rápida: `cos_ac_*` = submódulo **Ajuste de Cierre** (cierre mensual
de producción en proceso: producción equivalente, costo unitario, existencias,
ajustes/cancelaciones, destinos). `cos_*` sin `ac` = contabilidad de costos
general (centros, subelementos, traspasos, reportes).

---

## 1. dbo.cos_registrogasto_asentar — el motor que convierte gasto en saldo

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

## 2. dbo.cos_cierrecuentasproc — cierre de ejercicio de las cuentas de proceso (700)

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

## 3. dbo.cos_ac_CostoUnitarioProducto — cálculo del costo unitario por producción equivalente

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

## 4. dbo.cos_costoventas (+ dbo.cos_costoventaspartidas) — el costo de ventas (810)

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

## 5. dbo.cos_operaciones — reporte base de operaciones de costos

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

## 6. dbo.cos_estadodeproceso — el pivote "estado del proceso"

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

## 7. dbo.cos_ins_traspaso (+ dbo.cos_traspasoelementopuro) — reglas de los traspasos entre centros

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

## 8. dbo.cos_ac_CierreProceso — saldos de cuentas de proceso para el cierre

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

## HALLAZGOS

### Convenciones de nombres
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

### Tablas núcleo del módulo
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

### Lógica que confirma o completa conocimiento previo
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
