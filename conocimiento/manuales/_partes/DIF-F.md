# DIF-F — Lo que los manuales 2.10 (F) traen y la ayuda .chm vieja NO trae

Comparación de los manuales 2.10 de **Nóminas** (101 p., nov. 2023, cambios
hasta sep. 2023) y **Planificación** (81 p., idem) contra la ayuda integrada
vieja del ejecutable 2.0.0, extraída en
`~/workspace/goals/versat/conocimiento/rea/ayuda/` (`Nomina.md`, 111 temas;
`Planificacion.md`).

Método: para cada candidato se buscó el término en el archivo de ayuda
correspondiente (búsqueda insensible a mayúsculas; se indica el término
buscado y el resultado). "No encontrado" significa 0 coincidencias con ese
término y con sus variantes indicadas, no una impresión general.

## F.1 Nóminas — novedades reales y verificadas

### 1. Cálculo de impuestos empresariales por el total mensual (§6.3.2.7, §6.4.1–6.4.2)
- Qué trae el manual: además del cálculo por trabajador, calcular y
  contabilizar los impuestos empresariales usando como base imponible el
  total de salarios devengados en el mes. Se elige la base en la
  configuración (pestaña de obligaciones): "Monto total de las
  remuneraciones" frente a "Monto individual de las remuneraciones"
  (variante anterior, preseleccionada). Se ejecuta tras confirmar todas
  las nóminas del mes (segunda quincena incluida) desde la vista de Nómina,
  menú Nóminas, "Calcular y Contabilizar los Impuestos Empresariales…";
  genera comprobante en Contabilidad y puede generar obligaciones en
  Finanzas; los reintegros/pagos indebidos del mes rebajan la base, por lo
  que ya no hay que ajustar las obligaciones de aporte tras un reintegro;
  exige crear un tipo de comprobante para estas contabilizaciones.
- Búsqueda en la ayuda: "Monto total de las remuneraciones" → 0;
  "Calcular y Contabilizar" → 0. La ayuda solo conoce el cálculo por
  trabajador asociado a cada concepto de pago.

### 2. Impuesto sobre ingresos personales: cálculo por por ciento proporcional y tramo exento (§6.4.6.1, §6.4.6.4)
- Qué trae el manual: en el codificador, el impuesto sobre ingresos
  personales lleva el por ciento en cero y el importe se determina en el
  asistente según rangos; nuevo atributo "Tipo Calculo" con valores por
  ciento único o por ciento proporcional (para este impuesto, el segundo);
  los rangos se configuran en la configuración del subsistema (pestaña de
  obligaciones) con descripción, por ciento, valor mínimo y máximo, y con
  los conceptos de pago que entran en la base imponible; puede definirse
  un tramo exento inicial (mínimo cero, máximo en el monto exento, por
  ciento cero).
- Búsqueda en la ayuda: "porciento proporcional" → 0; "Tipo Calculo" y
  "Tipo de Cálculo" → 0; "exento" → 0. Los rangos que la ayuda menciona son
  solo rangos de fechas de periodos/documentos, no rangos de impuesto.

### 3. Aplicación de impuestos salariales a la nómina, con reportes de pendientes (§6.5.2–6.5.7)
- Qué trae el manual: opción "Aplicar Impuestos" en el menú contextual de
  la nómina (intervalo de fechas configurable; por defecto, el mes de la
  fecha de procesamiento); dos reportes auxiliares del mismo menú
  ("Impuestos pendientes por descontar" e "Impuestos pendientes
  descontados parcialmente"); dos reportes del menú Consulta (agrupación
  "Trabajador – Imp. Salariales" → reporte por trabajador con desglose por
  rango; agrupación "Imp. Salariales" → total descontado por impuesto); y
  al confirmar la nómina, "Registrar Impuestos pendientes", que fija como
  retenciones los importes no descontados para el próximo pago (recomendado
  en un programa de retención propio).
- Búsqueda en la ayuda: "Aplicar Impuestos" → 0; "Impuestos pendientes" →
  0; "pendientes por descontar" → 0; "descontados parcialmente" → 0;
  "Registrar Impuestos pendientes" → 0. Ojo: la ayuda sí menciona un
  programa de retenciones "Pendiente del mes anterior" / "Pendientes" para
  importes pendientes de descuento del mes anterior (otro mecanismo, de
  retenciones, no el registro de impuestos pendientes de la nómina
  confirmada).

### 4. Validación en la confirmación de nóminas e impresión de asientos contables (§6.5.8.2)
- Qué trae el manual: nueva validación en la confirmación de nóminas que
  alerta de errores en la configuración de los conceptos de pago, y opción
  de imprimir los asientos contables de los documentos (nóminas, ajustes,
  etc.).
