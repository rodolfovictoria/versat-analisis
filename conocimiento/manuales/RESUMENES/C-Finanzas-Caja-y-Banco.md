# C — Finanzas, Caja y Banco (Versat-Sarasola 2.10) — Resumen del manual

> Fuente: `8-4-Manuales-Versat_2.10.0-Finanzas-MC-.pdf`, 179 páginas, actualizado noviembre de 2023
> (actualización de contenidos hasta septiembre de 2023; origen wiki de Datazúcar, última
> actualización 15/09/2023). Resumen redactado con palabras propias; solo se reproducen
> nombres exactos de opciones, vistas y códigos cuando son imprescindibles para identificarlos.
> Comparación con la ayuda vieja: ver `../_partes/DIF-C.md`.

## 0. Propósito del módulo

Finanzas, Caja y Banco es uno de los subsistemas básicos de Versat-Sarasola. Su trabajo
central es procesar documentos primarios (cobros, pagos, obligaciones) a partir de
**conceptos de contrapartida definidos por el usuario**, de modo que la actividad
económico-financiera de la entidad quede modelada y contabilizada de forma automática
y transparente: el usuario registra el documento y el sistema genera los asientos.

Se organiza en **seis actividades** (separación pensada para el control interno: distintas
personas/funciones no mezclan tareas):

1. **Banco** — cuentas bancarias, estados de cuenta, talonarios de instrumentos de pago,
   ingresos/egresos bancarios, flujo de caja.
2. **Caja** — fondos de efectivo, arqueos, reembolsos, recibos de ingreso, anticipos,
   control de medios técnicos.
3. **Financiamiento** — entrada, envío y estado del financiamiento presupuestario.
4. **Cobros y Pagos** — obligaciones de cobro/pago, cobros, pagos y operaciones anticipadas.
5. **Créditos Bancarios** — créditos solicitados y otorgados, remesas, intereses.
6. **Otras Operaciones Financieras** — cobros, pagos y obligaciones fuera de las
   actividades básicas (p. ej. con el presupuesto del Estado).

**Interrelación con otros subsistemas:** Finanzas tributa sus operaciones a Contabilidad
en forma de comprobantes, y recibe obligaciones generadas por Inventarios, Activos Fijos,
Facturación y Nóminas.

**Moneda:** trabaja en multimoneda (moneda contable única —en Cuba, el CUP— más otras
monedas como USD o EUR, cada una con su tasa de cambio actualizable). Los mecanismos de
la antigua dualidad monetaria ya no se usan tras la eliminación del CUC. El sistema valúa
permanentemente medios monetarios, obligaciones y adeudos, y permite medir el efecto de
la fluctuación cambiaria en los resultados.

**Acceso:** los permisos se definen en el subsistema de Configuración. Solo el rol de
Especialista Principal trabaja en todas las funciones y opciones; el resto opera según su
rol. Se trabaja a nivel empresarial (consultas consolidadas) o a nivel de Unidad Contable
(operación real: crear/modificar documentos solo como Unidad Contable, no como empresa).
Requisitos técnicos, instalación, registro y prórroga se remiten al manual de Configuración.

**Flujo de trabajo general:** primero se definen parámetros en Sistema → Configuración,
después se elige la actividad en la barra de actividades y luego la vista en la barra de
vistas. Casi todas las vistas de documentos comparten el mismo patrón: se ven por defecto
los documentos del día de procesamiento, y se puede filtrar por intervalo o ver todos los
procesados hasta la fecha.

---

## CAPÍTULO I — Estructura del subsistema

### 1.1.1 Actividad Banco

#### Vista Cuentas Bancarias
Datos básicos de cada cuenta: número legal en la sucursal, nombre, moneda, tasa vigente
al crearla, sucursal, fecha de apertura, saldo en moneda original y saldo en moneda contable.

**Crear una cuenta (solo a nivel de Unidad Contable):** botón Nuevo, clic derecho →
Nuevo, o F2. En el diálogo se teclea número, nombre y fecha de apertura; se eligen
sucursal y moneda (la tasa se toma de la del día). Cada cuenta tiene **al menos un fondo**
(p. ej. operaciones corrientes, inversiones, ANIR): al fondo se le asocia una única
cuenta contable de último nivel (sin niveles de análisis o desglose debajo). Si se reutiliza
una cuenta contable ya asociada a un fondo de la misma cuenta bancaria, el fondo nuevo
nace con saldo cero. Se marcan además las **Unidades usuarias** (unidades que registrarán
afectaciones sobre esa cuenta).

**Reglas duras:**
- No se puede modificar ni eliminar una cuenta bancaria (ni una unidad usuaria) si ya
  tiene operaciones registradas. Para cambiar la cuenta contable por error o directiva,
  hay que crear un comprobante que transfiera el saldo de la cuenta vieja a la nueva.
- Modificar: doble clic, Editar o F3. Eliminar: Eliminar o F5. Activar: solo si la cuenta
  está inactiva. «Ver Todos» muestra activas e inactivas.

**Otras opciones de la vista:** Conciliación Bancaria (saldo según banco del último
estado procesado vs. saldo según libro, con documentos en tránsito; muestra código y
nombre del deudor/acreedor cuando el documento está asociado a un trabajador);
Mostrar cambio de cuentas (reporte de si cambió la cuenta contable asociada);
Mostrar Valuaciones (valuaciones por fluctuación cambiaria, calculadas en cada cierre
diario si las tasas están actualizadas); Imprimir (listado de cuentas; a nivel de empresa
y de unidad; permite imprimir conciliaciones seleccionadas).

**Fichas inferiores de la vista:**
- *Fondos de Banco:* subcuentas de la cuenta y origen/destino conceptual del efectivo.
  Desde aquí, con clic derecho, se hace el cambio de cuenta a nivel de fondo.
- *Estados de Cuenta:* ver abajo.
- *Operaciones efectuadas:* documentos cargados en estados de cuenta (número, tipo,
  descripción, débito/crédito, fecha, tipo de operación); por defecto los del día.
- *Disponibilidad de efectivo:* fecha y número del documento que origina cada entrada o
  salida y saldo resultante.
- *Asientos contables de contrapartida:* documento origen y cuenta usada en la
  contrapartida del asiento.

#### Estados de Cuenta (ficha de Cuentas Bancarias)
En esta versión el procesamiento y la consulta de estados de cuenta se hacen desde esta
ficha (no en otro lugar). Se pueden ver todos hasta la fecha, los de un intervalo o los
del día/mes, ordenados por fecha descendente. Solo se habilita a nivel de Unidad Contable.
Columnas: número, fecha, saldo inicial, saldo final, marcas de conciliado (saldo final
coincide con el calculado por el sistema), con diferencia (no coincide, por error de
edición en el documento del banco) y con correcciones (correcciones de diferencias
anteriores), número de cuenta y unidad.

**Crear un estado de cuenta:** Nuevo (barra o clic derecho). Atributos: cuenta bancaria,
número propuesto por el sistema, fecha (un solo estado por día: no se admiten dos con la
misma fecha), saldo inicial (solo editable en el primer estado; después se toma del saldo
final del anterior), débitos y créditos (sumas de las operaciones asociadas), saldo final
tecleado según el documento del banco (suma de control para la conciliación).

**Diferencias y correcciones con el banco:** si el estado del banco trae errores de
edición o débitos/créditos equivocados, no se altera el saldo de las operaciones cargadas:
se declara una diferencia (débito si el saldo del banco es inferior al del sistema;
crédito si es superior) con su descripción, y las correcciones posteriores (incluso
parciales) se introducen con «Nueva Corrección» y se pueden modificar en el estado actual.
El reporte del estado muestra la diferencia declarada.

**Cargar operaciones:** en el recuadro de operaciones se listan las generadas por el
sistema (cheques nominativos emitidos, pagos automáticos, transferencias, etc.); se
marcan con barra espaciadora o F2 y se eliminan con F5. Ojo: las operaciones marcadas no
se adicionan al estado hasta pulsar Aceptar; si se cierra la lista sin aceptarlo, quedan
marcadas pero no adicionadas y habrá error al validar. Tras guardar las operaciones se
activa el botón para imprimir la conciliación.

**Conciliar (opción Validar):** comprueba la fórmula
saldo final = saldo inicial + créditos − débitos ± diferencias con el banco ± correcciones.
El método compara el saldo ajustado según libro con el saldo ajustado según banco:
se parte de que todo lo que el banco muestra debe estar registrado en libros, y las
operaciones en tránsito son las no marcadas en el estado. Se recomienda consultar e
imprimir la conciliación al cierre de cada día. Causas típicas de descuadre: operaciones
notificadas por el banco no registradas en libro, operaciones no marcadas en el estado, o
saldo final mal tecleado. Los estados y la conciliación se emiten en moneda origen.

**Modificar:** solo si no está conciliado o no es el último (Abrir o F3).
**Eliminar:** solo el último estado procesado, nunca uno intermedio (F5).
**Imprimir:** listado general o detalle del estado seleccionado con todas sus operaciones
(a nivel de empresa y de unidad).

#### Vista Gestión de Talonarios (Banco)
Registra los talonarios de instrumentos de pago adquiridos para operar las cuentas
(Nro. serie, tipo, cuenta, documento inicial y final, cantidad, hojas sin usar, estado:
Disponible / En uso / Terminado). Solo a nivel de Unidad Contable.
Crear: Nuevo o F2, eligiendo el tipo de documento y tecleando serie, fecha de adquisición,
cuenta bancaria, documento inicial y cantidad (el sistema calcula el final). Modificar:
F3 o doble clic; no se puede modificar ni eliminar un talonario en uso (eliminar: F5).
Fichas: Documentos Procesados (hojas usadas; por defecto del día, o intervalo/todos),
Documentos no Usados (hojas omitidas, que rompen la consecutividad), Documentos
Cancelados (número, causa y fecha), Documentos en Tránsito (emitidos pero aún no
cargados en ningún estado de cuenta).

#### Vistas Ingresos y Egresos (Banco)
- *Ingresos:* cobros automáticos del banco (transferencias por subsidios del presupuesto,
  remesas de créditos, pagos que liquidan obligaciones de cobro, cualquier ingreso a
  cuentas de banco).
