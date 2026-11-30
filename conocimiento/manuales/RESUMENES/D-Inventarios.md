# D — Resumen: Manual de Inventarios 2.10.0 (96 págs.)

**Fuente:** `10-5-Manuales-Versat_2.10.0-Inventarios-MC-.pdf`, actualizado noviembre
2023 (wiki Datazúcar, última actualización 15/09/2023; recoge LEEME del último
trimestre de 2021 a diciembre de 2022; en 2023 no hubo nuevas versiones).
**Ayuda vieja de contraste:** `rea/ayuda/Inventarios.md` (Inventarios.chm, build 2.0.0).

> Resumen redactado con palabras propias. Solo se citan nombres exactos de opciones,
> menús, tipos de documento y estados del sistema, que son los que el usuario necesita
> reconocer en pantalla.

## 1. Propósito del módulo

Procesar toda la documentación primaria de la gestión de almacenes: recepción,
almacenaje y entrega de los recursos materiales, bajo lo establecido en el Manual de
Control Interno, subsistema de Inventarios. Incluye además el control de útiles y
herramientas en uso, por cada custodio o pañol. El manual lo presenta como el
subsistema de mayor uso del VERSAT, precisamente porque los movimientos de insumos
y herramientas son voluminosos; su objetivo básico es el control y la minimización
de fugas.

Dos niveles de trabajo en todo el módulo: **nivel empresarial** (acciones para todas
las unidades contables) y **nivel de unidad** (solo la unidad seleccionada).

## 2. Roles de acceso

- **Especialista en Inventario:** configura las cuentas de los conceptos y de
  inventario, revisa cualquier información, edita en la unidad todo tipo de
  documentos, sin confirmarlos.
- **Especialista Principal:** lo mismo, y además define los conceptos de movimiento
  y establece los permisos por almacenes.
- **Contador y Operador:** edita y confirma en la unidad todo tipo de documentos,
  revisa cualquier información. No define conceptos ni configura cuentas de
  inventario.
- **Consultor:** revisa todo, no modifica nada.
- **Almacenero:** edita en la unidad documentos de almacenes y custodios sin
  confirmarlos. No tiene acceso a las existencias de productos.

## 3. Configuración (primero a nivel empresarial, luego por unidad)

Pestaña **General** (empresarial): generar automáticamente las transferencias
recibidas (al confirmar una transferencia enviada, se crea la recibida en destino);
días sin movimiento para considerar un producto de lento movimiento (por defecto
365); y si la numeración de documentos reinicia en cada período contable (mes) o
en cada ejercicio (año). A nivel de unidad: cantidad de filas que muestra la vista
de movimientos (por defecto 100; a nivel empresarial 500, no modificable) y las
opciones propias de la unidad (entre ellas, mostrar valores en la validación,
introducir obligaciones en la compra y usar lotes, según el ejemplo del Anexo II).

Pestaña **Inventario:** conceptos por los que se harán automáticamente los ajustes
de inventario físico una vez aprobados; las contrapartidas de faltantes y sobrantes
son cuentas de faltantes o sobrantes sujetos a investigación, y después se elaboran
los expedientes que definen la cuenta que finalmente los asume.

Pestaña **Usuarios** (nivel de unidad): qué usuarios trabajan en cada almacén.

**Configuración predeterminada** (solo nivel empresarial): conceptos
predeterminados de almacenes y de custodios, seleccionables todos o solo los
necesarios. Es el punto de partida recomendado en el Anexo II: marcar todos los
conceptos de insumos, mercancía para la venta, producción terminada y consignación,
de entrada y de salida, para almacenes y custodios.

## 4. Codificadores

Las pestañas de cuentas, centros, subelementos, entidades y trabajadores vienen de
otros subsistemas; en Inventarios solo hay que elaborar:

1. **Tipos de documentos:** predeterminados por el sistema, no se pueden modificar
   ni añadir. Hasta la versión 2.10, compilación 220917: **17 tipos para almacenes
   y 15 para custodios** (el manual advierte verificar la vigencia del dato).
2. **Conceptos:** el codificador más importante; por él pasan todas las operaciones
   de cada almacén o custodio. Se define a nivel empresarial y sus cuentas se
   configuran a nivel de unidad. Mínimo: un concepto por cada tipo de documento y
   por cada categoría de inventario.