- Búsqueda en la ayuda: "asientos contables" → 0; "imprimir los asientos" →
  0; "validación" → 0.

### 5. Tipo de documento de identidad del trabajador, con validación solo para CI (§6.8.3)
- Qué trae el manual: el trabajador distingue tres tipos de documento —
  CI (Carnet de Identidad), CM (Código Militar), DP (Documento Personal) —
  y solo los de tipo CI se validan (11 caracteres y 6 primeros formando
  una fecha válida); los demás admiten cualquier longitud sin restricción.
- Búsqueda en la ayuda: "Código Militar" → 0; "Documento Personal" → 0.

### 6. Reporte de trabajadores sin reportar en el periodo (§6.8.5)
- Qué trae el manual: clic derecho sobre un trabajador → Imprimir →
  "Trabajadores sin reportar en el período…", para listar a quienes no
  fueron incluidos en ninguna nómina del periodo de pago.
- Búsqueda en la ayuda: "Trabajadores sin reportar" → 0; "sin reportar" → 0.

### 7. Reportes que respetan el filtro de trabajadores (§6.8.3, filtros)
- Qué trae el manual: si se marca la opción de reporte por filtro de
  trabajadores, las consultas solo muestran resultados según el filtro
  aplicado a la vista de Trabajadores.
- Búsqueda en la ayuda: no hay una opción equivalente descrita en la
  sección de filtros de la ayuda (los filtros se describen como
  caracterización de la vista, sin esta marca de reporte por filtro).

### 8. Precisión decimal y mejoras de reportes (resumen LEEME 2021–2022, p. 100)
- Qué trae el manual: hasta 6 decimales para el concepto de pago de
  vacaciones, sus ajustes y su liquidación; tiempo de vacaciones con 3
  decimales en captura y edición; mejoras en el reporte de lo descontado
  por impuestos salariales y en el de retenciones por descontar, en los
  filtros de los reportes en general (incluidas retenciones) y en el
  tratamiento de errores; corrección del reporte de impuestos salariales.
- Búsqueda en la ayuda: "6 decimales" → 0; "3 decimales" / "tres decimales"
  → 0.

### Qué NO es nuevo en Nóminas (para no sobreafirmar)
Gran parte del manual 2.10 coincide con la ayuda: vistas, niveles de acceso,
carga inicial y submayor de vacaciones, parámetros empresariales (incluido
el 190,6), pago por tarjeta, obligaciones con el Presupuesto (incluida la
subcuenta 460-0100 "Total Retenciones" y la limitación a usuarios
simplificados de las obligaciones por cobrar), actividades (incluidas las
Misiones Diplomáticas), multimoneda MINREX, pagos por tarifa, periodos de
pago y su generación anual, parte del salario de los sueldistas,
penalizaciones/descuentos/retenciones/programas, bonificaciones, categorías
ocupacionales, conceptos de pago y su contabilización, ajustes, prenóminas
y su doble conversión con nóminas, descarga de retenciones y trabajadores/
ocupaciones con sus lotes. Todo eso está en la ayuda y no se lista como
novedad.

## F.2 Planificación — novedades escasas y precisas

Advertencia previa: a diferencia de Nóminas, el manual 2.10 de Planificación
coincide en lo sustancial con la ayuda vieja. Talones, filas, proformas,
ventas, materiales, mano de obra, insumos propios, co-productos, agregación
(.agr), plan de compras, indicadores (.cla), presupuestos (ver documentos,
imprimir), notificaciones y modificaciones, restricciones vigentes y todo
el tratamiento de traspasos (variantes, configuración por ejercicio y por
meses, cuatro bases de distribución — volumen, por ciento, saldo,
subelemento —, orden anti-ciclos y deshacer) ya están en la ayuda, con los
mismos términos (verificados: "Deshacer" 6, "Por Saldo" 1, configuración de
traspasos por ejercicio y meses, "Otros Centros de Costos relacionados" 1,
"cargos diferidos" 1, "9.09" 1, "moneda origen" 1, "detener… el cierre" 1).
Lo que sigue es lo que el manual 2.10 añade o precisa de verdad.

### 1. Presupuestos: tres opciones ausentes en la ayuda (§8.12)
- Qué trae el manual: desde la vista de Presupuestos, además de Ver
  Documentos e Imprimir, "Reconstruir Presupuesto" (recalcula el
  presupuesto si hubo cambios), "Agregar Consolidado" (resume las
  proformas por talones y por unidades para agregar consolidado) e
  "Importar Consolidado" (importa los consolidados de presupuesto e
  indicadores).