- *Egresos:* pagos automáticos del banco (ETECSA, electricidad, agua, comisiones, etc.).
Los tipos de documento disponibles salen de la Configuración Predeterminada y se muestran
con clic derecho; se pueden habilitar otros en la configuración. En cada documento de
cobro o pago hay que reflejar la tasa de cambio vigente del día de registro.
Ambas vistas comparten el menú contextual común de cobros y pagos (crear, abrir,
cancelar, anular cancelación, duplicar, cancelar talonarios en emisión, historia contable,
búsqueda, importar, cambiar de actividad incluso tras confirmar, cambio de cuentas,
valuaciones, imprimir documento y contabilización, transferencia entre fondos).

**Compra y Venta de Moneda (desde Banco):** documentos para registrar un cambio de moneda
cuando se eroga desde un fondo en una moneda y hay que pagar en otra (compra), o cuando
entra efectivo en una moneda a un fondo que opera en otra (venta). Se declara la cantidad
de la otra moneda y la tasa del día; el importe a comprar debe coincidir con el de la
contrapartida, y el importe en cuenta bancaria es el debitado/acreditado según el estado
de cuenta, afectado por la tasa. Si la tasa favorece a la otra moneda se declara una
cuenta de gasto financiero (en la compra, a diferencia de la venta, no se declara cuenta
de gasto para el resultado de la venta). Se habilitan solo si están previamente
configurados.

#### Transferencia entre Fondos (todas las actividades de cobros y pagos)
Opción del menú Documento o del menú contextual (en Banco/Caja desde la vista Egresos;
en Financiamiento desde Entrada de Financiamiento, donde genera dos documentos de pago:
uno disminuye el fondo origen y otro incrementa el destino). Genera automáticamente:
- un documento de «Otros Pagos» si los fondos son del mismo tipo y misma moneda;
- un documento de «Compra de Moneda» si son del mismo tipo pero distinta moneda.
Los documentos resultantes se identifican como OP-XXX (Otros Pagos) o CMON-XXX (Compra
de Moneda) y aparecen en las vistas de Egreso.
Regla de invocación: si el origen es una cuenta bancaria, se invoca desde Banco (destino:
caja u otro fondo de banco); si el origen es un fondo de caja, desde Caja (destino: caja
u otro fondo de banco). Causas típicas: canje de moneda, extracción sin cheque nominativo,
asignación o ampliación de fondo fijo, fondo para cambio, extracción para salario, y otras
transferencias que NO sean reembolso de fondos fijos ni operaciones de Financiamiento.
Requisito previo: que existan en Codificadores → Conceptos de Contrapartida los conceptos
necesarios y estén definidos los Tipos de transferencia de fondos. Para entrada de
efectivo banco→caja o caja→banco se usan los conceptos de entrada de efectivo por
transferencia; el concepto Origen refleja la operación concebida en el destino, y cuando
los fondos son de distinto tipo hay que especificar también el concepto Destino.
Pasos: marcar fondo origen y destino, teclear el monto (si hay distinta moneda, importe
en moneda origen y su equivalente en destino según la tasa de la sucursal), descripción y
Aceptar.

#### Vista Flujo de Caja
Herramienta de programación de disponibilidades por período. Premisas: tener talones
definidos (tantos como se necesiten, sobre todo en tesorerías), cada fila configurada
según su tipo, y cada talón relacionado con una cuenta bancaria según su subordinación.
**Diseño del talón:** clic derecho → nuevo talón (número y descripción); luego filas
(F2 o botón) con número, descripción y uno de 6 tipos:
- *Título:* encabeza un grupo de filas cuya suma da un total; puede referenciarse desde
  una fila calculada.
- *Agregada:* se configura con conceptos de contrapartida.
- *Calculada:* se compone con operaciones aritméticas sobre otras filas.
- *Editada:* importes tecleados directamente por el usuario.
- *Saldo Inicio:* se define una sola vez al comenzar el ejercicio, o se calcula
  automáticamente como suma algebraica de entradas y salidas.
- *Saldo Final:* se transfiere automáticamente como saldo inicial del período siguiente.
En general las filas de entradas son editadas y las de salidas, de conceptos de egreso.
**Cálculo:** Nuevo Flujo de Caja Plan → Nuevo Flujo (número, descripción, cuenta bancaria,
ejercicio, talón, subordinación asumida del talón). Se capturan las filas editadas y de
inicio y se calcula: se actualizan las filas asociadas a conceptos de ingresos con los
valores de los presupuestos capturados en cada entidad. Los resultados se pueden modificar
según el tipo de fila, incluso ajustando las distribuciones mensuales de los presupuestos
para buscar disponibilidad. Las variantes de programación se conservan como historia del
ejercicio para consulta y análisis.

### 1.1.2 Actividad Caja

#### Vista Fondos de Caja (solo Unidad Contable)
Datos: código, nombre (se sugiere anteponer las siglas de la moneda), moneda, fecha de
apertura, saldo (en moneda original y en moneda contable, aplicando tasa), cuenta contable.
Crear: Nuevo o F2. La cuenta contable debe ser de último nivel. Si se marca **Reembolso**,
se habilita el panel de Límite Aprobado, fecha de aprobación y descripción, y eso implica:
reembolsar con la contrapartida de Reembolso (no con la de Fondo de Caja, que solo se usa
para modificar el límite aprobado y en la liquidación automática de anticipos); un arqueo
con reglas propias (el límite aprobado entra en el cuadre); disponibilidad solo para
fondos reembolsables en los documentos «Modelo de dieta» y «Modelo de pago menor»; página
«Reembolso» solo en fondos reembolsables; y en el tipo de contrapartida Reembolso solo
aparecen fondos reembolsables.
**Crear un fondo nuevo tras haber iniciado procesamiento:** crear la cuenta/subcuenta en
el clasificador de Contabilidad; asentar un comprobante en Contabilidad debitando la
cuenta de caja por el límite aprobado y acreditando una transitoria; terminar y asentar
el comprobante para que Finanzas reconozca el saldo; crear el fondo fijo en Caja; y dar
el documento de extracción usando un concepto de contrapartida de tipo cuenta contable
con la misma transitoria, para dejarla en cero (no puede quedar con saldo).
Eliminar (F5) y modificar (doble clic/Abrir/F3): prohibidos si ya hay operaciones; para
cambiar la cuenta contable, comprobante de transferencia de saldo. Activar solo si está
inactivo. Otras opciones: Cambio de cuenta, Mostrar cambio de cuenta, Mostrar Valuaciones
(valuación diaria en el cierre, con tasas actualizadas), Historia del Límite Aprobado,
Imprimir (empresa y unidad).
**Fichas:** Unidades usuarias (la propietaria aparece por defecto; no se puede modificar
ni eliminar una usuaria con operaciones); Operaciones efectuadas (día, intervalo o todas);
Documentos por depositar (solo fondos tipo Depósito); Movimientos (efectivo en documentos
pendiente de depositar en banco/sucursal); Arqueos; Asientos de contrapartida; Reembolso
(solo fondos reembolsables o de depósito, según el caso).

#### Arqueos del fondo
Conteo, por fondo independiente, del efectivo y/o documentos de valor que no son efectivo
en caja. Para fondos fijos el límite aprobado debe estar bien definido porque entra en el
cuadre. Validaciones: documentos de valor pendientes a reembolsar = suma de documentos
procesados en el sistema; límite aprobado = efectivo + documentos de valor; efectivo
contado = saldo del fondo (si hay diferencia, al confirmar se genera automáticamente un
documento de ajuste: «Otros Cobros» u «Otros Pagos» con los conceptos de faltante o
sobrante configurados). Pueden aparecer diferencias «ficticias» por cancelación de un
reembolso: hay una opción para ver los documentos asociados a un reembolso cancelado.
**Pasos:** actividad Caja → Fondos de Caja → ficha Arqueos → nuevo arqueo; desglosar el
efectivo contado en billetes y monedas de cada tipo y, en fondos fijos, el monto de
documentos de valor contados pendientes a reembolsar; marcar si corresponde al cierre de
mes (se recomienda arquear al cierre de cada mes y del año). **Reglas:** no más de un
arqueo por día; solo se elimina un arqueo en estado Edición (no confirmado); con la
calculadora se comprueba; Guardar deja el arqueo en edición y activa Confirmar; si no
está confirmado se imprime un formato preliminar de consulta, y confirmado, el formato
oficial para archivar. También se puede consultar la lista de documentos que conforman el
monto contado por el sistema y los cheques de reembolsos previamente cancelados.

#### Reembolso de Efectivo (fondos fijos)
La página muestra los egresos pendientes a reembolsar del fondo fijo (dietas y otros
anticipos liquidados; NO anticipos pendientes a liquidar) y permite generar el reembolso
con el asistente: se marcan los egresos (Shift+flecha o Ctrl+clic), se invoca el asistente
y se completan número consecutivo del reembolso, actividad donde se mostrará el documento
de pago (por defecto Banco), tipo de instrumento (por lo general cheque; no recomendable
si la extracción es en moneda distinta a la del fondo fijo), concepto de contrapartida,
cuenta bancaria y subcuenta/fondo (típicamente operaciones corrientes). Al aceptar se
muestra el documento (típicamente Cheque Nominativo Emitido) para completar número,
beneficiario y descripción (imprescindible para el comprobante). El asiento típico es
crédito a banco y débito a la subcuenta de efectivo en caja. En «Reembolsos Realizados»
se consultan e imprimen los reembolsos efectuados (la fecha se toma del documento de pago).
Recordatorio clave: un fondo reembolsable es un fondo fijo con límite aprobado, y su
reembolso solo se hace con contrapartida tipo Reembolso, nunca con Fondo de Caja.

#### Vista Gestión de Talonarios (Caja) — Recibos de Ingreso
Consecutivo de recibos de ingreso foliados por el área contable. El consecutivo se inicia
cada año: en cada apertura anual hay que declarar uno nuevo (o más, si se agotan los
existentes). Datos: serie, tipo, documento inicial/final, cantidad, sin usar, estado
(Disponible / En uso / Terminado). Crear: Nuevo o F2 (serie, fecha, documento inicial,
cantidad; el final se calcula solo). Modificar: F3 o doble clic (prohibido en uso).
Imprimir: listado con estado y hojas (empresa y unidad; Ctrl+P). Eliminar: F5 (prohibido
en uso). Fichas: Procesados (por defecto del día), no Usados (omisiones que violan la
consecutividad), Cancelados (número, causa, fecha), por Depositar (emitidos sin cargar
en ningún estado de cuenta).

