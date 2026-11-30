# SKILL-F — Propuesta para el skill de experto Versat (a partir de los manuales F)

Propuesta concreta de qué añadir o corregir en
`~/workspace/custom-skills/local-versat-expert/SKILL.md` a partir de los
manuales 2.10 de **Nóminas** y **Planificación**. No se ha editado el skill:
esto es solo la propuesta, para que el agente principal la revise y aplique.
Cada punto indica la fuente (manual y sección) y qué debe decir la respuesta
del experto. Los resúmenes completos están en
`../RESUMENES/F-Nominas.md` y `../RESUMENES/F-Planificacion.md`; el detalle
de la comparación con la ayuda vieja, en `DIF-F.md`.

## 1. Nóminas — añadir una sección "Impuestos empresariales: dos bases imponibles"

Hoy el skill (si describe los impuestos empresariales) presumiblemente solo
conoce el cálculo por trabajador. Añadir:

- Existen dos variantes, elegibles en la configuración del subsistema
  (pestaña de obligaciones): "Monto individual de las remuneraciones"
  (variante anterior, preseleccionada) y "Monto total de las
  remuneraciones" (nueva: base = total de salarios devengados en el mes).
- En ambas variantes sigue siendo obligatoria la asociación de cada
  impuesto empresarial a cada concepto de pago (con su "Aplica a":
  devengado, vacaciones o ambos).
- La variante mensual se ejecuta solo con todas las nóminas del mes
  confirmadas (en quincenal, tras la segunda quincena), desde la vista de
  Nómina, menú Nóminas, "Calcular y Contabilizar los Impuestos
  Empresariales…". Genera comprobante en Contabilidad y puede generar
  obligaciones en Finanzas.
- Los reintegros y pagos indebidos del mes rebajan la base imponible en
  ese cálculo: ya no hace falta ajustar las obligaciones de aporte tras un
  reintegro (error frecuente si se viene de la variante antigua).
- Requisito previo: crear un tipo de comprobante para estas
  contabilizaciones.
- Fuente: manual de Nóminas §6.3.2.7, §6.4.1–6.4.2. Verificado ausente en
  la ayuda vieja (búsquedas "Monto total de las remuneraciones" y
  "Calcular y Contabilizar": 0).

## 2. Nóminas — añadir una sección "Impuesto sobre ingresos personales por rangos"

- En el codificador, este impuesto lleva el por ciento en cero; el importe
  se determina en el asistente según rangos.
- Atributo "Tipo Calculo": elegir "porciento proporcional" (no "porciento
  único") para este impuesto. Con esta modalidad, el por ciento mostrado
  en la nómina es cero y eso es correcto: el detalle se ve con doble clic.
- Los rangos se configuran en la configuración del subsistema (pestaña de
  obligaciones): descripción, por ciento, valor mínimo y máximo, y
  conceptos de pago que participan en la base imponible.
- Tramo exento: rango con mínimo en cero, máximo en el monto exento y por
  ciento cero.
- Fuente: manual de Nóminas §6.4.6.1, §6.4.6.4, §6.5.2. Verificado ausente
  en la ayuda vieja ("porciento proporcional", "Tipo Calculo", "exento": 0).

## 3. Nóminas — añadir el flujo "Aplicar impuestos → pendientes → registrar como retenciones"

Procedimiento completo, en orden, que el experto debe poder guiar:

1. Clic derecho sobre la nómina → "Aplicar Impuestos" (intervalo de fechas;
   por defecto, el mes de la fecha de procesamiento).
2. Revisar con los reportes auxiliares del menú contextual: "Impuestos
   pendientes por descontar" (les corresponde impuesto y no se les descontó
   nada) e "Impuestos pendientes descontados parcialmente" (salario
   insuficiente para el descuento completo).
3. Revisar con el menú Consulta: agrupación "Trabajador – Imp. Salariales"
   (reporte por trabajador con desglose por rango; el total a descontar es
   la suma de parciales por rango, salvo salario insuficiente, en cuyo
   caso el total descontado es menor) y agrupación "Imp. Salariales"
   (total por impuesto).
4. Al confirmar la nómina, "Registrar Impuestos pendientes" (menú
   contextual) fija como retenciones lo no descontado, para el próximo
   pago; recomendado en un programa de retención creado para ese fin.
- No confundir con el programa de retenciones "Pendiente del mes anterior"
  de la ayuda vieja (otro mecanismo, de retenciones). Fuente: manual de
  Nóminas §6.5.2–6.5.7. Verificado ausente en la ayuda vieja.

## 4. Nóminas — añadir reglas operativas cortas (lista de verificación)

Añadir como reglas, no como descripción, porque son los errores que el
manual previene una y otra vez:

- Complementos mensuales (impuesto, bonificación, penalización, descuento,
  retención) se aplican completos una sola vez por periodo: si el
  trabajador aparece en una segunda nómina (p. ej. estimulación), no
  repetirlos.
- Antes de procesar: carga inicial del submayor de vacaciones cuadrada con
  Contabilidad; después, esas cuentas quedan controladas por Nóminas y ya
  no admiten contabilizaciones desde Contabilidad.
- Sueldistas: en el puesto, siempre el salario mensual y su fondo de
  tiempo; el parámetro "parte del salario" adapta al periodo (mensual
  100%, quincenal 50%). El cálculo es por descuentos (se reportan
  ausencias, no asistencias).
- Corrección de errores: nunca editar el documento original; usar
  documentos de ajuste (Ajuste de nómina, Ajuste de vacaciones, Ajuste de
  retenciones). El ajuste de retenciones solo devuelve excesos
  descontados, y se hace en una nómina.
- "Generar prenómina" desde una nómina: revisar el título propuesto antes
  de aceptar; aceptarlo tal cual puede dar error de generación.
- Descarga de retenciones: vista mensual (mes inmediato posterior al de
  las retenciones), desagregar documentos por tipo o área si hay muchos
  trabajadores, depurar antes de confirmar; un acumulado insuficiente no
  se arregla en el documento sino ajustando el submayor desde Trabajadores.
  La confirmación debita la cuenta de retención (ejemplo: 460) contra la
  transitoria configurada (ejemplo: 699) y genera obligación temporal en
  Finanzas; el pago lo liquida el área financiera en Finanzas.
- Fuente: manual de Nóminas §6.1.4, §6.3.1.6–6.3.1.7, §6.4.3–6.4.7,
  §6.5.9, §6.6.9, §6.7.

## 5. Nóminas — añadir datos de fichas (trabajador, puesto, cajero)

- Trabajador: código de hasta 6 caracteres numéricos, longitud uniforme
  con ceros a la izquierda; tipo de documento CI/CM/DP, con validación
  (11 caracteres y fecha válida en los 6 primeros) solo para CI.
- Reporte nuevo: clic derecho sobre un trabajador → Imprimir →
  "Trabajadores sin reportar en el período…".
- Reportes por filtro: si se marca la opción de reporte por filtro de
  trabajadores, las consultas respetan el filtro de la vista.
- Validación nueva en la confirmación de nóminas (errores de configuración
  de conceptos de pago) e impresión de asientos contables de los
  documentos.
- Precisión: hasta 6 decimales en concepto de pago de vacaciones, ajustes
  y liquidación; tiempo de vacaciones con 3 decimales.
- Puesto de trabajo: código de 5 caracteres numéricos; salario, fondo de
  tiempo, unidad de medida, jornada, tasa salarial (salario / fondo),
  categoría ocupacional (Resolución 27: Obreros, Administrativos,
  Servicios, Técnicos, Dirigentes; solo descriptiva), estado y concepto de
  pago predominante.
- Operaciones de concepto de pago: Sueldistas, Vacaciones, Horario,
  Diario, Libre, Sueldistas-Horario; tratamiento de vacaciones (Acumular /
  No Acumular / Acumular y Liquidar); valores negativos que se contabilizan
  en sentido contrario.
- Fuente: manual de Nóminas §6.4.9, §6.5.8.2, §6.8.3–6.8.5, §6.9.2,
  resumen LEEME p. 100.

## 6. Planificación — corregir vigencia: el CUC está muerto

Esta es la corrección más urgente para el skill en Planificación:

- Añadir una regla destacada: el CUC se eliminó oficialmente en enero de
  2021; todas las vistas, columnas, escaques, métodos y reportes que lo
  mencionan ya no tienen utilización. El experto no debe guiar ningún
  procedimiento que use moneda alternativa/CUC como si estuviera vigente.
- Consecuencia práctica: en ventas, los métodos 2 (precio en moneda
  contable, sin por ciento en moneda alternativa) y 3 (precio total en
  moneda contable, sin parte en moneda alternativa) ya no son aplicables;
  sin moneda alternativa declarada, todos los ingresos del método 1 van a
  moneda contable; en producciones valoradas, solo CUP.
- Fuente: manual de Planificación §1, §8.5. La ayuda vieja describe los
  métodos con CUC como vigentes (32 menciones), por lo que el skill no
  debe heredar esa vigencia de la ayuda.

## 7. Planificación — añadir las opciones de Presupuestos que faltan

- En la vista de Presupuestos, además de Ver Documentos (abre las
  proformas que afectan a una cuenta, sin editarlas) e Imprimir, existen:
  "Reconstruir Presupuesto" (recalcula si hubo cambios), "Agregar
  Consolidado" (resume proformas por talones y por unidades) e "Importar
  Consolidado" (importa consolidados de presupuesto e indicadores).