3. **Grupos de consecutividad:** opcionales (no limitan el trabajo), pero muchas
   entidades los exigen. Se pueden crear tantos grupos como tipos de documento, o
   agrupar (p. ej. un grupo "entradas" con todos los tipos de entrada); a cada
   código se le asocian uno o varios tipos de documento.
4. **Servicios asociados:** se usan en los documentos de compra para registrar, junto
   a los productos de la factura, pagos a terceros por servicios no incluidos en
   ella (p. ej. transportación); su valor forma parte del importe de los productos
   de la factura.
5. **Subcategorías:** clasificación adicional asociable al producto cuando entra
   por primera vez; se concibió como criterio para saber dónde contabilizar para
   un cliente determinado, pero al ser general sirve para cualquier otro criterio.
   También se puede establecer o modificar desde la vista de existencias.

## 5. Interfaz de trabajo y estados de los documentos

Vista de movimientos: a la izquierda, los almacenes o custodios de la unidad (o de
la empresa, a nivel empresarial); Especialista Principal, Especialista y Consultor
ven todos más el elemento TODOS; Contador Operador y Almacenero solo los
previamente permitidos. A la derecha, los documentos del lugar en un intervalo de
tiempo: día en proceso (opción por defecto), intervalo cualquiera, o todos desde el
inicio. Columnas generales: número, concepto de movimiento, número de control por
conceptos, estado, fecha, tipo (entrada/salida), usuario y almacén/custodio. La
sección de filtros está oculta por defecto y se muestra con su icono; se puede
aumentar o reducir el paginado en bloques (100 → 200, etc.) y ver los primeros o
los últimos del criterio de fecha.

Estados de edición de un documento: **Con errores** (problemas de validación por
corregir o edición sin terminar), **OK** (sin errores, puede confirmarse, pero
admite seguir editando) y **Confirmado** (actualiza el submayor y afecta las
existencias; ya no se puede editar; un error de anotación se corrige con otro
documento). Regla de propagación: al cambiar un producto en un documento, todos
los documentos posteriores sin confirmar que contengan ese producto pasan
automáticamente a Con errores y hay que validarlos de nuevo.

## 6. Carga inicial (arranque del subsistema)

Menú Procesos → Iniciar operaciones, indicando la fecha inicial (antes de ella no
puede haber información en la BD); antes hay que tener capturados los codificadores
y toda la configuración. Si ya hay almacenes con existencias, se capturan
documentos de carga inicial (existencias, unidades de medida, cuentas de
inventario, ubicaciones); al confirmarlos se registran las existencias y deben
cuadrar con Contabilidad: la suma de saldos de productos por cada cuenta de
inventario debe coincidir con el saldo de esa cuenta en Contabilidad y con lo
declarado en cuentas controladas. **La confirmación de la carga inicial NO genera
comprobantes en Contabilidad**, solo actualiza existencias. En almacenes nuevos
sin existencias no hace falta carga inicial: se arranca con documentos normales.
El Anexo II desarrolla un procedimiento completo de implantación con ejemplo
(ver §13).

## 7. El documento: encabezado, movimientos y validaciones

Encabezado: fecha, concepto, almacén, número (consecutivo en el período dentro del
almacén/custodio, proponible por el sistema y modificable), número de control
(libro, no obligatorio, admite letras y dígitos), cuentas de contrapartida (en CUP)
y comentario; según el tipo de documento puede exigir centro de costo (obligatorio
en salidas a centros de costo) y número de orden de trabajo.

Reglas de número y fecha que conviene recordar: el número marca el orden
cronológico dentro del almacén/custodio — no se puede hacer una salida antes que
la entrada que la hace posible, así que el número de la entrada debe ser menor que
el de la salida —; al saltar a fechas posteriores hay que adecuar el número para
que quede bien ubicado en fecha y consecutivo.

Movimientos (filas de productos): se teclea el código o se elige de la lista; en
entradas, si el código no existe en el clasificador, se puede crear desde aquí
(descripción, unidad de medida operacional, cuentas contables, ubicación física
tipo Sec-Est-Cas). En general, en entradas se piden código, cantidad e importe en
ambas monedas (o según configuración) y existencia final; en salidas, código,
cantidad y existencia final. La fila solo queda fijada al salir de ella; los botones
+ y − añaden o quitan filas; Enter fija el dato y pasa al siguiente.

