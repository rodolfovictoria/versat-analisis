# D — Resumen: Manual de Precios 2.10.0 (30 págs.)

**Fuente:** `14-8-Manuales-Versat_2.10.0-Precios-MC-.pdf`, actualizado noviembre 2023
(wiki Datazúcar, última actualización 15/09/2023).
**Ayuda vieja de contraste:** NO EXISTE. No hay `Precios.md` en `rea/ayuda/` (los
11 .chm son de otros módulos). La build 2.0.0 sí trae carpeta de Precios en el
ejecutable, pero sin ayuda .chm propia; todo el contenido de este manual es, por
tanto, nuevo respecto a la ayuda vieja. El manual aclara además que es un
subsistema "de relativa nueva implementación" y que en el período no se incluyó
ningún aspecto suyo en los LEEME de versiones.

> Resumen redactado con palabras propias. Solo se citan nombres exactos de opciones,
> vistas y campos del sistema, que son los que el usuario necesita reconocer en
> pantalla.

## 1. Propósito del módulo

Facilitar la facturación a clientes que tienen un comportamiento similar. La
secuencia de trabajo es: primero definir las **listas de precios**; después, en
cada lista, el **catálogo por monedas** con precio de venta, porciento y volumen
de descuento; por último, configurar **para cada cliente** los datos necesarios
para generar sus facturas. Todo regido, según el manual, por las normas y
mecanismos establecidos en el país para la elaboración y aplicación de precios.

## 2. Roles de acceso

Solo tres:

1. **Especialista de precio:** define, crea y actualiza la política de precios de
   la organización.
2. **Operador importador de precio:** importa y consulta precios.
3. **Consultor:** accede a los diferentes reportes del subsistema.

Las operaciones de adicionar, modificar y eliminar están reservadas al Especialista
de Precio; las de mostrar y consultar historia están disponibles más ampliamente
(según la vista, ver abajo); exportar e importar nunca se habilitan para el
Consultor.

## 3. Vistas del módulo (cuatro)

La ventana principal tiene cuatro vistas en el panel izquierdo (el manual anuncia
primero tres y luego describe cuatro; las cuatro reales son estas):

1. **Lista de Precios.**
2. **Catálogo de Surtidos.**
3. **Configuración de Clientes.**
4. **Precios de Ventas.**

Las funcionalidades generales (menú Sistema o última división de la barra de
herramientas) son: cambiar de unidad contable (nivel empresarial o unidad
específica; las funciones disponibles dependen del nivel), imprimir (solo en la
vista de Listas de Precios, con vista previa y listado de listas con código y
descripción), exportar, importar, plantilla de precios y salir.

## 4. Exportar, importar y plantilla de precios (funciones generales)

**Exportar** (vista de Precios; no para consultores): se elige la carpeta donde se
guardará el archivo `ListaPrecio.vsp`; luego se eligen los elementos a exportar
(por defecto el seleccionado en la vista, con opción de seleccionar todos o
ninguno). El fichero guarda las listas de precios definidas en el catálogo.

**Importar:** en la vista de Precios se elige la carpeta con el `ListaPrecio.vsp`;
en la vista de Catálogo de Surtidos se escoge un fichero Excel con el formato de
la plantilla de precios. Al importar en Precios se muestra barra de estado y
mensajes cuando algún elemento no puede importarse, para decidir continuar o
cancelar, y se informa la finalización; en Catálogo se informa si terminó con
éxito o no, y en caso contrario una ventana de incidencias indica qué elementos
no se importaron y en qué fila. Tras importar en Precios se importan las listas y
los precios del catálogo; en Catálogo, solo los precios del catálogo; las vistas se
refrescan.

**Plantilla de precios:** documento Excel donde, a partir de la columna B y la fila
2, se capturan en orden los valores a importar. En Lista, Producto, Moneda y UM se
pone el código del elemento en el subsistema; en Categoría se pone 0, 1, 2 o 3,
que corresponden a Servicio, Insumo, Mercancía para la Venta o Producción
Terminada, en ese orden.

## 5. Vista Lista de Precios

Panel superior: listas de precios con código y descripción; por defecto solo las
activas. Panel inferior: qué clientes están usando la lista seleccionada en su
configuración (dato necesario antes de eliminarla o desactivarla).

Operaciones (solo Especialista de Precio, salvo Mostrar Todas):

