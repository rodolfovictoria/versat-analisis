# A — Activos Fijos (manual 2.10, 65 pp., actualizado nov-2023; wiki 15/09/2023)

Resumen propio del manual de usuario del subsistema de Activos Fijos de
Versat-Sarasola 2.10. No reproduce el texto del manual: lo resume y lo
ordena para responder preguntas de un usuario del sistema.

## Propósito del módulo

Controlar los activos fijos tangibles (y los útiles en uso) de cada área de
responsabilidad de la entidad, registrando todos sus movimientos mediante
documentos primarios, contabilizándolos de forma automática según la
configuración, depreciándolos periódicamente y conciliando valor y
depreciación acumulada con Contabilidad General (por grupo, área, centro de
costo y otros criterios).

Requiere instalados, como mínimo, Configuración, Contabilidad General y
Costo y Procesos; se recomienda además Finanzas, Caja y Banco y Facturación
para aprovechar las obligaciones de cobro/pago y de aporte al presupuesto.

## Roles

Se definen en Configuración. Especialista Principal (nivel empresarial y todas
las funciones en una unidad contable), Especialista en Activos Fijos (todas las
opciones en una unidad contable) y Consultor (solo visualización).

## Vista principal de Activos

Árbol de áreas de responsabilidad a la izquierda; al seleccionar un área se
muestran sus activos y, abajo, cuántos tiene. Desde esta vista se puede:

- Ver todas las propiedades de un activo e imprimir el modelo SC 1-07 de
  control de activos fijos (de un activo, un área o la entidad).
- Ver/imprimir el submayor (tarjeta) del activo: aumentos y disminuciones de
  valor y de reposición acumulada, con el documento, la fecha y el concepto
  que generó cada cambio. Se puede pedir del período actual, de un intervalo
  de fechas o de toda la historia.
- Ver el historial de modificaciones de propiedades (documento, fecha,
  descripción, propiedad, valor anterior y valor actual), también por período,
  intervalo o acumulado.
- Buscar un activo por número de inventario u otra propiedad.
- Modificar propiedades no contables (número de inventario, descripción,
  CNMB, tasa de reposición) directamente con el botón secundario del ratón.
  Ojo: esa vía crea automáticamente un documento de modificación en estado
  Confirmado, y se puede revertir desde la vista de Documentos.
- Ver o imprimir los activos dados de baja.

## Menú Sistema

- **Cambiar Unidad Contable**: trabaja por unidades contables o a nivel
  empresarial (Cancelar o ESC activan el nivel empresarial).
- **Cambiar Fecha de Procesamiento**: verifica que no haya documentos sin
  confirmar y propone la fecha siguiente. Si todas las unidades caen en el
  período siguiente, cierra automáticamente la contabilidad y el período (y
  el ejercicio si es el último período). Se puede retroceder de fecha o
  período solo si no hay documentos confirmados en la fecha actual.
- **Codificadores** (Ctrl+C) y **Configuración** (ver abajo).
- **Iniciar procesamiento**: solo durante la instalación, una vez confirmado
  el documento de carga inicial; toma el período de la Contabilidad y como
  fecha la inicial del período. Después queda deshabilitada.
- **Inventarios** (físicos): ver "Inventario físico" abajo.

## Documentos: regla general y estados

Toda operación sobre un activo se hace con un documento, con encabezado
(número, descripción, fecha, concepto), barra de herramientas (nuevo
movimiento, eliminar movimiento, salvar, imprimir), desglose de movimientos
y Aceptar/Cancelar. Si al aceptar la validación da error, el control vuelve
al documento.

Estados: **Proceso** (editable y eliminable, desde su creación hasta
confirmar), **Confirmado** (movimientos válidos; genera comprobantes y, según
configuración, obligaciones de cobro/pago y de aporte al presupuesto) y
**Cancelado** (vía "revertir documento"). Confirmados y cancelados no se
pueden eliminar, y los cancelados no intervienen en submayores ni consultas.

## Tipos de documento

- **Altas**: Compras, Altas por sobrantes, Otras altas.
- **Bajas**: Bajas, Ventas, Bajas por faltantes, Otras bajas.
- **Modificaciones**: cambio de grupo, cambio de valor de adquisición,
  cambio de reposición acumulada, traslados de área, traslados de centro de
  costo, traslados de área y centro de costo, otras modificaciones,
  revaluación del valor y revaluación de la depreciación.
