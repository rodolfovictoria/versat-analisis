# F — Planificación (manual 2.10, 81 p.)

> Resumen propio del manual oficial de usuario Versat-Sarasola 2.10
> (`13-13-Manuales-Versat_2.10.0-Planificacion-MC-.pdf`, actualizado nov.
> 2023, con cambios LEEME hasta sep. 2023). Resume y reorganiza el manual;
> no reproduce su texto.
>
> Advertencia importante del propio manual, que hay que trasladar a
> cualquier respuesta: en proformas, talones, monedas, columnas y reportes
> sigue apareciendo el CUC, pero su eliminación oficial ocurrió en enero
> de 2021; esas vistas, columnas y escaques del CUC ya no tienen
> utilización. Eso no invalida el resto de funcionalidades.

## Propósito del módulo

Elaborar el plan económico de la entidad y de las entidades vinculadas a su
presupuesto, bajo la misma concepción contable-financiera que el resto del
sistema, de modo que plan y ejecución vivan en una única base de datos y
puedan compararse. Objetivos declarados: cubrir los requerimientos
informativos de cada etapa del plan (sector presupuestado, empresarial,
cooperativo y otros); integrar plan y ejecución; homogeneizar cuentas,
centros de costo y subelementos; y dar a las áreas económico-financieras la
información asociada al plan.

## Vocabulario mínimo (sin esto no se entiende nada)

- **Entidad vinculada al presupuesto**: entidad que puede no tener
  personalidad jurídica pero recibe su presupuesto desde una unidad
  contable del sistema, y por tanto planifica desde ahí.
- **Talón**: plantilla o modelo para captar información primaria; una
  lista de filas que el usuario debe rellenar. Se define una sola vez, a
  nivel empresarial, y vale para todas las unidades.
- **Proforma**: un talón ya rellenado con datos, por una unidad o entidad
  vinculada. Tantas proformas como entidades necesiten registrar
  información con ese talón.
- **Indicador**: concepto planificable y controlable (ingresos por
  servicios, cumplimiento de normas, etc.); se define en árbol, por grupos.
- **Parámetros normables / Normas**: conceptos con un nivel de gasto
  unitario establecido; una norma agrupa uno o varios parámetros normables
  para restringir el gasto de una actividad.
- **Presupuesto**: los valores planificados en todas las categorías del
  plan.
- **Notificación**: cifras del plan aprobadas por un nivel superior hacia
  un nivel inferior. **Modificación**: cifras del plan que se cambian en
  etapa de ejecución, sobre el primer plan desagregado y aprobado.

## Niveles de acceso (se otorgan en Configuración)

- **Rector de Planificación**: todas las opciones, incluida la creación y
  modificación de codificadores y la definición de talones y modelos de
  notificación.
- **Especialista de Planificación**: limitado en la definición de
  indicadores, talones y modelos de notificación; procesa proformas y
  manipula normas, modificaciones, etc.
- **Consultor de Planificación**: consulta toda la información sin
  modificarla; accede a reportes y a la visualización de presupuestos.
- El Especialista Principal, como en todo el sistema, trabaja en todas las
  funciones y opciones.

## Interfaz y flujo general

El panel vertical izquierdo ofrece seis funciones: Proformas, Indicadores,
Presupuestos, Restricciones por normas, Notificaciones y Modificaciones y
Proceso Productivo. El menú principal y la barra de herramientas tienen
opciones fijas y otras que varían según la función seleccionada.

Flujo general del proceso:

1. Definir codificadores y configuración, y crear la versión oficial del
   ejercicio.
2. Captar las proformas de las entidades vinculadas y de la propia unidad;
   el usuario comprueba su reflejo en los presupuestos y en los
   indicadores, y cualquier rectificación se hace siempre en el documento
   original (la proforma), reajustándose automáticamente el plan.
3. Configurar y ejecutar los traspasos (vista de Proceso Productivo).
4. Validar las restricciones de la versión (normas, notificaciones y
   modificaciones, según la etapa).
5. Exportar la información agregada al nivel superior.

## Codificadores (menú Sistema)

Cada codificador tiene su página, con alta, modificación, baja y opciones
de exportación e importación para compartir definiciones entre niveles
informativos afines:

1. **Entidades vinculadas al presupuesto**: nombre, código, unidad del
   sistema a la que se asocia y tipo (presupuestada, empresarial u
   organizaciones y asociaciones).
2. **Etapas de planificación**: codificador no editable, solo de consulta
   de las etapas por las que transita el proceso.
3. **Conceptos restrictivos**: conceptos que serán notificados o
   modificados; llevan código, descripción y la definición de los elementos
   que agregan o restringen. Se admiten conceptos sin definición de
   agregación, si son necesarios para la notificación.
