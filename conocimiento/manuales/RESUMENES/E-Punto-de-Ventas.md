# E — Punto de Ventas (Versat-Sarasola 2.10) — Resumen del manual oficial

**Fuente:** `16-11-Manuales-Versat_2.10.0-Punto-de-Ventas-MC-.pdf` (51 pp., actualizado nov-2023;
contenido hasta sep-2023).
Resumen redactado con palabras propias a partir del manual. Los nombres de opciones se conservan solo
cuando son necesarios para identificar la función.

## 1. Propósito del módulo

Punto de Venta controla precios y ventas en entidades minoristas que usan cajas registradoras. Desde
la estación donde corre el subsistema se envían los listados de precios a las cajas y se reciben sus
reportes de ventas e ingresos; con esos reportes se elaboran automáticamente documentos de
Inventarios (rebajar lo vendido) y de Finanzas (registrar cómo pagó cada cliente). La ventaja frente a
los informes propios de cada caja es la uniformidad: una sola plataforma recoge todas las cajas y permite
informes y análisis detallados. Se interrelaciona sobre todo con Inventarios y Finanzas, y con
Facturación cuando se comercializan servicios. Requisitos técnicos, autenticación y licencias: el manual
remite al manual de Configuración.

## 2. Cajas registradoras soportadas

En la versión del manual: Óptima QMP 2044 y Casio SE-C6000, sin descartar otras compatibles a nivel
de formato de archivo. Si el cliente usa una caja no soportada, no necesita actualizar el software: basta
adquirir e instalar el controlador del nuevo dispositivo. Existe además un emulador de caja registradora
para probar el funcionamiento. La distribución se hace por el área comercial, previo contrato, con
mecanismos de registro y licencias para las actualizaciones; ante problemas o cajas no soportadas, el
manual remite al área de soporte del producto.

## 3. Actores (niveles de acceso)

Al iniciar sesión el sistema verifica la contraseña (con contador de intentos fallidos), advierte de
vulnerabilidades, verifica alteraciones de datos y habilita según el actor:

- Especialista Principal: nivel empresarial, iniciar procesamiento, cambiar fecha de procesamiento,
  gestionar codificadores y configuración, gestionar precios de productos, servicios y PLUs, y gestionar
  ventas.
- Contador y operador: gestiona precios (productos, servicios, PLUs) y ventas, y cambia la fecha de
  procesamiento; no gestiona codificadores ni configuración.
- Consultor: solo revisa, no modifica.

## 4. Concepto central: Unidad de Venta

Cada Unidad de Venta pertenece a una unidad contable y tiene asignado un almacén de Inventarios, que
hace las veces de los anaqueles de la tienda: recibe entradas (generalmente desde otro almacén) y
salidas cuando se vende. Cada unidad se subdivide en departamentos (categorías o agrupaciones de
productos, o divisiones físicas) y tiene una o más cajas registradoras; cada caja puede vender de todos
los departamentos o solo de algunos asignados. Los precios se gestionan en el tiempo (crear, eliminar,
activar/desactivar), a nivel empresarial o por unidad de venta, y se soportan códigos de barras lineales
GTIN. Se mantiene el control de cada PLU enviado a cada registradora: el PLU no es más que el listado
de productos con sus precios. La actualización de PLUs puede ser total o parcial (de mantenimiento).

## 5. Interfaz y vistas

Igual patrón que los demás subsistemas: menú principal (Sistema y Ayuda siempre, más opciones
dinámicas), barra de herramientas (incluye cambiar unidad de venta activa, cambiar unidad contable
activa, configurar subsistema y salir), barra de estado (aplicación, usuario, unidad contable activa,
base de datos) y selector vertical de vistas. Menú Sistema: cambiar unidad contable, iniciar o cambiar
fecha de procesamiento, codificadores, configuración y salir. Hay una señal de activo/no activo que se
usa en unidades de venta, departamentos, registradoras, precios y demás: lo desactivado no se procesa
en las operaciones, pero sus datos se conservan para trazabilidad. Solo hay dos vistas: Precios y Ventas.

## 6. Codificadores (Sistema → Codificadores)

- Medios de pago: las formas en que puede pagar un cliente. Al adicionar se pide código, descripción
  única, tipo y moneda (de las configuradas en Configuración). Cuatro tipos: cobro en efectivo, cobro
  por banco, pendiente de cobro y pendiente de cobro con comprobante. El tipo determina qué documento
  de Finanzas se creará después. Opciones: adicionar y eliminar.