- Búsqueda en la ayuda: "Reconstruir" → 0; "Agregar Consolidado" → 0;
  "Importar Consolidado" → 0; "Consolidado" → 1 (una sola mención genérica,
  sin estas opciones). En la ayuda, la sección de Presupuestos solo detalla
  Ver Documentos e Imprimir.

### 2. El CUC ya no existe: advertencia explícita y métodos de venta 2 y 3 sin aplicación (§1, §8.5)
- Qué trae el manual: nota explícita de que el CUC se eliminó oficialmente
  en enero de 2021 y que las vistas, columnas, escaques y reportes donde
  aparece ya no tienen utilización; y que los métodos de venta 2 (precio en
  moneda contable, sin por ciento en moneda alternativa) y 3 (precio total
  en moneda contable, sin parte en moneda alternativa) solo se aplican en
  entidades con moneda alternativa declarada, por lo que ya no son
  aplicables, y que sin moneda alternativa todos los ingresos del método 1
  van a moneda contable.
- Búsqueda en la ayuda: "CUC" → 32, y los métodos de venta se describen
  como vigentes (captura de precio en CUP o CUC, por ciento en CUC, parte
  en moneda alternativa), sin ninguna advertencia de obsolescencia. No es
  una función nueva, sino una corrección de vigencia imprescindible para
  no enseñar procedimientos muertos.

### 3. Reglas de unicidad y estado preliminar, precisadas (§8.15–8.17)
- Qué trae el manual: solo se admite una notificación oficial por unidad o
  entidad; solo se admite una modificación por unidad o entidad con el
  mismo consecutivo y clasificación (y el consecutivo de una modificación
  recibida es el de la unidad emisora, no el de la receptora); las
  notificaciones y modificaciones se crean en estado preliminar y solo se
  vuelven editables hasta confirmar; en Restricciones Vigentes, un botón
  permite elegir si se muestran las restricciones en estado preliminar o
  solo las confirmadas, y un icono marca la restricción incumplida, lo que
  puede impedir la exportación del plan a instancias superiores.
- Búsqueda en la ayuda: "una notificación oficial por" → 0; "una
  modificación por" → 0. ("preliminar" sí aparece 4 veces en la ayuda y
  "no se permita la exportación" 1 vez, pero sin estas reglas de unicidad
  formuladas.)

### Dirección inversa: lo que la ayuda trae y el manual 2.10 condensa u omite
Para no sustituir la ayuda por el manual sin más, hay que señalarlo:

- **Tratamiento de las restricciones por normas** (ayuda, sección
  "Restricciones por Normas" y "Tratamiento de las Restricciones por
  normas"): evaluar parámetros (valorizar cada parámetro de la norma),
  ponderación de normas a nivel empresarial (botón #) y validación de
  restricciones (unidad y nivel empresarial, como condición obligatoria
  para agregar). En el manual 2.10, las normas solo aparecen definidas
  (§2), listadas en el panel de funciones (§6.2) y mencionadas como
  restricción validada en anteproyecto/desagregación, más el reporte de
  normas (§8.13): no hay sección de procedimiento equivalente. Búsqueda
  en el manual: "ponderación" → 0; "evaluación de parámetros" → 0.
- **Copias de versiones entre ejercicios** (ayuda, sección "Versiones"):
  desde la versión 2.6 la copia puede cambiar de ejercicio, y desde la 7.0
  puede especificarse la etapa para la copia en el nuevo ejercicio. El
  manual 2.10 (§7.3) solo dice que se pueden crear versiones y obtener
  copias, sin ese detalle. Búsqueda en la ayuda: "versión 2.6" → 2;
  "versión 7.0" → 1.

## Conclusión de la comparación

- **Nóminas 2.10 sí actualiza la ayuda**: el bloque fiscal (impuestos
  empresariales mensuales, impuesto sobre ingresos personales por rangos
  con tramo exento, aplicación y control de pendientes en la nómina) y
  varios detalles operativos (validación de conceptos, asientos
  imprimibles, tipo de documento, trabajadores sin reportar, decimales)
  no existen en la ayuda vieja.
- **Planificación 2.10 apenas actualiza la ayuda**: su valor frente a la
  ayuda está en tres opciones de Presupuestos, en la advertencia del CUC
  y en la precisión de reglas de notificaciones/modificaciones; y en
  cambio pierde detalle operativo sobre restricciones por normas y copias
  de versiones que la ayuda vieja sí conserva. Para Planificación, manual
  y ayuda deben usarse juntos, no uno en lugar del otro.