- **Proceso**: Carga inicial, Amortización (depreciación), Inventarios
  físicos.

### Compras

Encabezado con cuentas de contrapartida (cuentas de obligaciones de pago si
se usa Finanzas), moneda, tasa de cambio (muestra la última incorporada) y
entidad suministradora (para la obligación por pagar). Desde el documento se
pueden crear las obligaciones de Finanzas. Contabilización básica (entidad
no mixta ni presupuestada): débito a la cuenta de valor del activo, crédito
a la de reposición acumulada (si es medio de uso) y a la contrapartida por el
valor residual; si está configurado el pase por financiamiento, débito y
crédito adicionales entre la cuenta de financiamiento de la inversión y la de
inversión estatal, por el valor residual. También admite compra pagando en
efectivo (el manual remite al manual de usuarios simplificados).

### Altas (traspasos y otras)

La contrapartida depende de la operación. Botón especial para recibir un
traspaso de otra entidad/unidad dentro del propio Versat: se elige la entidad
emisora y el concepto, se busca el documento y sus activos pasan íntegros al
documento nuevo, salvo área, cuenta de gasto y centro de costo, que hay que
actualizar. Si ya hay algún movimiento, ese botón se deshabilita.
Contabilización: débito al valor, crédito a reposición acumulada y a la
contrapartida por el valor residual.

### Bajas

En la configuración de conceptos se marca si el valor residual va a gasto
(por ejemplo, bajas por obsolescencia o deterioro). La contrapartida debe
ser cuenta de inversión estatal en entidades no presupuestadas sin capital
propio, que aportan un por ciento del valor residual al presupuesto.
Contabilización: débito a reposición acumulada y a la cuenta de gasto por el
residual, crédito al valor de adquisición; si hay aporte, pase simultáneo
del residual entre la contrapartida, la cuenta (o auxiliar) de aporte por el
por ciento y la provisión para inversiones por el resto. El gasto se registra
además en los anexos de gastos, al centro de costo y subelemento asociados.
Si el aporte se gestiona desde Finanzas, la obligación se crea al confirmar.

### Ventas

Contrapartida = cuentas de cobros (si hay vínculo con Finanzas); pide datos
del cliente y número de factura de origen. En el desglose se captura, además
del inventario, el valor de venta. Tres casos según el valor de venta frente
al residual: superior (diferencia a ingreso por ventas), inferior
(diferencia a pérdida por venta) e igual (sin diferencia). En todos, débito
a reposición acumulada, a la cuenta de inversión para ventas y a la
contrapartida por el precio, crédito al valor de adquisición; y pase
simultáneo del aporte al presupuesto (por ciento del residual) y la
provisión por el resto, si aplica. También admite venta cobrando en efectivo
(remite al manual de usuarios simplificados).

### Modificaciones

- **Cambio de grupo**: no necesita contrapartida (las cuentas van en cada
  grupo). Pide inventario, muestra el grupo actual y permite elegir el
  nuevo; en el desglose se capturan los valores de las propiedades
  adicionales del grupo nuevo. Contabilización: se cruzan valor y reposición
  entre las cuentas del grupo anterior y del nuevo.
- **Cambio de valor**: la contrapartida depende de la operación; el valor
  total debe ser siempre mayor que cero. Diferencia = valor anterior −
  valor actual: si es positiva (disminución), débito a contrapartida y
  crédito al valor; si es negativa (aumento), al revés.
- **Cambio de reposición**: análogo con la depreciación acumulada, que aquí
  sí puede quedar en cero. La diferencia se define igual (anterior − actual)
  y el manual advierte que sus etiquetas de aumento/disminución están
  invertidas respecto al signo (DR < 0 lo llama disminución y DR > 0
  aumento); en la práctica, el pase es: débito a reposición y crédito a
  contrapartida cuando la reposición baja, y al revés cuando sube.
- **Traslados de área y/o de centro de costo** ("traslados internos"): no
  generan contabilización ni necesitan contrapartida. El destino debe ser
  de último nivel (el origen puede no serlo); en el de centro de costo, la
  cuenta de gasto destino debe ser realmente de gasto y el centro destino
  debe pertenecer a ella. El diálogo de selección permite filtrar por
  inventario o descripción.