4. **Clasificación de modificaciones**: para organizar las modificaciones.
5. **Materias primas y materiales**: árbol; los consumos se registran
   siempre en los últimos niveles, lo que facilita la agregación del plan
   de compras en niveles superiores. Requisito previo: haber definido en
   Configuración qué elementos corresponden al gasto material, o no se
   podrán asociar subelementos a cada surtido. Reglas: a un material solo
   se le añade un nivel si no tiene precio definido; en niveles inferiores
   con genérico, la unidad de medida es la del genérico y no se cambia
   (el subelemento sugerido es el del genérico, pero sí se puede
   modificar); se puede modificar todo salvo la unidad de medida en ese
   caso; solo se eliminan niveles sin consumos planificados en sus
   subordinados; el precio se configura solo en los niveles subordinados o
   últimos, por ejercicio, y una vez configurado ya no admite más niveles;
   la configuración de precios puede copiarse de un ejercicio a otro si el
   destino no tiene nada configurado. Exporta e importa a un fichero
   "Materiales.cla" (código, descripción, unidad de medida, subelementos y
   precios por ejercicio).
6. **Cargos**: plantilla de cargos de la entidad, no asociado al subsistema
   de Nóminas; a cada cargo se le declara su salario en el ejercicio.
   También con exportación e importación.
7. **Proveedores**: se captan desde el clasificador de Entidades del
   sistema (Configuración) los que interesan a la planificación.

## Configuración del subsistema (por páginas)

1. **General**: unidad de medida en que se reflejará el "valor" para
   producciones valoradas y materiales sin precio (costo por peso); cuenta
   de cargos diferidos a la que se traspasarán los gastos no prorrateados
   en determinados periodos, si se usa el mecanismo de traspasos; versión
   que se propondrá automáticamente para el próximo ejercicio (usuarios
   simplificados); detener o no el cierre del periodo si la versión del
   plan en ejecución no está ajustada según las restricciones de
   notificación oficial y modificaciones vigentes; y, trabajando con bases
   agregadoras cuyas unidades tengan moneda de presupuesto distinta de la
   agregadora, preservar o no en las copias de versiones el presupuesto en
   moneda origen.
2. **Cuentas a planificar**: qué cuentas entran en la planificación,
   clasificadas en ingresos, gastos por elementos, costos u otras.
3. **Uso exclusivo de Planificación**: centros de costo y subelementos que
   solo registran gastos en planificación, no en ejecución.
4. **Salario**: por ejercicio, elemento y subelementos para el control del
   salario, salario básico, 9,09% y fondo de tiempo en horas y días.
   Duplicable de un ejercicio a otro.
5. **Tasas de cambio**: para cada moneda distinta de la contable que se
   use en el plan.
6. **Elementos de gasto material**: qué elementos se consideran gasto
   material (materias primas y materiales, combustibles, energía,
   depreciación y amortización, otros gastos monetarios).

## Versiones y etapas

Se pueden crear diversas versiones del plan por ejercicio, y obtener
copias según el interés del usuario. Cada versión tiene una descripción y
transita por etapas predefinidas; **solo una versión por ejercicio puede
ser la oficial**, y es la que se toma en cada selección de los paneles
informativos para ese ejercicio.

- **Anteproyecto**: solo se introducen planes totales en el ejercicio; las
  únicas restricciones validadas son las configuradas por normas.
- **Desagregación**: se parte de una notificación inicial, que queda como
  restricción para la desagregación mensual; el plan debe cumplir las
  restricciones de las normas y la notificada.
- **Ejecución**: solo se ajusta el presupuesto a partir de modificaciones
  solicitadas que varíen las restricciones, y solo pueden modificarse los
  planes de periodos no cerrados en Contabilidad.

## Talones: definición

Un talón se identifica por un número único (sin consecutivo obligatorio),
una descripción y una clasificación en **Captura** o **Reporte**, más una
clasificación de Ajuste. Los talones de captura se diseñan para un tipo de
entidades; pueden ser talón General o del Proceso Productivo.

**Talones de captura**:

- **Producciones físicas**: plan de ingresos, gastos y costo a partir de
  volúmenes en unidades físicas. Es el único talón elegible para planificar
  producciones o servicios basados en elementos de ficha de costo
  (ejemplo del manual: el azúcar crudo, en TM).
- **Producciones valoradas**: lo mismo, pero con volúmenes de venta y
  producción en valores (pesos) (ejemplo: confección de muebles o moldes).
- **Co-productos**: talón sencillo, con tipos de fila limitados, porque su
  costo se conforma solo con lo deducido de las producciones principales.
- **Áreas**: presupuesto de gastos de áreas no vinculadas directamente a
  una producción o servicio, cuyos gastos pueden o no distribuirse
  (traspasos) a varias producciones o actividades no mercantiles (ejemplo:
  gastos de dirección de una unidad).
- **Actividades no mercantiles**: presupuesto de ingreso, gasto y costo de
  actividades que, sin ser mercantiles, pueden generar ingresos (ejemplo:
  comedores y cafeterías); sus gastos no se distribuyen.

**Talones de reporte**: para obtener información agregada del presupuesto
y de los planes de indicadores de una unidad. **Talones de ajuste**: son
de captura, pero su único objetivo es ajustar valores del presupuesto en
etapa de anteproyecto, admiten cifras negativas, solo tienen sentido en el
nivel central y nunca se tienen en cuenta en la agregación.

**Filas del talón** (cada una: letra F + número de hasta cuatro cifras, sin
repetir dentro del talón, + descripción):