Cuenta de contrapartida del encabezado: no puede ser ninguna cuenta configurada
como cuenta de inventario (asociada a algún producto); debe ser de último nivel,
no controlada por ningún subsistema y no analizada por centros de costo. Si el
concepto tiene cuentas configuradas, el sistema las propone.

Validaciones comunes a todo documento: listado de productos no vacío; sin
productos repetidos; sin descuadres (existencia final = existencia actual ±
movimientos); suma de control coincidente con la suma de cada columna que la
requiera (puede calcularse automáticamente o teclearse); datos de ubicación
completos (sec-est-cas, cuentas, unidad de medida); unidad de medida del
movimiento igual a la de la existencia; y ningún movimiento con cantidad e
importe en cero. La sección de errores solo aparece cuando hay errores; existe la
opción de guardar los errores en un documento de texto.

## 8. Menú contextual y menú Documentos (operaciones sobre documentos)

- **Nuevo (Ctrl+N):** pide el concepto de movimiento; solo en modo unidad, con un
  almacén/custodio específico, para Especialista o Contador Operador, en día de
  procesamiento o intervalo dado.
- **Abrir (Ctrl+A):** doble clic o Enter hacen lo mismo; solo Especialista o
  Contador Operador modifican documentos no confirmados en modo unidad.
- **Buscar (Ctrl+B):** por número o concepto, sobre los listados; para buscar en
  toda la BD, intervalo "Mostrar todos" y almacén/custodio de la unidad o nivel
  empresarial.
- **Exportar / Importar:** documentos confirmados a archivos de texto y viceversa;
  la importación verifica la escritura, guarda y pasa a validación, e informa los
  problemas en ventana copiable. Importar no está disponible a nivel empresarial
  y solo para Contador Operador.
- **Duplicar:** copia un documento cambiando su concepto (útil cuando lo que entró
  por compra sale de inmediato por consumo).
- **Crear documento desde factura:** crea un documento de entrada a partir de la
  exportación en texto de una factura de Facturación.
- **Cambiar fecha:** solo documentos no confirmados; hay que cuidar el número para
  mantener el consecutivo según fecha; ofrece pasar a la nueva fecha todos los
  documentos sin confirmar de la unidad (o de todas las unidades, a nivel
  empresarial).
- **Cambiar números:** corrimientos del consecutivo en un incremento dado
  (positivo hacia adelante, negativo para cubrir huecos); sin efecto si algún
  documento tomaría un número ya en uso.
- **Asociar ajustes:** liga a documentos confirmados con errores de anotación los
  documentos que los ajustan, para mantener el histórico y la causa.
- **Devolver documentos de compra:** devolución de un documento de compra.
- **Validar (F4):** revalida documentos con error; para revalidar uno en OK hay que
  abrirlo y validar desde dentro.
- **Confirmar:** pasa a confirmado un documento en OK; siempre valida antes de
  reflejar en submayor y existencias; si produce contabilización, la envía a
  Contabilidad para generar los comprobantes. Contabilidad puede rechazarla por
  uso indebido de cuentas o por no haberse diseñado los comprobantes para los
  conceptos. Requisito previo: haber creado los criterios de contabilización —
  cada concepto es un criterio, creado automáticamente al crear el concepto — y
  asociarlos a comprobantes, en Procesos → Comprobantes (o crear el comprobante
  desde ahí). En la pestaña Comprobantes se ven los disponibles y, con puntos
  azules, los criterios incluidos en cada uno.
- **Imprimir (F3), Imprimir información de lotes, Asientos** (asientos contables
  generados al confirmar, por asociación producto→cuentas y cuentas del concepto;
  Contabilidad puede agregar asientos definidos por el usuario para el concepto),
  **Ver leyenda, Historia** (cambios de estado, fecha y usuario), **Eliminar**
  (solo no confirmados, solo Contador Operador; renumera automáticamente los
  posteriores y los documentos que contenían esos productos pasan a Con errores).
