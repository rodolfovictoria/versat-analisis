# DIF-A — Qué trae el manual 2.10 que la ayuda .chm vieja (2.0.0) NO trae

Comparación de los 5 manuales de este lote contra la ayuda integrada
extraída en `~/workspace/goals/versat/conocimiento/rea/ayuda/*.md`
(11 archivos .chm de la build 2.0.0). Método: búsqueda por términos en los
.md de ayuda; solo se afirma "no está" cuando la búsqueda no devolvió
resultado. Los nombres de archivo de ayuda se citan tal cual.

## Hallazgo general previo: 3 de los 5 manuales no tienen ayuda .chm

En `rea/ayuda/` no existe ningún archivo para **Complementos**, **Diseñador
de Reportes** ni **Gestión de la Información**. Los 11 archivos son:
Activos Fijos, Auditoria, Configuracion, Contabilidad, Correo, Costos y
Procesos, Facturacion, Finanzas y Caja, Inventarios, Nomina y Planificacion.
Por tanto, todo el contenido de esos tres manuales es "nuevo" respecto a
la ayuda integrada, con los matices que se detallan abajo (Gestión de la
Información es, en gran parte, el antiguo módulo Correo/Mensajería con
otro nombre; el Diseñador se solapa parcialmente con la ayuda de
Planificación en el concepto de talón/proforma).

---

## 1. Activos Fijos — manual 2.10 vs. `Activos Fijos.md` (Activos.chm)

La ayuda vieja cubre el mismo esqueleto (vista de activos, documentos,
estados, codificadores, configuración, contabilización) y con el mismo
orden de secciones. Las diferencias reales están en el detalle y en un
cambio de método de cálculo:

### Nuevo: método Línea Recta Decreciente (suma de dígitos)

- Manual 2.10, secciones 7 (Amortización) y 31: describe el método
  decreciente con su fórmula por años (años por depreciar = 100 / tasa
  inicial; tasa del año = años restantes / suma de dígitos × 100) y un
  ejemplo trabajado (tasa 20 → 5 años, suma 15, 33,33 % el primer año).
- Búsqueda en la ayuda: `decrec` → 0 resultados; `línea recta` → 0
  resultados (la ayuda solo nombra "Línea recta" dentro de un texto con
  espaciado roto, ver abajo). Conclusión: el método decreciente como tal
  no está en la ayuda vieja.

### Cambiado: la fórmula de depreciación en línea recta

- Manual 2.10: fórmula mensual (valor × tasa) / (100 × períodos del
  ejercicio), con el último período del ejercicio calculado por diferencia.
- Ayuda vieja (sección del proceso de amortización): solo dos métodos
  disponibles, "Línea recta y Unidades de producción", y fórmula por días:
  Am = (Va × Tr / 100 × TDe) × De, donde De son los días transcurridos
  entre la última amortización y la fecha actual. Es un cambio de método
  de cálculo entre versiones, no solo de redacción: quien responda sobre
  depreciación debe preguntar en qué versión está el usuario antes de dar
  la fórmula.
- Búsqueda: `amortiz` en la ayuda → solo 3 menciones (proceso, documento y
  codificador de grupos); la fórmula por días aparece en el tema del
  proceso de amortización.

### Nuevo: consulta de Pronóstico de la Depreciación

- Manual 2.10, sección 7 (Consultas): pronóstico del gasto por depreciación
  de un período, por áreas, grupo o centros de costo.
- Búsqueda: `pronóstico`/`pronostico` → 0 resultados en `Activos Fijos.md`.

### Nuevo: modelo SC 1-07 y conciliación de saldos como consulta propia

- Manual 2.10: impresión del modelo SC 1-07 de control de activos fijos y
  reporte de conciliación de saldos contra Contabilidad General dentro de
  la consulta de valor y depreciación acumulados, con la advertencia de
  que no admite cálculo retroactivo.
- Búsqueda: `SC 1` → solo 2 resultados, ambos de la página de índice del
  propio .chm (no del modelo); `conciliacion` → 0 resultados en
  `Activos Fijos.md` (la conciliación aparece en la ayuda de Auditoría,
  no en la de Activos).

### Nuevo: documentos de revaluación separados (índice + porciento)

- Manual 2.10, sección 12: "Revaluación del Valor" y "Revaluación de la
  Depreciación" como tipos propios, con índice y porciento en el encabezado
  y grupo origen; en la de depreciación, la acumulada no puede superar el
  valor del activo.
