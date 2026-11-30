# A — Diseñador de Reportes (manual 2.10, 15 pp., actualizado nov-2023; wiki 15/09/2023)

Resumen propio del manual de usuario del subsistema Diseñador de Reportes
de Versat-Sarasola 2.10. Responde a una necesidad concreta: que el usuario
obtenga y organice la información contable disponible a su conveniencia,
confeccionando sus propios estados financieros y otros informes para la
dirección, sin depender de reportes fijos del sistema.

## Propósito y roles

El módulo permite confeccionar **talones**: plantillas en filas y columnas
en las que, mediante expresiones, se obtiene información del sistema. Los
actores son el **Especialista Principal** (define la configuración del
subsistema y trabaja con codificadores y talones; acceso a todas las
funciones) y el **Gestor de Talones** (genera la información prevista en los
talones elaborados). Ambos roles se establecen en Configuración. Para
gestionar talones hay que estar ubicado a nivel empresarial.

Acceso, requerimientos técnicos, instalación, registro y prórroga: el
manual remite al manual de Configuración (no los detalla).

## Pantalla principal

Al entrar se muestra directamente el listado de talones creados. El menú
principal tiene cuatro menús: Sistema, Talones, Agregación y Ayuda. Desde
el menú Talones se accede a toda la gestión; la barra principal ofrece
botones con las funciones más usadas.

## Gestión de talones

### Crear un talón nuevo

Campos del formulario:

- **Tipo**: oficial o local. Distingue los talones de uso interno de la
  unidad de los que se recibirán desde el nivel superior.
- **Número**: identifica el talón; para los oficiales debe definirse un
  formato en Configuración.
- **Grupo**: atributo organizativo, una categoría para clasificarlo.
- **Unidad de medida** en la que se expresa el talón.
- **Período** en el que se presenta.
- **Descripción**: texto libre.
- **Columnas** y **filas**: su definición (abajo).

### Columnas

Se pueden definir tantas como se requieran. Atributos por columna: número
(referencia identificativa), tipo (asocia un comportamiento predeterminado
a las expresiones que luego se usarán), descripción (la que se verá e
imprimirá), si se exporta o no (sí/no), agregación (añade algo adicional a
la columna), desglose de la columna y si es visible (sí/no). La barra de
botones permite crear columna, eliminarla, subirla y bajarla en el orden.

### Filas

Por fila: referencia (texto que se usa en las expresiones de cálculo, p.
ej. F01+F02; se escribe directamente en la cuadrícula), descripción (también
en la cuadrícula) y número consecutivo. Si se borra el consecutivo, la
numeración continúa en la fila siguiente, lo que permite insertar filas sin
enumerar. Para construir la expresión de una celda: seleccionar la columna
y pulsar Retorno, lo que abre el generador de expresiones.

### Resto de operaciones sobre talones

- **Modificar**: cambia un talón ya creado.
- **Eliminar**: solo si el talón no tiene proformas asociadas.
- **Imprimir**: imprime el talón con todas sus filas y columnas.
- **Ver**: muestra el talón sin permitir modificaciones.
- **Formato**: elige el formato del talón con su estructura, longitud y
  muestra.
- **Pie de página**: elige el modelo de pie deseado y el representante que
  lo elabora y el que lo aprueba.

### Calcular un talón

El cálculo toma la información del período contable actual y al terminar
genera las **proformas**: documentos donde quedan guardados los resultados
del cálculo para el período en curso. Dos variantes:

- **Talón personalizado**: se eligen ejercicio, período económico y unidad.
- **Talón predeterminado**: se selecciona el talón y se muestran las
  proformas calculadas y sus validaciones.

### Importar y exportar talones

- **Importar**: desde un fichero de valores separados por comas (CSV). Así
  se reutilizan talones definidos por un tercero. Al importar se importan
  también las validaciones asociadas.
- **Exportar**: genera un CSV con toda la información del talón, incluidas
  las validaciones.

### Expresiones del talón

Existe un **codificador de expresiones generales** utilizable en todos los
talones. Las expresiones refieren a conceptos básicos de la contabilidad
(activo circulante, activo fijo, total de activos, etc.) y se construyen a
partir del saldo de las cuentas y de los elementos de gasto. Cada expresión
tiene referencia, descripción y fórmula. Consecuencia importante: si se
modifica una expresión del codificador, se actualizan indirectamente todos
los talones que la usan.

Dentro de un talón también se pueden referenciar sus filas (F01+F02 suma
la primera y la segunda fila) y usar la descripción de cada elemento y la
expresión de la cuenta que permite calcularlo.

### Validaciones

Se definen con forma de talón, con la misma estructura del talón al que
pertenecen (referencia, descripción y valor de la validación). Al calcular
el modelo se ejecutan automáticamente y el resultado dice cuáles se cumplen
y cuáles no. Por lo general son lógicas: comparaciones entre filas de un
mismo talón, aunque también se pueden comparar filas de otro talón.

## Proformas

Cada cálculo de un talón genera proformas, y **dentro del período el
cálculo siempre sobrescribe la proforma**: existe una sola proforma por
talón, unidad y período. Al cerrar el período contable, las proformas
quedan almacenadas en la base de datos y se pueden consultar, incluidas las
de períodos anteriores.

- **Imprimir proforma**: las locales tienen impresión básica; las de
  talones oficiales imprimen con el formato actual de los estados
  financieros.
- **Exportar proforma**: para tributar o rendir información a un nivel
  superior. Se mantienen dos formatos por compatibilidad: texto y XML.

## Plan

Opción aparte del menú: permite seleccionar el plan del año deseado, con
rango de fechas, número de identificación, descripción y el período en el
que se encuentra. (El manual no desarrolla más esta opción; el detalle del
trabajo con planes vive en el manual de Planificación.)

## Glosario del propio manual

- **Diseñador de Reportes**: herramienta para que el usuario genere sus
  propios reportes, para uso interno o de terceros, con independencia de
  las características de la entidad o forma productiva.
- **Proforma**: talón ya con los datos volcados en cada fila; el talón se
  define una sola vez y las proformas se generan tantas veces como
  entidades vinculadas al plan necesiten registrar esa información.
- **Talón**: plantilla o modelo para la captación de la información
  primaria en la confección de los planes; lista de filas cuyos datos debe
  introducir el usuario.
- **Validación**: regla que impide ingresar datos o contenidos que no
  cumplan las características requeridas, para evitar errores de
  procedimiento o de procesamiento.

## Notas operativas útiles

- Distinción clave para no confundir al usuario: el **talón** es la
  plantilla (se define una vez) y la **proforma** es el resultado calculado
  de un período (se sobrescribe dentro del período y se archiva al
  cerrarlo). No se pueden eliminar talones con proformas asociadas.
- Las expresiones generales son compartidas: tocar una afecta a todos los
  talones que la usan. Antes de modificar una, hay que identificar quiénes
  la usan.
- El manual no documenta la agregación entre unidades (menú Agregación) más
  allá de nombrarlo, ni el detalle de los tipos de columna: esas son
  lagunas si un usuario pregunta por agregación de talones o por el
  comportamiento de cada tipo de columna.
- El módulo es distinto de los "Reportes personalizados" de Contabilidad
  (consultas SQL guardadas en el Editor SQL): el Diseñador construye
  estados financieros por filas/columnas/expresiones, no consultas SQL
  libres.