#### Vistas Ingresos en Efectivo y Egresos en Efectivo (Caja)
- *Ingresos en efectivo:* efectivo recibido por caja chica (comedores y merenderos, venta
  a trabajadores, cobro de facturas en efectivo, cheques recibidos). Documentos: Recibo de
  Ingreso y Cheque Recibido (este último solo si se configuró que los cheques recibidos
  entran por caja y no directo a banco).
- *Egresos en efectivo:* salidas de caja chica (depósitos al banco, pago de facturas en
  efectivo). Documentos básicos: Modelo de Depósito y Otros Pagos.
Ambas son vistas de cobros y pagos (información y menú comunes, incluida la transferencia
entre fondos). Los tipos de documento se habilitan en el diálogo de Documentos de Cobros
y Pagos de la configuración.
**Anticipos a Justificar desde Egresos:** se generan desde esta vista y se muestran en la
vista Anticipos: se elige el trabajador (se puede agregar desde la lista), el fondo de
caja, se marca que el vale es para anticipo, la fecha tope de liquidación es obligatoria,
y se completan los demás datos. Fecha de emisión = día de entrega del efectivo; fecha de
vencimiento = fecha prevista de liquidación.

#### Vista Anticipos
Muestra todos los anticipos otorgados de todas las Unidades Contables, con su estado
(pendiente a liquidar, liquidado, cancelado, no utilizado, reembolsado) e importes
(anticipo, utilizado, devuelto, a entregar), área, trabajador, fechas, número de documento
(Modelo de dieta o Pago menor), unidad y moneda. Al abrir la vista se muestran por defecto
los pendientes a liquidar; las opciones se habilitan según el estado seleccionado.
Opciones: Abrir Documento (el modelo de dieta o pago menor origen); Liquidar (genera
automáticamente un Modelo de liquidación de anticipo); Anular Liquidación (revierte la
liquidación, deja el anticipo pendiente y registra la operación como Cancelación en la
historia); Liquidar (No utilizadas) (marca como liquidado un anticipo no utilizado,
revirtiendo su asiento; pasa a «Cancelado No utilizado»); Anular Liquidación (No
utilizadas) (revierte y deja pendiente). Filtros: pendientes, liquidadas, reembolsados,
liquidadas no utilizadas, de dieta, otros anticipos, vencidos, no vencidos; y en el menú
Consultas: por trabajador, por moneda, por área, mostrar/ocultar pendientes, liquidados,
reintegrados sin utilizar, reembolsados, y rango de fechas (filtros combinables).
**Historia de la liquidación:** relación de modelos de liquidación generados (normalmente
uno; más si hubo anulaciones y nuevas liquidaciones); doble clic abre el modelo para
auditar. Impresiones: listado de control de anticipos, documento de anticipo para firmar
y documento de liquidación para firmar.
**Consultas asociadas:** Control de Anticipos a Justificar (desde los vales de egreso por
«Anticipo a Justificar»); Vencimiento de los Anticipos (días vencidos o en término,
liquidados o pendientes); Asignación de Dietas (dietas otorgadas, anticipadas o gastadas
sin anticipo, desde todos los Modelos de Dieta); Liquidaciones de Anticipo (liquidados,
de dieta u otros, usados o no); Submayor de Anticipo (por cuenta y receptor).
**Regla de configuración de anticipos:** si el control de anticipos se lleva en Finanzas
desde los documentos primarios (Modelo de dieta, Modelo de pago menor), NO se configuran
las cuentas de anticipo en conceptos de contrapartida de tipo cuenta contable: se crean
conceptos nuevos o se usan los predeterminados con tipo de contrapartida ANTICIPO.
Además: las cuentas de anticipo no deben tener aperturas a nivel de análisis, ni saldo en
la carga inicial de las nuevas funcionalidades de caja.

#### Vista Control de Medios Técnicos
Control estricto de documentos por su valor o importancia (medios técnicos). Panel
superior: listado de medios con disponibilidad en valor y rangos; panel inferior: dos
pestañas con movimientos de entrada y salida, con opciones de crear, modificar, eliminar,
confirmar e imprimir. Los movimientos transitan por Edición (se pueden eliminar,
modificar y confirmar) y Confirmado (sin operaciones posibles). Reglas: por cada tipo de
medio solo puede haber un documento en edición (de entrada o de salida), y no se pueden
dejar movimientos en edición cuando el subsistema cambia de fecha. El comportamiento de
crear/modificar depende de si el medio tiene numeración por hoja (varios documentos por
hoja) o por documento. Entradas y salidas se imprimen para revisión y firma, y en el menú
Consultas están el reporte de disponibilidad y el submayor de medios técnicos.

### 1.1.3 Actividad Financiamiento
Registra la entrada de efectivo para financiar a la entidad (gastos del período o
anticipado para el próximo año), por transferencias bancarias; contempla ajustes
autorizados por la instancia superior y otras fuentes. Los recursos tienen un destino
específico (gastos corrientes o inversiones) y el total no debe superar la necesidad de
efectivo aprobada según el plan de pago; el sistema lo controla al registrar.
**Vista Estado Financiamiento Recibido (solo informativa):** consulta hasta la fecha
deseada, en la moneda del presupuesto: presupuesto aprobado, plan/programación de pago,
total financiado según plan (año en curso + anticipado del año anterior), total según
real, fluctuación (real vs. plan), % recibido, anticipado del año anterior, ajustes
autorizados (disminución: traspaso entre gastos corrientes e inversiones o viceversa),
recursos comprometidos (cuentas por pagar asociadas), recursos pagados, financiamiento
disponible (= financiado real − (ajustes + comprometidos − pagados)), por recibir para
el año (plan − financiado según plan), efectivo en cuenta, diferencias por valuación,
financiamiento anticipado (para el próximo año), recursos sobrantes a fin de año
(= efectivo en cuenta − (comprometidos + anticipado)), y efectivo por cobrar (IVA por
cobrar y pagos a cuentas de terceros pendientes de recuperar).
**Entrada de Financiamiento:** registra montos recibidos, procedencia, cuenta de banco
y equivalencia con el presupuesto aprobado. Documento a usar según el caso:
- transferencia bancaria y misma moneda que la cuenta → Cobro Automático;
- transferencia bancaria y distinta moneda → Venta de Moneda;
- efectivo por correos diplomáticos y misma moneda que el fondo de caja → Otros Cobros;
- efectivo por correos diplomáticos y distinta moneda → Venta de Moneda.
**Ajuste de Financiamiento:** traspaso entre fondos de operaciones corrientes e
inversiones mediante Transferencia entre fondos (menú Documentos). Además, en la vista
hay informes vía menú Reporte, y la actividad de Financiamiento tiene vista de Envío de
Financiamiento (envío de recursos para ejecutar el presupuesto) y Estado Financiamiento
Enviado.

### 1.1.4 Actividad Cobros y Pagos
Muestra y liquida cuentas por pagar/cobrar creadas en la propia actividad; registra cobros
o pagos automáticos y liquidaciones hacia otras cuentas (p. ej. faltantes y sobrantes en
investigación). Los documentos de cuentas por pagar/cobrar pueden generarse desde otros
subsistemas o no.
**Operaciones anticipadas:** un pago/cobro es anticipado cuando su documento tiene como
contrapartida al menos un concepto de tipo Operación anticipada. Casos: instrumento de
pago amparado por prefactura, conduce u otro justificante; instrumento emitido/recibido
por una factura cuya obligación aún no se registró en Finanzas; descuento bancario de una
letra de cambio antes del vencimiento. Toda operación anticipada debe liquidarse.
Para que un cobro/pago sea anticipado basta crear el documento en una vista de Cobros y
Pagos con un concepto de contrapartida de tipo Operaciones Anticipadas (definido en
Codificadores o generado por la Configuración Predeterminada). Las anticipadas se ven en
la vista donde se generaron y también en Cobros Anticipados / Pagos Anticipados.
**Vistas Cobros Anticipados y Pagos Anticipados:** por defecto muestran las de todas las
unidades; para una unidad, clic en el panel izquierdo de Unidades. Columnas: entidad,
fecha, referencia (documento que ampara la operación), importe, liquidado, moneda, cuenta,
documento y actividad. Opciones: Abrir Documento; Liquidar (total o parcial, eligiendo
en el diálogo obligaciones por factura o letras de cambio pendientes; se marca con barra
espaciadora, doble clic o casilla, y se edita el importe —por defecto el mínimo entre lo
pendiente y el documento elegido—; solo mientras no esté totalmente liquidada);
Liquidaciones (ver los documentos que liquidaron la anticipada y anular una liquidación
incorrecta marcando el documento y pulsando Anular; genera asientos); Filtrar por
(entidad, cuenta, moneda nacional, pendientes, liquidadas, rango de fecha); totales de
importe, liquidados y pendientes.
**Liquidar una anticipada, variantes:** (a) emitiendo un Documento de liquidación (requiere
un concepto de contrapartida de tipo Liquidación de Operaciones anticipadas, configurado
para la actividad y el documento; puede usarse el generado automáticamente); (b) con la
opción Liquidar de la vista de anticipadas.
**Vistas Cobros y Pagos:** entradas de efectivo por ventas (básicamente instrumentos de
pago) y salidas por compras. Solo muestran los tipos de documento habilitados para la
actividad en la configuración. Menú contextual común de cobros y pagos (incluida la
transferencia entre fondos).
**Vistas Obligaciones de Pago y de Cobro:** obligaciones por compras (facturas recibidas,
a trabajadores, etc.) y derechos de cobro por ventas (facturas emitidas, a trabajadores,
reclamaciones recibidas, etc.), agrupadas en pestañas por conceptos genéricos si así se
configuró. Por defecto se muestran las pendientes a liquidar; hay filtros por estado
(pendiente, liquidada, cancelada) y por día/rango. Menú contextual común, más importar y
exportar. **Novedad destacada:** desde el menú contextual (clic derecho → Liquidar) se
pueden liquidar obligaciones total o parcialmente, siempre que esa liquidación se haya
configurado (ver Configuración → Conceptos de Obligación).

