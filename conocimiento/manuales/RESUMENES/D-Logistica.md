# D — Resumen: Manual de Logística 2.10.0 (23 págs.)

**Fuente:** `11-6-Manuales-Versat-2.10.0-logistica-MC-.pdf`, carátula "Actualizado –
Noviembre del 2023".
**Ayuda vieja de contraste:** NO EXISTE. No hay `Logistica.md` en
`rea/ayuda/` (11 archivos .chm: Activos Fijos, Auditoría, Configuración,
Contabilidad, Correo, Costos y Procesos, Facturación, Finanzas y Caja, Inventarios,
Nómina, Planificación), y la build 2.0.0 del ejecutable tampoco trae carpeta de
Logística. Todo el contenido de este manual es, por tanto, nuevo respecto a la
ayuda vieja.

> Resumen redactado con palabras propias. Solo se citan nombres exactos de opciones,
> vistas y campos del sistema, que son los que el usuario necesita reconocer en
> pantalla.
>
> Advertencia de datación: aunque la carátula dice noviembre 2023, el pie del
> documento remite a la wiki de la versión 2.9.0 con última actualización
> 04/06/2019, y el índice de la Parte I sale con errores de marcador no definido.
> Es el manual menos pulido del lote: su contenido parece de la línea 2.9
> republicado bajo el rótulo 2.10. Además, el capítulo 14 (Actividad de Solicitudes)
> queda enunciado pero apenas desarrollado: describe el encabezado y el detalle de
> la solicitud y remite a condiciones "que se detallarán más adelante" que el
> documento ya no trae. No hay en él capítulos de órdenes de compra ni de
> licitaciones desarrollados, aunque las fases y los roles los mencionan.

## 1. Propósito del módulo

Facilitar el trabajo en los almacenes, dar seguridad y control sobre sus
existencias físicas, mantener actualizada su estadística para la toma de decisiones
y gestionar solicitudes y órdenes de compra. Cubre, en palabras del manual, la
contratación, la importación, las ventas, los consumos y el resto de movimientos
de los recursos materiales, como apoyo a la actividad de logística de la entidad.

La ventana principal organiza el trabajo en actividades — Codificadores, Solicitudes
y Órdenes de compra — con sus vistas en el panel izquierdo y, a la derecha, las
especificidades de la vista seleccionada. Las opciones generales y las de la vista
aparecen tanto en el menú principal como en la barra de herramientas.

## 2. Roles de acceso

Ocho niveles, todos definidos en Configuración:

1. **Especialista principal:** define la configuración del subsistema y el trabajo
   con los codificadores.
2. **Especialista en logística:** trabaja con los codificadores y el clasificador
   de surtidos.
3. **Operador en logística:** funciones principales de logística y almacenes.
4. **Especialista en compras:** funciones principales de la actividad de compra.
5. **Operador de compras:** creación y trabajo con las órdenes de compra (OC).
6. **Operador de solicitud:** creación y trabajo con las solicitudes de compra (SC).
7. **Operador de licitación:** creación y trabajo con las licitaciones de compra (LC).
8. **Consultor:** acceso a los diferentes reportes del subsistema.

Como en el resto del sistema, el Especialista Principal puede trabajar en todas las
funciones y opciones del módulo.

## 3. Configuración del subsistema (solo Especialista Principal)

Se define la longitud o tamaño de los consecutivos para las órdenes de compra y
las solicitudes, y el formato de la numeración. El formato se compone eligiendo
indicadores (proyecto, departamento, tipo, etc.); los textos definidos aparecen
entre corchetes. Ejemplo del manual: `P[-]D[-]######`, que se interpreta como
proyecto, departamento y consecutivo.

## 4. Codificadores (actividad)

Acceso: Especialista Principal o Especialista en Logística. Funciones generales en
cada vista: imprimir, exportar e importar su contenido, y salir. Las vistas de
codificadores externos del subsistema son:

1. Clasificador de fases de proyectos.
2. Clasificador de proyectos.
3. Departamentos.
4. Usuarios por departamentos.
5. Proveedores principales.
6. Tipo de solicitudes.
7. Orígenes.
8. Modo de expedición.

Las tres últimas (tipo de solicitud, orígenes, modo de expedición) solo se enumeran:
el manual no desarrolla sus diálogos de captura; son listas que después se usan
como campos obligatorios en la solicitud.