- Códigos de cobro: necesarios para interpretar los reportes de ingresos de las cajas. Se elige el tipo de
  caja, se indica el código de cobro tal como figura en el reporte de ingresos de ese tipo de caja, el
  medio de pago (opcional) y la descripción. Sin estos datos no se pueden procesar los reportes de
  ingresos. Pueden ser fijos en algunas cajas y configurables en otras, por eso se especifican a mano.
  Opciones: adicionar y eliminar.
- Grupos: descripción y una cuenta asociada (con búsqueda por clave). Opciones: adicionar, modificar
  y eliminar.
- Servicios: se filtran por código y descripción (vienen de Facturación), se da la descripción y se elige
  la unidad de medida. Opciones: adicionar, modificar y eliminar.

## 7. Configuración (Sistema → Configuración, a nivel de unidad contable)

### 7.1 Pestaña General
Se elige qué se gestiona: productos, servicios, o productos y servicios; se selecciona la moneda de
venta y se marcan o no una serie de aspectos que configuran el módulo. Si solo se gestionan servicios,
solo se muestran las pestañas de Unidades de Venta y Documentos de Finanzas (no hacen falta
Documentos de Inventarios ni Consignación).

### 7.2 Pestaña Unidades de Venta
Para la unidad contable activa se definen sus unidades de venta, y para cada una, sus departamentos,
cajeros y cajas registradoras. Operaciones sobre unidades de venta: adicionar, modificar, eliminar,
activar/desactivar, mostrar todas (activas y no activas), exportar e importar.
- Unidad de venta: código, descripción única dentro de la unidad contable y almacén del área de
  ventas (elegido entre los de la unidad contable activa; opcional si solo se gestionan servicios).
- Departamentos: código numérico y descripción únicos para esa unidad de venta; operaciones:
  adicionar, modificar, eliminar, activar/desactivar, mostrar todos y enviar a caja registradora.
- Cajeros: código, descripción, contraseña y si es manager (únicos para la unidad de venta); mismas
  operaciones que los departamentos, incluido enviar a caja.
- Cajas registradoras: descripción única dentro de la unidad de venta, tipo de caja, tipo de conexión y
  sus parámetros, si la caja es usada por varias unidades, y en la pestaña de otros datos: número de
  registros (PLU), número de departamentos, número de cajeros y reportes de ventas e ingresos (X).
  Operaciones: adicionar, modificar, eliminar, activar/desactivar, mostrar todas y asignar departamentos.
  Tipos de conexión y parámetros: serie (puerto, velocidad), módem (teléfono, puerto, velocidad), LAN
  (dirección IP), WAN (dirección IP del router y puerto; el router debe traducir ese par a la IP de la
  registradora) y FTP (IP, puerto, usuario, contraseña). LAN y WAN permiten crear grupos de direcciones
  indicando una cantidad. Asignar departamentos es decisivo: solo de los departamentos asignados
  podrá vender esa caja, y solo los precios de esos departamentos se le enviarán en el PLU.

### 7.3 Pestaña Documentos de Inventarios
Parámetros para crear los documentos que genera cada venta. Para salidas (rebajar lo vendido): concepto
de Inventarios y cuentas de costo en moneda contable, con la posibilidad de adicionar productos o grupos
como cuentas de costo. Para entradas (devoluciones o cancelar una salida por error): concepto de
entrada, con la opción de emplear las mismas cuentas que para salidas. En ambos casos el concepto
expresa el motivo del documento y las cuentas son la contrapartida de costo de las cuentas de Inventarios.

### 7.4 Pestaña Documentos de Finanzas
Lista de configuraciones por medio de pago, con opciones para crear, modificar y eliminar. Columnas:
medio de pago, cuentas de contrapartida (productos), cuentas de contrapartida (servicios), cuenta a
debitar, fondo, concepto de obligación y cliente (algunas aplican según el medio de pago). Reglas por
tipo de cobro:
- Cobro en efectivo: en Finanzas se crea un documento de cobro/pago del tipo Otros Cobros y se usa un
  fondo de caja con cuenta contable asociada (de la actividad Caja de Finanzas).
- Cobro por banco: también Otros Cobros, pero con una cuenta bancaria y un fondo asociado a ella (de
  la actividad Banco de Finanzas).
