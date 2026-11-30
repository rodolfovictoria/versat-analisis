# DIF-D — Qué trae el manual 2.10 que la ayuda .chm (2.0.0) NO trae

**Lote D:** Facturación, Inventarios, Logística, Precios.
**Método:** para cada afirmación de "no está en la ayuda" se buscó el término en
`~/workspace/goals/versat/conocimiento/rea/ayuda/*.md`. La ayuda vieja tiene una
extracción ruidosa (letras con espacios intercalados en varios temas), así que las
búsquedas se hicieron en el texto crudo y en una versión normalizada
(espacios colapsados). Cuando un término sí aparece en la ayuda, se dice
explícitamente y no se reclama como novedad. Las búsquedas exactas se citan entre
corchetes.

> Importante: "no está en la ayuda .chm" no equivale automáticamente a "no existía
> en la 2.0.0": la ayuda extraída puede estar incompleta (11 archivos frente a los
> módulos de la build). Lo que se afirma aquí es qué no se encontró en esos 11
> archivos, con el término buscado. Donde la duda es razonable, se marca.

## D.1. Facturación 2.10 vs. Facturacion.chm — SÍ tiene ayuda vieja

La ayuda vieja de Facturación es amplia (capítulos I–IV: generalidades, configuración
preliminar, procesamiento de documentos, reportes y consultas múltiples) y la mayor
parte del manual 2.10 coincide con ella. Las novedades reales, verificadas por
búsqueda, son:

### Nuevo 1 — Capítulo 9 completo: Actividad de Contratación
- **Qué trae el manual (§9.1–9.3):** vista de contratación con documento de 4
  estados (edición, confirmado, cancelado, ajustado); tres segmentos de captura
  (principal, detalle por moneda, detalles por surtido/servicio/grupo); campo
  contrato en la factura con validación de todas las restricciones del contrato; y
  tres reportes (ventas contratadas, ventas no contratadas, comportamiento de las
  ventas).
- **Búsqueda en la ayuda:** [`contrat`] solo 2 apariciones en todo
  `Facturacion.md`, ambas incidentales (el codificador "Precios Contratados
  Insumos" y un "precio contratado por moneda" dentro de la configuración de
  precios de servicios). [`ventas contratadas`, `ventas no contratadas`,
  `comportamiento de las ventas`, `operador de contrato`] = 0 apariciones.
  El índice de la ayuda (capítulos I–IV) no tiene ningún capítulo de contratación.
- **También nuevo, ligado a esto:** el rol **Operador de Contrato** (§4 del
  manual). La lista de roles de la ayuda vieja tiene solo 4 roles (Especialista
  Principal, Contador, Comercial, Consultor); el Operador de Contrato no aparece.

### Nuevo 2 — Capítulo 10 completo: Configuración y trabajo con los Impuestos
- **Qué trae el manual (§10.1, 10 pasos):** procedimiento paso a paso desde la
  cuenta de aporte al presupuesto en Finanzas hasta la liquidación; creación de
  impuestos con base imponible con o sin recargos/descuentos; moneda de generación
  (contable o moneda de la factura); aplicación a todos los surtidos/servicios o a
  una selección; asociación obligatoria del impuesto al concepto de venta (sin
  ella, el impuesto no se aplica aunque esté creado); reporte parametrizable por
  fechas, estados y tipos de impuesto; variables IMPFAMC e IMPFAOM para facturas
  prediseñadas; y la nota de la Resolución 357/2014 (ningún producto o servicio
  exceptuado).
- **Búsqueda en la ayuda:** [`impuestos sobre las ventas`] = 0; la palabra
  `impuesto` aparece una sola vez en todo `Facturacion.md`, de pasada
  ("recargos, impuestos o aranceles"). El concepto de arancel sí existe en la
  ayuda vieja (§2.4 Conceptos de Arancel), pero no el procedimiento de impuestos
  sobre las ventas.

### Nuevo 3 — Pre foliado de facturas (§7.3)
- **Qué trae el manual:** al crear la factura, si la unidad aplica pre foliado, se
  elige el registro de folio y el número inicial (el sistema calcula el final y no
  permite editarlo).