- **Título**: solo descriptiva.
- **Editada**: se capta un valor; puede registrarse o no como incidencia en
  el presupuesto. Si incide, hay que clasificarla explícitamente como
  ingreso, gasto u otra, con su cuenta (y para gastos, grupo presupuestario
  y partida). Las cuentas y centros que se eligen en el talón corresponden
  a la apertura de esos clasificadores a nivel empresarial. En talones de
  reporte no se configura incidencia. Opción "Indicador de producción"
  (solo filas en talones de producción): preestablece que al llenar la
  fila en la proforma, su valor se registre en el indicador de esa
  producción concreta.
- **Calculada**: su valor sale de evaluar una expresión con otras filas
  del propio talón; puede registrarse como incidencia igual que la editada
  (salvo en talones de reporte).
- **Indicador**: se le define el indicador que recibirá los valores; si el
  indicador es desglosado, en la proforma habrá que desglosar por centros
  de costo.
- **Desglosada**: agrupa el resultado de un desglose (partidas, ingresos,
  servicios, otros); exige una sola cuenta a desglosar; exclusiva de
  talones de captura.
- **Agregada**: se configuran los elementos que se agregan para dar el
  resultado.
- **Ventas**: al crearla se crean automáticamente dos filas de ingresos
  (moneda contable y alternativa; esta última ya sin uso tras la
  eliminación del CUC).
- **Inventarios al inicio y final del ejercicio**: se comportan como
  editadas, pero en etapas posteriores al anteproyecto el desglose mensual
  entre una y otra es automático (el inventario inicial de un periodo es
  el final del anterior, y a la inversa).
- **Producción equivalente al inicio y final**: igual juego que los
  inventarios.
- **Materiales**: habilitada en todos los talones excepto el de
  co-productos. **Mano de obra**: igual excepción.
- **Insumos propios**: en talones de producciones físicas, valoradas,
  áreas y actividades (no en co-productos).
- **Producción para insumo**: al insertarla se inserta automáticamente una
  fila de traspaso de producciones propias.
- **Costo deducido**: solo en talones de co-productos; recibe la deducción
  del costo de la producción principal.
- **Deducción de co-productos**: en talones de producción, transfiere el
  costo a los co-productos generados en esa producción.
- **Traspaso de gastos indirectos**: en talones de áreas de gasto; refleja
  el gasto traspasado; no editable.
- **Gastos indirectos**: registra el gasto recibido por traspaso desde
  otras áreas; en talones de producción y de otras actividades.
- **Gastos diferidos**: registra el gasto diferido al declarar un traspaso
  que no incluye el total del gasto del área; solo en talones de áreas.

**Asociación de talones a bienes o servicios**: si hay más de un talón
del mismo tipo, hay que precisar cuál se usa para cada bien/servicio
(opción en la barra de herramientas, solo a nivel empresarial, en la
página Talones de la vista Proformas; solo se habilita sobre un talón de
producciones físicas o valoradas). Una producción ya planificada por un
talón no puede asociarse a otro salvo que se eliminen su proforma y su
asociación anterior; mientras no esté asociada a un talón, no puede
planificarse. Esta asociación, como la creación de talones, debe hacerse
en el nivel superior o en niveles inferiores por orientaciones específicas.

## Proformas

La vista Proformas se divide en proformas de talones generales y del
proceso productivo (producción, áreas de gasto y otras actividades). Las
de talones de captura solo se abren a nivel de unidad; las de reporte
también pueden habilitarse a nivel empresarial. Disponen de exportación,
importación y agregación.

- **De talones de captura generales**: se indica la entidad ejecutora
  (una vinculada a la unidad activa o la propia unidad, filtrada según la
  esfera del talón: presupuestada, empresarial, organizaciones,
  asociaciones u otras). Comportamiento por fila: títulos (no se captan);
  indicadores (en anteproyecto solo totales; después se desglosan por
  meses); desglosadas (ingresos, gastos, servicios tarifados, costos u
  otros, con análisis por niveles de cuenta o centros y subelementos);
  calculadas (el cálculo se hace al abrir, al guardar o con la acción
  Calcular); editadas (con incidencia en el presupuesto o solo para
  cálculos internos). Son imprimibles; pueden modificarse tras la
  confirmación y los cambios se reflejan en sus incidencias al guardar; y
  son agregables para consolidar varias unidades en un nivel superior y
  exportarlas a otros Versat.
- **De talones de reporte**: siempre son salidas del sistema; se crean en
  cualquier nivel mostrando datos agregados; pueden tener filas editadas y
  calculadas sin incidencia en el presupuesto; tienen existencia
  momentánea (al abrirse, no se confirman ni se guardan); imprimibles en
  edición.
- **De talones de ajuste**: como las de captura, pero no agregables: solo
  valen en el nivel donde se captan.
- **Del proceso productivo**: como las de captura, pero hay que seleccionar
  con qué producción, área o actividad se corresponden; a veces hay que
  precisar la incidencia durante la edición (el talón puede indicar que
  una fila incide en una cuenta de ingreso sin precisar cuál, y el usuario
  debe entrar a la fila y reflejar la cuenta correcta o la planificación
  no expresará los resultados previstos); pueden relacionarse entre sí
  (producción, áreas, actividades) mediante insumos propios, co-productos
  y traspasos; y se visualizan desde la vista de Proceso Productivo tanto
  a nivel empresarial (consolidando unidades) como a nivel de unidad, y se
  exportan en la agregación tal como fueron concebidas, no agregadas.