- **Revaluación del valor y de la depreciación**: como los cambios
  respectivos, pero calculando el nuevo valor a partir de un índice y un
  porciento que se capturan en el encabezado, más el grupo origen. En la
  revaluación de depreciación, la acumulada no puede superar el valor del
  activo.
- **Otras modificaciones**: propiedades que no generan contabilización
  (F2 nuevo movimiento, F4 modificar, botón "−" eliminar).

### Documentos de proceso

- **Carga inicial**: obligatoria, solo antes de iniciar el procesamiento;
  hasta entonces solo se pueden crear documentos de este tipo. Se captura
  manual o por importación. No genera contabilización: los saldos de valor
  y reposición deben haberse registrado antes con comprobante manual en
  Contabilidad.
- **Depreciación**: ver sección siguiente.
- **Inventario físico**: ver sección siguiente.

## Depreciación (amortización)

Métodos asociados a cada activo en esta versión: **Línea Recta**, **Línea
Recta Decreciente** y (mencionado en el documento de depreciación y en el
apéndice) **unidades de producción**.

- **Línea Recta**: cálculo anual a partir del alta y recalculado en cada
  cambio de ejercicio o cuando cambia grupo, estado, tasa, valor o
  reposición. Depreciación mensual = (valor × tasa) / (100 × cantidad de
  períodos del ejercicio); anual = mensual × períodos a depreciar desde el
  alta. El último período del ejercicio se calcula por diferencia
  (depreciación anual − total depreciado), de modo que corrige cualquier
  mes en que se depreció de más o de menos y nunca se deprecia más de lo
  previsto en el ejercicio.
- **Línea Recta Decreciente**: el activo deprecia más el primer año y menos
  cada año siguiente (suma de dígitos). Años por depreciar = 100 / tasa
  inicial del alta; suma de dígitos = 1 + 2 + … + años; tasa del año =
  años restantes / suma × 100. Ejemplo del manual: tasa inicial 20 →
  5 años, suma 15, primer año 33,33 %, segundo 26,66 %. Depreciación anual
  = (valor × tasa) / (100 × períodos del ejercicio).
- **Unidades de producción**: hay que capturar la producción real del mes
  por activo antes de calcular.

Reglas del proceso: el cambio de período no depende de depreciar (a
diferencia de otros sistemas, el documento de depreciación puede hacerse en
cualquier momento y no tiene que ser el último del período). Periodicidad
configurable: diaria (sin control del sistema) o el último día del período
(obligatoria; si no se deprecia, no deja cambiar la fecha de procesamiento).
El documento muestra el desglose por activo, el consolidado por área y el
consolidado por centro de costo; su resultado no se puede modificar; si hay
más de un método configurado, cada uno sale por separado. Si está
configurado el aporte de la depreciación al presupuesto y hay vínculo con
Finanzas, al confirmar se crean las obligaciones.

Contabilización base: débito a las cuentas de gasto y centros de costo de
cada activo (subelemento de reposición); crédito a la reposición acumulada
por lo depreciado. Si la entidad crea provisión para inversiones, débito a
la provisión por el total; si aporta al presupuesto, crédito a la cuenta de
aporte (o transitoria) por el por ciento y a la provisión por el resto. Si
amortiza reparaciones capitales, pases análogos con el subelemento y la
cuenta de reparación capital.

**Ciclos de depreciación** (menú Procesos): para activos de explotación
cíclica, se define por centro de costo el por ciento a depreciar en cada
período del ejercicio; la suma de todos los ciclos debe ser 100 y solo se
pueden modificar períodos posteriores al actual. Sin ciclos, se deprecia lo
mismo todos los meses. Si un mes no se calcula la depreciación, se recupera
en el último período del ejercicio.

## Inventario físico

Flujo: seleccionar hojas por áreas de responsabilidad, grupos de inventario
o centros de costo → Generar Hojas (crea el documento) → Imprimir la hoja
(hoja de trabajo del conteo) → marcar los activos contados (botón para
marcar/desmarcar todos) → Chequear (faltantes y sobrantes) → botones Altas
o Bajas para generar automáticamente los documentos por diferencias, si la
configuración lo habilita. Al confirmar una hoja se confirman también los
documentos de faltantes/sobrantes asociados. El documento admite conteo
para módulos homogéneos y se usa también para los útiles. Resultados por
activo: OK (existe y bien ubicado), Faltante (no existe), Sobrante (existe
pero no está controlado o está fuera de ubicación).