- **Adicionar:** capturar código y descripción de la nueva lista.
- **Modificar:** elegir qué elementos de la lista se modifican.
- **Eliminar:** con confirmación; solo si no hay clientes configurados con ella.
  Aunque se eliminen esas configuraciones, la historia queda registrada: eliminar
  equivale en la práctica a inactivar.
- **Mostrar Todas:** mientras está presionada, muestra todas las listas, activas
  o no, con la columna Activo; por defecto solo las activas.
- **Activar:** reactiva una lista inactiva (requiere haber usado antes Mostrar
  Todas).
- **Historia de Precios:** ventana con los precios definidos en el Catálogo para
  la lista seleccionada, con filtros: categoría (Servicios, Mercancía para la
  Venta, Insumo, Producción Terminada; por defecto Servicios), surtido, moneda,
  lista de precio (activas o no; por defecto la seleccionada), usuario (activos o
  no) y fecha (toda la historia, o rango con desde/hasta). El resultado muestra
  fecha, usuario, surtido, moneda, lista, unidad de medida, precio de venta,
  porciento y volumen de descuento.

## 6. Vista Catálogo de Surtidos

Panel superior: surtidos filtrados por categoría (por defecto Mercancía para la
Venta; también Insumo, Producción Terminada y Servicios). Panel inferior: para
cada lista de precio, en la moneda seleccionada, unidad de medida, precio de
venta, porciento y volumen de descuento.

Operaciones (solo Especialista de Precio, salvo Buscar e Historia):

- **Adicionar:** para el surtido y la moneda seleccionados, elegir lista de precio
  y unidad de medida, y especificar precio de venta, porciento y volumen de
  descuento.
- **Modificar:** lo mismo, salvo que la lista de precio no se puede cambiar; sí
  unidad de medida, precio, porciento y volumen.
- **Eliminar:** con confirmación, con surtido, moneda y lista previamente
  seleccionados.
- **Buscar:** por parte del código o de la descripción, según la columna
  seleccionada en la tabla (útil porque el listado puede ser extenso).
- **Historia:** igual que la historia de la vista de listas, pero con los filtros
  pre-seleccionados a la categoría, surtido, moneda y lista de la vista (y
  modificables).

## 7. Vista Configuración de Clientes

Panel superior: clientes configurados en cada unidad. Panel inferior: la
configuración para cada almacén y para cada uno de los servicios. A nivel de
unidad se habilitan adicionar, modificar y eliminar configuración, más replicar
configuraciones a otras entidades.

**Adicionar / Modificar (cliente):** se elige un cliente de la lista de los aún no
configurados y se capturan: concepto de venta, forma de pago, moneda de venta,
operación, cuenta bancaria, talón de factura, comercial y tipo de facturación
(normal: los precios definidos en ella; por grupo de entidades: la del grupo
seleccionado; por listas de precios: cuál se usará para productos y cuál para
servicios).

**Eliminar:** con confirmación, con el cliente previamente seleccionado.

**Replicar configuración a otras entidades:** para clientes con comportamientos
similares; se eligen las entidades aún no configuradas a las que se replica la
configuración del cliente seleccionado. También se puede replicar la configuración
de almacenes y de servicios.

**Página Configuraciones por Almacenes** (panel inferior): muestra almacén,
categoría, subcategoría y concepto de facturación. Adicionar: elegir para el
cliente, por almacén, categoría y subcategoría, cuál será el concepto de
facturación. Modificar: solo el concepto de facturación. Eliminar: con
confirmación, con cliente y configuración de almacén seleccionados.

**Página Configuraciones por Servicios** (panel inferior): muestra servicio y
concepto de facturación, con el mismo trío adicionar (servicio + concepto),
modificar (solo concepto) y eliminar (con confirmación).

## 8. Vista Precios de Ventas

Panel superior: pestañas Producción (predeterminada) y Servicios, filtradas por
categoría (por defecto Mercancía para la Venta; también Insumo y Producción
Terminada). Panel inferior: Precio de Venta por Moneda y Precio Contratado por
Grupo de Entidades.

Funciones propias de la vista: cambiar unidad contable; exportar (no consultores,
a `ListaPrecio.vsp`); importar (no consultores; se elige el fichero y si es de
tipo Precio de Ventas de Producciones, `*.pvp`, o Precio de Ventas de Servicio,
`*.pvs`, y si se abre como solo lectura); salir.