### Tratamiento de las filas del proceso productivo

- **Ventas**: captura por surtidos (si la producción tiene apertura) o por
  la producción total. Tres métodos: (1) ventas por monedas (volumen y
  precio por moneda); (2) ventas por precio en moneda contable (se elimina
  el por ciento en moneda alternativa); (3) ventas con precio total en
  moneda contable (se elimina la parte en moneda alternativa). Para
  producciones valoradas (unidad de medida en pesos) hay un único método:
  moneda en que se planifica vender (solo CUP) e importe. Advertencia del
  manual: los métodos 2 y 3 solo se aplican en entidades que tengan
  declarada moneda alternativa en Configuración, por lo que ya no son
  aplicables; y en el método 1, sin moneda alternativa declarada, todos
  los ingresos van a moneda contable. Al pulsar Aceptar tras captar
  volúmenes y demás indicadores, el sistema calcula los ingresos y
  actualiza las filas correspondientes.
- **Materiales**: cuatro métodos de presupuestar el gasto, combinables en
  una misma proforma; los dos primeros solo para producciones físicas y
  exigen una fila con el indicador de volumen de producción bruta
  configurado para la producción: (1) norma de consumo por unidad de
  producción (el más recomendado; multiplicada por el volumen bruto da el
  consumo, y con el precio, el gasto; es el que permite lograr el plan de
  compras); (2) gasto material para la unidad de producción según la base
  de la ficha de costo (no identifica qué material se planifica, solo se
  asocia la norma al subelemento); (3) consumo total de material para el
  volumen total (cantidad por centro de costo de cada material; en
  desagregación se desglosa por meses); (4) importe total por centros de
  costo y subelementos (el más elemental; no permite plan de compras).
  Para actividades hay que especificar además las cuentas de gasto en cada
  moneda. El botón "Resumen de gastos" da el desglose por cuenta, centro y
  subelemento para una moneda.
- **Mano de obra**: dos métodos excluyentes (hay que elegir uno; para
  cambiar hay que eliminar todas las filas del método anterior): (1)
  tiempo total por cargo para el volumen total de producción; (2) gasto
  total para el volumen total. Ambos exigen valores en la fila de
  producción bruta. En el primero, el sistema muestra la tarifa según el
  cargo y calcula gasto total = tiempo total × tarifa (hay que pulsar
  Enter tras cada cifra o selección); en desagregación se puede desglosar
  el tiempo por periodo, y en el segundo, el gasto. En el resumen de gasto
  se aplican el por ciento de vacaciones y los impuestos: los empresariales
  sobre lo reflejado en el subelemento salario más lo calculado por
  vacaciones; y si hay impuestos variables configurados, se aplican a los
  métodos de norma por cargo y tiempo total por cargo según el cargo
  planificado, sobre salario + vacaciones + impuestos empresariales.
- **Insumo de producciones propias**: capta qué producciones de la entidad
  se van a insumir, su volumen (en la unidad de medida de la producción a
  insumir) y el centro de costo del gasto (en proformas de producción se
  propone automáticamente la unidad de costo y se puede elegir cualquiera
  de sus aperturas). Solo pueden elegirse producciones configuradas y con
  proforma elaborada en la unidad donde se planifica el insumo. A partir
  de los insumos captados se actualizan automáticamente las proformas de
  las producciones seleccionadas. La fila muestra valor 0 mientras solo
  tenga el desglose de insumos y no el gasto del traspaso; si la proforma
  procede de una importación por agregación, muestra solo el resumen de
  gastos en modo lectura.
- **Producción para insumo**: fila de solo lectura, que se llena
  automáticamente con las demandas de insumo de otras producciones, áreas
  o actividades; su total refleja un volumen necesario en el cálculo del
  volumen de producción bruta y debe aparecer explícitamente.
- **Costo deducido / deducción de co-productos**: en la proforma del
  co-producto debe existir una fila de volumen de producción bruta, que se
  valida contra la suma de los volúmenes deducidos de las distintas
  producciones (si no la hay, contra la fila de volumen de ventas). El
  costo total de los co-productos se deduce de las producciones
  principales, rebajándose en la fila de deducción de co-productos (en la
  subcuenta de gasto y centro configurados para el traspaso de la
  producción principal, en el subelemento de traspaso del co-producto, al
  costo predeterminado por volumen) y aumentando en la fila de costo
  deducido de la proforma del co-producto. La fila de deducción solo
  refleja, en negativo, el valor calculado de los volúmenes de
  co-productos a su costo predeterminado; los gastos se rebajan con los
  traspasos y se muestran en negativo al ejecutar el traspaso, indicando
  que disminuye el presupuesto de esa proforma.

## Agregación de proformas y de reales