### 1.1.5 Actividad Créditos Bancarios
**Créditos Solicitados** (para uso de la propia empresa): número, tipo de crédito, fechas
de aprobación y amortización, importe, moneda, tasa de interés (%), recibido, amortizado
y por recibir. Panel inferior Remesas: número, aprobación, amortización, importe, estado
y recibido/amortizado/por recibir por remesa. Estados de remesa: Aprobada (al crearse),
En proceso (al recibirse la confirmación del cobro), Amortizada (monto pagado por
completo), Prorrogada (vencida la fecha sin pago: se aplaza la amortización y se asigna
una tasa nueva, generalmente mayor; se puede seguir prorrogando), Vencida (tras varias
prórrogas se decide dar vencimiento y asignar nueva tasa). Prorrogar y declarar vencida
generan asientos contables. Solicitar remesa: diálogo con número, fechas e importe
propuestos (modificables solo a valores inferiores). Abrir remesa: modificable solo si
aún no se recibió. Eliminar remesa: solo si no se recibió.
Solicitar nuevo crédito: Nuevo o F2 (número propuesto, tipo, entidad —por defecto el
banco—, fechas, importe, tasa, descripción). Modificar: doble clic/Abrir/F3 (solo si no
se empezó a recibir, o si los cambios no contradicen lo registrado). Eliminar: F5 (nunca
si ya se empezó a recibir dinero). Imprimir: crédito seleccionado o listado (empresa y
unidad). Solicitar, Eliminar y Calcular intereses solo a nivel de Unidad Contable.
**Calcular intereses:** acumula los intereses de remesas recibidas o enviadas no
amortizadas, con la fórmula interés diario = importe por amortizar × tasa × 0,01 / 360.
Se consideran las operaciones posteriores al último cálculo hasta el día anterior a la
fecha de procesamiento; tras calcular, la opción se inhabilita hasta cambiar de fecha. El
saldo se registra en la cuenta configurada al efecto, y la opción solo se habilita
mientras el crédito no esté totalmente amortizado.
**Consultas de crédito:** aprobados, disponibilidad (recibido, amortizado, pendiente de
amortizar, disponible), pendientes de amortización (saldos e intereses), submayor
(detalle de operaciones).
**Créditos Otorgados** (a terceros): misma estructura, con importes enviado/amortizado/
por otorgar; la remesa otorgada pasa a En proceso cuando se comienza a pagar. Al adicionar
una remesa otorgada hay que especificar la remesa que servirá de respaldo. **Otorgar
nuevo crédito:** Nuevo o F2, con el añadido de «Crédito de respaldo» (un crédito
previamente solicitado). Mismas reglas de modificación/eliminación (nunca si ya se
enviaron remesas) e impresión.
**Vistas Pagos de Créditos y Cobros de Créditos:** vistas de cobros y pagos para amortizar
remesas pedidas (con cualquier documento de pago habilitado) y cobrar remesas solicitadas
o de créditos otorgados (generalmente Cobro Automático). Menú contextual común, incluida
la transferencia entre fondos.

### 1.1.6 Actividad Otras Operaciones Financieras
Para movimientos no asociados a las actividades básicas:
- *Otros Cobros:* otras entradas de efectivo (cualquier documento de pago habilitado).
- *Otros Pagos:* otras salidas de efectivo.
- *Otras Obligaciones de Pago:* obligaciones por conceptos no comerciales, p. ej. aportes
  al presupuesto del Estado (documento típico: Obligaciones de aporte al Presupuesto).
- *Otras Obligaciones de Cobro (derechos):* p. ej. adeudos con el presupuesto por subsidio
  a productos (documento típico: Obligaciones de adeudos con el presupuesto).
Todas son vistas de cobros y pagos o de documentos (información y opciones comunes) y
requieren habilitar los tipos de documento en el diálogo de Documentos de Obligaciones
o de Cobros y Pagos de la configuración.

---

## CAPÍTULO II — Configuración y procesamiento de documentos

### 2.1.1 Menú Sistema (opciones generales, visibles en cualquier actividad)

1. **Cambiar Unidad Contable:** elige la unidad o el nivel empresarial (unidades definidas
   en Configuración).
2. **Cambiar Fecha de Procesamiento:** define un nuevo día de trabajo (puede abrir un
   período nuevo; la primera fecha se fijó en Iniciar procesamiento). Efectos: los
   documentos sin confirmar se transfieren a la nueva fecha; se terminan los comprobantes
   en proceso según la cantidad declarada por tipo, siempre que los demás subsistemas que
   tributan obligaciones tengan fecha igual o superior; si las tasas del día no están
   actualizadas, se muestra el diálogo para mantener la tasa o introducir una nueva; se
   ejecuta la valuación de medios monetarios (Caja y Banco) y de obligaciones/adeudos
   según lo configurado; se puede retornar al día anterior solo si no se confirmaron
   documentos en la fecha actual ni se hicieron valuaciones distintas de las de Caja y
   Banco. Cada unidad define su propia fecha.
3. **Estado de operaciones:** a nivel empresarial muestra ejercicio y período actual de
   Contabilidad y Finanzas, hoja de Obligaciones (subsistemas que tributan, su fecha,
   cantidad de documentos por estado, si iniciaron procesamiento; un signo de exclamación
   ante un subsistema indica que cerró correctamente el procesamiento), hoja de Unidades
   (fecha de inicio, fecha actual, activas o no), hoja de Documentos (tipos agrupados de
   todas las unidades, por estado), botón Cerrar Período (activo solo si no se cerró
   procesamiento en Finanzas) e Imprimir. A nivel de unidad: mismas hojas de Documentos
   y Obligaciones (solo la unidad activa), más hoja Comprobación de Saldos (comparación
   Finanzas vs. Contabilidad en cuentas controladas por Finanzas); Cerrar Período
   deshabilitado; Imprimir.
4. **Imprimir:** vista previa de la vista activa (botón de barra).
5. **Exportar:** solo en Cobros y Pagos, para Cobros Anticipados, Pagos Anticipados y
   Obligaciones de Cobro y Pago.
6. **Importar:** lee ficheros de texto con el formato del sistema; la información se
   valida y se almacena. La impresión permite elegir formato de salida (Word, Excel,
   texto) y corresponde a la vista seleccionada.
7. **Codificadores:** crear/actualizar/configurar Conceptos de Contrapartida, Causas de
   Cancelación de documentos de pago, Tipos de Fondo, Tipos de Medios Técnicos, Tipos de
   Crédito, Destino de Financiamiento, Transferencia entre fondos y su configuración;
   y consultar Tipos de documentos y Tipos de contrapartidas. También se visualizan
   Entidades y Trabajadores (definidos en Configuración), y Cuentas, Centros de costo y
   Subelementos de gasto (definidos en Contabilidad). Regla de monedas en el clasificador:
   si la cuenta control es en moneda contable, sus hijos pueden ser en cualquier moneda;
   si es en moneda alternativa, sus hijos en alternativa u otra; si es en otra moneda,
   sus hijos solo en esa moneda. Solo puede declararse una moneda contable (el sistema
   avisa si se intenta otra); las demás monedas llevan tasa actualizable, y Finanzas
   exigirá tasas actualizadas al cambiar de fecha.
   - *Causas de cancelación:* diálogo «Nueva Causa de Cancelación» para los motivos por
     los que un documento de pago puede cancelarse durante su emisión o tras
     contabilizarse.
   - *Tipos de documentos y Tipos de contrapartida:* se obtienen de la Configuración
     Predeterminada.
   - *Tipos de Créditos:* para registrar créditos a otorgar o recibir.
   - *Conceptos de Contrapartida* (el corazón del módulo, ver sección propia abajo).
8. **Configuración:** parámetros generales del subsistema, por Unidad Contable (ver
   sección propia abajo). Recomendación: ejecutar antes de procesar documentos y después
   de definir los codificadores; primero la Configuración Predeterminada en cada unidad.
   El sistema prevé un modo de «Usuario Simplificado» (configuración detallada hecha por
   un Usuario Estándar; ver manual de usuario simplificado), por lo que al configurar se
   ven opciones propias de ese modo.
9. **Configuración Predeterminada:** genera automáticamente conceptos de contrapartida,
   conceptos de obligación, habilita tipos de documentos y conceptos por actividad y
   asocia tipos de comprobantes con criterios de contabilización. El botón Comprobantes
   no se activa hasta iniciar procesamiento. Se recomienda ejecutarla tras instalar y
   antes de la Carga inicial (si se ejecuta en explotación, se añade a la configuración
   existente) y antes de la opción Configuración.
10. **Salir:** retorna al entorno Versat o a Windows.

#### Conceptos de Contrapartida (Codificadores)
Un concepto de contrapartida es el otro elemento de la partida doble en el documento
primario: define la causa o razón del documento y su importe puede desglosarse según el
tipo de contrapartida en que se clasificó. El usuario crea conceptos nuevos o usa los de
la Configuración Predeterminada. Las cuentas se configuran en dos momentos: en la Carga
Inicial y una vez iniciado el procesamiento.
**Reglas:**
- Las cuentas de los conceptos se configuran a nivel de Unidad Contable.
- Solo se configuran cuentas a conceptos cuyo tipo de contrapartida es cuenta contable.
- En la Carga Inicial, los conceptos llevan cuentas transitorias (excepto Cobros y Pagos
  Anticipados, que llevan su cuenta real) y los documentos primarios de carga inicial no
  generan asientos.
- Si el concepto es de tipo Cobros y Pagos debe asociarse a un Tipo de Fondo (no ocurre
  con los de tipo obligación). La Configuración Predeterminada asigna el tipo de fondo
  automáticamente, también al actualizar desde una versión anterior; al crear un concepto
  nuevo hay que cumplir el requisito en sus propiedades.
- Un concepto se puede modificar o eliminar mientras no se haya usado como contrapartida
  de ningún documento.
- Las contrapartidas solo se usan a través de los conceptos definidos para ellas, y su uso
  es más efectivo cuando el concepto se asocia a un documento.