- **Pre-Entrega:** pre-despacho u orden de despacho, solo en documentos de salida
  de almacén. **Pre-Recepción:** recepción a ciegas para el conteo del almacenero,
  solo en recepciones de mercancía.
- **Menú Documentos, consultas:** Validaciones (todos los errores juntos, con
  impresión); Asientos; Movimientos (productos con movimiento, o documentos con
  importes resumidos; incluye movimientos sin confirmar; conceptos filtrables como
  árbol por entradas, salidas o grupos); Resumen de servicios asociados;
  Obligaciones (las generadas por el documento, por tipo, número de factura,
  importe y fecha); Ajustes asociados; Gestión de proveedores y productos;
  Gestión de clientes y productos; Contratos (documentos y productos de un número
  de contrato); Resumen de movimientos en cantidades (inicial, entradas, salidas,
  final); Estado del procesamiento (documentos procesados por concepto y valores);
  Transferencias incompletas (compatibilidad con versiones anteriores); Mostrar
  inactivos; Inconsistencias en las existencias (por fallos de red o de energía
  que dejaron existencias mal actualizadas); y el submayor de productos.

## 9. Tipos de documento explicados en detalle

**Compra multimoneda.** En el encabezado: número de contrato (vinculado a
Facturación si ese subsistema se usa: al elegir la entidad, busca sus contratos en
esa fecha que coincidan con compras; si no hay Facturación, se teclea directo),
moneda y tasa de cambio (si la moneda tiene tasa, propone la más actual a esa
fecha). El sistema conserva los importes originales en su moneda, pero para
contabilización, precios y reportes usa los convertidos (importe original × tasa);
siempre hay columnas de importe original e importe neto (el neto refleja además
recargos, descuentos y servicios). Los recargos/descuentos son a nivel de
documento, no por producto, y se reparten en proporción al peso de cada producto
en el total; con Aplicar se hacen efectivos y el sistema recalcula solo si después
se añade un producto. Los **servicios asociados** (transportación, aduana, etc.)
se capturan con su botón tras guardar el documento: entidad, tipo de servicio
(del codificador), moneda, tasa e importe; al aceptar se guardan y se reparten
entre los movimientos. El botón de obligaciones crea las obligaciones de pago en
Finanzas si está configurado: se elige la moneda (si no se elige, el sistema lo
señala y no deja entrar); si la combinación entidad/moneda no está en el documento
o no tiene importe, avisa; con doble moneda, elegir la alternativa arrastra por
defecto la contable. Las obligaciones se marcan F (por factura recibida) o P
(pendiente de documentación). Validación clave: el importe total del documento
debe coincidir con el total de sus obligaciones (en totales, no moneda a moneda).
Un documento concreto puede marcar "No crear obligaciones de pago en este
documento" aunque la configuración general las genere. Además: importación de
movimientos desde Excel con formato fijo (unidad de medida, importe en moneda
contable, cuenta, ubicación, tratamiento por lotes, subcategoría, subelemento; las
columnas de moneda alternativa figuran como eliminadas) con validación de
existencia de los elementos; y captura del **precio de costo inicial** para cadenas
de margen comercial (ver transferencias con margen).

**Transferencias.** Documento de enviadas y de recibidas. Manual (un documento en
origen y otro en destino con los mismos productos) o automática si está configurada
(al confirmar la enviada, se genera la recibida en edición en destino; en las
últimas versiones se puede eliminar la recibida y regenerarla desde el origen).
Transferencia a un almacén que no está en la BD: se teclea el nombre del destino y
se marca Externa. Entre custodios no hay transferencias externas, y si usan el
método de desgaste al 50 % se marca la opción para incluir la existencia en
desgaste.

**Transferencias con margen comercial (novedad destacada).** Para comercializadoras
que trasladan productos entre unidades elevando el precio con márgenes: la emitida
asume el margen propuesto por el usuario, calcula su importe y transfiere importe
calculado + precio de costo inicial; la recibida conserva ambos, de modo que en
cualquier eslabón se conoce el costo inicial y cuánto se ha incrementado por
margen en la cadena (el manual advierte que, sin esta herramienta, el margen
acumulado suele llegar al destino final muy por encima del pactado). La emitida
pide, además de la contrapartida, la cuenta para contabilizar el margen; con el
botón Configurar se fijan cuenta y margen como constantes reutilizables. Columnas:
precio de costo inicial, porciento de margen e importe del margen.