- Búsqueda: `reval` → 1 resultado en la ayuda, y es solo el documento de
  "Modificación de la reposición" (revalorización por captura directa del
  nuevo valor, sin índice ni porciento). El par de documentos de
  revaluación con índice/porciento no está como tal.

### Nuevo o precisado: resto de detalles

- **Ciclos de depreciación**: la ayuda vieja SÍ los menciona (1 resultado,
  "Ciclos de amortización", con ejemplo de distribución por centro de
  costo). Lo nuevo del manual 2.10 es la regla explícita de que la suma
  de los ciclos del ejercicio debe ser 100 y la recuperación en el último
  período si un mes no se calculó.
- **Inventario físico**: la ayuda vieja ya describe hojas, chequeo y
  faltantes/sobrantes. Lo nuevo del manual 2.10 es la nota aclaratoria de
  que no existe una opción de "10 % mensual" y que el chequeo periódico se
  arma con los tres criterios de selección; y el uso del documento también
  para útiles y módulos homogéneos.
- **Configuración**: la ficha "Contabilidad Adicional" aparece en el manual
  2.10 solo para decir que fue ELIMINADA; la ayuda vieja la lista entre
  las fichas. También son precisados en 2.10: el IVA en compras y ventas,
  la regla % Acumular = 100 − % Aportar y la recomendación de 31
  comprobantes por tipo (uno diario).
- **LEEME 2021–2022** (cierre del manual 2.10): mejora del tratamiento de
  errores, optimización de la depreciación y correcciones en bajas. No hay
  equivalente en la ayuda vieja (que es de la build anterior).

---

## 2. Auditoría — manual 2.10 vs. `Auditoria.md` (Auditoria.chm)

Aquí la relación se invierte: **la ayuda vieja es mucho más detallada que
el manual 2.10**. El manual de 7 páginas es una presentación general; la
ayuda desarrolla vista por vista.

### Lo que el manual 2.10 afirma y la ayuda confirma o precisa

- **15 actividades/vistas**: el manual las muestra en figura sin enumerarlas
  en texto. La ayuda (tema de actividades incluidas) las describe una por
  una: Contabilidad, Costos, Activos, Caja, Banco, Inventarios, Nóminas,
  Obligaciones de cobro y pago, Operaciones anticipadas, Presupuestos y
  Usuarios, más los "Estados de Operaciones" de Contabilidad, Finanzas,
  Inventarios y Activos (conciliaciones de saldos con Contabilidad) y el
  estado de operaciones de Nómina. Búsqueda: `auditor` → 27 resultados en
  `Auditoria.md`.
- **Navegación hasta el documento primario**: presente en ambos; la ayuda
  añade el mecanismo de "Estado de Operaciones" por actividad, que el
  manual 2.10 no menciona.
- **Usuarios auditores / Contraloría**: ambos lo mencionan (la ayuda cita
  "la Contraloría General de la Republica u otras Entidades especializadas"
  en el tema de permisos).

### Lo nuevo del manual 2.10 respecto a la ayuda

- **"A partir de la versión 2.10 el subsistema está incluido" y "no
  requiere configuraciones específicas"** (sección 6.4): en la ayuda vieja
  el módulo ya existe (Auditoria.exe en la build 2.0.0), pero el manual
  2.10 lo presenta como incorporado oficialmente y sin configuración
  propia: solo usuarios con permisos. Es un dato de versión, no de función.
- **El ejemplo concreto de trazabilidad** (cuenta 042, comprobante n.º 5 de
  septiembre de 2015, alta por donaciones de 3 datashow por $ 3.150; cheque
  22155553 a ETECSA por $ 196,74): ilustrativo, no normativo; útil como
  ejemplo de respuesta, no como contenido funcional nuevo.

### Conclusión para Auditoría

No hay funciones nuevas que añadir al skill desde este manual; su valor es
confirmar que el módulo existe en 2.10 con la misma filosofía y sin
configuración propia. Para el detalle por vista, la fuente sigue siendo la
ayuda vieja, no el manual.

---

## 3. Complementos — SIN ayuda .chm (todo el contenido es nuevo)

No existe `Complementos.md` en `rea/ayuda/`. Búsquedas de control en toda
la ayuda:

- `complemento` → solo usos genéricos de la palabra: en `Contabilidad.md`
  ("un solo comprobante, uno en moneda origen y otro como complemento";
  "que se pueden o no instalar los correspondientes a Inventarios,
  Nóminas, Complementos, Finanzas…") y en `Nomina.md` (complementos del
  puesto de trabajo y del trabajador). Ninguno describe las funciones de
  Excel.
