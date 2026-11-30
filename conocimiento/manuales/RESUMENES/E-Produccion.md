# E — Producción (Versat-Sarasola 2.10) — Resumen del manual oficial

**Fuente:** `15-10-Manuales-Versat-2.10.0-Produccion-MC-.pdf` (40 pp., actualizado nov-2023; contenido
hasta sep-2023, con resumen de novedades 2021–2022).
Resumen redactado con palabras propias a partir del manual. Los nombres de opciones se conservan solo
cuando son necesarios para identificar la función.

## 1. Propósito del módulo

Producción lleva la contabilidad de costos de lo que la entidad produce, sea un bien o un servicio:
registra los gastos por cada orden de trabajo o centro de costo, calcula el costo de producción, valora
los inventarios de producción terminada y en proceso, y determina el costo de venta. No se limita a
registrar gastos en cuentas: compara gasto real contra gasto planificado (fichas de costo), traspasa
gastos indirectos con bases de distribución y ajusta los costos predeterminados a los reales.

Se interrelaciona estrechamente con Costos y Procesos, Inventarios y Facturación. Requiere, como
todos los subsistemas, lo general de Configuración (requisitos técnicos, autenticación, registro y
prórroga de licencias, que el manual remite al manual de Configuración).

## 2. Actores (niveles de acceso)

Al iniciar sesión el sistema verifica la contraseña (con contador de intentos fallidos), advierte de
vulnerabilidades, verifica alteraciones de datos y habilita las vistas según el actor:

- Especialista Principal: acceso total y a opciones del nivel empresarial.
- Especialista en Costos: todo en su unidad contable, sin modificar clasificadores de cuentas de gastos
  ni su relación con centros de costo, elementos, subelementos y partidas.
- Contador y operador: solo visualización en su unidad contable, pero puede ejecutar traspasos sin
  modificarlos; tampoco puede modificar esos clasificadores.
- Consultor: solo revisa, no modifica.

## 3. Interfaz y vistas

La ventana tiene menú principal (siempre Sistema y Ayuda, más opciones dinámicas según la vista),
barra de herramientas, barra de estado (aplicación, usuario activo, unidad contable activa, base de
datos en uso) y un selector vertical de vistas a la izquierda. Menú Sistema: cambiar unidad contable,
iniciar o cambiar fecha de procesamiento, codificadores, configuración y salir. Las secciones se
redimensionan arrastrando, las tablas se ordenan pinchando en las cabeceras de columna, cada área de
datos tiene menú contextual equivalente a su barra, hay atajos de teclado y ayuda al pasar el mouse.
Las cuatro vistas son: Órdenes de Trabajo, Fichas de Costo, Traspasos y Ajuste al Costo.

## 4. Codificadores (Sistema → Codificadores)

Cada uno se gestiona en una pestaña, con adicionar, modificar y eliminar (barra, menú contextual y
teclado). En todos, código numérico único y descripción alfanumérica única:

- Tipos de órdenes: clasifica las órdenes; útil para organización y reportes.
- Actividades: las tareas del proceso productivo; se usan en fichas de costo y en el registro de mano
  de obra.
- Datos adicionales: cualquier dato relevante para la entidad (el ejemplo del manual: la matrícula del
  auto en un taller de reparación); luego puede usarse en reportes personalizados.
- Conceptos de gasto: las formas en que se incurre en gasto (por ejemplo, salarios); se usan en la
  planificación con fichas de costo.

## 5. Configuración: Ajuste al costo (Sistema → Configuración)

Solo tiene la pestaña Ajuste al Costo, dividida en General y Destinos.

### 5.1 Pestaña General
Se define: moneda del ajuste (contable, o contable y alternativa); ejercicio y período activos (solo se
muestran); concepto de Inventarios con el que entra la producción terminada; si se generan documentos
de ajuste en Inventarios (al marcarlo se habilitan los conceptos para ajuste por aumento y por
disminución); y las cuentas de proceso que intervienen, cada una con su subcuenta de saldo de inicio de
ejercicio y su subcuenta de gasto (en moneda contable o alternativa según la configuración). Gestionar
cuentas de proceso solo está habilitado a nivel empresarial.

### 5.2 Pestaña Destinos
Un destino es el uso que se le puede dar a la producción terminada y agrupa conceptos de Inventarios
del mismo tipo (mismo tipo de documento). Se listan los destinos y, debajo, los conceptos del destino
seleccionado; hay opciones para adicionar, modificar, eliminar y configurar. Al adicionar un destino se
pide código numérico único, descripción y la selección múltiple de conceptos (botones para pasarlos
entre disponibles e incluidos). Configurar un destino (solo a nivel de unidad contable) consiste en
asociarle cuentas de proceso y, de cada una, la subcuenta que registra el costo.

## 6. Vista Órdenes de Trabajo

Es el concepto central: tanto bienes como servicios se manejan como órdenes, identificadas por un
número alfanumérico que también se usa desde Inventarios para referenciarlas. Cada orden clasifica
sus gastos en materiales, mano de obra y otros gastos.