- Al crear un concepto hay que especificar si se usará al crear una Obligación o al
  efectuar un Cobro/Pago; el tipo de contrapartida, el documento donde se usará y la
  variación del saldo (aumento/disminución). Después, en «Configuraciones», se declara en
  qué actividad se habilita y a qué tipo de comprobante se asocia (hay una casilla para
  que confirmación, ajuste y cancelación usen el mismo tipo de comprobante).
**Conceptos predeterminados de Carga Inicial (ejemplos):** Obligaciones de Cobro Carga
Inicial (deudora transitoria de cobros y pagos), Obligaciones de Pago Carga Inicial
(acreedora transitoria), Recibos de Ingresos Carga Inicial (deudora transitoria de caja),
Cheques Emitidos en Tránsito Carga Inicial (deudora transitoria de banco), Cheques por
Depositar Carga Inicial (deudora transitoria de caja), Pagos Anticipados Carga Inicial
(cuenta real, p. ej. 146) y Cobros Anticipados Carga Inicial (cuenta real, p. ej. 430;
para pagos anticipados también 147).
**Criterios de contabilización:** por cada concepto se generan tantos criterios como
operaciones admita su tipo (p. ej. Confirmación, Ajuste y Cancelación de «Extracción de
salario»). Se crean automáticamente con la Configuración Predeterminada o al crear un
concepto nuevo, y cada criterio solo puede asociarse a un tipo de comprobante (si se
asocia, deja de aparecer en la lista). Se consultan en Procesos → Comprobantes
(incluir/buscar criterio). En un mismo tipo de comprobante pueden asociarse las tres
operaciones, o separarse (p. ej. un comprobante solo para Ajustes).
**Ejemplos del manual:** (1) ingreso por servicio prestado: concepto de obligación de
cobro, tipo cuenta contable (cuenta de ingresos), variación Aumento, actividad Cobros y
Pagos, comprobante «Obligación por Factura Emitida»; (2) pago de servicio bancario:
concepto de cobros y pagos, tipo cuenta contable (cuenta de gastos), variación Aumento,
actividad Banco, comprobante «Intereses y Comisiones Bancarias», asociado a un tipo de
fondo (sin esa asociación el concepto no aparece en el documento). Otros ejemplos
post-procesamiento: Reembolso de Fondo Fijo (gastos, 870), Extracción para Nóminas
(455), Ingresos Financieros (920), Intereses y Comisiones Bancarias (835), Anticipo a
Justificar al cierre del mes (161).
**Tipos de contrapartida configurables** (se define la información por defecto que el
concepto asumirá al contabilizar): cuenta contable, operaciones anticipadas y
financiamiento. **Resto de tipos descritos en el manual** (cada uno con su diálogo de
desglose «Detalles del concepto», donde el importe puede repartirse en varias líneas):
fondos de efectivo en caja (al confirmar se afecta el saldo de los fondos desglosados;
típico en cheques emitidos); cuenta bancaria (afecta la cuenta desglosada; típico en
Modelo de operaciones con débito/crédito); fondo de caja (análogo al anterior); crédito
bancario (remesas notificadas en un estado de cuenta / cobro automático; al confirmar se
actualiza el importe recibido de la remesa, total o parcial); intereses bancarios
(liquida intereses acumulados de remesas; actualiza el interés amortizado); cuenta
contable (la más usada; puede sustituir a otras cuando las obligaciones aún no se
registran por el subsistema; admite varias cuentas, con moneda por línea); recibos de
ingreso (solo recibos confirmados pendientes a depositar; típico en modelo de operaciones
con crédito y modelo de depósito); cheques recibidos (solo confirmados pendientes a
depositar); operaciones anticipadas (como cuenta contable pero con cuentas controladas,
más una referencia que identifica la operación; sirve de entrada para «Liquidar
operaciones anticipadas»; típico en instrumentos de pago); cheques certificados (solo
certificados emitidos confirmados; se usa con Cheque Nominativo Emitido); liquidación de
operaciones anticipadas (referencias anticipadas pendientes que nunca se liquidarán con
obligación o letra; típico en Documento de Liquidación); obligación por reclamación,
obligación por factura, obligación pendiente a documentación y obligación por trabajador
(solo obligaciones confirmadas pendientes, filtradas por cobro o pago según la operación;
al confirmar se actualiza el importe pagado, total o parcial; si la obligación es de otra
unidad, hay que especificar dos cuentas transitorias para operaciones entre
dependencias); anticipos (dietas u otros gastos corrientes a trabajadores); liquidación
de operaciones anticipadas aplicada a anticipos (al liquidar un anticipo no total, el
sobrante o el exceso se trata como devolución o entrega de efectivo).
**Tipos que generan obligaciones automáticamente** (al usarse en un cobro o pago crean la
obligación sin documento previo): Creación de obligación por Factura, Creación de
Aporte/Adeudo con el Presupuesto y Creación de Obligación a trabajador.

#### Configuración (Sistema → Configuración)
Cada unidad define la suya. Fichas:
- *General → Actividades:* por actividad, tipos de documento habilitados, conceptos de
  contrapartida y tipos de fondo asociados; desde aquí se incorporan tipos de documento
  y conceptos a las actividades.
- *General → Cheques recibidos:* fondo de caja donde se depositarán los cheques recibidos
  (si la entidad opera con ambas monedas, un fondo para moneda nacional y otro para
  moneda libremente convertible).
- *General → Multimoneda:* valuación comparando tasa vigente con tasa del documento,
  registrando la fluctuación en cuentas de ingreso o gasto por moneda. Matiz importante:
  la valuación diaria de Caja y Banco es automática y siempre firme (no se revierte).
  Para obligaciones de cobro/pago, por defecto NO se recomiendan las opciones de valuación
  diaria/firme: el sistema valúa en cada período y revierte el primer día del período
  siguiente, y solo se hace firme automáticamente al cierre del ejercicio. Combinaciones
  descritas: valuación diaria + siempre firme (se valúa al cambiar de fecha y el asiento
  se revierte); valuación diaria sin siempre firme (se valúa solo el último día del
  período y no se revierte al día siguiente); sin valuación diaria + siempre firme
  (se valúa el día en que se elige Valuación y no se revierte); sin ninguna (se valúa al
  cierre del período con la tasa de ese día, se revierte el primer día del próximo
  período y se hace firme al cierre del ejercicio). Por moneda se declaran cuentas de
  ingreso y gasto para la fluctuación (puede ser la misma cuenta para análisis, o cuentas
  distintas), que deben existir en el clasificador de Contabilidad para caja, banco y
  obligaciones.
- *General → Otras:* opciones de IVA (no concebidas para empresas dentro del territorio
  nacional) y marca para reflejar el gasto financiero en compra/venta de moneda.
- *Cobros y Pagos → Obligaciones → Cuentas:* cuentas contables por tipo de obligación y
  por moneda, donde se registrarán los saldos por cobrar/pagar (se configura en la Carga
  Inicial; después se pueden incorporar cuentas). Ejemplos: factura emitida → cuentas por
  cobrar a corto plazo (135, 136); factura recibida → cuentas por pagar (410, 411, 420);
  aporte al presupuesto → 440 (seguridad social, impuesto sobre fuerza de trabajo,
  depreciación, etc.); adeudos con el presupuesto → 164, 165 (invalidez parcial,
  maternidad 60 % y 100 %, etc.); pagar a trabajadores → 565 (salarios no reclamados);
  reclamación emitida → 334 (cuentas por cobrar diversas); reclamación recibida → 565.
  Guardar con Aplicar/Aceptar; Cancelar descarta.
- *Cobros y Pagos → Conceptos de Obligación:* configuraciones para el usuario simplificado
  y para habilitar la función «Liquidar» en las vistas de obligaciones; también define si
  las vistas de obligaciones se paginan por tipo de obligación.
- *Cobros y Pagos → Caducidad:* caducidad general de obligaciones de cobro/pago en 30 días,
  o un plazo distinto por entidad (casillas Días Cobro / Días Pago) si la contratación lo
  establece.
- *Cobros y Pagos → Subsistemas:* conceptos de contrapartida para generar obligaciones
  desde otros subsistemas (Inventarios, Activos Fijos, Nóminas, Facturación): 93
  Obligaciones por Cobrar de subsistema y 92 Obligaciones por Pagar de subsistemas.
  Ojo: esos conceptos NO se muestran en documentos del propio Finanzas; si se necesitan
  ahí, hay que crear dos pares nuevos con iguales propiedades. También se configuran aquí
  los conceptos de cobro/pago del usuario simplificado.
- *Cobros y Pagos → Letra de cambio:* tipos de letras y cuentas contables para sus
  distintos estados, por moneda.
- *Financiamiento:* tras definir en Codificadores las filas/columnas (Columnas Vistas de
  Financiamiento) y los destinos (Destino de Financiamiento), se definen cuentas para la
  fluctuación por financiamiento, las vistas, el cierre por destino y el cierre del
  financiamiento (pestaña General, a nivel de unidad; pestaña Vistas, a nivel empresarial).
- *Crédito Bancario:* tipos de crédito (definidos a nivel de empresa en Codificadores;
  p. ej. reparaciones, zafra) y destino (uso propio u otorgar a terceros); cuentas de
  gastos para créditos; conceptos de contrapartida por asignación, amortización y
  amortización de intereses; y cuentas donde se registra el crédito en sus estadios
  (crédito, prórroga, vencimiento, intereses). El control solo es posible si los créditos
  no son revolventes.
- *Caja:* conceptos para la contabilización automática de la liquidación de anticipos
  (página Liquidación de Anticipos: llevando a gasto 100-Liquidación de Anticipos; hoja
  de gasto 101-Liquidación de Anticipo (Hoja de Gasto); liquidando adeudo 21-Liquidación
  de Obligación de Pago; devolución 103-Devolución de Efectivo (Reintegro de anticipo);
  entrega 104-Entrega de efectivo gastado) y para el arqueo (página Arqueo de Caja:
  marcar arqueo al cierre del período y conceptos 105-Faltante de medios monetarios y
  106-Sobrante de medios monetarios; al confirmar el arqueo se genera automáticamente un
  documento de Otros Pagos con el concepto configurado). Pestaña Cuentas: a cada tipo de
  fondo se asigna su cuenta matriz; los niveles subordinados se crean al aperturar fondos
  por moneda (configuración para el usuario simplificado).