## 5. Fases de proyectos (vista)

Definen las fases por las que transcurre un proyecto desde su inicio hasta su
entrega definitiva. Entidades que no trabajan por proyectos (el ejemplo del manual
es una entidad dedicada a fabricar tanques) deben, al menos, adicionar una fase.

Captura: descripción de la fase y sobre qué funcionalidad actúa — solicitud de
licitación (SL), solicitud de compra (SC), orden de compra (OC) u orden de despacho
(OD) —; una fase puede actuar sobre una, varias o ninguna. Accesos: menú Fases,
menú contextual (clic derecho) o barra de herramientas; adicionar con F2,
modificar (descripción y transitividad, siempre que no existan operaciones sobre
la fase), eliminar con F5 (si la fase no está ni estuvo asignada a un proyecto; si
el proyecto ya está cerrado, se desactiva en lugar de eliminarse) y buscar con F6
(por inicio del nombre o descripción, selecciona la primera ocurrencia).

## 6. Proyectos (vista)

Capturan los proyectos, procesos productivos u otras actividades de la entidad de
las que se quiera controlar la emisión de surtidos a través de compras, salidas
para consumo, ventas, etc. Por proyecto se muestra: código, nombre, fecha inicial,
fecha de cierre, fecha de entrega, fase en que se encuentra, unidad contable a la
que pertenece y si está activo.

Captura (adicionar, F2): código (obligatorio, alfanumérico, máximo 50 caracteres);
nombre (obligatorio, alfanumérico, máximo 150); ubicación (opcional, alfanumérico,
máximo 350); consecutivo (obligatorio, alfanumérico: el código que aparecerá en
los documentos para identificar y controlar el proyecto); fecha de inicio
(obligatoria, mayor o igual a la fecha de procesamiento); fecha de cierre
(obligatoria, mayor o igual a la de inicio); fecha de entrega (obligatoria, mayor
o igual a la de cierre); fase del proyecto (obligatoria, de las capturadas); unidad
contable (obligatoria). Modificar: si el proyecto aún no está en uso, todas las
propiedades; si ya está en uso, solo código, descripción, ubicación, fecha de
cierre y de entrega. Eliminar (F5): solo si no está en uso; si ya sobrepasó la
fecha de entrega, se desactiva. Cambiar fase (F5): solo se puede elegir la fase
deseada. Buscar (F6): por cualquier propiedad, seleccionando la columna deseada.
Ver todos: muestra también los inactivos, para su posterior activación. Activar:
solo si el proyecto seleccionado está desactivado.

## 7. Departamentos (vista)

Para el proyecto seleccionado, se capturan, modifican y actualizan sus
departamentos. Captura (F2): código (obligatorio, alfanumérico, máximo 50);
nombre (obligatorio, alfanumérico, máximo 150); abreviatura (obligatoria,
alfanumérica); ubicación (opcional, máximo 350); consecutivo (obligatorio);
jefe de departamento (nombre y apellidos). Requiere un proyecto seleccionado en la
vista. Modificar (doble clic o botón): todas las propiedades. Eliminar (F5): si
no está en uso; si no tiene documentos en proceso, se desactiva. Ver todos y
activar: igual que en proyectos.

**Centros de costo del departamento:** se adicionan desde la lista que ofrece el
sistema; la cuenta de gasto en moneda contable a la que pertenece el centro es
obligatoria y se elige de la lista de cuentas de gasto (F2). Modificar (doble clic)
y eliminar (F5, con diálogo de confirmación; si está en uso y sin documentos en
proceso, se desactiva) siguen el mismo patrón.

## 8. Usuarios por departamentos (vista)

Seguridad del subsistema: define qué usuarios tienen permisos, a qué departamento
pertenecen y qué roles ocupan en él. Se selecciona proyecto y departamento y se
muestran los usuarios con sus roles. Al adicionar (F2) se escoge el usuario de la
lista y se le asignan permisos o roles dentro del departamento:

- Solicitud de licitación (gestionar licitaciones).
- Solicitud de compra (gestionar solicitudes de compra).
- Orden de compra (gestionar órdenes de compra).
- Órdenes de despacho (gestionar órdenes de despacho).
- Autorizar entregas en almacén.

Modificar (doble clic): todas las propiedades. Eliminar (F5): los permisos de un
usuario en el departamento, si no tiene documentos en proceso para ese
departamento.

## 9. Proveedores principales (vista)