Nota del manual: no hay una opción específica de "10 % mensual"; los tres
criterios de selección (área, grupo, centro de costo) permiten armar el
chequeo periódico con el porcentaje que cada entidad programe.

## Consultas (menú Consultas)

- **Valor y depreciación acumulados** hasta una fecha (por defecto la de
  procesamiento; admite fecha anterior, nunca posterior a la de
  procesamiento). Agrupable por grupos, áreas, centros de costo, cuentas
  controladas de valor y reposición y estados. Incluye reporte de
  conciliación de saldos contra Contabilidad General. Advertencia
  importante: no permite cálculo retroactivo; hay que ir generándolo y
  conservándolo con la periodicidad deseada.
- **Conteo de activos** por grupos, áreas y centros de costo, hasta la fecha
  elegida.
- **Resumen de documentos procesados** por tipo en un período, desglosado
  por medio o por documento.
- **Traslados entre áreas** por área y rango de fechas.
- **Resumen de movimientos** por tipo de documento (período actual, rango
  o todos).
- **Comportamiento del valor y la depreciación** en el período actual o un
  rango, por área, grupo o ambos.
- **Pronóstico de la depreciación** del período, por áreas, grupo o centros
  de costo.
- **Consulta de selección**: reportes configurables por criterios de
  selección de los datos a mostrar.

## Contabilización: criterios y tipos de comprobante

Para que los asientos se generen automáticamente hay que tener las cuentas
configuradas y definir criterios de contabilización asociados a tipos de
comprobante. Al confirmar o cancelar un documento, sus criterios determinan
en qué comprobante entran los asientos; si no existe un comprobante de ese
tipo, se crea automáticamente y recoge todas las operaciones con esos
criterios hasta que se cierre. Cada criterio se asocia a un solo tipo de
comprobante. Los comprobantes se cierran desde Procesos → Terminar
contabilización o al cambiar la fecha de procesamiento. Se visualizan en
Procesos → Comprobantes contables (en proceso o procesados). Los tipos se
crean con F2 (descripción + criterios incluidos) y se eliminan con F5; en
"Cantidad de Comprobantes" (1 a 31) se define cuántos comprobantes de ese
tipo habrá en el período — el manual recomienda 31, o sea, uno diario.

## Configuración del subsistema (Sistema → Configuración)

Botones Aceptar / Cancelar / Aplicar (Aplicar solo se habilita si hubo
cambios; al salir con cambios pregunta si se salvan). La ficha "Contabilidad
Adicional" fue eliminada (ya no existe en la contabilidad presupuestada del
país).

- **General**: periodicidad de la depreciación (diaria o último día del
  período); consecutivo de documentos por período o por ejercicio; "La
  entidad NO tiene fondos para Inversión Estatal" (entidades mixtas o
  presupuestadas: no crea provisión ni tiene inversiones; al marcarla
  aparecen los por cientos de aporte); realizar desde Finanzas las
  obligaciones de compras, ventas, aporte por bajas y aporte por
  depreciación (las dos últimas exigen desmarcada la opción de no crear
  provisiones); amortizar reparaciones capitales; generar automáticamente
  los documentos por diferencias de inventario; hacer asiento sobre el
  financiamiento en la compra; por cientos de aporte para bajas, venta y
  depreciación, con la regla % Acumular = 100 − % Aportar; usar
  consecutivos automáticos por tipo de documento; usar IVA en compras y
  ventas (remite al manual de usuarios simplificados).
- **Parámetros Contables**: subelementos de gasto para tangibles e
  intangibles (elegir el de la moneda declarada en General); cuentas de
  inversión estatal y provisión para el comprobante de depreciación;
  cuentas de aporte al presupuesto por depreciación, bajas y ventas, más la
  cuenta auxiliar/transitoria que pide Finanzas (solo si están marcadas las
  obligaciones de aporte por bajas y depreciación); parámetros de
  reparación capital (subelementos y cuenta de acumulación), si está
  marcada esa opción en General.