- *Banco:* bancos y sucursales se declaran en Configuración (no son un codificador de
  Finanzas); luego se asocian sucursales a cada banco. Pestaña General: días para controlar
  la caducidad de los cheques y código de la causa de cancelación (previamente creada en
  Codificadores → Causas de Cancelación).
**Cuentas controladas:** al configurar cuentas para tipos de obligación, letras, créditos
bancarios, conceptos de cobros/pagos anticipados, fondos de caja y cuentas bancarias,
esas cuentas quedan vinculadas a Finanzas y solo este subsistema afecta sus saldos.

### 2.1.2 Menú Procesos (solo como Unidad Contable, no a nivel empresarial)
1. **Iniciar Procesamiento:** fija la primera fecha de procesamiento y crea las
   condiciones para generar asientos automáticamente. Solo se habilita durante la carga
   inicial y como unidad; tras aceptar, la fecha es irreversible y ya no se podrán
   procesar documentos de carga inicial ni anteriores a esa fecha. Cada unidad puede
   iniciar en fecha distinta, y la opción se deshabilita definitivamente tras usarse.
2. **Comprobantes:** tras iniciar procesamiento, todas las operaciones sobre documentos
   generan registros contables. Aquí se crean tipos de comprobante manuales (además de
   los de la Configuración Predeterminada, accesible por su botón Comprobantes), se
   asocian criterios, y se ven los comprobantes generados (en proceso o procesados) por
   fecha o rango. Crear tipo: Nuevo o F2, teclear descripción e incluir criterios.
   Ejemplo del manual: tipo «Valuaciones» con todos los criterios de valuación, o varios
   tipos separando casos. Se recomienda un mínimo de 4 comprobantes por tipo de criterio
   en el período (uno semanal). Eliminar tipo: F5. Ver: Proceso / En Proceso / Procesados
   → Ver comprobante.
   **Cómo se contabiliza:** a partir de los datos del documento primario, aunque las
   cuentas no sean visibles: la cuenta de banco/caja se toma del fondo o cuenta del
   documento, y las contrapartidas, de los conceptos (directamente o por algoritmos según
   el tipo). Requisitos: cuentas configuradas + criterios asociados a tipos de
   comprobante. Al confirmar, ajustar o cancelar, los criterios del documento determinan
   a qué comprobante van los asientos; si no existe comprobante de ese tipo en la fecha,
   se crea automáticamente según la cantidad declarada por período. Los comprobantes de
   Finanzas se terminan al cambiar de fecha o al cerrar período, y su estado cambia a OK
   o Terminado en Contabilidad.
   **Operaciones entre dependencias:** cuando una unidad sin cuenta propia usa la cuenta
   de otra unidad de la misma empresa. Siempre hay que especificar dos cuentas
   transitorias: una para la partida doble en la unidad activa y otra para el asiento en
   la unidad usuaria. Ejemplo: la unidad X emite un cheque nominativo para pagar
   obligaciones de la unidad Y: en la unidad activa se genera crédito a banco y débito a
   su transitoria; en la usuaria, créditos a las cuentas por pagar y débito a su
   transitoria. Solo se ejecutan ciertas operaciones entre dependencias si la unidad
   activa es propietaria de la cuenta (p. ej. pagar obligaciones de otra unidad). Lista:
   emisión de cobros/pagos por obligaciones de otra unidad; liquidación de anticipadas
   con obligaciones de otra unidad; liquidación de obligaciones de cobro/pago de otra
   unidad; liquidación de letras de cambio de otra unidad.
   **Dos estilos de trabajo:** (a) todas las unidades en red (una base centralizada): cada
   unidad procesa sus propios documentos primarios y las operaciones entre dependencias
   se liquidan a nivel de unidad con los propios documentos; (b) unidades fuera de la
   red (bases independientes): se liquidan a nivel de empresa al cierre del período —la
   propietaria procesa el pago con cuentas entre dependencias, la usuaria procesa sus
   obligaciones y las liquida con documentos de liquidación con esas cuentas, y al cerrar
   el período los saldos de las cuentas entre dependencias se netean si todo se procesó
   correctamente. En ambos casos hay que declarar en el sistema todas las unidades de la
   entidad.
3. **Menú Ayuda:** Índice (ayuda y glosario de términos) y Acerca de (créditos del sistema).

### 2.2 Vistas de Documentos. Menú Documento
Los documentos son la información primaria. Cada actividad tiene al menos dos vistas de
documentos (cobro y pago, u obligación). Se registran en moneda origen. Los tipos
habilitados por actividad se eligen en Sistema → Configuración → General → Actividades.
Los tipos de contrapartida admisibles por tipo de documento se consultan en Codificadores
→ Tipos de documentos / Tipos de contrapartida. Regla: los conceptos de documentos de
pago tienen «Cobros y pagos» en la columna Tipo de documento del codificador; los de
obligación, «Obligaciones». Solo se opera sobre documentos como Unidad Contable.
**Operaciones dentro del documento:** Validar (comprueba que el desglose de cada concepto
suma el importe del concepto y que los conceptos suman el importe del documento; el botón
se habilita mientras haya errores o se modifique algo); Guardar (doble función: Salvar en
edición —escribe en base de datos sin generar asientos y deja el documento abierto— o
Ajustar en confirmado/ajustado —escribe los ajustes, genera asientos y cierra el
documento—; Ctrl+G; se recomienda ajustar una sola vez, al concluir todas las
modificaciones); Cerrar (avisa si hubo cambios; en edición guarda sin validar; en
confirmado/ajustado valida antes y no cierra si hay errores sin corregir o sin ignorar
los cambios); Historia (Ctrl+H: fecha, tipo de operación, usuario, si fue en carga
inicial, y asientos por operación en moneda origen y contable); Confirmar (valida
automáticamente; si hay errores no confirma y queda en «Editado con error»; registra en
contabilidad en moneda contable y/o alternativa); Ajustar (Ctrl+G; misma validación y
registro); Editar contrapartida (adicionar con F2 —si el fondo/cuenta tiene unidades
usuarias aparece la columna Unidad—, modificar desglose con F4, eliminar con F5).
**Estados del documento:** Editado (inicial; tras validar, «editado OK» o «editado con
error»), Confirmado (tras contabilizar por primera vez), Ajustado (un confirmado
modificado; toda modificación de un confirmado es un ajuste y genera asientos de ajuste),
Cancelado (un contabilizado revertido con Cancelar). Estados específicos: p. ej.
protestado para letras de cambio.
**Documentos posteriores a la fecha de procesamiento («por adelantado»):** se pueden crear
documentos con fecha posterior a la actual para no acumular trabajo; quedan en edición
hasta que la fecha del sistema coincida con la del documento, momento en que podrán
confirmarse. Procedimiento: en una vista de cobro, pago u obligaciones, usar «Mostrar
documentos en un intervalo de fecha» y poner como fecha de inicio una posterior a la
actual (esa será la fecha de los nuevos documentos). Si el intervalo empieza antes de la
fecha actual, no se permite crear documentos nuevos.
**Filtros de vistas:** día (por defecto), intervalo (teclear rango y Aceptar), todos hasta
la fecha de procesamiento, o todos. Al seleccionar una vista se añaden al menú del sistema
el menú Documento y el menú Consultas.
**Menú Documento (desde cobro/pago u obligaciones) y menú contextual (clic derecho):**
Nuevo (elegir tipo habilitado), Abrir (cualquier estado; editable solo si el usuario tiene
permiso y el documento no está abierto en otro lugar), Validar (hasta validar OK no se
pueden hacer otras operaciones), Eliminar (solo en edición, antes de contabilizar;
irrecuperable), Confirmar (solo en edición; en pagos actualiza además el saldo de la
cuenta bancaria o fondo de caja), Cancelar (solo confirmado o ajustado; revierte la
última operación, registra en contabilidad y deja el documento en la lista de cancelados;
las causas deben definirse antes en el codificador), Duplicar (copia sin el número, en
estado editado), Anular cancelación (solo documento cancelado; ejecuta una confirmación
que revierte la cancelación), Historia, Cambio de cuentas (cambia la cuenta contable
registrando el cambio y modificando los documentos afectados; aplica a obligaciones,
letras, operaciones anticipadas y anticipos), Mostrar cambio de cuentas, Mostrar
Valuaciones (variación cambiaria y su resultado), Importar (ficheros de texto con formato
del sistema; si hay error el documento no se importa y se avisa; se registra en la
actividad activa), Buscar Documento (por una o varias condiciones, sobre toda la unidad;
muestra número, importes, monedas, fecha, actividad, entidad/trabajador y tipo; doble clic
abre; imprimible), Documentos Bloqueados (documentos que quedaron marcados en edición por
un cierre incorrecto y aparecen en gris; se pueden desbloquear), Cambiar de actividad,
Imprimir (contenido visible de la vista), Imprimir contabilización (registros contables
del documento marcado). En clic derecho sobre pagos, cobros, obligaciones, ingresos y
egresos en efectivo aparecen además Cambiar de actividad, Imprimir e Imprimir
contabilización.

#### 2.2.1 Documentos de Pago (cobros y pagos) — características generales
Vistas de pago por actividad: Banco → Egreso; Caja → Egreso en efectivo; Financiamiento →
Envío de Financiamiento; Cobros y Pagos → Pagos; Créditos Bancarios → Pagos de Crédito
(amortización); Otras operaciones → Otros Pagos. Vistas de cobro: Banco → Ingreso; Caja →
Ingreso en efectivo; Financiamiento → Entrada de Financiamiento; Cobros y Pagos → Cobros;
Créditos → Cobros de Crédito (remesas); Otras → Otros Cobros.
**Documentos cancelados en emisión:** si durante la emisión manual se cometieron errores
que obligaron a cancelar un documento con talonario (instrumentos de pago, recibos de
ingreso), deben registrarse en el sistema para dejar constancia de su destino; estos
documentos no generan contabilización.
**Atributos comunes:** cliente (entidad o trabajador que emitió/recibió el pago; «Otros»
si el cheque lo usa la propia empresa para extracción de salario; en letras, girado o
acreedor según el caso); cuenta bancaria (por defecto la primera definida; define la
moneda del pago); tasa vigente del día; número de documento/cheque/transferencia/letra
(por defecto el siguiente disponible del talonario; en instrumentos emitidos solo se
elige de la lista del talonario; en recibidos se teclea el número; en los demás tipos el
sistema lo genera consecutivamente); fecha de emisión (nunca anterior a la fecha de
procesamiento); importe; comentario. Todo documento de pago debe tener al menos un
concepto de contrapartida, y si lo emite una unidad usuaria del fondo/cuenta, debe
especificarlo en la contrapartida.
**Tipos de documento de pago (21):**
1. *Cheque Bancario Emitido:* requiere talonarios de cheques nominativos, cuentas
   bancarias y fondos de caja definidos. Atributos propios: entregado a, fecha de emisión
   (no anterior a procesamiento). Típico en Cobros y Pagos, Caja y Banco.