**Precio de Venta por Moneda:** intervalos (ventana para elegir los intervalos de
fecha en que se mostrarán los precios); Todos (visualiza todos los precios);
adicionar (moneda, precio, %R/-D, VR/-D, es decir, porciento y volumen de
recargo/descuento); modificar (los mismos datos); eliminar (con confirmación);
copiar y pegar (se copia un precio de venta por moneda y se pega en la vista de
Precio Contratado por Grupos de Entidades; al copiar, el botón se desactiva).

**Precios Contratados por Grupos de Entidad:** se selecciona el grupo de entidad
y se pueden adicionar, modificar, eliminar, copiar, pegar e imprimir sus precios
contratados. Requisito: la unidad contable debe estar a nivel de unidad. Adicionar
y modificar capturan moneda, precio, %R/-D y VR/-D. Copiar/pegar funciona en
sentido inverso al anterior: se copia un precio contratado y se pega en la vista
de Precio de Venta por Moneda. Imprimir abre la ventana Parámetros (elegir qué
parámetros imprimir) y luego el reporte de precios contratados por grupo de
entidades, configurable antes de imprimir.

## 9. Cómo encaja Precios con Facturación (lectura transversal)

El manual de Precios no describe la facturación en sí, pero su configuración de
clientes es la que alimenta la factura: concepto de venta, forma de pago, moneda,
operación, cuenta bancaria, talón y comercial son exactamente los datos que
Facturación pide al elaborar el documento, y el tipo de facturación (normal, por
grupo de entidades o por listas) decide de dónde sale el precio propuesto en cada
renglón. El manual de Facturación, por su parte, remite a este subsistema en dos
puntos: la columna de precios solo es editable si la configuración lo permite
(si no, manda el precio del catálogo) y los porcientos de recargo/descuento pueden
venir predefinidos desde la configuración de precios de venta. Además, el
codificador "Precios Contratados Insumos" de Facturación (para precios
estabilizados por grupos de entidades) es el correlato, del lado de Facturación,
de los precios contratados por grupo de entidad de este manual. En la práctica:
si al facturar el precio propuesto no es el esperado, el primer sitio donde mirar
es la configuración del cliente en Precios (lista asignada a productos y a
servicios, y excepción por almacén/categoría/subcategoría o por servicio).

## 10. Notas operativas para responder preguntas

- "¿Por qué no puedo eliminar esta lista de precios?": porque hay clientes
  configurados usándola (se ven en el panel inferior); primero hay que
  desconfigurarlos. Y eliminar, en todo caso, inactiva: la historia permanece.
- "¿Por qué al importar no entraron todos los precios?": revisar la ventana de
  incidencias (elemento y fila); los códigos de lista, producto, moneda y UM
  deben existir en el subsistema, y la categoría debe ser 0–3 en el orden
  Servicio, Insumo, Mercancía para la Venta, Producción Terminada.
- "¿Dónde veo quién cambió un precio y cuándo?": en Historia de Precios (desde
  Lista de Precios o desde Catálogo), filtrando por surtido, moneda, lista,
  usuario y rango de fechas.
- "¿Puedo copiar un precio de un grupo de entidades a la venta general?": sí, con
  Copiar en Precios Contratados y Pegar en Precio de Venta por Moneda (y al
  revés); el botón de copiar se desactiva tras copiar.
- "¿Un cliente puede tener precios distintos por almacén?": sí, en
  Configuraciones por Almacenes se le asigna un concepto de facturación distinto
  por almacén, categoría y subcategoría; y por servicio en Configuraciones por
  Servicios.
- "¿Exportar e importar son lo mismo en todas las vistas?": no. En Precios se
  mueve el `ListaPrecio.vsp` (listas + catálogo); en Catálogo se importa Excel
  (solo precios del catálogo); en Precios de Ventas se mueven `*.pvp` / `*.pvs`.
  Y ninguna de estas funciones está disponible para el Consultor.
- "¿Precios está en la ayuda vieja?": no; no hay .chm de Precios en la build
  2.0.0. La única documentación previa de precios en la ayuda vieja es la
  sección de configuración de precios dentro de la ayuda de Facturación
  (2.4. Codificador de Servicios y configuración de Precios), mucho más breve.