- **Búsqueda en la ayuda:** [`pre folio`, `prefoliado`] = 0. La gestión de talones
  sí existe en la ayuda vieja (§2.5 Gestión de Talones), pero no el pre foliado.

### Nuevo 4 — Histórico de Factura (§7.4)
- **Qué trae el manual:** trazabilidad de cada cambio de estado de la factura
  (usuario, fecha, estación de trabajo).
- **Búsqueda en la ayuda:** [`historico de factura`, `histórico de factura`] = 0.

### Nuevo 5 — Opciones de configuración General no documentadas en la ayuda
- **Qué trae el manual (§6.5, diálogo General):** crear la obligación en la
  moneda de cobro (facturar en una moneda y cobrar en otra, caso exportadoras).
- **Búsqueda en la ayuda:** [`obligacion en la moneda de cobro`] = 0. (Otras
  opciones del mismo diálogo, como modificar el precio de venta o los decimales,
  sí tienen correspondencia en la ayuda, así que no se reclaman.)

### Nuevo 6 — Cambios de los LEEME 2021–2022 (cierre del manual)
- **Qué trae el manual:** facturación de órdenes de servicios (mejoras),
  facturación de órdenes de producción de servicios (funcionalidad nueva),
  corrección de la numeración en facturas terminadas y confirmadas, y mejoras en
  las validaciones de los contratos por monedas al editar facturas.
- **Búsqueda en la ayuda:** [`ordenes de servicios`, `ordenes de produccion`] = 0.
  Son, por definición, cambios posteriores a la ayuda 2.0.0.

### Lo que NO es nuevo (verificado, para no sobreafirmar)
- El tipo de factura **Bienes y Servicios** (8 apariciones en la ayuda), la
  **venta por calidad** (1 aparición), las **entidades bloqueadas** (1 aparición),
  los **precios contratados de insumos** (1 aparición), el **envío de la factura
  por correo electrónico** (1 aparición, línea 342 de la ayuda), las **consultas
  múltiples** (5 apariciones, capítulo IV completo en la ayuda) y la **gestión de
  talones** (§2.5 de la ayuda) ya existen en la ayuda vieja. El manual 2.10 los
  desarrolla con más detalle, pero no son novedades.
- La **diferencia en venta de insumos** como único asiento de Facturación (3
  apariciones en la ayuda) también preexiste.

## D.2. Inventarios 2.10 vs. Inventarios.chm — SÍ tiene ayuda vieja

La ayuda vieja de Inventarios cubre la estructura central (codificadores, movimiento
de productos, menú contextual, tipos de documentos, clasificador, almacenes y
custodios, criterios de selección, multimoneda, método del 50 %). El manual 2.10
añade, con búsqueda verificada:

### Nuevo 1 — Transferencias con margen comercial y precio de costo inicial
- **Qué trae el manual (§6.3.5, Transferencias):** transferencias emitidas que
  calculan un margen sobre un precio de costo inicial y lo arrastran por la cadena
  de almacenes; cuenta para contabilizar el margen; botón Configurar para fijar
  cuenta y margen como constantes; importación de precios de costo inicial desde
  Excel (exportar la categoría, añadir columna inicial de almacén y final de
  precio en formato texto, importar, repetir por categoría).
- **Búsqueda en la ayuda:** [`margen comercial`, `precio de costo inicial`,
  `costo inicial`] = 0 en crudo y en normalizado. La palabra `margen` no aparece
  en absoluto en `Inventarios.md`.

### Nuevo 2 — Recodificación completa (§6.3.13)
- **Qué trae el manual:** cambio de códigos de productos mediante documentos de
  salida/entrada, con procesos secuenciales (abierto/cerrado), configuración por
  categoría (conceptos de entrada y salida para almacenes y custodios, cuentas
  transitorias por unidad), importación de códigos nuevos desde texto, asociación
  existente↔nuevo, cambio de formato (niveles y longitudes) con listado de
  productos incumplidores y obligación de salir y reentrar al subsistema.
