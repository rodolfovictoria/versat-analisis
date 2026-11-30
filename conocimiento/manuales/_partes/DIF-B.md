# DIF-B — Qué trae el manual 2.10 que la ayuda .chm (2.0.0) NO trae

Comparación de los manuales 2.10 de Contabilidad y de Costos y Procesos contra
la ayuda integrada vieja extraída en `conocimiento/rea/ayuda/` (`Contabilidad.md`
y `Costos y Procesos.md`).

**Método:** búsqueda por términos en ambos archivos de ayuda (grep
insensible a mayúsculas). Los recuentos citados son ocurrencias del término
buscado en `Contabilidad.md` / `Costos y Procesos.md`, en ese orden. Solo se
afirma ausencia cuando el recuento es 0/0.

**Conclusión general, importante:** el núcleo ya existía en la ayuda 2.0.0.
Los ciclos de comprobantes, el clasificador de cuentas y de centros, las
cuentas de gasto, los traspasos con sus cuatro bases y el ajuste al costo
están en la ayuda vieja (capítulos III–VII de Contabilidad y 2–5 de Costos).
El valor del manual 2.10 está en: (a) un puñado de opciones y configuraciones
que no aparecen en la ayuda, (b) procedimientos paso a paso y reglas de
validación explicitadas que la ayuda solo menciona o da por sabidas, y (c) el
resumen de LEEME 2021–2022 que documenta cambios de versión. No hay que
presentar como "nuevo en 2.10" nada de la lista del párrafo anterior.

## B1. Manual de Contabilidad 2.10 vs. ayuda `Contabilidad.md`

### B1.1 Ausente en la ayuda (0 ocurrencias verificadas)

1. **Menú Agregación, opción Importación de Saldos (§6.4.3.1.4).**
   La ayuda sí documenta agregación en general (22 ocurrencias de
   "agregación") y la importación de agregación, pero la variante
   "Importar Saldos" como opción propia — que genera automáticamente un
   comprobante que revierte todos los saldos de la unidad y exige que no
   existan comprobantes sin asentar — no aparece: buscado
   "Importar Saldos" → 0/0.
2. **Histórico de Incidencias de la agregación (§6.4.3.1).**
   Reporte de incidencias sobre la integridad de los datos agregados.
   Buscado "Histórico de Incidencias" → 0/0.
3. **Imprimir Registro de Comprobantes (§6.4.3.1).**
   Reporte del registro de comprobantes procesados en el período, dentro del
   menú Agregación. Buscado "Registro de Comprobantes" → 0/0 (la ayuda tiene
   "registro" en otros sentidos, no esta opción).
4. **Gestión de la Información / envío por correo en el cambio de fecha
   (§6.4.6).** El cierre centralizado con cambio de fecha envía
   automáticamente la información generada vía correo (nueva Herramienta de
   Correos), y Contabilidad la recibe como uno o dos comprobantes (moneda
   origen y complemento a moneda contable); de ahí el submenú Correo en el
   menú Sistema y la vista "solo moneda origen / solo moneda de presupuesto"
   en todas las vistas de comprobantes. Buscado "Gestión de la Información"
   → 0/0. (La ayuda sí menciona "correo" 3 veces en Contabilidad.md, pero no
   este flujo de cierre centralizado.)
5. **Eliminación del cifrado RC4 en la agregación (resumen LEEME).**
   Buscado "RC4" y "cifrado" → 0/0 en ambos archivos. Es un cambio de versión
   2021–2022, no una función de usuario, pero explica por qué ficheros `.agr`
   antiguos pueden no ser compatibles.
6. **Exportación de reportes a Excel (.xlsx) como formato declarado.**
   La ayuda habla de exportar, pero el manual 2.10 especifica el formato
   `.xlsx` en saldos de cuentas (y el LEEME lo lista como mejora). Buscado
   "xlsx" y "Exportar.*Excel" → 0/0.
7. **Comprobantes "con advertencias" para cuentas controladas (§6.3.2.2.2).**
   El Especialista Principal puede confeccionar comprobantes a cuentas
   controladas y el estado se muestra como "con advertencias" con el mismo
   icono que OK. Buscado "con advertencias" y "cuentas controladas" → 0/0;
   "controlada" → 0/0. La ayuda sí tiene el concepto de cuenta controlada
   en el glosario del skill, pero no este estado visible.
8. **Retornar Período como opción con su condición (§6.4.1.3.4).**
   La ayuda menciona "retornar" 1 vez en Contabilidad.md (contexto distinto,
   no la opción). El manual 2.10 la documenta como opción propia: solo si no
   hay ningún comprobante asentado en el período actual. Buscado
   "Retornar Per" → 0/0.

