# DIF-E — Qué trae el manual 2.10 que la ayuda .chm vieja (2.0.0) NO trae

**Método:** cada afirmación de ausencia se comprobó buscando en
`~/workspace/goals/versat/conocimiento/rea/ayuda/*.md`. Se indica el término buscado y el resultado.
La ayuda vieja corresponde al ejecutable 2.0.0; los manuales son la versión 2.10 (nov-2023, contenido
hasta sep-2023). Los manuales se resumen, no se reproducen: aquí solo se nombran secciones y funciones.

## Advertencia previa: lo que la ayuda vieja SÍ trae (no reclamarlo como nuevo)

Para no sobreafirmar, se verificó que la ayuda vieja de Configuración ya contiene gran parte de la base:
usuarios y permisos (3.2, 3.3), codificadores (cap. IV, incluidos los Grupos de entidades), ejercicios,
formatos, monedas (incluidas tasas contratadas: 3 coincidencias), idiomas y salvas directas y programadas
(5.6, con el mismo texto que el manual 2.10). También trae, como texto sin numerar al final de 3.3.2,
el registro de accesos de usuarios (usuario, estación, subsistema, inicio y fin) que el manual 2.10
numera como 3.3.3. Y trae un tema que el manual 2.10 de Configuración solo menciona de forma
genérica: cambiar la conexión de base de datos (tema `2_2_cambiar_conexión_de_base_de_datos.htm`,
3 coincidencias de "Cambiar conexión"). Lo nuevo de verdad es lo siguiente.

## 1. Configuración — manual 2.10 frente a `ayuda/Configuracion.md`

### 1.1 Ejemplo verificado 1: el Editor de SQL (manual 3.5, incluido 3.5.2) — AUSENTE
- Búsquedas en `Configuracion.md`: "Editor" → 0 coincidencias; "script" → 0; "svs" → 0. Las 2
  coincidencias de "SQL" son solo menciones al gestor ("gestor de datos Microsoft SQL"), no a la
  herramienta.
- Qué trae el manual y la ayuda no: la actividad Seguridad incorpora el Editor de SQL, con vista de
  tres paneles (opciones, edición, resultados/mensajes); ejecución de scripts con extensión propia del
  producto, solo por usuario con permiso de administración del sistema y nunca por el usuario `sa`,
  validados antes de ejecutar (descripción, subsistema afectado, procedencia con empresa y usuario
  autor, y código de verificación que detecta alteraciones), con traza de ejecución (fecha, usuario,
  estación, subsistema) y códigos de verificación de las filas afectadas al terminar; creación, apertura,
  guardado y ejecución de consultas propias (al crear se piden título y subsistema de procedencia); y
  3.5.2 Ver Scripts Ejecutados, con trazabilidad (fecha, subsistema, descripción, procedencia, usuario)
  e impresión del reporte.
- Importancia: es el mecanismo por el que se crean los Reportes personalizados (las consultas guardadas
  con título y subsistema aparecen en el menú de Reportes personalizados de cada subsistema). Ojo de
  precisión: el manual 2.10 describe el mecanismo pero no nombra la tabla donde se guardan las
  consultas (búsqueda de `gen_reportsql` en los tres manuales: 0 coincidencias); esa correspondencia
  pertenece al conocimiento del proyecto, no al texto del manual.

### 1.2 Toda la sección 3.4 Seguridad avanzada — AUSENTE
- Búsquedas en `Configuracion.md`: "Parámetros de Seguridad" → 0; "Sesiones Abiertas" → 0;
  "Usuarios Deshabilitados" → 0; "huérfanos" → 0; "Estadísticas de conectividad" → 0;
  "Compatibilidad" → 0; "inactividad" → 0; "reiniciar contraseña" → 0; "8 caracteres" → 0.