2. *Cheque Bancario Recibido:* requiere haber configurado (General → Cheques Recibidos)
   dónde se depositan. Atributos: recibido por, fecha de emisión y fecha de recepción (no
   anterior a la emisión). Vistas de cobro donde se configure.
3. *Cheque Certificado Emitido:* requiere talonarios de certificados, cuentas y fondos.
   Atributos: entregado a, fecha de emisión, cuenta transitoria donde se reserva el
   importe (la cuenta bancaria se debita cuando el certificado se convierte en
   contrapartida del nominativo que lo ampara). Cada certificado se relaciona con un
   nominativo mediante el concepto 39-Habilitar cheque certificado. Vistas de pago.
4. *Transferencia Electrónica Emitida:* requiere talonarios de transferencias y cuentas.
   Atributos: elaborado por, fecha de emisión. Vistas de pago (se recomiendan Cobros y
   Pagos y Banco).
5. *Transferencia Electrónica Recibida:* su información primaria viene del estado de
   cuenta del banco (también registrable como Cobro Automático). Atributo: fecha de
   recepción (no anterior a procesamiento). Vistas de cobro (Cobros y Pagos, Banco).
6. *Letra de Cambio Emitida* y 7. *Letra de Cambio Recibida:* ver apartado de letras abajo.
8. *Modelo de operaciones con Débito (150-520):* transferencias entre cuentas bancarias,
   pago de retenciones, etc. Atributos: cuenta a debitar (por defecto la primera),
   tasa, número autogenerado consecutivo, elaborado por, fecha de emisión, importe,
   comentario. Vistas de pago (Cobros y Pagos, Otras, Caja).
9. *Modelo de operaciones con Crédito (107-528):* análogo, con cuenta a acreditar.
10. *Modelo Nacional CR-09 (ONAT):* aportes al presupuesto del Estado (amortización de
    activos fijos, impuesto al transporte terrestre, etc.). Cuenta a debitar, tasa,
    número autogenerado, elaborado por, fecha, importe, comentario. Vistas de pago
    (Cobros y Pagos, Banco, Otras).
11. *Modelo de compra de moneda* y 12. *Modelo de venta de moneda:* ver Banco arriba;
    se generan automáticamente por transferencia entre fondos o manualmente; se
    especifica el importe si hay gasto financiero.
13. *Modelo de Pago Automático:* egresos automáticos del banco (electricidad, teléfono,
    comisiones). Cuenta a debitar, elaborado por, fecha (generalmente la del estado de
    cuenta que lo notifica). Vistas de pago (Banco recomendado).
14. *Modelo de Cobro Automático:* ingresos automáticos (subsidio a productos, remesas de
    crédito, descuento de efectos antes del vencimiento). Cuenta a acreditar, tasa,
    elaborado por, fecha (la del estado de cuenta). Vistas de pago/cobro según
    configuración (Banco recomendado, también Cobros y Pagos).
15. *Modelo de Pago Automático* (segunda entrada del manual, egresos automáticos: servicios
    bancarios, agua, electricidad, otros; mismos atributos que el cobro automático).
16. *Recibo de Ingreso:* ingresos en efectivo en caja (comedores, venta a trabajadores).
    Requiere talonarios de recibos y fondos de caja (actividad Caja). Atributos: fondo en
    efectivo, tasa, entregado por, recibido por, fecha de emisión. Vista Ingresos en
    Efectivo de Caja.
17. *Modelo de Depósito en Cuenta:* depósitos en sucursal/banco. Cuenta a acreditar, tasa,
    depositado por, fecha, importe total (efectivo + cheques recibidos). Vista Egresos en
    efectivo de Caja (hay que habilitar el tipo en el diálogo de documentos de pago).
18. *Otros Pagos:* salidas de banco o caja sin tipo específico. Cuenta a acreditar, tasa,
    elaborado por, fecha. Vistas de pago (Otras, Caja).
19. *Otros Cobros:* ingresos a caja sin tipo específico. Cuenta a debitar, tasa, fecha.
    Vistas de cobro (Otras, Cobros y Pagos).
20. *Documento de Liquidación de cobros:* liquida saldos de cuentas asociadas a
    obligaciones de cobro, letras emitidas/recibidas para cobrar u operaciones de cobro
    anticipado (que deben aparecer en un concepto de contrapartida de un documento de
    cobro). Atributos: moneda (determinante para elegir las cuentas), cuenta contable,
    fecha. Contrapartidas más usadas: obligaciones de cobro, letra de cambio, liquidación
    de operaciones anticipadas. Vistas de cobro (Cobros y Pagos u otra).
21. *Documento de Liquidación de pagos:* análogo para obligaciones de pago, letras para
    pagar y anticipos de pago. Moneda y fecha; contrapartidas: obligaciones de pago, letra
    de cambio, liquidación de operaciones anticipadas. Vistas de pago (Cobros y Pagos).
**Notas generales de cobros/pagos:** la liquidación de una obligación puede ser total o
parcial (en el desglose se modifica la columna «A Pagar»); en un pago solo se muestran
obligaciones de pago y en un cobro solo derechos de cobro, siempre de documentos
confirmados, del deudor/acreedor indicado y pendientes de liquidar; al confirmar, el
importe pagado de la obligación se actualiza (total o parcial).
**Letras de cambio (tratamiento especial):** el sistema contempla cuatro variantes
(emitida para cobrar —típica—, emitida para pagar, recibida para pagar —típica—,
recibida para cobrar); el tratamiento es el mismo, solo cambian la cuenta del efecto
(por cobrar o por pagar) y la vista (cobro o pago). Los estados «descontar al
vencimiento» y «descontar antes del vencimiento» no se automatizan: desde «aceptada
(confirmada)» se pasa a «recibir el pago» de letra descontada al vencimiento o antes del
vencimiento; ambas operaciones generan un Cobro Automático con distintos tipos de
contrapartida, cuando el banco confirma por estado de cuenta. **Descuento antes del
vencimiento:** se registra con un Cobro Automático cuya contrapartida es un concepto de
Operaciones anticipadas configurado con la cuenta de efectos por cobrar descontados (el
saldo del efecto se mantiene hasta el vencimiento); la diferencia entre el importe neto
y lo cobrado se trata emitiendo el cobro por el total y luego un pago automático a gasto,
o cobrando lo real y liquidando parcialmente el efecto con un documento de liquidación.
La liquidación de la anticipada por descuento se hace con la opción Liquidar de la vista
de anticipadas, solo cuando la letra llega a vencimiento. **Protesto:** desde la vista de
Cobros se abre la letra y se ejecuta Protestar (posible desde que está aceptada); es una
operación de ajuste que transfiere el saldo de efectos por cobrar a efectos por cobrar en
litigio (cuentas previamente configuradas y controladas). **Liquidación de una letra:**
por descuento antes del vencimiento (Liquidar en anticipadas, al vencimiento) o tras
protesto sin cobro posible (documento de Liquidación). Atributos de emitida/recibida:
moneda, fecha de emisión, fecha de aceptación (no anterior a emisión ni a procesamiento),
fecha de vencimiento (no anterior a emisión, aceptación ni procesamiento), cuenta del
efecto; la recibida añade fecha de recepción (no anterior a emisión, aceptación,
vencimiento ni procesamiento). Tras confirmar una letra aceptada, solo puede ajustarse o
protestarse. Requisito: talonarios de letras y cuentas bancarias definidos.

#### 2.2.2 Documentos de Obligación — características generales
Generan derechos de cobro o de pago frente a otras entidades o al presupuesto del Estado.
Se accede desde Cobros y Pagos y Otras Operaciones Financieras.
**Atributos comunes:** cliente/trabajador; concepto de obligación (criterio de agrupación
de la contabilización); número de documento (el de la factura origen; no repetible para
la misma entidad o trabajador); fecha de emisión; moneda; tasa del día; importe;
comentario; al menos un concepto de contrapartida. Si está definida la moneda alternativa
en Configuración, se muestran dos columnas de importes (contable y otra moneda) más la
columna de moneda; si no, una columna de importe y una de moneda. Las cuentas pueden ser
de cobros y pagos, de relación con el presupuesto o transitorias (pendientes a
documentación); son cuentas controladas y deben configurarse previamente por tipo de
obligación. El importe de un concepto puede desglosarse en varios documentos de
Obligación por Trabajador. Toda obligación se registra con la tasa del día de
procesamiento. Si se marcó paginar las obligaciones por tipo, al crear desde el menú
contextual no se pide el tipo: se abre directamente el documento.
**Tipos de obligación (10):**
1. *Factura Emitida:* derecho de cobro por venta con factura. Vista Obligaciones de Cobro
   (Cobros y Pagos) y Otras obligaciones de cobro (Otras). Cuentas de cobros configuradas.
2. *Factura Recibida:* obligación de pago por compra con factura. Añade fecha de recepción
   (no anterior a emisión ni a procesamiento). Vista Obligaciones de Pago y Otras
   obligaciones de pago. Cuentas de pagos configuradas.
3. *Emitida Pendiente a Documentación:* derecho de cobro por venta sin factura aún
   (conduce u otro justificante). Cuentas transitorias de cobros.
4. *Recibida Pendiente de Documentación:* obligación de pago por compra sin factura
   (conduce u otro justificante). Fecha de recepción con las mismas reglas. Cuentas
   transitorias de pagos.