### B1.2 Presente en la ayuda pero con procedimiento/regla nueva o explicitada en 2.10

9. **Chequeos del Cerrar Período (§6.4.1.3.3).** La ayuda documenta el cierre
   de período, pero el manual 2.10 enumera la lista cerrada de validaciones
   (comprobantes asentados, subsistemas cerrados, saldos inversos, cuadre de
   transitorias, valuación de medios monetarios con reversión salvo en
   diciembre, operaciones de cierre y valuación de activos/pasivos en el
   período de cierre). Es la lista de diagnóstico que hay que usar ante un
   "no me deja cerrar".
10. **Período 13 como período de cierre del ejercicio (§6.4.1.3.2).**
    La ayuda tiene "periodo de cierre" (3 ocurrencias) pero no la
    identificación explícita del período 13 como el período habilitado solo
    para operaciones de cierre; buscado "período 13"/"periodo 13" → 0/0.
11. **Regla de asiento: el número anterior debe estar asentado (§6.3.2.2.4).**
    La ayuda tiene 1 ocurrencia de "consecutiv", pero el manual 2.10 explicita
    el mensaje de error al asentar fuera de secuencia y las dos opciones de
    cambio de número (individual y masivo con incremento/decremento).
    Buscado "Cambiar.*número" → 0/0 como opción nombrada.
12. **Vistas de comprobantes y su límite (§6.3.2.2.5).** Del Período /
    intervalo / todos, con la regla de que en intervalo y en "todos" se puede
    rectificar pero nunca terminar ni asentar. La ayuda documenta el
    procesamiento por períodos, pero esta prohibición explícita por vista es
    el detalle operativo que el manual 2.10 añade.
13. **Configuración empresarial completa (§6.4.4).** La ayuda tiene capítulo
    de configuraciones a nivel empresarial, pero el manual 2.10 detalla las
    fichas General (tipos de agregación "Todos los Comprobantes" y
    "Comprobantes Resúmenes", validación de saldos que invalida la
    importación si destino ≠ origen, cierre centralizado y agregación de
    subsistemas en el cierre, activar/desactivar edición para el usuario con
    permisos simplificados), Valuación y Monedas y Tasas, más Otras
    Operaciones Automáticas de cierre (§6.4.4.4) y el menú Operaciones
    Automáticas con grupos ejecutables (§6.4.5). Buscado
    "Operaciones Automáticas" → 0/0 en ambos archivos de ayuda (la ayuda usa
    "Otras Operaciones" en otro sentido).
14. **Balance de apertura con desglose de gastos según coincida o no con el
    inicio del ejercicio (§6.1.2.1).** La ayuda documenta la apertura, pero
    el manual 2.10 explicita la diferencia: fuera del inicio del ejercicio
    hay que desglosar centros con saldo y sus sub-elementos; en el inicio,
    basta el importe total por centro en la subcuenta de proceso.
15. **Tres consultas separadas de saldos inversos (§6.4.2.3–6.4.2.5).**
    La ayuda tiene "saldos inversos" (6 ocurrencias en Contabilidad.md) y su
    capítulo 7.5, pero el manual 2.10 separa y nombra las tres: cuentas,
    centros de costo y elementos de gasto con saldo inverso a la naturaleza
    de la cuenta asociada, cada una con incluir OK, calcular e imprimir.

### B1.3 Verificado que NO es novedad (está en la ayuda; no afirmar lo contrario)