- Pendiente de cobro: se crea una obligación del tipo Obligación por Factura Emitida, con un concepto
  determinado, cuentas por moneda y un cliente (de la actividad Cobros y Pagos de Finanzas).
En todos los casos, en la configuración hay que introducir siempre medio de pago, concepto de
contrapartida y cuentas de contrapartida para productos y servicios (según lo elegido en General); el
resto depende del tipo de cobro. El tipo de documento, el concepto y el tipo de fondo deben estar
asociados a la actividad correspondiente de Finanzas (Caja, Banco o Cobros y Pagos), o la creación de
documentos fallará.

### 7.5 Pestaña Consignación
Conceptos y cuentas para la venta en consignación: concepto de salida de consignación, concepto de
compra (a proveedores de empresas o unidades presupuestadas, o a entidad), concepto de entrada en
consignación, concepto de devolución de compra a entidades, concepto de obligación de pago (por
ejemplo, por factura recibida) con su cuenta, y cuenta de contrapartida.

## 8. Vista Precios

Tres pestañas (según lo elegido en General): Productos, Servicios y PLUs. Los precios pueden ser a
nivel empresarial o a nivel de unidad de venta, según la unidad contable y la unidad de venta activas al
crearlos.

### 8.1 Productos
Arriba se listan las existencias del almacén asignado a la unidad de venta activa, pertenecientes a la
categoría del concepto de salida configurado; por producto: código, descripción, unidad de medida,
cantidad y si tiene precio. Hay filtros, estadísticas (cantidad de productos, sin existencia, con
tratamiento por lotes) y posibilidad de exportar e importar precios empresariales. Abajo, los precios del
producto seleccionado, con: adicionar, adicionar a partir del precio empresarial, modificar, eliminar,
activar/desactivar, mostrar todos, y filtros por fecha (procesamiento, intervalo o todos). Al adicionar un
precio se pide código de barras válido (con opción de chequeo y cálculo de dígitos de chequeo), precio,
comentario opcional y fecha de elaboración.

### 8.2 Servicios
Se listan los servicios configurados en Facturación (código, descripción, unidad de medida) y solo se
gestionan a nivel empresarial. Mismas operaciones que los productos (adicionar, eliminar,
activar/desactivar, mostrar todos, filtros por fecha) y mismos datos al adicionar (código de barras,
precio, comentario, fecha). También permite exportar e importar precios.

### 8.3 PLUs
Se gestionan los listados enviados a cada caja de la unidad de venta activa. Por PLU: caja, fecha (si no
se filtra por fecha de procesamiento), unidad de venta, si fue enviado y tipo (total o mantenimiento).
Al generar, se toman los precios configurados para los departamentos asignados a la registradora, y solo
se incluyen productos con cantidad mayor que cero en el almacén. Se puede generar sin enviar (para
revisar antes o eliminar). Si hay varias registradoras activas, un diálogo permite escogerlas; con una
sola, no se muestra.
- PLU total: listado nuevo completo. Ocupa más tiempo de comunicación y antes de enviarlo deben
  haberse leído los reportes de ventas e ingresos, o se pierden esos datos.
- PLU de mantenimiento (parcial): solo las modificaciones respecto al listado anterior (adiciones,
  modificaciones, eliminaciones y precios sin cambios). Más rápido y no borra ventas ni ingresos, pero
  con riesgo de inconsistencias. El manual sugiere que puede ser más seguro enviar PLUs totales con la
  mayor frecuencia posible.
Los detalles de un PLU muestran número de orden, tipo (producto o servicio), código, descripción,
unidad de medida, código de barras, precio, lote si aplica, departamento, fecha y, en mantenimiento, el
estado: adicionado, modificado, borrado o sin cambios (si ya se envió) y adicionando, modificando o
borrando (si aún no se envió). Filtros de detalle por descripción, código de barras, departamento y
estado; estadísticas de cantidades y, en mantenimiento, de adicionados, modificados y eliminados.

## 9. Vista Ventas

Una venta por cada caja registradora activa de la unidad de venta activa. Incluye los productos y
servicios vendidos con sus cantidades y los ingresos con sus importes. Se pueden leer desde las cajas,
desde archivos o con entrada manual (útil cuando falla la comunicación). El panel izquierdo lista las
ventas (caja, estado, fecha, unidad de venta si se está a nivel empresarial, y estadísticas por estado);
el derecho muestra dos pestañas, Productos e Ingresos, cada una con su listado y debajo los documentos
asociados (de Inventarios en Productos, de Finanzas en Ingresos), que se abren con doble clic.