- Qué trae el manual y la ayuda no:
  - 3.4.1 Parámetros de seguridad: política de claves configurable (longitud mínima, intentos fallidos
    que deshabilitan al usuario, día desde el que se avisa la caducidad, tiempo de validez, composición
    con mayúsculas, números y caracteres especiales), accesos simultáneos, tiempo de inactividad,
    historial de contraseñas y restricción de fechas de procesamiento en Facturación y Finanzas.
  - 3.4.2 Sesiones abiertas: ver quién está conectado, desde qué aplicación y estación, y cerrar una
    sesión seleccionada.
  - 3.4.3 Usuarios deshabilitados (SQL 2005+): listado con fecha de creación y último acceso,
    habilitar usuario e imprimir; causa principal, superar los intentos fallidos.
  - 3.4.4 Corregir usuarios huérfanos (SQL 2005+): usuarios en la base sin inicio de sesión en el
    servidor, típico tras restaurar en otro servidor o en versión superior.
  - 3.4.5 Estadísticas de conectividad (SQL 2012+): sesiones por usuario, por instancia y por
    aplicación, inactivas con transacciones abiertas, trabajos deshabilitados, comandos en ejecución y
    estado de los servicios.
  - 3.4.7 Actualizar compatibilidad de bases de datos: migración a motor SQL superior (previa salva
    obligatoria; cambio irreversible) con actualización de estadísticas, corrección de tipos de campo e
    integridad de datos, recuento de páginas y filas, recuperación de inicios de sesión y subida del nivel
    de compatibilidad.
  - La nota de 3.2.1 (contraseña de al menos 8 caracteres con letras, números y especiales desde la
    7.7) y las novedades del resumen LEEME (límite de inactividad de 15 minutos; reinicio obligatorio
    de la contraseña creada o modificada por el administrador) tampoco aparecen en la ayuda vieja.
- No se reclama como nuevo 3.4.6 (Accesos al sistema): es solo una remisión al registro de accesos
  que la ayuda vieja sí trae (ver advertencia previa).

### 1.3 Registro de salvas y restauras (manual 5.7) — AUSENTE
- Búsqueda en `Configuracion.md`: "Restaura" → 0 (frente a "Salva" → 10). La ayuda vieja trae 5.6
  (salva directa y programada), pero no 5.7.
- Qué trae el manual y la ayuda no: la opción del menú Sistema que muestra el histórico de salvas y
  restauras del gestor de bases de datos y el histórico propio del sistema.

### 1.4 Usuario simplificado (manual 1.3) — AUSENTE
- Búsqueda en `Configuracion.md`: "Simplificado" → 0.
- Qué trae el manual y la ayuda no: el tipo de usuario simplificado, con configuración personalizada a
  la que se adecúa el comportamiento del sistema (el manual remite a un documento propio para él).

### 1.5 Niveles de acceso de Producción, Punto de Venta y otros subsistemas (manual 3.3.2) — AUSENTES
- Búsquedas en `Configuracion.md`: "Punto de Venta" → 0; "Subsistema de Producción" → 0. La
  sección equivalente de la ayuda vieja se titula "en versiones futuras" y solo ejemplifica opciones de
  Contabilidad General y Finanzas y Caja.
- Qué trae el manual y la ayuda no: la lista completa de niveles por subsistema, incluidos Producción
  (Especialista Principal, Especialista en Costos, Contador Operador, Consultor), Punto de Venta
  (Especialista Principal, Consultor, Contador Operador), Logística, Mensajería, Precios, Recepciones,
  Complementos y Diseñador de Reportes.

### 1.6 Novedades del resumen LEEME (manual, cierre) — AUSENTES
- Búsquedas en `Configuracion.md`: "licencia" → 0; "instalación única" → 0; "MIPYME" → 0;
  "prórroga" → 0.
- Qué trae el manual y la ayuda no: instalación única para cualquier edición; gestión de licencias y
  registro anual para todos los subsistemas; optimización para SQL Server 2019; caracteres especiales
  en los datos de conexiones externas; incorporación del Punto de Venta a las ediciones MIPYMES y TCP
  y de Precios, Producción y Diseñador de Reportes a esas ediciones; y la corrección de permisos que
  solo mostraba la Mensajería.