**Salida para custodio.** Al confirmar la salida de almacén se genera
automáticamente la entrada en custodio (queda en edición); también se puede
eliminar esa entrada y regenerarla (al eliminarla, el documento origen queda con
el custodio en blanco y hay que volver a elegirlo para habilitar la generación).

**Ajustes.** Documentos de aumento o disminución; se puede ajustar importe, cantidad
o ambos: la columna que no se ajusta se deja en blanco y el sistema ajusta precios
y valores.

**Salida para centros de costo (gastos).** Centro de costo obligatorio, y puede
haber órdenes de trabajo o producción; las cuentas del encabezado deben ser de
gastos por elementos y en los productos hay una columna adicional de subelemento
de gasto, también obligatoria. Si está instalado el subsistema de órdenes de
producción, sus órdenes se eligen de lista; si no, se teclean. Interoperación con
el sistema cubano de mantenimiento **SGESTMAN** (si está instalado y configurado):
al hacer la salida hay que indicar si la orden la generó SGESTMAN (orden o
ejecutor) o el subsistema de órdenes del VERSAT; sin SGESTMAN no hace falta ese
dato. En devoluciones se pide además el vale de origen.

**Venta a Entidad y documentos controlados (clave para el caso R y V).** Cuando se
usa Facturación, esta genera documentos en Inventarios del tipo **Venta a
Entidad**: hay que proporcionar una entidad obligatoriamente y, como en la compra,
se pueden generar obligaciones, aquí de cobro. La particularidad decisiva: **el
documento generado desde Facturación no se puede eliminar ni editar en
Inventarios** — ni sus productos — porque está controlado por Facturación. Son los
llamados documentos controlados (externos): solo se pueden ver y cambiar datos
del encabezado, no de los productos. (En el manual de Facturación, el correlato es
el vale de salida que genera la factura al terminarla y contabiliza al confirmarla;
ver D-Facturacion.md §7.)

**Custodios con método del 50 % para gastos.** Interfaz igual a la entrada normal a
custodio, más la captura y validación del centro y la cuenta de gasto, y la cuenta
de desgaste asociada al producto (se asocia al entrar por primera vez al custodio;
en la vista de almacenes/custodios hay una columna adicional con esa cuenta). En
transferencias entre custodios con este método se usa la marca "usar para
desgaste"; las salidas de custodio usan un único documento con el mismo
procedimiento.

## 10. Clasificador de productos