5. *Por cobrar a Trabajador:* derecho de cobro a un trabajador. Cuentas de cobros.
6. *Por pagar a Trabajador:* obligación de pago a un trabajador (el manual la describe
   con fecha de recepción además de emisión). Cuentas de pagos.
7. *Aportes al Presupuesto:* obligaciones de pago al Estado (seguridad social,
   amortización de activos fijos, etc.). Cuentas de aportes configuradas.
8. *Adeudos con el Presupuesto:* derechos de cobro frente al Estado (subsidio a productos,
   diferencias de precios estabilizados, licencias de maternidad, etc.). Cuentas de aportes.
9. *Reclamación Emitida:* derecho de cobro por reclamación a una entidad o trabajador.
   Atributo propio: número de reclamación.
10. *Reclamación Recibida:* obligación de pago por reclamación recibida. Atributos:
    número de reclamación y fecha de recepción.
**Notas finales:** las obligaciones pueden pertenecer a la unidad activa o a otra unidad
(en ese caso la contrapartida se comporta distinto y hay que prever dos cuentas
transitorias para operaciones entre dependencias); para liquidar una obligación, total o
parcialmente, debe estar confirmada.

---

## CAPÍTULO III — Glosario (términos que conviene dominar para responder)

- **Nivel empresarial:** trabajo consolidado de todas las unidades, para especialistas de
  mayor rango. **Unidad Contable:** unidad independiente contablemente, con registros
  propios, perteneciente a una empresa. **Unidad activa:** con la que se trabaja ahora.
  **Unidad usuaria:** la que usa cuentas bancarias o fondos de caja de otra unidad
  (clasificación relativa: una misma unidad puede ser usuaria de otra según el acceso).
- **Actividad:** conjunto de tareas agrupadas por contexto, lugar y personal, bajo
  principios de control interno. **Barra de Actividades / Barra de Vistas:** accesos a
  actividades (horizontal) y a vistas (vertical).
- **Vista:** ventana a la información del sistema, con filtros; hay un formato estándar
  para vistas de cobros y pagos y otro para obligaciones.
- **Documento:** modelo con información primaria de hechos económicos/financieros; algunos
  corresponden a modelos oficiales (Banco Nacional, Ministerio de Finanzas) y otros son
  propios para estandarizar el procesamiento. **Tipos:** documento de pago (afecta
  banco/caja, sube o baja su saldo), de obligación (genera saldo por cobrar/pagar),
  de liquidación (rebaja saldos pendientes de cuentas asociadas) y de letra de cambio
  (saldo por cobrar/pagar por efectos). **Documentos Bloqueados:** documentos que quedaron
  marcados en edición por un cierre incorrecto y no se pueden modificar hasta desbloquear.
- **Contrapartida / Tipo de Contrapartida / Concepto de Contrapartida:** la contrapartida
  es la información que justifica el documento (la otra pata de la partida doble); el tipo
  define qué información se especifica y qué algoritmo contable se aplica; el concepto es
  el nivel mínimo de codificación (la causa concreta) y su importe se desglosa según su tipo.
- **Operación:** acción sobre un documento que genera asientos y cambia su estado
  (Confirmar, Ajustar, Cancelar, Anular Cancelación, Renovar, Liquidar). Son irreversibles:
  solo se revierten con la cancelación, que conviene evitar por errores de manipulación.
  **Estados:** editado, confirmado, liquidado, ajustado, cancelado.
- **Confirmar / Ajustar / Cancelar / Anular Cancelación / Renovar / Liquidar:** hacer
  efectivo el documento (actualiza banco/caja y lo pagado/cobrado de obligaciones);
  modificar un confirmado generando asientos de ajuste; revertir los asientos de la última
  operación (y restablecer saldos); revertir una cancelación volviendo a confirmado (solo
  desde cancelado); crear un documento nuevo en sustitución de uno cancelado, guardando
  la relación (solo documentos de pago, para dejar historia de pagos renovados);
  igualar saldo pagado con saldo a pagar en obligaciones y letras (por cobro/pago de la
  obligación, por documento de liquidación o por liquidación de anticipada).
- **Carga Inicial:** introducción de documentos anteriores a la fecha de inicio del
  procesamiento (ya contabilizados en ejercicios anteriores); no genera contabilización
  porque se asume parte del balance inicial. **Estado de Cuenta inicial:** se crea antes
  de iniciar procesamiento y tras concluir la carga inicial, relacionando los documentos
  de carga inicial cargados a la cuenta; su saldo inicial se calcula automáticamente desde
  el saldo de apertura y las afectaciones asociadas; solo uno por unidad contable y no se
  puede eliminar.
- **Financiamiento:** asignación de recursos para ejecutar el presupuesto aprobado
  (gastos corrientes o inversiones). **Tipo de Fondo:** subcuenta contable de banco/caja
  y, conceptualmente, origen/destino del efectivo almacenado.
- **Criterio de contabilización:** combinación de concepto de contrapartida con tipo de
  operación (p. ej. confirmar/ajustar pago de factura), para agrupar asientos.
  **Tipo de comprobante:** agrupación de criterios; hay que definir al menos uno.
  **Configuración predeterminada:** valores propuestos por el sistema para asignar
  automáticamente parámetros.
- **Moneda contable:** moneda funcional según legislación vigente (en Cuba, el CUP).
  **Otras Monedas:** monedas extranjeras con registro en moneda contable aplicando tasas.
  **Fluctuación / Tasa vigente / Valuación:** variación del precio de una moneda en
  términos de otra; tasa del día de procesamiento; determinación del valor de medios
  monetarios, adeudos y obligaciones según fluctuaciones, registrando ingresos o gastos.
- **Operación entre dependencias:** operación con al menos dos unidades contables
  (activa y usuaria). **Período contable:** día, semana, mes o año de registro.
  **Cuentas controladas:** cuentas que solo un subsistema/actividad puede manipular
  (p. ej. las de cobros y pagos en Finanzas).

## Cierre del manual: herramientas de conversión y resumen de la actualización

- **Conversión desde otros sistemas:** para recuperar la información acumulada en el
  sistema de tránsito de Contabilidad General (VL54) existe un conversor que pasa su
  información primaria a ficheros de texto con formato Versat. Si la empresa usa otro
  sistema, el implantador puede usar la herramienta en Excel diseñada para la carga
  inicial de documentos primarios en Finanzas, o implementar su propia herramienta según
  la estructura de los ficheros de importación. La conversión la hace personal capacitado
  y constituye un servicio de consultoría adicional de los implantadores.
- **Resumen de la actualización:** el manual recoge nuevas funcionalidades y correcciones
  hasta septiembre de 2023, más un resumen de los LEEME distribuidos con cada versión.
  Los LEEME entre el último trimestre de 2021 y diciembre de 2022 (en 2023 no se elaboraron
  nuevas versiones) citan: arreglos en contrapartidas de liquidación de obligaciones,
  mejoramiento del tratamiento de errores, arreglos de incidencias de certificación y de
  usuarios, arreglo y optimización del proceso de obligación de cuentas bancarias y
  obligaciones, mejoramiento del mecanismo de cambio de fecha y arreglo del diálogo de
  error en el arqueo de caja.

## Notas operativas útiles (para responder preguntas de usuario)

1. **«No puedo modificar/eliminar X»:** casi siempre es la misma regla: cuentas bancarias,
   fondos de caja, talonarios (en uso), unidades usuarias con operaciones, créditos con
   remesas recibidas/enviadas y conceptos ya usados no se modifican ni eliminan. El camino
   es un comprobante de transferencia de saldo (cuentas) o un documento de ajuste/
   cancelación según el caso; nunca forzar el borrado.
2. **«No me cuadra la conciliación»:** verificar en orden: operaciones del banco no
   registradas en libro, operaciones no marcadas en el estado, saldo final mal tecleado,
   y diferencias/correcciones con el banco no declaradas. Recordar que marcar operaciones
   sin pulsar Aceptar no las adiciona al estado.
3. **«El concepto no aparece en el documento»:** revisar que el concepto esté habilitado
   para esa actividad, que su tipo de documento sea el correcto (Cobros y pagos vs.
   Obligaciones) y, si es de tipo Cobros y Pagos, que tenga tipo de fondo asociado.
4. **«El documento no se confirma»:** validar primero (Validar): el desglose debe sumar
   el concepto y los conceptos deben sumar el documento; además las cuentas de débito y
   crédito deben ser correctas, o el sistema avisa y el documento queda en editado con
   error.
5. **«¿Por qué mi arqueo genera un documento solo?»:** porque al confirmar un arqueo con
   diferencia el sistema genera automáticamente el ajuste (Otros Cobros/Pagos) con los
   conceptos 105/106; no hay que registrarlo a mano.
6. **«¿Puedo trabajar con fecha futura?»:** sí, creando documentos por adelantado; quedan
   en edición hasta que la fecha del sistema alcance la del documento.
7. **«¿Reembolso o fondo de caja?»:** un fondo fijo reembolsable solo se reembolsa con
   contrapartida tipo Reembolso; la contrapartida Fondo de Caja solo modifica el límite
   aprobado o interviene en la liquidación automática de anticipos.
8. **«¿Qué documento uso para…?»:** entrada de financiamiento (tabla de 4 casos según
   transferencia/efectivo y misma/distinta moneda); descuento de letra antes del
   vencimiento (Cobro Automático + concepto de operaciones anticipadas, liquidar al
   vencimiento); depósito de cheques/recibos (Modelo de Depósito con contrapartidas de
   cheques recibidos/recibos de ingreso); mover efectivo entre fondos (Transferencia
   entre fondos, nunca un pago manual suelto).
9. **Teclas y atajos recurrentes:** F2 nuevo, F3 abrir/editar, F5 eliminar, Ctrl+G
   guardar/ajustar, Ctrl+H historia, Ctrl+P imprimir (talonarios de caja), barra
   espaciadora para marcar obligaciones/letras/operaciones en diálogos de selección.
10. **Nivel:** si una opción aparece deshabilitada, comprobar primero si se está a nivel
    empresarial en lugar de Unidad Contable: crear cuentas, fondos, talonarios, créditos,
    estados de cuenta, iniciar procesamiento y gestionar comprobantes exigen unidad.