- **Búsqueda en la ayuda:** [`recodif`, `cambiar códigos`] = 0. El índice de la
  ayuda (19 temas) no tiene ningún tema de recodificación.

### Nuevo 3 — Documento controlado desde Facturación (explicación completa)
- **Qué trae el manual (§6.3.5, Venta a Entidad):** el documento que Facturación
  genera en Inventarios no se puede eliminar ni editar en Inventarios (ni sus
  productos); solo se ven y se tocan datos del encabezado. Se llama documento
  controlado (externo).
- **Búsqueda en la ayuda:** el tipo "Venta a Entidad" sí existe en la ayuda vieja
  (lista de tipos de documento), pero [`controlado`, `desde facturacion`,
  `facturacion`] = 0 en `Inventarios.md` (crudo y normalizado): la ayuda vieja no
  explica el carácter controlado ni la prohibición de editar/eliminar. Matiz:
  la extracción de la ayuda vieja separa letras con espacios en varios temas, por
  lo que esta ausencia se afirma con la cautela de la nota metodológica; lo que
  sí es seguro es que el manual 2.10 lo explica con un nivel de detalle que la
  ayuda no tiene.

### Nuevo 4 — Reservas de productos
- **Qué trae el manual (§6.3.11):** reservar una cantidad desde la fecha de
  procesamiento por X días, con validaciones, aviso al cambiar de fecha de las
  reservas próximas a vencer, listado de productos reservados y panel de reservas
  en existencias.
- **Búsqueda en la ayuda:** [`reserv`] = 0 (ni reservas ni reservar).

### Nuevo 5 — Pre-Entrega y Pre-Recepción
- **Qué trae el manual (§6.3.3):** pre-despacho/orden de despacho solo en salidas
  de almacén; recepción a ciegas para el conteo del almacenero solo en recepciones.
- **Búsqueda en la ayuda:** [`pre entrega`, `pre-entrega`, `pre recepción`] = 0.

### Nuevo 6 — Inconsistencias en las existencias y otras consultas del menú Documentos
- **Qué trae el manual (§6.3.4):** opción para ver problemas de existencias por
  fallos de red o de energía y corregirlos; además, transferencias incompletas,
  estado del procesamiento, resumen de movimientos en cantidades y gestión de
  clientes y productos.
- **Búsqueda en la ayuda:** [`inconsistencias`] = 0; `transferencias incompletas`
  aparece 1 vez (esa opción sí preexiste, probablemente como compatibilidad con
  versiones anteriores, igual que en el manual).

### Nuevo 7 — Cambios de cuenta, de unidad de medida y revaluación desde existencias
- **Qué trae el manual (§6.3.11):** cambiar cuentas de inventario y desgaste
  (genera documento de cambio de cuenta); cambiar unidad de medida (salida con la
  unidad vieja + entrada con la nueva, con sus validaciones y factor de
  conversión); revaluación (factor desde índice y porciento, con documento y
  asiento); establecer mínimo/máximo por almacén; tratamiento sobre lotes con
  distribución entre lotes asociados (a precio promedio, sin precio de lote).
- **Búsqueda en la ayuda:** [`cambiar cuentas`, `cambiar unidad de medida`,
  `revaluacion`] = 0. (Los lotes como tales sí aparecen en la ayuda vieja, 8
  menciones, pero no este bloque operativo.)

### Nuevo 8 — Interoperación con SGESTMAN
- **Qué trae el manual (§6.3.5, Salida para centros de costo):** al hacer una
  salida a gastos, indicar si la orden la generó el sistema de mantenimiento
  cubano SGESTMAN (orden o ejecutor) o el subsistema de órdenes del VERSAT.
- **Búsqueda en la ayuda:** [`SGESTMAN`] = 0.

### Nuevo 9 — Anexo II: procedimiento de carga inicial con ejemplo completo
- **Qué trae el manual (§8.2):** implantación paso a paso con empresa hipotética
  (unidades, almacenes 0101–0104/0201, custodios 1001–1003, formatos, conceptos de
  ejemplo — entre ellos 1108 Venta de Insumos —, cuentas con saldos de apertura,
  comprobantes semanales, ficheros .mvt de importación).