Dos partes: árbol de niveles de clasificación y listado de surtidos del nivel. El
formato se define en Configuración; todas las secciones menos la última van al
árbol y la última es el surtido (p. ej. formato de cuatro niveles: genérico,
subgenérico, específico, surtido). El árbol admite hasta niveles menos uno del
formato; no se introducen surtidos hasta completar los niveles anteriores (sin
códigos con espacios intermedios); en niveles solo letras y números; en surtidos
se admiten símbolos (', -, /, *, _, (, ), #), evitando el separador del formato.
Al introducir un surtido, el sistema propone los caracteres de clasificación. Panel
inferior de consulta: existencias por almacén/custodio, movimientos confirmados
(submayor) y hojas de inventario; para movimientos hay que elegir una categoría
específica, no "Todas" (mezclar categorías daría un submayor incoherente). Desde
un movimiento, doble clic abre el documento primario que lo originó.

Menú Productos: nivel de apertura (crear/modificar/eliminar/inactivar niveles;
solo especialista, sin llegar al penúltimo nivel); formato (solo al inicio, a nivel
empresarial, sin niveles declarados); unidades de medida (imprescindibles antes de
introducir surtidos); factores de conversión por producto (opcionales al inicio;
al cambiar de unidad en existencias se aplican si existen, si no el sistema pide
el dato en el momento); subelementos asociados; lotes asociados; mostrar
inactivas. Menú contextual de surtidos: insertar (F2, propone los primeros
caracteres; exige descripción y unidad de medida; solo especialista en el último
nivel), eliminar (F5; imposible si hay movimientos o si otro subsistema lo usa; al
eliminar avisa que también se borran factores, desglose en partes, información
contable en almacenes/custodios y lotes de precios), buscar (Ctrl+B, por
descripción; sobre todo el clasificador seleccionando "Niveles"), partes del útil
(desglose de cajas de herramientas, juegos de llaves, etc.: en movimientos de
custodio hay que reflejar además las partes afectadas) e impresión (F3).

## 11. Almacenes y custodios: existencias, filtros e inventario físico

Tres paneles: almacenes/custodios con la fecha de su último documento confirmado;
filtros; y listado de productos según categoría y filtros. El control de
existencias es por categorías: **Insumo, Mercancías para la venta, Producción
terminada y Consignación** (un mismo producto puede existir en un almacén en más
de una categoría, evitando declarar varios almacenes; en consignación se controla
la entidad que ofrece o a la que se otorga, pero ambos sentidos para la misma
entidad no caben en un mismo almacén). Los custodios no usan categorías.

Criterios de selección: mostrar lotes (columna nueva por lote); clasificación
(prefijo de código, desde el primer carácter); descripción; cuenta (válida, a
cualquier nivel); ubicación; lento movimiento (días de configuración, 365 por
defecto); sin existencia (cantidad cero); existencia hasta una fecha
(reconstrucción por movimientos; con problemas si hubo cambios de unidad de medida
en versiones anteriores); porciento (se aplica en último lugar, tras los demás
filtros); sin/con inventario en un intervalo (por defecto, desde el inicio del
ejercicio hasta la fecha de procesamiento); botones de filtro por monedas; mostrar
cantidades para desgaste (solo custodios); mostrar reservas; subcategorías.

**Receta del inventario físico del 10 % (ejemplo del manual):** filtrar Porciento
10 % + Existencia hasta (p. ej. 25/01), crear la hoja, llenar CONTEO, validar y
llevarla a TERMINADO (imprescindible para que el mes siguiente no vuelva a tomar
los mismos productos); al mes siguiente, Porciento 10 % + Existencia hasta
(25/02) + Sin Inventario del 01/01 al 25/01; y así sucesivamente, ampliando el
intervalo de "sin inventario" con las hojas anteriores.

Menú contextual de existencias: inventarios (hojas del almacén/custodio);
ubicación (código, descripción, ubicación física, unidad de medida, subcategoría,
cuentas y subelementos; solo se pueden modificar ubicación física, subcategoría
y añadir cuenta si no tiene); buscar producto (por código o descripción según la
columna); cambiar cuentas de inventario y desgaste (genera un documento de cambio
de cuenta); cambiar unidad de medida (documento de salida con la unidad vieja y
entrada con la nueva; exige no tener documentos en edición, ni inventarios físicos
sin terminar, ni varias unidades distintas entre los seleccionados; pide factor de
conversión y conceptos de salida/entrada con contrapartidas configuradas); crear
documento (salida desde el listado seleccionado, pidiendo el concepto); crear hoja
de inventario (pide número de hoja; si existe, añade los productos a ella; exige
almacén/custodio específico, categoría y modo unidad); revaluación (factor a
partir de índice y porciento; crea documento de revaluación y su asiento);
reservar productos (cantidad desde la fecha de procesamiento por X días, con
validaciones; al cambiar de fecha el sistema avisa de las reservas próximas a
vencer); exportar existencias a Excel; establecer subcategoría; establecer o
importar precio de costo inicial (exportar a Excel la categoría visible, añadir
una columna inicial de almacén y una final de precio, ambas en formato texto, e
importar; repetir por categoría); establecer mínimo/máximo por almacén;
tratamiento sobre lotes (requiere "usar lotes" en configuración; definir un lote
con la cantidad total en existencia, o distribuirla entre lotes ya asociados; los
productos en lote siguen a precio promedio, no hay precio de lote); imprimir
(código, descripción, unidad, cantidad, precio, importe, cuenta).

Menú Almacenes/Custodios (resto): hojas de inventario (estados OK, Con
Diferencias, Terminado; la hoja no se puede modificar en Terminado; no hace falta
detener el procesamiento para inventariar, porque la validación calcula con la
fecha del conteo; ojo: en la validación no se toman en cuenta los documentos del
día del conteo, solo hasta el día anterior; filas en rojo = conteo distinto del
cálculo; diferencia positiva = sobrante, negativa = faltante; el ajuste puede
hacerse con documentos ya elaborados o dejar que el sistema los elabore, para lo
que deben existir los conceptos de sobrantes y faltantes por categoría
configurados en Configuración; los documentos generados hay que completarlos
hasta validarlos para que la hoja quede OK). Impresión de la hoja: documento
íntegro, hoja de trabajo o solo diferencias. Cuentas (cuentas de inventario por
almacén y categoría, que quedan bajo control de Inventarios; requieren saldo de
apertura coincidente con Contabilidad antes de iniciar, o cero si ya se inició;
en consignación, una por entidad; el sistema no permite cambiar una cuenta si la
nueva y la anterior no están en el listado). Cuadre contable (operaciones en
términos financieros de las cuentas de inventario en un período). Conciliación de
saldos (inventario vs. contabilidad, hasta fecha o acumulado). Submayores de
cuentas, resumen por almacenes y monedas, consumo material (salidas a centros de
costo y sus devoluciones; si en el período hay más entradas que salidas, cantidad
e importes en negativo), agregación (exportar/importar productos seleccionados
como carga inicial), productos reservados y resumen sobre lotes (próximos a
vencer, vencidos, que nunca vencen, por fecha de fabricación).

## 12. Recodificación (cambiar códigos, §6.3.13)

A nivel empresarial. Dos pestañas: Configuración (por cada categoría, un concepto
de entrada y uno de salida para elaborar los documentos; lo mismo para custodios;
y cuentas de contrapartida, generalmente transitorias, en moneda contable y
alternativa si existe, por unidad contable) y Operaciones (procesos secuenciales:
no se puede iniciar uno hasta terminar el anterior; cada proceso tiene fecha,
número asignado por el sistema, estado abierto/cerrado, usuario y marca de
documentos generados; el botón + abre un proceso, − lo elimina salvo cerrado o con
documentos, y otro botón lo cierra solo si está abierto y con documentos). Los
códigos nuevos se capturan en fila (código y descripción) o se importan de un
fichero de texto (Código / Descripción); también se puede cambiar un código
existente por otro ya existente (transferir toda la existencia), aunque no sea el
propósito explícito de la vista. La asociación existente↔nuevo se hace fila a fila
con Enter (y se deshace con Del) mientras el proceso esté abierto y sin
documentos. Además se puede cambiar el formato (cantidad de niveles y longitudes)
si el nuevo formato se capturó en Configuración: la longitud debe bastar para que
ningún nivel quede vacío; si no, el sistema lista los productos incumplidores; tras
cambiar el formato hay que salir y volver a entrar al subsistema.

## 13. Anexo II: procedimiento de carga inicial con ejemplo

Caso hipotético (empresa X, dos unidades, almacenes 0101–0104 y 0201, custodios
1001–1003; formato de producto genérico 3 / subgenérico 2 / surtido 5; formato de
ubicación sección 2 / estante 2 / casilla 2): transferencias automáticas; obligaciones
por pagar generadas automáticamente desde Inventario a Finanzas y obligaciones por
cobrar generadas automáticamente desde Facturación junto con los documentos de
Venta a Entidad en Inventarios; consecutivo por tipo de documento en dos grupos
(entradas y salidas) para almacenes y custodios, controlado en el ejercicio; tres
tipos de comprobantes semanales (operaciones de almacenes, operaciones de
custodios, cambio de cuentas); cuentas de inventario analizadas por almacenes y
custodios; cuentas de gastos, centros y subelementos definidos en Costos y Procesos.

Pasos: configuraciones generales; carga inicial por importación de documentos;
movimientos del mes; cuadre contable; búsquedas y reportes; conciliación
Inventario vs. Contabilidad; cierre de período. El anexo detalla la configuración
predeterminada (todos los conceptos), la general empresarial (formato de ubicación,
transferencias automáticas, lento movimiento 365 días, consecutividad por tipo de
documento y por ejercicio), los conceptos de ajuste de inventario físico
(faltantes/sobrantes por categoría, almacenes y custodios), los usuarios por
almacén en ambas unidades, la importación del clasificador (niveles, unidades de
medida, productos; ejemplo de factor KG→LB 2.17), los grupos de consecutividad
(carga inicial, entradas, salidas), los conceptos de ejemplo — entre ellos
**1108 Venta de Insumos** (Venta a Entidad, Insumos, Salida), 107 Devolución de
venta de insumos y 307 Devolución de venta de producción terminada (Ajuste de
aumento, Entrada) —, los servicios asociados (01 Transporte, 02 Flete), las cuentas
de los conceptos por unidad (p. ej. 102 Compras a proveedores, 103 Transferencia
recibida, 108 Entrada de centro de costo, 1105 Salida a centro de costo, 1106 Salida
para custodios, 4102 Transferencias enviadas en consignación contra la 099 de
cuentas memo), los comprobantes a asociar (entre ellos "Venta efectuada" con el
criterio 1108) y las cuentas de almacén con sus saldos de apertura (p. ej. almacén
de insumos 0101: 183 Insumos, 184-01 Útiles y herramientas en almacén, 189
Alimentos; consignación 021 con saldo de la firma Toyota; custodios con 184-02
Útiles en uso y cuenta de desgaste 373 en cero). Cierre: iniciar procesamiento el
01/01/2012 en ambas unidades e importar y confirmar los ficheros .mvt de carga
inicial por almacén y custodio.

## 14. Relación con el caso R y V Instalaciones Eléctricas

Puntos del manual que tocan directamente ese caso:

- El concepto de venta es una **configuración propia de cada entidad**: el manual
  no fija ningún código 2100 ni ningún "Ventas a Clientes" concreto; sus ejemplos
  son 1108 (Venta de Insumos) y los de devolución 107/307. Un código 2100 en una
  implantación concreta es, por tanto, un concepto creado en esa entidad para el
  tipo de documento Venta a Entidad, no un estándar del manual. Antes de afirmar
  nada sobre él hay que ver su ficha en Codificadores → Conceptos (tipo de
  documento, categoría, operación) y sus cuentas configuradas.
- La venta que nace en Facturación llega a Inventarios como documento **controlado**:
  no se edita ni se elimina desde Inventarios; si hay un error en los productos,
  la corrección se hace en Facturación (anular/cancelar la factura) o con un
  documento de ajuste, nunca tocando el vale a mano.
- El comprobante automático que genera la venta (cuentas de inventario contra
  contrapartida, p. ej. la transitoria 699 en la implantación del cliente, y la
  cuenta de inventario 183 en el ejemplo del anexo) depende de dos cosas: las
  cuentas asociadas al producto en el almacén y las cuentas del concepto. Si el
  detalle de entidad se pierde en el asiento, el manual apunta a revisar la
  configuración de cuentas del concepto y del producto, no a reescribir el
  documento confirmado — que, una vez confirmado, ya no se edita.
- La contrapartida del encabezado del documento no puede ser una cuenta de
  inventario ni estar analizada por centros de costo: esa restricción explica por
  qué el detalle por entidad/centro no puede viajar en la contrapartida y tuvo que
  resolverse con centros de costo por entidad en la 700 (solución ya aplicada en
  el caso R y V, ver memoria del proyecto).

## 15. Notas operativas para responder preguntas

- "¿Por qué mi documento pasó a Con errores solo?": porque cambió un producto en
  un documento anterior sin confirmar que también lo contenía; hay que revalidar.
- "¿Por qué Contabilidad rechazó la contabilización?": uso indebido de cuentas o
  comprobantes no diseñados para esos conceptos; revisar Procesos → Comprobantes
  y la asociación de criterios.
- "¿Por qué no puedo modificar este documento de venta?": porque vino de
  Facturación y es un documento controlado; solo se ven datos y se tocan datos del
  encabezado.
- "¿Puedo borrar un documento confirmado?": no; se corrige con otro documento
  (ajuste o documento asociado), nunca borrando.
- "¿La carga inicial genera asientos?": no; solo actualiza existencias. El cuadre
  con Contabilidad es manual, comparando saldos por cuenta.
- "¿Un producto puede estar en varias categorías del mismo almacén?": sí; y en
  consignación, una entidad por almacén y sentido.
- "¿Los lotes tienen precio propio?": no; los productos en lote siguen a precio
  promedio.