- **Compra y venta**: para ventas, cuenta de costo de venta (diferencia
  negativa entre residual y precio), cuenta de ingreso en venta (diferencia
  positiva), inversión estatal y provisión (reversión); para compras, cuenta
  de inversión estatal/patrimonio y cuenta de financiamiento de inversiones.
- **Conceptos de Finanzas**: conceptos de documento y de contrapartida que
  Finanzas usará para las obligaciones de aporte por depreciación, bajas y
  ventas, más la causa de cancelación de obligaciones que se usará al
  revertir documentos.

## Codificadores

Generales de solo visualización: clasificador de cuentas, centros de costo,
subelementos de gasto y entidades. Propios (capturables): estados, grupos,
codificador de activos (CNMB histórico), conceptos de documento,
concepto–usuario, conceptos–grupos y consecutivos.

- **Grupos** (F2 nuevo, F5 eliminar, F4 modificar, F3 imprimir): código,
  descripción, si amortiza, cuentas de inventarios, cuenta de reposición y
  propiedades adicionales. No se puede eliminar un grupo con activos
  asignados; si el grupo tiene activos, no se pueden modificar sus cuentas
  de inventario/reposición.
- **Estados**: descripción, si aplica tasa de reposición y si aplica tasa
  de reparación. Solo se elimina un estado sin activos asociados.
- **Codificador de Activos (CNMB)**: histórico "Codificador Nacional de
  Medios Básicos"; propone tasas de reposición y reparación, pero el
  cálculo usa el % del activo, que puede modificarse. Carga importada (vía
  conversor que genera un fichero cnmb.cla, incorporable con el Analizador
  de Consultas) o manual (código, descripción, tasa de reposición y de
  reparación).
- **Conceptos**: descripción y tipo de documento (clasificado en Entrada,
  Compra, Salidas, Ventas, Modificaciones, Sistema). No se elimina un
  concepto con documentos confeccionados. Cada concepto lleva una cuenta
  de contrapartida (botón en la barra si el tipo contabiliza); en bajas,
  pestaña para marcar si el residual va a gasto (solo bajas por deterioro).
  Regla práctica: tantos conceptos de un tipo como contabilizaciones
  distintas se necesiten.
- **Consecutivos** (a nivel de entidad): nombre de agrupación por tipo de
  documento, número inicial e identificador (letra o palabra, p. ej. "A"
  para altas).
- **Conceptos–Grupos** y **Conceptos–Usuario** (a nivel de entidad):
  qué conceptos puede usar cada grupo de activos y cada usuario.
- **Actividades** (a nivel de entidad): para controlar los útiles desde
  Activos. Por defecto existe "Activos"; para útiles se crea "Útiles". Se
  puede pedir código de inventario consecutivo por actividad, con tamaño
  (cantidad de caracteres) y carácter de relleno (ejemplo del manual:
  Activos 00000100, Útiles 100…).

## Apéndice: datos de un activo

Propiedades comunes: número de inventario, descripción, grupo, área de
responsabilidad, cuenta de gasto, centro de costo (debe pertenecer a la
cuenta de gasto), valor de adquisición y reposición acumulada. Propiedades
adicionales según el grupo (definidas en Codificadores/Grupos): estado
técnico, CNMB, tasa de reposición, tasa de reparación, método de
amortización; para unidades de producción, además producción estimada,
producción real hasta el alta y producción real actualizada periódicamente.
Ejemplo de adicionales para el grupo 6 (medios de transporte): color,
marca, número de motor, chasis y chapa.

## Notas operativas útiles

- El manual cierra con el resumen de los LEEME entre el último trimestre de
  2021 y diciembre de 2022 (en 2023 no hubo nuevas versiones): mejora del
  tratamiento de errores, cambios y optimización del proceso de
  depreciación, y corrección de dificultades en documentos de bajas.
- Varias funciones remiten a un "Manual de Activos para Usuarios
  Simplificados" (compra/venta en efectivo, IVA): ese manual no está entre
  los 17 descargados; es una laguna a cubrir si aparece.
- Cuidado con la terminología: el manual usa "reposición" como sinónimo de
  depreciación acumulada y "amortización" como sinónimo de depreciación.
- La conciliación con Contabilidad no es retroactiva: si no se genera y
  conserva periódicamente, no se puede reconstruir hacia atrás.