- Fuente: manual de Planificación §8.12. Verificado ausente en la ayuda
  vieja ("Reconstruir", "Agregar Consolidado", "Importar Consolidado": 0).

## 8. Planificación — añadir reglas de notificaciones, modificaciones y restricciones vigentes

- Solo una notificación oficial por unidad o entidad; solo una
  modificación por unidad o entidad con el mismo consecutivo y
  clasificación; el consecutivo de una modificación recibida es el de la
  unidad emisora, no el de la receptora.
- Notificaciones y modificaciones se crean en estado preliminar y son
  editables hasta confirmar. Para emitir una notificación: unidad activa,
  versión oficial en etapa de desagregación y al menos un modelo; el
  receptor debe tener importado el modelo o no podrá recepcionarla.
- En Restricciones Vigentes se puede elegir mostrar las preliminares o
  solo las confirmadas; el icono de incumplimiento puede impedir la
  exportación del plan al nivel superior.
- Etapas de versión (regla de oro para validar): anteproyecto = solo
  totales y solo restricciones por normas; desagregación = notificación
  inicial como restricción mensual + normas; ejecución = solo ajustes por
  modificaciones y solo periodos no cerrados en Contabilidad. Solo una
  versión oficial por ejercicio.
- Fuente: manual de Planificación §7.3, §8.15–8.17.

## 9. Planificación — mantener de la ayuda vieja lo que el manual 2.10 no trae (no borrar)

El skill debe conservar, desde la ayuda vieja, dos procedimientos que el
manual 2.10 condensa u omite, marcándolos como procedentes de la ayuda
2.0.0 hasta confirmarlos en una versión posterior:

- Tratamiento de restricciones por normas: evaluar parámetros (valorizar
  cada parámetro), ponderación de normas a nivel empresarial y validación
  de restricciones (unidad y nivel empresarial; condición obligatoria para
  agregar).
- Copias de versiones: desde la versión 2.6 la copia puede cambiar de
  ejercicio; desde la 7.0 puede especificarse la etapa de la copia en el
  nuevo ejercicio.
- Fuente: ayuda `Planificacion.md`, secciones "Restricciones por Normas",
  "Tratamiento de las Restricciones por normas" y "Versiones". Ver
  `DIF-F.md` §F.2, dirección inversa.

## 10. Planificación — añadir el esqueleto procedimental (talón → proforma → presupuesto → traspaso → validación → agregación)

Si el skill aún no tiene el flujo de Planificación, añadirlo en este orden,
porque es la secuencia que el manual usa para todo:

1. Codificadores y configuración (cuentas a planificar, uso exclusivo,
   salario con 9,09%, tasas, elementos de gasto material, cargos diferidos,
   detener o no el cierre si la versión no está ajustada, preservar o no
   la moneda origen en copias).
2. Versión oficial del ejercicio y etapa (anteproyecto / desagregación /
   ejecución).
3. Talones (captura: físicas, valoradas, co-productos, áreas, actividades
   no mercantiles; reporte; ajuste — solo nivel central, cifras negativas,
   no agregables) con sus filas F + número (título, editada, calculada,
   indicador, desglosada, agregada, ventas, inventarios inicio/fin,
   producción equivalente inicio/fin, materiales, mano de obra, insumos
   propios, producción para insumo, costo deducido, deducción de
   co-productos, traspaso de gastos indirectos, gastos indirectos, gastos
   diferidos).
4. Asociación talón → bien/servicio (nivel empresarial; sin asociación no
   se planifica; no reasociar sin eliminar proforma y asociación previas).
5. Proformas (rectificar siempre en la proforma original; las de reporte
   son momentáneas y no se guardan; las de ajuste no se agregan).
6. Plan de compras solo por los dos métodos de materiales que identifican
   cada material (norma de consumo por unidad, o consumo total por centro);
   Necesario Comprar = Consumo − Existencia Inicial + Existencia Final;
   el desglose por proveedor debe coincidir con la necesidad o el material
   queda en rojo y la exportación se bloquea.
7. Traspasos en orden fijo anti-ciclos: (1) deducción de co-producto,
   (2) producciones propias a áreas/actividades, (3) gastos de área a
   actividades/producciones, (4) producciones propias a producciones;
   configuración por ejercicio y por meses; bases de distribución
   (volumen, por ciento, saldo, subelemento); deshacer y reejecutar tras
   cualquier cambio de configuración o de proformas.
8. Validar restricciones (normas, notificaciones, modificaciones) y
   exportar la agregación (.agr) solo con homogeneidad de talones,
   clasificadores y codificadores entre niveles.
- Fuente: manual de Planificación §6–§8.21; resumen en
  `../RESUMENES/F-Planificacion.md`.