Se seleccionan los proveedores principales de la entidad, es decir, aquellos a
través de los cuales se realizan las compras o importaciones cuando la entidad no
las hace directamente. Si la propia entidad realiza sus compras, debe especificarse
ella misma como proveedor principal. El manual no desarrolla más esta vista: no
detalla su diálogo de captura.

## 10. Actividad de solicitudes (vista)

Aquí se procesa todo lo referente a las solicitudes de licitación (y, por la
funcionalidad de la vista, también solicitudes de compra y órdenes de compra: el
tipo de solicitud determina qué operaciones admite — aprobar, rechazar, cancelar,
etc. — y el sistema mantiene el control y la estadística de cada orden). La vista
muestra, para el proyecto y departamento seleccionados, todas las solicitudes de
un período dado, además de un recordatorio de las órdenes de compra.

El documento de captura de una solicitud u orden de compra es similar en ambos
casos y consta de dos etapas: datos generales (encabezado) y detalle.

**Encabezado (todos obligatorios salvo observación):** suministrador (lista de
proveedores principales, creada en codificadores); centro de costo (lista de los
asignados al departamento); título o descripción fundamental; tipo, modo de
expedición y origen (listas creadas en codificadores); Incoterms (términos de tres
letras del comercio internacional, específicos para importaciones: delimitan
costes y responsabilidades entre comprador y vendedor); fecha en oferta (cuándo
la solicitud se convertirá en oferta), fecha de cierre (de la orden de compra) y
fecha de proyecto (cuándo el proyecto necesita las mercancías); posibles
proveedores (alfanumérico); observación (opcional). Por defecto, el encabezado
muestra el proyecto y el departamento del solicitante, el usuario que solicita, la
fecha de confección, el estado y el número de la solicitud.

**Detalle:** se adicionan los surtidos a la solicitud desde su diálogo
correspondiente (el manual muestra las figuras pero no detalla los campos del
detalle ni las validaciones de cantidades o importes).

## 11. Límites del manual (qué NO trae)

- No desarrolla las vistas de órdenes de compra ni de licitaciones más allá de
  mencionarlas en fases, roles y en la funcionalidad de la vista de solicitudes.
- No desarrolla los codificadores de tipo de solicitud, orígenes ni modo de
  expedición (solo los enumera), ni la vista de proveedores principales (sin
  diálogo de captura).
- No detalla el detalle de la solicitud (campos de los surtidos) ni las
  condiciones de captura que anuncia ("se detallarán más adelante") y no trae.
- No trae reportes propios descritos (más allá del acceso de Consultor a los
  reportes) ni su relación con Inventarios o Finanzas (por ejemplo, cómo una
  orden de compra desemboca en un documento de compra en Inventarios).
- El índice de la Parte I está roto (errores de marcador) y el pie remite a la
  versión 2.9.0 (2019): hay que tratar sus fechas y su vigencia con cautela y no
  dar por sentado que todo lo descrito existe igual en la 2.10.0 instalada.

## 12. Notas operativas para responder preguntas

- "¿Por qué no puedo crear una solicitud?": verificar proyecto y departamento
  seleccionados, que el usuario tenga rol en ese departamento y que existan
  proveedor principal, centro de costo, tipo, origen y modo de expedición
  previamente codificados.
- "¿Por qué no puedo modificar este proyecto?": si ya está en uso, solo se pueden
  tocar código, descripción, ubicación y fechas de cierre y entrega; fase y unidad
  contable quedan fijas.
- "¿Por qué no se puede eliminar una fase o un departamento?": si está o estuvo
  asignado, o tiene documentos en proceso, el sistema lo desactiva en lugar de
  eliminarlo; la eliminación total exige que nunca haya estado en uso.
- "¿Mi entidad no trabaja por proyectos?": igual hay que crear al menos una fase
  (y, por la lógica del módulo, un proyecto y un departamento) para poder operar.
- "¿Dónde se define cómo se numera una solicitud?": en la configuración del
  subsistema (solo Especialista Principal), con formato por indicadores entre
  corchetes, p. ej. proyecto-departamento-consecutivo.
- "¿Logística está en mi Versat 2.0.0?": en la build 2.0.0 analizada no hay carpeta
  ni ayuda .chm de Logística; antes de prometer este flujo hay que verificar que
  el módulo esté instalado y licenciado en la versión del cliente.