- **Exportación agregada** (nivel empresarial): calcula un plan agregado
  para el grupo de unidades y ejercicios seleccionados a partir de los
  talones definidos, agregando todas las proformas confirmadas; las
  proformas agregadas portan la información hacia el nivel superior
  (incidencias en cuentas, grupos y partidas, y plan de indicadores). El
  fichero se identifica con el código de unidad igual al del grupo agregado,
  el ejercicio con su fecha inicial y cada periodo con su fecha de inicio;
  los indicadores, con su código y unidad de medida. Exige homogeneidad
  en talones, clasificadores contables y de objetos de gasto, codificadores
  de indicadores y unidades de medida, y el cumplimiento de todas las
  restricciones del nivel. El grupo de unidades debe crearse en
  Configuración y tendrá el código de la unidad contable del nivel superior
  que recibirá la información (tanto de plan como de real).
- **Importación** de proformas: recepciona proformas desde un fichero
  .agr de una agregación de un nivel inferior, chequeando coincidencia de
  ejercicio, etapa de planificación, existencia de la unidad contable, del
  talón base y correspondencia de la definición de sus filas con la
  información de la proforma.
- **Agregación de reales**: exportación del real del periodo en forma
  agregada (nivel empresarial: suma de los indicadores en las unidades del
  grupo; fichero identificable igual que el del plan) e importación del
  real (solo en una unidad activa cuyo real se obtiene por agregación de
  un nivel inferior), con validación rigurosa (código de unidad del
  fichero, ejercicio, periodo y unidad de medida coincidentes) e informe de
  éxito o lista de errores.

## Plan de compras

Solo se logra por dos de los cuatro métodos de presupuestar materiales:
los que identifican cada materia prima o material. Pasos: una vez captadas
y confirmadas las proformas del proceso productivo, se dispone de los
consumos y se elabora el plan de compra desde el menú de la vista de
Proformas. Se conforma en las entidades a nivel empresarial; en él se
pueden especificar los volúmenes a adquirir de cada proveedor. En bases
agregadoras se importan los planes de compra de cada unidad; a nivel de
unidad se ve cada uno, y a nivel empresarial, el resumen de todos.

- El consumo material a nivel empresarial se calcula automáticamente desde
  los consumos de las proformas confirmadas de cada unidad, más los
  consumos de los planes de compra de cada unidad, por producto o material.
  A ese nivel se captan existencias al inicio y al final, y se calcula:
  Necesario Comprar = Consumo − Existencia Inicial + Existencia Final
  (para materiales expresados en valores, el consumo coincide con lo
  necesario a comprar).
- Si no hay plan a nivel empresarial, se sugiere la sumatoria de los
  planes de las unidades, también para el desglose por proveedores. El
  desglose por proveedor está habilitado para todos los materiales (a nivel
  de unidad solo se muestra); a nivel empresarial, la cantidad por
  proveedor debe coincidir con la necesidad a comprar; por defecto todo se
  asigna al proveedor principal si no hay desglose. Al volver a entrar, si
  lo necesario no coincide con el desglose, los materiales afectados se
  señalan en rojo.
- Opciones: Mostrar, Eliminar (para recalcular desde los planes de las
  unidades en bases agregadoras), Exportar (previa actualización del plan
  empresarial y chequeo de coincidencia necesidad–desglose; si no coincide
  aparece un mensaje y hay que ajustar el desglose) e Importar (chequea
  ejercicio y existencia de la unidad; para cada surtido debe existir el
  material o un nivel que lo contenga, y los proveedores del desglose
  deben existir; pregunta si se agrega al plan existente — sumando — o si
  se elimina el plan de la unidad).

## Indicadores

Definición en árbol (grupos e indicadores), solo a nivel empresarial. Un
grupo se identifica por código y nombre no repetibles; un indicador, por
código (el sistema lo prefija automáticamente con el del grupo), descripción
y unidad de medida, indicando si sus valores periódicos pueden sumarse para
el total del ejercicio, si se planifica y controla por centros de costo o
grupos presupuestarios, y si es calculado a partir de otros indicadores
(en cuyo caso se genera su expresión con el generador de expresiones).
Reglas de baja: un grupo solo se elimina si no tiene indicadores definidos
a partir de él (si sus indicadores están inactivos, queda desactivado); un
indicador solo se elimina si no tiene valores de plan y/o real introducidos
(en caso contrario, se desactiva). Hay un botón para mostrar u ocultar
grupos e indicadores inactivos, y la activación de inactivos también es
solo empresarial. Importación y exportación de la definición en fichero
.cla (al importar sobre una definición previa, se agregan los que no
existen).

Operaciones: captar el estimado y el real del año anterior para indicadores
no calculados (con desglose por centros de costo si el indicador es
desglosado); captar el real del ejercicio en curso en una unidad activa
(indicador + valor real del periodo o de la fecha de procesamiento según
Contabilidad; si el indicador se puede totalizar, el acumulado se calcula
automáticamente, si no, se teclea; desglosado por centros si corresponde);
y "Ver Documentos", que desde el plan de un indicador salta a los
documentos primarios (proformas) donde se introdujo su plan.