### 6.1 Listado y estados
Columnas: número de orden, tipo (producto o servicio), producto/servicio con código, cantidad a
producir, área con código, clasificación, fecha de emisión, si usa ficha de costo y si es orden interna.
Filtros: por fecha de procesamiento, por intervalo, por período actual o todas las fechas; por estado; y
por columnas (número de orden, producto/servicio).
Estados y transiciones (botones en la barra):
- En edición: datos aún en edición; pasa a En ejecución.
- En ejecución: puede recibir gastos (por ejemplo, desde Inventarios).
- Terminada: ya no puede recibir gastos, excepto los indirectos al final del período.
- Cerrada: completamente terminada y con todos los gastos recibidos; es la que puede ajustarse.
- Cancelada: desde En ejecución o Terminada.
Además: crear, modificar, eliminar, visualizar, ver la ficha de costo (si la usa) y ver el historial
(sucesos como cambios en la cantidad a producir).

### 6.2 Crear una orden (tres pestañas)
- General: producto o servicio (botones de búsqueda), cantidad a producir (modificable después, aun en
  ejecución), unidad de medida, número de orden, área, clasificación, descripción, fechas de emisión y
  de tentativa de cierre, y costo unitario predeterminado en las monedas usadas (el valor con el que la
  producción terminada entrará a Inventarios). Si se marca usar ficha de costo, se elige entre las fichas
  del producto/servicio y los costos se sobrescriben con los de la ficha. Si no es producción interna,
  aparece la sección Cliente (cliente, comercial, número de contrato opcional, a quién se entrega) y la
  opción de marcar para facturar.
- Centros de costo asociados: los centros que intervendrán en la ejecución (adicionar/eliminar; se
  muestran clave y descripción).
- Datos adicionales: dato y valor según los codificadores, más observaciones y notas, que pueden
  modificarse en cualquier estado de la orden.

### 6.3 Pestaña Materiales (detalle de la orden)
No se captura a mano: se muestra dinámicamente a medida que se crean documentos en Inventarios
que citan el número de orden. Arriba, el resumen por material (código, descripción, unidad de medida,
cantidad real insumida, cantidad plan si hay ficha, costos e importes en las monedas usadas). Abajo,
todas las operaciones de almacén del material seleccionado (fecha, almacén, documento con número y
comentario, cantidad, costos, importes y tipo: salida, entrada o devolución). Doble clic abre el documento.

### 6.4 Pestaña Mano de Obra
Captura manual. Arriba, el resumen por actividad (código, descripción, horas reales, horas plan y costo
plan si hay ficha). Abajo, los registros de la actividad seleccionada (obrero, fecha, horas, centro de
costo), con adicionar, eliminar y filtros por empleado y por centro. Al adicionar un registro se pide:
actividad (si hay ficha, solo las de la ficha; si no, todas), trabajador, fecha, horas, importe y centro de
costo (solo entre los asociados a la orden).

### 6.5 Pestaña Producción Terminada
Solo aplica si la orden produce un bien material, no un servicio. Muestra los documentos de Inventarios
de producción terminada (fecha, almacén, documento, cantidad, costos e importes, tipo entrada o
salida) y un resumen al pie del tipo "terminado confirmado 6/10, terminado sin confirmar 2/10": de 10
a producir, 8 terminadas, 6 en documentos confirmados y 2 en documentos sin confirmar.

## 7. Vista Fichas de Costo

Dos pestañas: Fichas de Costo y Plantillas. Para un mismo producto o servicio puede haber varias
fichas, y al crear la orden se elige cuál usar.

### 7.1 Fichas
Estados: En edición (se puede modificar varias veces) y Terminada (utilizable en órdenes). Además,
activa o no activa: las no activas se conservan para trazabilidad pero no se usan en órdenes nuevas.
Operaciones: adicionar, modificar, eliminar, copiar (solo terminadas; la copia queda en edición),
visualizar, activar/desactivar (solo terminadas), terminar (de edición a terminada) e imprimir (solo
terminadas). Filtros: rango de fechas o todas, activas o todas, estado, y por columnas (descripción,
código, producto/servicio, unidad de medida). Columnas del listado: fecha, descripción, tipo, código,
producto/servicio, cantidad y unidad de medida. El detalle de la ficha seleccionada se divide en
Gastos, Materiales y Actividades.
Al crear una ficha se pide: fecha, plantilla (solo las terminadas), descripción, producto o servicio,
cantidad o volumen y unidad de medida. En el desglose de materiales, cada norma pide material, norma
de consumo (decimal), unidad de medida y costo por moneda (importe = norma × costo). En el de
salarios, actividad, norma de tiempo, unidad de medida y costo por moneda (importe = norma × costo).