- `vst` (prefijo de las funciones) → 0 resultados en toda la ayuda.
- `Activos Fijos.md`: `complemento` → 0 resultados.

Por tanto, es nuevo respecto a la ayuda integrada TODO lo siguiente
(secciones del manual 2.10 entre paréntesis):

- El menú Versat dentro de Excel y la conexión (servidor SQL, BD, usuario,
  clave), la barra de filtros (Ejercicio, Período, Unidad) y la reconexión
  sin salir de Excel (6.1).
- El Asistente por categorías (Contabilidad y Costos, Planificación,
  Finanzas, Inventario, Activo, Codificadores) con árbol
  familia → medida → marco de tiempo (6.2.1).
- La semántica completa de parámetros (6.2.2): grupos de unidades, ejercicio
  y período anterior, fecha y rango, rangos de cuentas/centros/elementos/
  subelementos/partidas, naturaleza de la cuenta, comprobantes OK, moneda,
  entidades, trabajadores, cuenta bancaria, almacenes, custodios, categoría,
  productos, conceptos y "fecha hasta"; y la convención del asterisco entre
  comillas para tomar el valor de la barra de filtros al escribir la
  función a mano.
- Los catálogos de funciones (7.1–7.6): Contabilidad y Costo (cruces de
  dimensiones × saldo/débito/crédito/variación × ejercicio/período/fecha/
  rango, más ingresos/gastos/ganancia y descripciones), Planificación
  (planes, acumulados, rangos, indicadores, normas unitarias, servicios),
  Finanzas (saldos bancarios y por edad de deuda, operaciones anticipadas,
  obligaciones pendientes por concepto), Inventarios (existencias e
  importes por almacén/custodio/concepto) y Activos (solo compras:
  período, ejercicio y acumulado del período).
- Las funciones de codificadores (7.6) para diseñar reportes.

Matiz: el proyecto anterior de Rodolfo sobre Complementos de Excel ya
documentó por REA las 8 DLL y 315 UDFs reales; el manual aporta la
documentación oficial de uso (asistente, parámetros, convenciones), que la
REA no daba. Y cautela: el pie del manual dice serie 2.9.0, actualizado
01/06/2019; los nombres de función deben verificarse contra las DLL antes
de darlos por vigentes en 2.10.

---

## 4. Diseñador de Reportes — SIN ayuda .chm (todo el contenido es nuevo, con un solape parcial)

No existe ningún archivo de ayuda para este módulo. Búsquedas de control:

- `diseñador`/`disenador` → 0 resultados en `Planificacion.md`,
  `Contabilidad.md` y `Configuracion.md`.
- `talón`/`proforma` → SÍ aparecen en la ayuda vieja, pero en otro módulo:
  `Planificacion.md` tiene 123 menciones (talones de captura, de reporte y
  de ajuste; proformas y sus características; reporte resumen de
  proformas). Es decir: la ayuda vieja documenta talones y proformas desde
  el lado de Planificación (cómo se usan y se llenan), pero no documenta
  la herramienta que los construye.

Nuevo respecto a la ayuda integrada, por tanto, todo lo propio del
Diseñador (secciones del manual 2.10):

- La existencia misma del subsistema con sus menús (Sistema, Talones,
  Agregación, Ayuda) y sus roles (Especialista Principal y Gestor de
  Talones), y el requisito de estar a nivel empresarial para gestionar
  talones (6).
- La creación de talones (6.1): tipo oficial/local (con formato de talón
  oficial definido en Configuración), número, grupo, unidad de medida,
  período, descripción; definición de columnas (número, tipo con
  comportamiento predeterminado, descripción, exportable sí/no, agregación,
  desglose, visible sí/no; subir/bajar) y de filas (referencia usable en
  expresiones como F01+F02, descripción, consecutivo que permite insertar
  filas sin enumerar; Retorno abre el generador de expresiones).
- Modificar, eliminar (solo sin proformas asociadas), imprimir, ver,
  formato y pie de página (con elaborador y aprobador).
- Cálculo personalizado (ejercicio, período, unidad) y predeterminado, con
  generación de proformas (6.1).
- Importar/exportar talones en CSV, incluyendo las validaciones (6.1).
- Codificador de expresiones generales compartidas (referencia,
  descripción, fórmula; modificar una actualiza todos los talones que la
  usan) y expresiones con referencias a filas y a cuentas (6.1).