Reportes de indicadores: Plan de Indicadores (según la etapa de la versión
oficial, desagregado por periodos o no; si son desglosados por grupo, con
el detalle); Real de Indicadores (con acumulado); Ejecución del Plan
(plan y real de un grupo de indicadores seleccionado; solo a nivel de
unidad; para usuarios con interfaz simplificada aparece en los reportes de
la vista de presupuestos).

## Presupuestos

Función que presenta los presupuestos de ingresos, gastos por elementos,
costos de venta y otros, obtenidos al confirmar los documentos primarios.
Muestra la versión oficial del ejercicio seleccionado, consolidada en la
unidad seleccionada o a nivel empresarial, organizada en páginas y sin
posibilidad de modificación en ese contexto. En anteproyecto solo se ven
totales; en etapas siguientes, distribuidos por periodos y totalizados; en
la barra inferior de cada página aparece el total de todas las cuentas.

Opciones: **Ver Documentos** (desde una cuenta, lista las proformas que la
afectan; se pueden abrir pero no editar); **Imprimir**; **Reconstruir
Presupuesto** (recalcula el presupuesto si hubo cambios); **Agregar
Consolidado** (resume las proformas por talones y por unidades para
agregar consolidado); **Importar Consolidado** (importa los consolidados
de presupuesto e indicadores).

## Reportes (vista de Reportes)

- **Planificación resumida**: con el nivel de consolidación que pida el
  usuario (apertura de cuentas y centros de costo a consolidar).
- **Totales por centros de costo**: tablas de salida con filas abribles
  desde cualquier nivel del centro; filtrable, con restricción de cuentas
  y opción de expresar la información en unidades, miles o millones de
  pesos.
- **Gastos por partida / por elementos / por subelementos**: resumen de
  gastos de la partida o elemento elegido, abierto por unidades, con
  restricción opcional de cuentas.
- **Reporte de normas**: normas valorizadas para el grupo presupuestario
  seleccionado, obteniendo promedios.
- **PITS** (Presupuesto de Ingresos por Servicios Socioculturales): de
  cada talón, sus servicios socioculturales y su ingreso, con total por
  talón y total de ingresos en servicios socioculturales.
- **Plan de producción**: plan de los bienes y servicios de la entidad,
  total o por periodo.
- **Utilidad de la producción**: utilidades brutas por productos, totales
  o desglosadas por productos.
- **Presupuesto por área**: plan de gastos de cada área por cuentas,
  centros de costo y subelementos.
- **Estado de rendimiento**: uno de los reportes más importantes de la
  etapa: ingresos y egresos previstos y resultado esperado, por unidad
  contable, consolidado (nivel empresarial) o por grupos de unidades,
  para el periodo seleccionado o un rango, con acumulado.
- **Resumen de proformas**: resumen de las proformas elaboradas y en qué
  unidades se realizaron.
- En los parámetros de solicitud puede marcarse incluir información de
  ejecución (columna con el real ejecutado hasta el periodo seleccionado);
  a nivel empresarial la solicitud puede limitarse a un grupo de unidades;
  y se puede añadir un comentario que saldrá al pie del reporte.

## Notificaciones y modificaciones

Vista con tres páginas: Notificaciones Oficiales, Modificaciones y
Restricciones Vigentes. Gestiona las restricciones que el nivel superior
impone en las etapas de desagregación y ejecución.

**Notificaciones oficiales** (submenú propio, más barra de herramientas y
menú contextual), en tres páginas:

- **Modelos**: como los talones, pero para notificar el presupuesto. Se
  crean, modifican, eliminan, copian, exportan e importan; su confección
  solo se habilita a nivel empresarial. Un modelo lleva identificación y
  descripción, y filas que se corresponden con conceptos restrictivos:
  cada fila lleva número precedido por F, el concepto restrictivo a
  notificar (si no está en la lista, se puede crear desde el botón que
  accede al codificador de conceptos), su clasificación (límite de gastos,
  destino específico, límite de ingresos u otro) y, si su valor depende de
  otras filas, una expresión. Un modelo sin uso puede eliminarse. Es
  imprescindible que el nivel receptor tenga importado el modelo en el
  que se basa la notificación; si no, no podrá recepcionarla.
- **Recibidas**: la notificación recibida (en unidad activa) o todas las
  recibidas (a nivel empresarial, con la unidad receptora). Tratamiento a
  nivel de unidad; a nivel empresarial solo se visualizan. Al recepcionarse
  llegan en el estado en que estaban al exportarlas el nivel superior.
  Solo se admite una notificación oficial por unidad o entidad. Se valida
  que corresponda con la unidad y el ejercicio seleccionados y que exista
  el modelo en el que se basa. Opciones: confirmación, eliminación,
  impresión e importación.
- **Emitidas**: la notificación emitida (o todas, a nivel empresarial, con
  la unidad o entidad destinataria). Condiciones para emitir: unidad
  contable activa, versión oficial del ejercicio en etapa de desagregación
  y al menos un modelo de notificación oficial. Se crea en estado
  preliminar (editable mientras no se confirme, con el botón Confirmar o
  por menú). Al elegir modelo y entidad destinataria, las filas se llenan
  automáticamente con los conceptos y los valores del presupuesto
  confirmado como predeterminados, modificables por la instancia emisora;
  si hay filas calculadas en el modelo base, hay que ejecutar la opción de
  calcular al terminar la captura, luego salvar y, si se desea, confirmar.