### 7.2 Plantillas
Relacionan los conceptos de gasto con la forma de calcularlos. Tipos de concepto:
Cabecera (suma de otros gastos), Calculado (factor × gastos materiales o de salarios), Editado (se
introduce a mano en la ficha), Agregado (suma de otros gastos), Materiales (desglose por normas de
consumo), Salarios (desglose por normas de actividades), Vacaciones (se calcula a partir de los
salarios), Normados (desglose por normas) y No usado (figura en la plantilla pero su gasto es cero).
Cada plantilla tiene un método de cálculo asociado — Salarios, Materiales o Ninguno — que determina
cómo se calculan los conceptos Calculados. Los conceptos Cabecera y Agregado se definen indicando
sus sumandos; los Calculados, indicando los factores por moneda.
Estados iguales a las fichas (En edición / Terminada; activa / no activa). Solo las terminadas se pueden
copiar (la copia pasa a En edición), activar/desactivar y usar para crear fichas. En la gestión, el panel
izquierdo lista las plantillas (descripción, método de cálculo, activa o no) y el derecho los conceptos de
la seleccionada, con opciones para adicionar, modificar, eliminar y cambiar orden y sangría (la sangría
expresa pertenencia: los conceptos desplazados a la derecha tributan al concepto cabecera superior).

## 8. Vista Traspasos

Es la misma vista que usa el subsistema Costos y Procesos para configurar los traspasos: el mecanismo
por el que los gastos indirectos se llevan de forma automatizada hacia centros de costo y órdenes de
trabajo usando diferentes bases de distribución. El manual de Producción no la detalla; remite a Costos
y Procesos.

## 9. Vista Ajuste al Costo

Dos pestañas: Órdenes de Trabajo y Ajustes Realizados.

### 9.1 Órdenes de Trabajo (para ajustar)
A la izquierda, solo las órdenes en estado Cerrada, indicando si ya están ajustadas o no. A la derecha
arriba, la configuración adicional de la orden seleccionada; abajo, los destinos de la configuración, con
sus conceptos: doble clic incluye o excluye cada concepto en el ajuste. Botones: configurar la orden y
ajustarla.
Configurar una orden pide: centro de costo (el de la creación de la orden, solo se muestra), cuenta de
procesos (de las de la configuración general) y subcuenta para el ajuste. Si en la configuración general
no está marcada la opción de hacer documentos de ajuste en Inventarios, en su lugar se pide una
cuenta de producción terminada, que será la contrapartida de la cuenta de existencias de producción
terminada.

### 9.2 Ajustes Realizados
Arriba, los ajustes hechos por orden, con tipo Ajuste o Reversión de Ajuste (un ajuste puede revertirse).
En medio, los comprobantes generados por el ajuste seleccionado (doble clic para verlos). Abajo, los
documentos de Inventarios creados durante el ajuste, cuando aplica la opción de documentos de ajuste
en Inventarios. Hay opción para revertir un ajuste.

## 10. Glosario útil del manual

Fecha de procesamiento (fecha con la que se crean los documentos; se inicia la primera vez y luego se
cambia), moneda contable y moneda contable alternativa (esta última solo justificable en dualidad
monetaria, eliminada en Cuba desde 2021), nivel empresarial (opciones de especialistas de mayor rango
y reportes consolidados), período contable (día, semana, mes o año), activar/desactivar (los elementos
desactivados no se procesan pero se conservan para trazabilidad), copiar (plantilla o ficha terminada
→ nueva en edición) y terminar (pasar a estado utilizable).

## 11. Novedades del resumen LEEME (2021–2022; en 2023 no hubo versiones nuevas)

El manual cierra con los cambios incorporados: cálculo de destinos para el ajuste teniendo en cuenta
las devoluciones (con un concepto de devolución configurable por destino); incorporación al actualizador
de bases de datos; gasto total de la orden considerando el período anterior; fecha de cancelación en las
órdenes; cálculo y sugerencia del costo unitario real; optimización del ajuste por órdenes; destinos
configurados por defecto; simplificación de la configuración del ajuste; mejor tratamiento de errores;
corrección que impedía a múltiples usuarios crear órdenes; nuevas configuraciones para ajuste y
cancelación; y la funcionalidad de cancelación de órdenes.

## 12. Notas operativas para responder a un usuario

1. Una orden solo recibe gastos (materiales desde Inventarios, mano de obra manual) mientras está En
   ejecución; en Terminada ya no, salvo indirectos al final del período; solo Cerrada se ajusta.
2. Si los materiales no aparecen en la orden, verificar que el documento de Inventarios cite el número
   de orden: esa es la llave que los vincula.
3. Si al crear un registro de mano de obra no sale una actividad, puede ser porque la ficha de la orden
   restringe la lista a sus actividades.
4. La producción terminada solo se ve en órdenes de bienes; en servicios esa pestaña no aplica.
5. Una ficha o plantilla en edición no se puede usar en órdenes: primero hay que terminarla; y una
   desactivada se conserva, no se borra, para no romper la trazabilidad.
6. Si el ajuste no genera documentos de Inventarios, revisar si está marcada la opción correspondiente
   en la configuración general: sin ella, el sistema pide en su lugar una cuenta de producción terminada.
7. Un ajuste mal hecho no se edita: se revierte desde Ajustes Realizados y se vuelve a ajustar.