### 1.7 Matiz: cuentas bancarias por entidad y moneda (manual 4.2.4)
- Búsqueda en `Configuracion.md`: "cuentas bancarias" → 0. El manual 2.10 indica que en el codificador
  de Entidades se pueden capturar las cuentas bancarias de cada cliente o proveedor por moneda. Se
  consigna como no localizado (no como ausencia absoluta de todo lo bancario: el codificador de Bancos
  y sucursales sí está en la ayuda vieja).

## 2. Producción — SIN ayuda .chm: todo el contenido es nuevo respecto a la ayuda

No existe ningún archivo de Producción en `rea/ayuda/` (los 11 archivos son: Activos Fijos, Auditoría,
Configuración, Contabilidad, Correo, Costos y Procesos, Facturación, Finanzas y Caja, Inventarios,
Nómina y Planificación). Búsquedas en toda la ayuda: "orden de trabajo" → 0; "Punto de Venta" → 0
(aquí, para Producción, lo relevante es lo siguiente). La única mención cercana es "ficha de costo" en
`Planificacion.md` (2 coincidencias), pero en contexto de planificación de la producción (ficha como
base de cálculo del plan), no como la ficha de costo gestionada en el subsistema Producción.

Cobertura del manual 2.10 que, por tanto, no tiene equivalente en la ayuda vieja:
- Actores propios (Especialista Principal, Especialista en Costos, Contador y operador, Consultor) y
  sus límites (quién puede modificar clasificadores de cuentas de gastos y quién solo ejecuta traspasos).
- Las cuatro vistas: Órdenes de Trabajo, Fichas de Costo, Traspasos y Ajuste al Costo.
- Codificadores propios: Tipos de órdenes, Actividades, Datos adicionales y Conceptos de gasto.
- Configuración del Ajuste al costo: pestaña General (moneda, concepto de entrada de producción
  terminada, documentos de ajuste en Inventarios por aumento/disminución, cuentas de proceso con
  subcuentas de saldo inicial y de gasto, solo a nivel empresarial) y pestaña Destinos (grupos de
  conceptos del mismo tipo de documento, y su configuración por unidad contable).
- Órdenes de trabajo completas: creación en tres pestañas (general, centros de costo asociados, datos
  adicionales), estados En edición / En ejecución / Terminada / Cerrada / Cancelada con sus
  transiciones, filtros por fecha, estado y columnas, materiales alimentados dinámicamente desde
  Inventarios por número de orden, mano de obra manual por actividad, producción terminada con
  resumen confirmado/sin confirmar, historial y observaciones modificables en cualquier estado.
- Fichas de costo y plantillas: estados En edición / Terminada, activa / no activa, copia solo de
  terminadas, nueve tipos de concepto de gasto (Cabecera, Calculado, Editado, Agregado, Materiales,
  Salarios, Vacaciones, Normados, No usado), métodos de cálculo (Salarios, Materiales, Ninguno) y
  reglas de sangría y sumandos.
- Ajuste al costo por órdenes: solo órdenes cerradas, configuración por orden (centro, cuenta de
  proceso, subcuenta de ajuste o cuenta de producción terminada si no hay documentos de Inventarios),
  inclusión de conceptos por destino con doble clic, pestaña Ajustes Realizados con tipos Ajuste y
  Reversión de Ajuste, comprobantes y documentos de Inventarios asociados, y reversión.
- Novedades LEEME 2021–2022 (el manual las lista al cierre): cancelación de órdenes con fecha de
  cancelación, concepto de devolución por destino y destinos por defecto, costo unitario real calculado
  y sugerido, gasto total considerando el período anterior, y corrección multiusuario en la creación de
  órdenes.
- Solapamiento parcial que NO debe presentarse como nuevo: la vista Traspasos es, según el propio
  manual, la misma vista del subsistema Costos y Procesos. Y en efecto la ayuda vieja de Costos y
  Procesos trae "traspaso" (91 coincidencias) y "ajuste al costo" (18): el mecanismo de traspaso de
  indirectos sí está cubierto por la ayuda vieja de Costos, aunque no el ajuste por órdenes de Producción.