**Modificaciones**: panel izquierdo con los registros según la
clasificación de modificaciones (que filtra lo visualizado) y dos páginas
a la derecha (recibidas y emitidas). Solo se habilitan en una versión en
etapa de ejecución. Recibidas: tratamiento a nivel de unidad (a nivel
empresarial solo se visualizan); llegan en el estado en que estaban al
exportarlas; solo se admite una modificación por unidad o entidad con el
mismo consecutivo y clasificación; el consecutivo de una recibida no es el
de la unidad receptora, sino el de la emisora; se valida unidad y ejercicio.
Emitidas: creación, edición, eliminación, confirmación, impresión e
importación. Condiciones para emitir: unidad contable activa y registro
seleccionado. Se crea en estado preliminar y editable hasta confirmar.
Datos esenciales: fecha, consecutivo generado automáticamente, entidad
destinataria y descripción o referencia; se agregan tantas filas como se
desee, sin repetir el mismo concepto en una misma modificación. Cada fila:
número con F, concepto restrictivo a modificar (creable desde el
codificador), clasificación de la restricción (límite de gastos, destino
específico, límite de ingresos u otro); se muestra automáticamente el valor
planificado, se introduce la variación y el sistema obtiene el nuevo valor
aprobado.

**Restricciones vigentes**: visualiza siempre las restricciones impuestas
por notificaciones oficiales y modificaciones: panel izquierdo con todos
los grupos de unidades (nivel empresarial) o la propia unidad más sus
entidades vinculadas (nivel de unidad); a la derecha, los conceptos
restrictivos aprobados con su valor inicial por notificación oficial, la
última fecha de modificación, el valor aprobado actual y la clasificación
vigente. El submenú Restricciones permite imprimir lo visualizado. Un botón
permite elegir si se muestran las restricciones en estado preliminar o
solo las confirmadas. Un icono precediendo al concepto indica que la
restricción no se está cumpliendo, lo que puede implicar que no se permita
la exportación del plan a instancias superiores (el comportamiento depende
de la clasificación de la restricción).

## Proceso productivo

Vista para la planificación empresarial del proceso productivo (producción
de bienes/servicios, sus ingresos por ventas, sus gastos directos, el
traspaso de gastos de áreas no productivas o indirectas, y los ingresos y
gastos previsibles en actividades no mercantiles que lo aseguran). Aunque
se concibió para el sector empresarial, el manual señala que puede usarse
en cualquier entidad. Panel izquierdo con los clasificadores de bienes y
servicios, áreas de gasto y otras actividades; panel derecho con el plan
del elemento seleccionado para el ejercicio.

- **Bienes/Servicios**: árbol; la planificación se hace en el nivel de
  mayor desglose, al que se le pueden detallar surtidos. Todos los
  productos anidados a un genérico heredan su unidad de medida, y sus
  códigos se forman separados por un punto según el nivel. Crear, modificar
  o eliminar solo a nivel empresarial (a nivel de unidad esas opciones
  aparecen deshabilitadas); con exportación e importación. En un nivel no
  terminal se visualiza el plan agregado de las producciones anidadas, con
  opción de editarlo o eliminarlo. Al agregar una producción hay que
  configurar sus cuentas relacionadas y sus indicadores (botón de
  configuración): deben incluirse todas las cuentas a planificar
  (clasificadas adecuadamente; solo pueden repetirse las de ingreso para
  moneda contable y alternativa si se pide, y no puede faltar ninguna),
  que deben ser aperturas o las mismas del genérico; los indicadores de
  volumen deben tener igual unidad de medida que la producción, y los de
  costo, la unidad de medida que refleja "valor" (seleccionada en la
  configuración); todos los indicadores deben ser diferentes, salvo los de
  venta para las dos monedas. Hay una página nueva para "Otros centros de
  costo relacionados", por si hay que reflejar gastos de la producción en
  un centro que no es la unidad de costo ni una de sus aperturas. Si el
  botón de configuración no está marcado al aceptar, no se valida ni se
  guarda la configuración; para salvarla debe estar completa, incluso la
  de los surtidos (que piden cuentas de ingreso por monedas e indicadores
  de volúmenes de venta; por defecto los surtidos muestran las cuentas de
  la producción principal, pero los indicadores hay que escogerlos). Si se
  configura la producción, se exige que los surtidos queden configurados
  también.
- **Áreas de gasto**: subconjunto de las áreas de Configuración que se
  planificarán como áreas no vinculadas directamente a una producción.
  Se les asocia una cuenta de gasto en moneda contable y uno o varios
  centros de costo. La relación con centros es la configurada en Costos y
  Procesos, aunque puede actualizarse desde aquí sin depender de que ese
  subsistema esté instalado. Las cuentas elegidas deben estar configuradas
  "a planificar". Al seleccionar un área se ve su plan en la versión
  escogida, editable o eliminable solo a nivel de la unidad contable a la
  que pertenece el área.