- **Búsqueda en la ayuda:** el tema 19 de la ayuda ("Gestión de Almacenes –
  Captación de Documentos en el Almacén") apunta en esa dirección, pero no hay en
  la ayuda un procedimiento de carga inicial con este nivel de ejemplo, conceptos
  y cuentas. Se reclama como novedad de grado (procedimiento completo con
  ejemplo), no de tema absoluto.

### Lo que NO es nuevo (verificado)
- Los tipos de documento de almacén y custodio (lista completa en la ayuda vieja,
  incluido "Venta a Entidad" y "Devolución de venta a entidad"), la multimoneda,
  el método del 50 %, los servicios asociados (4 menciones), los grupos de
  consecutividad como concepto (el manual los desarrolla; la búsqueda exacta del
  término da 0 por la extracción ruidosa, así que NO se reclama como novedad),
  el cuadre contable y la conciliación como ideas (la conciliación aparece 1 vez;
  el manual las desarrolla con sus vistas propias, pero el tema preexiste).
- El conteo declarado en el manual — 17 tipos para almacenes y 15 para custodios,
  compilación 220917 — no se pudo contrastar con un conteo equivalente en la ayuda
  vieja (la ayuda lista los tipos sin numerarlos), así que no se afirma que el
  número haya cambiado.

## D.3. Logística 2.10 vs. ayuda .chm — NO tiene ayuda vieja

**No existe ayuda .chm de Logística.** Búsquedas: ningún archivo en `rea/ayuda/`
se llama Logística (11 archivos listados en el encabezado); [`logística`,
`logistica`] = 0 apariciones en los 11 archivos de ayuda; y la build 2.0.0 del
ejecutable no trae carpeta de Logística (sí trae las de los otros módulos). Por
tanto, **todo el contenido del manual es nuevo respecto a la ayuda vieja**:

- Los 8 roles propios (especialista principal, especialista en logística, operador
  en logística, especialista en compras, operador de compras, operador de
  solicitud, operador de licitación, consultor).
- La configuración propia (longitud de consecutivos de OC y SC; formato de
  numeración por indicadores entre corchetes, p. ej. proyecto-departamento-
  consecutivo).
- Los 8 codificadores (fases de proyectos, proyectos, departamentos, usuarios por
  departamentos, proveedores principales, tipo de solicitudes, orígenes, modo de
  expedición).
- Las vistas de fases (actúan sobre SL/SC/OC/OD), proyectos (con sus campos,
  longitudes máximas y reglas de fecha), departamentos (con centros de costo y
  cuenta de gasto obligatoria) y usuarios por departamentos (con los 5 permisos,
  incluido autorizar entregas en almacén).
- La vista de proveedores principales (incluida la regla de que, si la entidad
  compra directamente, debe especificarse ella misma).
- La actividad de solicitudes: documento en dos etapas (encabezado y detalle),
  campos obligatorios del encabezado (suministrador, centro de costo, título,
  tipo, modo de expedición, origen, Incoterms, fechas en oferta/cierre/proyecto,
  posibles proveedores) y operaciones según el tipo (aprobar, rechazar, cancelar).

Matiz de vigencia: el manual dice 2.10 en carátula pero su pie remite a la wiki de
la versión 2.9.0 (última actualización 04/06/2019). Es posible que Logística no sea
una novedad de la 2.10 sino un módulo de la línea 2.9 que la build 2.0.0 analizada
no incluía, o que no estuviera licenciado en ella. La ausencia en la ayuda vieja es
un hecho; la interpretación (nuevo en 2.10 vs. ausente en esta build) queda abierta
y así debe comunicarse.

## D.4. Precios 2.10 vs. ayuda .chm — NO tiene ayuda vieja

**No existe ayuda .chm de Precios.** Búsquedas: ningún archivo en `rea/ayuda/` se
llama Precios; [`lista de precios`, `listaprecio`] = 0 apariciones en los 11
archivos de ayuda. La build 2.0.0 sí trae carpeta de Precios, pero sin .chm propio.
Por tanto, **todo el contenido del manual es nuevo respecto a la ayuda vieja**:

- Los 3 roles propios (especialista de precio, operador importador de precio,
  consultor) y la regla de que exportar/importar nunca se habilitan al consultor.
- Las 4 vistas (Lista de Precios, Catálogo de Surtidos, Configuración de Clientes,
  Precios de Ventas) y sus operaciones (adicionar, modificar, eliminar, mostrar
  todas, activar, historia de precios con 6 filtros).
- La plantilla de precios en Excel (desde columna B y fila 2; categorías 0–3 en el
  orden Servicio, Insumo, Mercancía para la Venta, Producción Terminada) y el
  intercambio por `ListaPrecio.vsp` (listas + catálogo) frente a `*.pvp` /
  `*.pvs` (precios de ventas de producciones / servicios) en la vista de Precios
  de Ventas.
- La configuración de clientes completa: concepto de venta, forma de pago,
  moneda, operación, cuenta bancaria, talón, comercial y tipo de facturación
  (normal, por grupo de entidades, por listas de precios para productos y para
  servicios); excepciones por almacén/categoría/subcategoría y por servicio
  (concepto de facturación propio); y replicación de la configuración a otras
  entidades.
- Los precios contratados por grupo de entidad, con copiar/pegar bidireccional
  con el precio de venta por moneda, e impresión parametrizada.
- La historia de precios (quién cambió cada precio, cuándo, en qué lista, moneda
  y unidad de medida) como herramienta de auditoría de precios.

Matiz: la ayuda vieja de Facturación sí tiene una sección breve de configuración
de precios (§2.4 Codificador de Servicios y configuración de Precios: precio de
venta por moneda para servicios y producciones, recargos/descuentos predefinidos,
precio contratado por grupo de entidad, cuenta de ingreso por servicio y precio de
costo promedio como fallback). Es decir: la idea de "precio por moneda" y de
"precio contratado por grupo" preexiste en Facturación, pero el subsistema
Precios completo — listas, catálogo, configuración de clientes, historia,
importación/exportación — no tiene ayuda .chm.

## D.5. Hallazgos transversales del lote D

1. **Dos módulos enteros sin ayuda vieja (Logística y Precios).** No es un
   detalle menor: cualquier pregunta sobre ellos que hoy se responda solo con la
   ayuda .chm sale vacía. Los resúmenes D-Logistica.md y D-Precios.md son, hoy,
   la única fuente del proyecto sobre ambos.
2. **Facturación 2.10 = ayuda vieja + contratación + impuestos.** El grueso del
   manual ya estaba en la ayuda; las dos incorporaciones de fondo son los
   capítulos 9 y 10. Todo lo demás son precisiones (pre foliado, histórico, roles,
   LEEME).
3. **Inventarios 2.10 = ayuda vieja + cadena comercial.** Lo más novedoso no es
   el almacén en sí, sino la operativa de comercializadoras: transferencias con
   margen, precio de costo inicial y su importación desde Excel, más la
   recodificación y las reservas.
4. **El manual de Inventarios no fija el concepto 2100 del caso R y V.** Sus
   ejemplos de venta son 1108 (Venta de Insumos) y las devoluciones 107/307. Los
   códigos de concepto son configuración de cada entidad, no estándar del manual:
   el 2100 debe leerse en la ficha del concepto de esa implantación (tipo de
   documento Venta a Entidad, categoría, operación, cuentas), no en el manual.
5. **El documento controlado es el puente entre Facturación e Inventarios.**
   Manual de Inventarios §6.3.5 + manual de Facturación §7.3: la factura genera
   el vale en Inventarios, y ese vale no se toca desde Inventarios. Es la regla
   que explica por qué los errores de una venta facturada se corrigen en
   Facturación (anular/cancelar) o con ajustes, nunca editando el vale.
6. **Logística es el manual más débil del lote.** Índice de la Parte I roto,
   pie de versión 2.9.0 de 2019, capítulo de solicitudes sin desarrollar del todo
   y sin capítulos de OC/LC. Usarlo con cautela: verificar en la instalación del
   cliente qué partes existen realmente.