### 9.1 Estados de la venta y transiciones
- En edición: aún no se han creado documentos. Si viene de registradora o archivos, tiene asociados los
  reportes de ventas e ingresos (si el procesamiento fue exitoso); si es manual, los productos e ingresos
  introducidos.
- Terminada: tiene documentos de Inventarios y Finanzas asociados, en estado OK y en edición
  respectivamente.
- Confirmada: sus documentos asociados están confirmados (contabilizados efectivamente).
- Cancelada: incorpora documentos de Inventarios de entrada en estado confirmado y documentos de
  Finanzas cancelados.
- Anulada: sin documentos asociados, porque fueron borrados.
Operaciones de la barra (cada cambio de estado solo surte efecto si todas las operaciones involucradas
son exitosas): tomar reportes desde cajas activas (diálogo para escoger cajas) o desde archivos
(indicando caja y archivos de reportes en el formato propio de la registradora); crear venta manual;
convertir una venta en manual; especificar el cajero; limpiar reportes (solo en ventas confirmadas: pone
a cero los contadores de la caja); copiar venta (solo canceladas o anuladas: reinterpreta los mismos
reportes, útil tras cambiar la configuración); eliminar venta (solo en edición); terminar (solo en
edición: crea los documentos); confirmar (solo terminadas); cancelar (solo confirmadas: en Inventarios
crea un documento de entrada con los mismos productos extraídos); anular (solo terminadas: elimina
los documentos); filtros por fecha (procesamiento, intervalo, todas); y ver operaciones (listado de todo
lo realizado sobre la venta).
En venta manual, adicionar un producto pide código de barras del precio y cantidad; adicionar un ingreso
pide medio de pago e importe.

## 10. Anexos: glosario, acrónimos y errores frecuentes

El glosario define, entre otros: activar/desactivar, almacén de área de venta, caja registradora, cancelar
y anular (con sus efectos distintos sobre los documentos), confirmar (hacer efectivo el documento y
actualizar saldos de banco, fondos de caja u obligaciones), copiar venta, fondos y tipos de fondo,
reportes de ventas y de ingresos, PLU, unidad de venta y unidad de venta activa (incluida la opción
"TODAS"), venta manual y tipos de conexión. Acrónimos: FTP, módem, LAN, WAN y PLU (price look-up).
Los errores frecuentes del Anexo III son una guía de diagnóstico en sí mismos (ver notas operativas).

## 11. Notas operativas para responder a un usuario

1. Si no aparecen las pestañas de productos o servicios en Precios: revisar en General qué se eligió
   gestionar (productos, servicios o ambos).
2. Si no se pueden adicionar o eliminar precios de servicios: probablemente no se está a nivel
   empresarial; los servicios solo se gestionan ahí.
3. Si no se ven unidades de venta, departamentos, cajas o precios: probablemente están desactivados y
   no está activa la opción de mostrar todas en la barra correspondiente.
4. Si en Documentos de Finanzas no salen medios de pago: primero hay que introducirlos en los
   codificadores.
5. Si no se puede eliminar una unidad de venta, departamento o caja: casi seguro están implicados en
   PLUs enviados o en ventas; la vía es desactivarlos y conservar los datos para trazabilidad.
6. Si un precio no sale en el PLU generado: solo se incluyen precios de productos con existencia mayor
   que cero y de departamentos asignados a esa caja; revisar ambas cosas y que la caja esté activa.
7. Si al procesar una venta falla por código de barras no encontrado: ese precio fue desactivado; hay
   que reactivarlo o crear un precio nuevo con ese código de barras.
8. Si falla por código de cobro no encontrado: ese código no está especificado para ese tipo de caja en
   los codificadores.
9. Si falla terminar o cancelar una venta al crear documentos: falta configuración — en Inventarios,
   concepto y cuenta en moneda contable; en Finanzas, configuraciones para los medios de pago con los
   códigos de cobro recibidos en el reporte de ingresos.
10. Antes de enviar un PLU total, leer siempre los reportes de ventas e ingresos: si no, se pierden.
    Para cambios pequeños, el PLU de mantenimiento es más rápido, pero puede dejar inconsistencias.