- **Otras actividades**: codificador con alta, modificación y baja; cada
  actividad lleva código y descripción, y puede configurársele o no una
  cuenta de ingresos solo en moneda contable, una o varias cuentas de
  gasto y uno o varios centros de costo. Su plan se ve, edita o elimina
  con una unidad contable seleccionada. Incluye el menú de traspasos
  (configuración, ejecución, visualización de resultados y deshacer),
  activo solo a nivel de unidad contable.

### Tratamiento de los traspasos

Cuatro variantes:

1. Traspaso de producciones propias para ser insumidas en una o varias
   áreas, y en una o varias actividades.
2. Traspaso de producciones propias para ser insumidas en una o varias
   producciones de la misma unidad contable.
3. Traspaso de gastos indirectos de un área de esa categoría a otras
   actividades o a una o varias producciones.
4. Deducción del costo de la producción principal (co-producto).

**Configuración**: el subelemento de traspaso puede variar de un ejercicio
a otro, por lo que se configura por ejercicio contable; y como en algunas
entidades el traspaso solo se ejecuta en determinados meses, se especifican
los meses de ejecución. Para producciones, la cuenta de gasto (cuenta de
proceso) y el centro de costo (unidad de costo) están asociados a cada
producción y esa será la cuenta del traspaso; en áreas y actividades puede
haber varias cuentas y centros, por lo que la cuenta y el centro que
intervendrán se toman de la configuración de las filas de insumo de
producciones propias y de costo deducido de la producción principal. Las
áreas a configurar deben ser de responsabilidad (las del plan) y los
subelementos de traspaso deben pertenecer a ese elemento. Se configuran:
(1) la información a considerar en los "orígenes" durante el traspaso de
gastos desde las áreas de responsabilidad, con cuatro bases de
distribución (por volumen, por por ciento, por saldo y por subelemento);
(2) el centro de costo y subelemento donde cada producción o servicio debe
recibir los gastos traspasados, ya vengan de un área o de una producción a
insumir.

**Ejecución**: incluye todas las variantes y admite traspasar producciones
entre diferentes unidades. Para evitar ciclos, se ejecuta en un orden
fijo: (1) deducción del costo de la producción principal (co-producto);
(2) traspaso de producciones propias para ser insumidas en áreas o
actividades; (3) traspaso de gastos de un área a otras actividades o
producciones; (4) traspaso de producciones propias para ser insumidas en
producciones. Se chequean orígenes y destinos en cada variante según las
filas que intervienen en cada tipo de talón (en producción: insumos propios,
gastos indirectos recibidos, producciones para insumo, deducción de
co-productos; en co-producto: costo deducido y producciones para insumo;
en área: insumo propio y traspaso de gastos indirectos; en actividad:
insumo propio y gasto indirecto recibido).

**Deshacer la ejecución**: hay que invocarlo cuando cambia la configuración
de los traspasos, cuando se modifica, elimina o crea alguna proforma, o
directamente a solicitud del usuario, porque los traspasos pueden quedar
inconsistentes ante cambios en el plan.

**Mostrar la ejecución**: reporte con orígenes y destinos y sus desgloses
por periodos, en tres bloques: traspasos de gastos indirectos (por área y
por producción/actividad), deducción de co-productos (por co-producto y
por producción) y traspasos de producciones insumidas (por
producción/actividad/área y por producción).

## Notas operativas (errores frecuentes que el manual previene)

- Rectificar siempre en la proforma original: cualquier cambio posterior
  en el presupuesto debe nacer ahí, o el plan no se reajusta solo.
- No planificar una producción sin asociarla antes a su talón; y no
  reasociarla sin eliminar antes su proforma y su asociación anterior.
- En talones del proceso productivo, no dejar sin precisar una incidencia
  que el talón dejó abierta (cuenta sin precisar): la planificación no
  expresará los resultados previstos.
- En la configuración de bienes/servicios, no aceptar sin el botón de
  configuración marcado: no se valida ni se guarda nada; y si se configura
  la producción, dejar configurados también sus surtidos.
- No exportar el plan agregado sin homogeneidad de talones, clasificadores
  y codificadores entre niveles, ni sin cumplir las restricciones del
  nivel; y no importar un .agr sin comprobar ejercicio, etapa, unidad,
  talón base y correspondencia de filas.
- En el plan de compras, la cantidad por proveedor debe coincidir con la
  necesidad a comprar; si no, el material queda señalado en rojo y la
  exportación se bloquea con mensaje hasta ajustar el desglose.
- En notificaciones, el receptor debe tener importado el modelo en el que
  se basa la notificación, o no podrá recepcionarla; y solo cabe una
  notificación oficial por unidad o entidad (igual regla, por consecutivo y
  clasificación, para las modificaciones recibidas).
- Tras cualquier cambio de configuración de traspasos o de proformas,
  deshacer y volver a ejecutar los traspasos antes de dar el plan por
  cerrado.
- Ignorar todo lo que diga CUC: es moneda eliminada en 2021 y sus
  columnas, métodos y escaques ya no tienen utilización.
- Cambio LEEME 2021–2022 recogido al final del manual: mejora del
  mecanismo de tratamiento de errores (único cambio listado para este
  subsistema en ese periodo).