## 3. Punto de Ventas — SIN ayuda .chm: todo el contenido es nuevo respecto a la ayuda

No existe ningún archivo de Punto de Venta en `rea/ayuda/`. Búsquedas en toda la ayuda: "Punto de
Venta" → 0; "PLU" → 0; "caja registradora" → 0; "Unidad de Venta" → 0. Es, de los tres manuales de
esta entrega, el que presenta la ausencia más absoluta: ningún concepto propio del módulo aparece en
la ayuda vieja.

Cobertura del manual 2.10 que, por tanto, no tiene equivalente en la ayuda vieja:
- Propósito minorista y cajas soportadas (Óptima QMP 2044 y Casio SE-C6000, más compatibles a nivel
  de formato de archivo, controlador instalable sin actualizar el software, y emulador de caja).
- Actores propios (Especialista Principal, Contador y operador, Consultor) y sus límites (quién gestiona
  codificadores y configuración).
- Concepto de Unidad de Venta (pertenece a una unidad contable, almacén como anaqueles,
  departamentos, cajeros y cajas; una caja solo vende de sus departamentos asignados) y la señal de
  activo/no activo con conservación para trazabilidad.
- Codificadores propios: Medios de pago (cuatro tipos y su correspondencia con documentos de
  Finanzas), Códigos de cobro por tipo de caja, Grupos con cuenta, y Servicios (desde Facturación).
- Configuración completa: General (productos, servicios o ambos; moneda de venta), Unidades de Venta
  (con exportar/importar), departamentos, cajeros (con contraseña y manager), registradoras con cinco
  tipos de conexión (serie, módem, LAN, WAN, FTP) y sus parámetros, Documentos de Inventarios
  (salida y entrada, con opción de mismas cuentas), Documentos de Finanzas por medio de pago
  (efectivo → Otros Cobros con fondo de caja; banco → Otros Cobros con cuenta bancaria y fondo;
  pendiente → Obligación por Factura Emitida con concepto y cliente) y Consignación.
- Vista Precios: precios de productos (existencias del almacén de la unidad de venta, código de barras
  con dígito de chequeo, precio empresarial frente a precio por unidad de venta, exportar/importar),
  precios de servicios (solo a nivel empresarial) y PLUs totales frente a PLUs de mantenimiento (con sus
  estados, la regla de leer reportes antes de enviar un PLU total, y la inclusión solo de productos con
  existencia mayor que cero y de departamentos asignados).
- Vista Ventas: una venta por caja activa, tres orígenes (registradora, archivos, manual), cinco estados
  (En edición, Terminada, Confirmada, Cancelada, Anulada) con sus transiciones y efectos distintos
  sobre los documentos (terminar crea, confirmar contabiliza, cancelar crea entrada en Inventarios y
  cancela en Finanzas, anular borra), limpiar reportes (contadores a cero, solo confirmadas), copiar
  ventas canceladas o anuladas para reinterpretarlas, y ver operaciones.
- Anexos propios: glosario del módulo (incluidas las definiciones operativas de confirmar, cancelar y
  anular), acrónimos (FTP, módem, LAN, WAN, PLU) y el Anexo III de errores frecuentes como guía de
  diagnóstico (pestañas ausentes, servicios fuera del nivel empresarial, elementos desactivados, medios
  de pago no dados de alta, eliminaciones bloqueadas por PLUs o ventas, códigos de barras o de cobro
  no encontrados, configuración incompleta de documentos).

## 4. Resumen de la brecha

| Manual 2.10 | Ayuda .chm | Brecha principal |
|---|---|---|
| Configuración | Sí existe (2.0.0) | 3.5 Editor de SQL, 3.4 Seguridad avanzada, 5.7 Registro de salvas y restauras, usuario simplificado, niveles de Producción/Punto de Venta y LEEME |
| Producción | No existe | Todo el módulo, salvo la vista Traspasos (compartida con Costos y Procesos, sí cubierta) |
| Punto de Ventas | No existe | Todo el módulo, sin excepción localizada en la ayuda |