- Ciclo Con Errores → OK → Terminado → Asentado y su irreversibilidad
  (ayuda cap. IV, "rectificación" 2 ocurrencias, "comprobante de
  rectificación" 1).
- Agregación, centro consolidador y sub-elemento agregador (ayuda:
  "consolidador" 5, "subelemento agregador" 4 en Contabilidad.md).
- Cierre centralizado como concepto (3 ocurrencias) y valuación (5).
- Comprobantes recurrentes (1 ocurrencia de "recurrente").
- Clasificador, análisis, indicadores reales (6 ocurrencias), saldos y
  submayores.

## B2. Manual de Costos y Procesos 2.10 vs. ayuda `Costos y Procesos.md`

### B2.1 Ausente en la ayuda (0 ocurrencias verificadas)

1. **Iniciar Procesamiento y Cerrar Período Actual como funciones del menú
   Sistema (§6.1.1, §6.1.3).** La ayuda documenta cierres dentro de otros
   capítulos, pero no estas dos funciones nombradas con sus requisitos
   (Especialista Principal + Nivel Empresarial) ni la coordinación explícita
   Costos↔Contabilidad en el cierre del período económico. Buscado
   "Iniciar Procesamiento" → 0/0; "Cerrar Período Actual" → 0/0.
2. **Relación Área–Centro como pestaña de Configuración (§6.1.4.1.2–1.4).**
   La ayuda habla de áreas y centros por separado, pero no de esta pestaña:
   árbol de áreas / centros relacionados, configuración a nivel de unidad,
   regla "un área, varios centros; un centro, una sola área", ni sus botones
   de adicionar/eliminar la relación. Buscado "Relación Área-Centro" y
   "Relación Área" → 0/0. **Relevancia directa para R y V:** es la función
   2.10 que respalda la asociación área–centro por entidad; el trabajo previo
   del proyecto la resolvió por SQL en `cos_areacentro` porque en la práctica
   no se usó (o no se encontró) esta vía.
3. **Consultas Configurables y su fichero `CostConfigReport.cfg` (§6.2.2).**
   Consultas definidas por el usuario con desgloses (cuentas, centros,
   partidas, elementos, sub-elementos, unidades/grupos), exportables e
   importables en un `.cfg`. Buscado "Consultas Configurables",
   "CostConfigReport" y "Configurable" → 0/0 en ambos archivos.
4. **SC-5-03 Análisis de Gastos (§6.3.3.5).**
   Consulta de detalle por sub-elemento (operaciones en una cuenta de gasto
   y un centro, por período / hasta un período / todo el ejercicio, con
   Abrir Comprobante). Buscado "SC-5-03" y "SC-5" → 0/0.
5. **Página de Usuarios Asociados al centro de costo (§6.3.1.8).**
   Qué usuarios pueden trabajar con cada centro. Buscado
   "Usuarios Asociados" → 0/0. (La ayuda sí tiene "Cuentas Asociadas", 5
   ocurrencias.)
6. **Mostrar Inactivos / Mostrar Todos (§6.3.1, §6.3.3).**
   El árbol de centros y las tablas de partidas/elementos/sub-elementos
   ocultan los inactivos salvo que se active esta opción. Buscado
   "Mostrar Inactivos" → 0/0. Detalle pequeño pero causa frecuente de
   "no encuentro el centro".
7. **Cancelar Registro de Ajuste (§6.5.2.1).**
   Cancelar un ajuste del período actual invirtiendo su comprobante y creando
   un documento de Inventario con conceptos contrarios. Buscado
   "Cancelar Registro" → 0/0. (La ayuda tiene "Ajustes realizados", 4
   ocurrencias, pero no la cancelación.)
8. **Validar posible ajuste (§6.5.8) y Determinar Costo Unitario (§6.5.7).**
   Dos pasos del flujo de ajuste con nombre propio: el diálogo que dice qué
   falta por configurar, y el cálculo del costo unitario para todos o para un
   producto. Buscado "Validar posible ajuste" y "Determinar Costo" → 0/0.
   (La ayuda sí tiene "Validar" en general, 2 ocurrencias en Costos.)
9. **Grupos de Surtidos (§6.1.4.2.2).**
   Productos de ajuste definidos como grupos de surtidos (unidad de medida,
   código, descripción; filtro por unidad de medida). Buscado
   "Grupos de Surtidos" → 0/0.
10. **Sub-elemento para el cierre en moneda contable y elemento de traspaso
    como parámetros de configuración (§6.1.4.1.1).** Buscado
    "Subelemento para el cierre" → 0/0. Y la nota de obsolescencia asociada:
    la moneda alternativa está eliminada (buscado "moneda alternativa" → 0/0;
    el manual dice que no se aplica desde 2020). Sirve para no buscar una
    opción que ya no existe.
11. **Cuentas de gasto: requisitos y colores como regla explícita (§6.3.2).**
    La ayuda documenta definir cuentas de gasto y activar gastos por
    sub-elementos, pero el manual 2.10 explicita en un solo lugar: sin saldo,
    deudora, máximo 2 niveles; y el código de colores rojo (gasto por
    sub-elemento) / verde (saldo inicio de año) / negro (destinos). Buscado
    "Gasto por Subelemento" como frase → 0/0 (la ayuda lo expresa con otras
    palabras: "Activar Gastos por Subelementos" como título de capítulo).
    Se clasifica aquí como explicitación, no como función totalmente nueva.

### B2.2 Presente en la ayuda pero con procedimiento/regla nueva o explicitada en 2.10

12. **Regla Por Saldos y su limitación (§6.4.1).** La ayuda documenta las
    cuatro bases (Por Saldos 6, Por Porcientos 3, Por Subelementos 23
    ocurrencias), pero el manual 2.10 explicita el fallo: si los destinos no
    tienen saldo o suman cero, Por Saldos no ajusta y hay que usar otra base.
    Es el primer diagnóstico ante un traspaso que "no distribuyó nada".
13. **Numeración de traspasos con intervalos (§6.4.1.1).** Recomendación
    explícita 5, 10, 15… para poder insertar traspasos nuevos sin rehacer la
    secuencia. La ayuda documenta definir la secuencia, no este consejo
    operativo.
14. **Cambio de clave de centro transparente (§6.3.1.2.2).** La ayuda
    documenta modificar centros; el manual 2.10 explicita que el cambio de
    clave no afecta a las operaciones almacenadas, y la alternativa
    (desactivar el viejo y abrir uno nuevo) para conservar la historia con la
    clave anterior.
15. **Cierre Informativo: inventarios confirmados o no cuenta (§6.5.9).**
    La ayuda tiene "Cierre Informativo" (4 ocurrencias), pero el manual 2.10
    explicita la obligación (todos los documentos de Inventario confirmados
    antes; uno posterior no se tiene en cuenta, aunque se puede recalcular
    reabriendo la ventana) y que por defecto toma saldos de comprobantes OK.
16. **Flujo de ajuste paso a paso (§6.5.1–6.5.11).** La ayuda desarrolla el
    concepto y la configuración del ajuste (18 ocurrencias de "Ajuste al
    Costo", "Producción Equivalente" 5), pero el manual 2.10 ordena el flujo
    operativo completo: productos de la unidad → costo unitario →
    determinar costo unitario → validar → cierre informativo → imprimir
    cierre → ajustar → ajustes realizados → cancelar. Ese orden es la
    checklist que faltaba.
17. **Consulta Saldo de Producciones en Proceso con filtros (§6.2.1).**
    La ayuda la documenta (cap. 5.3.4; 3 ocurrencias de la frase en Costos),
    pero el manual 2.10 explicita sus filtros (área o cuenta de proceso) y el
    botón de incluir comprobantes OK. No es novedad de función; es la
    confirmación de que el filtro por área es la vía prevista para acotar por
    entidad/proyecto, relevante para R y V.

### B2.3 Verificado que NO es novedad

- Traspasos, sus cuatro bases, secuencias, ejecución y eliminación de
  ejecuciones sin asentar (ayuda cap. 3; "Traspaso" 91 ocurrencias).
- Cuentas de gasto, subcuenta de inicio de año (2 ocurrencias de
  "Subcuenta de Inicio"), asociaciones centro/elemento.
- Ajuste al costo, costo unitario (13 ocurrencias), producción equivalente,
  grupos 700/800 como marco.
- Consultas predeterminadas (gastos por sub-elementos, anexo al costo de
  ventas, submayor de procesos, gastos por partidas).

## B3. Lo que ninguno de los dos manuales 2.10 trae (y no hay que atribuirles)

- **Nombres de cuentas concretas del plan (699, 700-0020, etc.).**
  Buscado "699" en ambos textos extraídos → 0 ocurrencias. El manual de
  Costos solo describe genéricamente los grupos 700 (costos de producción y
  servicios; al cierre, inventario en proceso) y 800 (gastos que se cierran
  cada período). Cualquier regla sobre la 699 como puente entre sistemas o
  sobre una subcuenta concreta viene de la configuración de la entidad y del
  trabajo previo del proyecto, no de estos manuales.
- **Obligatoriedad general del sub-elemento.** Ningún manual dice que todo
  pase de gasto exija sub-elemento. Lo que dicen es por subcuenta: rojo =
  registra por sub-elementos; negro = destino sin ese desglose; y una
  subcuenta de gasto por sub-elemento desactivada rechaza operaciones. No
  convertir esto en "el sub-elemento es obligatorio" ni en "nunca es
  obligatorio": depende del régimen de la subcuenta.
- **Reportes personalizados por SQL (Editor SQL / `gen_reportsql`).**
  Buscado en ambos textos: 0 ocurrencias. Esa función vive en Configuración
  (según trabajo previo del proyecto) y no la documentan estos dos manuales.
- **Procedimiento de reclasificación 699→700.** No existe en ninguno de los
  dos manuales; la solución de R y V (centros por entidad + consulta de
  saldo en proceso) se apoya en los mecanismos genéricos de centros,
  áreas y consultas, no en un procedimiento documentado para ese caso.