- Validaciones con forma de talón, ejecutadas automáticamente al calcular,
  con resultado de cumplidas/no cumplidas, comparando filas del mismo talón
  o de otro (6.1).
- Proformas (6.2): una sola por talón, unidad y período (el cálculo
  sobrescribe dentro del período); archivadas al cerrar el período y
  consultables en períodos anteriores; impresión básica para locales y con
  formato de estados financieros para oficiales; exportación en texto y
  XML para tributar a nivel superior.
- Opción Plan (6.3): selección del plan del año con fechas, identificación,
  descripción y período.

Lagunas del propio manual (no documenta, y tampoco la ayuda): el contenido
del menú Agregación y el detalle del comportamiento de cada tipo de
columna.

---

## 5. Gestión de la Información — SIN ayuda .chm propia, pero ES el antiguo Correo/Mensajería

No existe `Gestion de la Informacion.md` en `rea/ayuda/`, pero el módulo
sí tiene ayuda vieja bajo otro nombre: `Correo.md` (Mensajeria.chm), con
exactamente los mismos temas: concepción general, configuraciones, enviar,
recibir, reenviar, procesar, salvar fichero, recuperar fichero, eliminar,
exportar, importar, imprimir, refrescar, marcar como leída, filtros
disponibles, grupos de unidades, unidades, ver todos, rango de fechas,
subsistemas, tipos de información, posibles denegaciones y servicio.

Verificación término a término (búsquedas en `Correo.md`):

- `ServiceMail` → presente (servicio `ServiceMailVersat`, con instalar.exe,
  desintalar.exe, Start.exe, Stop.exe y CorreoVersat.exe).
- `POP3` → 1 resultado; `IMAP` → 2 resultados; `correo predeterminado` →
  1 resultado: la configuración de correo ya estaba en la ayuda vieja.
- `Denegada a Procesar` → 2 resultados; `Sin Procesar` → 1 resultado;
  `En Espera` → 2 resultados; `Falta de Paquete` → 2 resultados;
  `simplificado` → 5 resultados; `centralizado` → 1 resultado;
  `prelación`/`prelacion` → 1 resultado.
- La tabla de tipos de información por subsistema (Contabilidad, Activos
  Fijos, Planificación con AgregacionPlan/Notificación/Modificación,
  Finanzas, Nómina con Nómina_Misión/Salario categoría/Tasa nomina;
  destinos MINREX/Misión) es idéntica en la ayuda vieja y en el manual 2.10.

Conclusión: **no hay funciones nuevas sustantivas**; el manual 2.10 es la
versión renombrada y redactada de la Mensajería vieja. Lo que el manual
2.10 aporta frente a la ayuda vieja es:

- El nombre actual del módulo (Gestión de la Información) y su presentación
  como subsistema propio, con ventana de tres zonas (barra de herramientas,
  barra de filtros, panel informativo) y columnas del panel (subsistema,
  tipo, consecutivo, descripción, fecha de procesamiento, estado, destino,
  fechas de envío/recepción y de respuesta, ordenables).
- Los diagramas de estados completos y explícitos para enviada (En espera
  → Enviada → Confirmada/Denegada) y recibida (Sin Procesar → Sin Procesar
  en Espera / Denegada / Denegada a Procesar / Confirmada), con la regla
  de alerta en rojo al entrar a los subsistemas.
- La explicación desarrollada del riesgo POP3 vs IMAP en cuenta común
  (pérdida de información si una estación lee como POP) y de la recepción
  automática al entrar con usuario simplificado.
- La tabla de denegaciones redactada por tipo (Contabilidad, Agregación
  Plan, Notificación, Modificación, Nomina_Misión), incluida la denegación
  del anteproyecto por falta de versión en anteproyecto en la base
  agregadora.
- El detalle de Salvar/Recuperar Fichero con desencriptar–arreglar–
  reencriptar respetando el nombre del archivo, y la excepción del Listado
  de Activos (fichero Excel, no encriptado).
- La vía alternativa por ficheros (Exportar/Importar a carpeta) cuando el
  correo no funciona, presentada como procedimiento, no solo como opción.

Para el skill, el cambio práctico es de nomenclatura: donde la ayuda vieja
y el skill actual dicen "Correo/Mensajería", la 2.10 dice "Gestión de la
Información"; la funcionalidad es la misma.
