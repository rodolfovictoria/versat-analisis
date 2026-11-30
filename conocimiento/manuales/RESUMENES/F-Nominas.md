# F — Nóminas y Salario (manual 2.10, 101 p.)

> Resumen propio del manual oficial de usuario Versat-Sarasola 2.10
> (`12-12_Manuales_Versat_2_10_0_Nominas-MC-Adael.pdf`, actualizado nov. 2023,
> con cambios LEEME hasta sep. 2023). No reproduce el texto del manual: lo
> resume y reorganiza para responder preguntas de un usuario del sistema.
> Nota del propio manual: en la conversión PDF→Word quedaron dificultades
> sin resolver; algunas capturas y botones aparecen sin etiqueta legible.

## Propósito del módulo

Gestionar el pago a los trabajadores de cada unidad contable: definir quién
cobra, por qué concepto, con qué complementos (impuestos, bonificaciones,
penalizaciones, descuentos, retenciones, pagos por tarifa) y cómo se
contabiliza todo eso, incluyendo la provisión de vacaciones y las obligaciones
con el Presupuesto del Estado que se tributan vía Finanzas.

Idea central del diseño: casi todo es configurable. El usuario define
codificadores con sus propias denominaciones y parámetros, asocia esos
elementos al trabajador o a su puesto de trabajo, y al elaborar la nómina el
sistema arrastra esas asociaciones como valores por defecto. Los casos
especiales se editan trabajador por trabajador, o se improvisan en la nómina
si un complemento no estaba asociado o no estaba activo.

## Las seis vistas de trabajo

1. **Nóminas**: escenario principal; se crean, editan, contabilizan, muestran
   e imprimen las nóminas.
2. **Documentos de Ajuste**: corrigen errores de nóminas ya hechas, pero
   como documentos nuevos (nunca editando el documento original).
3. **Prenóminas**: recogen ausencias, impuntualidades, licencias, subsidios
   y penalizaciones de tiempo; son la base para elaborar la nómina y una o
   varias prenóminas pueden transferirse a una sola nómina, y viceversa.
4. **Descarga de Retenciones**: liquida periódicamente las retenciones
   acumuladas (p. ej. créditos bancarios) contra el acreedor.
5. **Trabajadores**: codificador con vista propia; a nivel empresarial
   muestra todos los trabajadores de la entidad, a nivel de unidad solo los
   suyos activos.
6. **Ocupaciones y Cargos**: codificador con vista propia; describe cada
   puesto (salario, fondo de tiempo, tarifa, concepto de pago).

## Niveles de acceso (se definen en Configuración)

- **Especialista Principal**: acceso a todas las opciones.
- **Operador de Nómina**: todos los datos dentro de la unidad; introduce y
  modifica en todas las vistas.
- **Operador de Prenómina**: igual ámbito, pero solo introduce y modifica
  en la vista de Prenóminas.
- **Consultor**: solo visualiza, sin modificar.
- **Procesador de Movimientos**: procesa movimientos procedentes de otro
  software, sin modificarlos; no debe combinarse con los permisos anteriores.

## Carga inicial: orden y reglas que no hay que saltarse

1. En Configuración, fijar las áreas y su relación con las unidades
   contables: el área es el atributo que ubica al trabajador en una unidad.
   Un trabajador declarado en Configuración sin área solo se ve a nivel
   empresarial; la carga inicial de cada unidad debe hacerse, por tanto,
   activando Nóminas a nivel empresarial.
2. Conformar los codificadores en este orden: primero los generales, luego
   Ocupaciones o Cargos y después Trabajadores. Bonificaciones, condiciones
   anormales, penalizaciones, descuentos e impuestos salariales son
   opcionales según el sistema de pago de la entidad; el resto son
   esenciales. El codificador de Conceptos de Pago debe llenarse después
   del de Impuestos Salariales (única precedencia, además de la de
   Impuestos Empresariales dentro del concepto de pago).
3. **Carga inicial del submayor de vacaciones, antes de empezar a procesar**:
   las cuentas de provisión de vacaciones quedan controladas por Nóminas y
   ya no admiten contabilizaciones desde Contabilidad. Hay que cuadrar el
   submayor con los saldos de esas cuentas.
4. Asociar al trabajador los complementos de carácter permanente
   (impuestos, bonificaciones, penalizaciones, descuentos, retenciones) para
   que aparezcan automáticamente al agregarlo a una nómina. Las
   condiciones laborales anormales, por su naturaleza, se asocian al puesto
   de trabajo, no al trabajador.

## Configuración (Sistema → Configuración)

- **A nivel empresarial**: valores que todas las unidades toman como
  predeterminados, modificables en cada unidad. Parámetros: acumulación de
  vacaciones en importe (por ciento sobre el salario devengado) y en tiempo
  (días que acumula al mes quien cumple su fondo de tiempo; también es el
  máximo mensual); fondo de tiempo de los sueldistas en el periodo de pago
  (no necesariamente un mes natural: una quincena son 12 días / 96 horas;
  el mes completo, 24 días / 192 horas); jornada laboral (habitualmente
  8 horas: una falta de 4 horas son 0,5 días); y "Descuento por", el
  promedio mensual de horas de los sueldistas en el año (habitualmente
  190,6), del que sale la tarifa de descuento dividiendo el salario mensual
  entre ese promedio.
- **Configuración contable**: valores predominantes y únicos en general —
  cuenta de Nóminas por Pagar, cuenta de Provisión para Vacaciones y
  subelemento de vacaciones. Si una unidad usa más de un valor, aquí va el
  predominante y la diferenciación se hace en cada concepto de pago.
- **Hoja Nómina**: nombres de quienes elaboran, revisan y aprueban el pago
  (tal como deben salir en el pie de firma de la nómina); control del
  consecutivo de nóminas, prenóminas y ajustes; aplicación automática del
  programa de retenciones del concepto de pago; opción de mostrar en la
  impresión el total de vacaciones acumulado hasta el periodo actual; y
  pago por tarjeta (banco — BPA, BANDEC, Metropolitano, etc. —, código de
  país y sucursal bancaria).
- **Obligaciones con el Presupuesto del Estado** (pestaña de conceptos
  financieros): marcando cada obligación se habilita su configuración
  (tipo de obligación, concepto de contrapartida propuesto desde Finanzas
  y cuenta transitoria). Si se dejan en blanco, el sistema no genera
  documentos de obligación en Finanzas y representa las obligaciones
  directamente en Contabilidad. Para las retenciones descargadas, el
  manual sugiere crear una subcuenta dentro de la 460 (ejemplo 460-0100,
  "Total Retenciones") y asociarle en Finanzas la obligación "Retenciones
  por Pagar". Las obligaciones por cobrar a trabajadores solo funcionan
  con usuarios simplificados y crean automáticamente el tipo de obligación
  en Finanzas.
- **Vacaciones**: por ciento de acumulación, tiempo máximo mensual,
  cuenta y elemento de gasto habituales, y marca de "cuentas controladas"
  (recomendada: que la cuenta solo se use desde Nóminas, para evitar
  descuadres en la provisión).
- **Multimoneda**: parámetros contables por moneda para registrar la
  fluctuación por tasa de cambio; diseñada solo para el MINREX.
- **Actividades**: clasificación libre de los trabajadores (al instalarse:
  Directos e Indirectos; ampliable). Es atributo obligatorio del
  trabajador, sirve para estadísticas, filtros y asistentes, y permite
  asociar en bloque conceptos de pago, retenciones, impuestos,
  bonificaciones y grupos salariales. El manual señala que en su primera
  parte es una característica muy determinada de las Misiones Diplomáticas
  en el exterior.

## Codificadores (Sistema → Codificadores, o Ctrl+C)

La ventana reúne los codificadores propios y, solo para consulta, los de
Cuentas, Centros de Costo y Subelementos de Gasto (que se actualizan desde
Contabilidad). Trabajadores y Ocupaciones/Cargos no están aquí: tienen
vista propia. Todos los codificadores comparten las mismas reglas de
edición (menú con clic derecho; navegación en dos planos: el formulario en
primer plano y la tabla al fondo con Home/End/AvPág/RePág, confirmando con
Aceptar en cada registro).

- **Pagos adicionales por tarifa** (condiciones laborales anormales, como
  nocturnidad o peligrosidad): se declaran en el codificador y se asocian
  al puesto de trabajo con tarifa y marca Activa/No Activa. En la nómina
  solo hay que introducir la cantidad (horas u otras unidades); si falta
  una condición o no está activa, puede añadirse de forma improvisada en
  la nómina.
- **Periodos de pago**: nombre y rango de fechas dentro de un periodo
  contable; puede ser un mes, una quincena, una decena o cualquier rango.
  Existe generación automática de los periodos de un año (año + tipo de
  periodo; si ya existían los primeros, solo añade los restantes; en
  quincenal asume 50% para la parte del salario de los sueldistas; la
  asociación de programas de retenciones a cada periodo nuevo hay que
  hacerla a mano, uno a uno). En las vistas de documentos, el periodo
  activo filtra lo que se muestra; los botones de rango de fechas o de
  mostrar todos los documentos desactivan ese filtro.
- **La parte del salario de los sueldistas**: en el puesto se declara
  siempre el salario mensual y su fondo de tiempo (p. ej. 480,00 con
  24 días), y el parámetro indica qué parte corresponde al periodo de pago
  (mensual 100%, quincenal 50%, 6 días 25%). El sistema calcula entonces
  descontando de ese importe y de esos días. Regla general: en la nómina
  solo se usa la tasa salarial (salario / fondo de tiempo), salvo en los
  sueldistas, donde el cálculo es por descuentos: se reportan ausencias,
  no asistencias, y el salario a cobrar sale de restar al total el importe
  de las ausencias.
- **Impuestos empresariales**: aportes de la entidad al Presupuesto
  (generalización de la Contribución a la Seguridad Social y del Impuesto
  sobre la Fuerza de Trabajo). Por ciento configurable, cuenta de la
  obligación y contabilización del gasto (por elemento de gasto +
  centro/costo de la nómina, o por otra cuenta sin elemento). Se asocian a
  cada concepto de pago indicando a qué se aplican: salario devengado,
  vacaciones, o devengado + vacaciones.
  - **Novedad 2.10**: además del cálculo por trabajador, se puede calcular
    y contabilizar por el total de salarios devengados en el mes. Se elige
    la base imponible en la configuración (pestaña de obligaciones):
    "Monto total de las remuneraciones" o "Monto individual de las
    remuneraciones" (esta última es la variante anterior y viene
    preseleccionada). La asociación impuesto–concepto de pago sigue siendo
    obligatoria en ambas variantes. Se ejecuta cuando todas las nóminas
    del mes están confirmadas (en pagos quincenales, tras la segunda
    quincena) desde la vista de Nómina, menú Nóminas, opción "Calcular y
    Contabilizar los Impuestos Empresariales…". Genera un comprobante en
    Contabilidad y puede generar obligaciones de aporte en Finanzas.
    Los reintegros o pagos indebidos del mes se rebajan de la base
    imponible en ese cálculo, por lo que ya no hace falta ajustar las
    obligaciones de aporte tras un reintegro. Requiere crear un tipo de
    comprobante para estas contabilizaciones.
- **Penalizaciones, descuentos, impuestos salariales, bonificaciones**:
  deducciones o pagos adicionales declarados en codificador y asociados
  al trabajador si son permanentes, o directamente a su ocurrencia en la
  nómina si son ocasionales. Todas comparten la misma lógica operativa:
  son mensuales, por lo que si un trabajador aparece en más de una nómina
  del mismo periodo (p. ej. una de estimulación), el complemento debe
  aplicarse completo una sola vez y no repetirse. Todas admiten asociación
  improvisada en la nómina y edición en lotes desde la vista de
  Trabajadores.
  - *Penalizaciones*: deducciones en por ciento (ejemplo del manual: la
    Contribución Especial a la Seguridad Social en entidades en
    perfeccionamiento). El manual discute su destino contable y propone
    dos representaciones alternativas: como impuesto salarial si el
    importe descontado se aporta al Presupuesto del Estado (así, al
    confirmar la nómina, Finanzas genera la obligación), o como retención
    si se le quiere dar otro destino (subcuenta especial de retenciones,
    la cuenta definitiva, o una transitoria como solución temporal). La
    representación por defecto — simplemente no llevar el importe a
    gastos ni a nóminas por pagar — se presenta como una concepción entre
    otras, no como la oficial.
  - *Impuestos salariales*: incluyen el impuesto sobre ingresos personales.
    En el codificador, ese impuesto lleva el por ciento en cero y el
    importe a descontar se determina en el asistente según rangos. Atributo
    "Tipo Calculo" con dos valores: por ciento único o por ciento
    proporcional; para el impuesto sobre ingresos personales debe elegirse
    el segundo. Los rangos se configuran en la configuración del subsistema
    (pestaña de obligaciones): cada rango tiene descripción, por ciento,
    valor mínimo y valor máximo, y se eligen los conceptos de pago que
    participan en la base imponible. Novedad: puede definirse un tramo
    exento inicial con mínimo en cero, máximo en el monto exento y por
    ciento cero, de modo que esa parte del salario quede fuera del cálculo.
- **Categorías ocupacionales**: solo descriptivas, sin papel en los
  cálculos. El manual cita la Resolución 27 (1. Obreros; 2. Administrativos;
  3. Servicios; 4. Técnicos; 5. Dirigentes), pero como codificador la
  entidad puede añadir, eliminar o modificar términos (p. ej. eliminar las
  categorías sin uso para reducir errores).
- **Conceptos de pago**: la caracterización completa de un pago (naturaleza,
  tratamiento de tiempo e importe, acumulación de vacaciones, impuestos y
  contabilización). Debe haber tantos como combinaciones existan. Cada
  puesto tiene un concepto predominante, que es el que el sistema asume al
  agregar al trabajador a una nómina.
  - Operaciones posibles: Sueldistas, Vacaciones, Horario, Diario, Libre
    (el usuario teclea el salario) y Sueldistas-Horario.
  - Vacaciones: si acumula tiempo; tratamiento del importe (Acumular, No
    Acumular, Acumular y Liquidar); subelemento de la acumulación; cuenta
    de crédito de la provisión (la propuesta es la de la configuración
    general, pero admite varias cuentas de provisión, una por concepto).
  - Débitos: por cuenta de gasto + centro de costo de la nómina
    (desglosando por subelementos) o por otra cuenta; si esa otra cuenta
    es de obligación de cobro controlada por Finanzas, hay que indicar
    concepto de contrapartida y cuenta transitoria.
  - Créditos: cuenta a la que se acredita el salario devengado
    (generalmente Nóminas por Pagar).
  - Contabilización: si el débito es por centro de costo y elemento, todos
    los débitos van por ese centro con los elementos de cada componente
    (bonificaciones, condiciones anormales, vacaciones acumuladas,
    impuestos empresariales), salvo los impuestos configurados sin
    subelemento (por otra cuenta). Si el débito es por otra cuenta, todos
    los gastos van a esa cuenta, salvo los impuestos con subelemento (que
    van por el centro del trabajador) y, en conceptos de Vacaciones, salvo
    el resto de débitos distintos del propio pago de vacaciones. Los
    valores negativos se contabilizan en sentido contrario (débito por
    crédito y viceversa).

## Cómo hacer una nómina

1. En la vista de Nóminas, crear el documento (código y título; fecha y
   periodo de pago en curso se asignan automáticamente) y confirmar con
   Aceptar.
2. Agregar trabajadores: en masa con los asistentes, uno a uno en la
   ventana de detalles, o combinando ambos. Al agregar uno a uno, si se
   conoce el código se teclea y se pulsa F3 (o el botón de búsqueda) y el
   sistema rellena los datos y asume las condiciones de pago del trabajador
   y de su puesto; si no se conoce, se usa el filtro de búsqueda. Después
   se ajustan los parámetros si no corresponden al propósito de la nómina.
3. Asistentes de nómina: Sueldos y Jornales (restringido a operaciones
   Sueldistas, Diario y Horario); Vacaciones (tratamiento masivo del pago
   de vacaciones acumuladas, con búsqueda masiva o importación de un
   documento CSV); Concepto de pago asumido (el asociado al trabajador);
   Importar datos de asistencia (CSV o TXT, pensado para prenóminas hechas
   en Excel o en otro sistema de recursos humanos); Derivar importes de
   pagos anteriores (aplica un por ciento al salario devengado en una o
   varias nóminas anteriores seleccionadas, pensado para la estimulación).
4. En la confirmación de nóminas hay una validación nueva que alerta de
   errores en la configuración de los conceptos de pago. También se
   incorporó la impresión de los asientos contables de los documentos
   (nóminas, ajustes, etc.).

## Impuestos salariales aplicados a la nómina (flujo completo)

1. Con clic derecho sobre una nómina, opción "Aplicar Impuestos": se elige
   el intervalo de fechas a considerar (por defecto, el mes de la fecha de
   procesamiento). Con la modalidad de por ciento proporcional, el por
   ciento mostrado es cero — es lo correcto, porque ya no hay un único por
   ciento; el detalle del cálculo se ve con doble clic sobre esa ventana.
2. Reportes auxiliares del menú contextual de la nómina: "Impuestos
   pendientes por descontar" (trabajadores a los que por su salario les
   corresponde algún impuesto y aún no se les descontó nada) e "Impuestos
   pendientes descontados parcialmente" (salario insuficiente para cubrir
   el descuento completo).
3. Reportes del menú Consulta: agrupando por "Trabajador – Imp. Salariales"
   se obtiene el reporte "Descontado por Impuestos Salariales por
   trabajador" (adecuado a la nueva modalidad, con el desglose del cálculo
   por rango; el total a descontar coincide con la suma de los parciales
   por rango, salvo cuando el salario no alcanzó, en cuyo caso el total
   descontado es menor); agrupando por "Imp. Salariales" se obtiene el
   total descontado por impuesto.
4. Al confirmar la nómina se habilita "Registrar Impuestos pendientes"
   (menú contextual): fija como retenciones los importes dejados de
   descontar, para descontarlos en el próximo pago. El manual recomienda
   hacerlo en un programa de retención creado para ese fin, para
   distinguirlos del resto de retenciones del trabajador. El resultado se
   revisa en la ventana de retenciones del trabajador y en el reporte de
   retenciones asociadas.

## Documentos de ajuste

- Crear el documento en la vista de Ajustes (código, título y tipo:
  Ajuste de nómina, Ajuste de vacaciones o Ajuste de retenciones; fecha y
  periodo en curso automáticos).
- **Ajuste de un pago**: con un documento sin confirmar del periodo en
  curso, en la vista de Nóminas se marca la ocurrencia trabajador-concepto
  y, desde el menú emergente, se elige "Ajuste de un Pago"; se sobrescriben
  los valores modificados (trabajador y a cobrar) y se selecciona el
  documento de ajuste destino.
- **Pagos indebidos**: mismo punto de partida, opción "Pagos Indebidos";
  registra el reintegro en el documento de ajuste elegido.
- **Ajuste de retenciones**: solo cuando se descontó de más y hay que
  devolver el exceso al trabajador; la devolución se hace en una nómina
  (una especial para ello, o cualquier nómina sin confirmar del periodo en
  curso), corrigiendo el campo "Debió descontar".
- **Ajuste del submayor de vacaciones**: con un documento de tipo Ajuste
  de Vacaciones, desde la vista de Trabajadores, menú emergente →
  Submayor de Vacaciones, se modifican tiempo e importe acumulados y se
  elige el documento de ajuste.

## Prenóminas

- Se crean igual que las nóminas (código y título). La ventana inferior
  muestra combinaciones trabajador–concepto–centro (un trabajador puede
  aparecer con más de un concepto, puesto o centro de costo).
- Asistentes: **salario libre** (tiempo e importe independientes; útil en
  estimulación o cuando el importe lo calcula Recursos Humanos por otros
  indicadores; concepto de pago e importe obligatorios, aunque el importe
  puede ser cero; solo admite conceptos con operación Libre) y **según
  concepto de pago** (asume el concepto del puesto del trabajador; el
  parámetro Tiempo se expresa en por ciento del fondo de tiempo: 0 si hay
  mucha diversidad de cumplimientos, 100 si apenas hay incumplimientos,
  para minimizar ediciones posteriores). En ambos, el recuadro inferior de
  marcas controla si se incluyen o no los anexos asociados al trabajador
  (bonificaciones, etc.).
- **Pasar a Nómina**: desde la vista de Prenóminas, clic derecho sobre la
  prenómina (en la ventana superior, no en la de trabajadores) y se elige
  una nómina en estado de edición; transfiere todos sus trabajadores y
  puede combinarse con asistentes y con varias prenóminas.
- **Generar prenómina desde una nómina**: clic derecho sobre la nómina →
  "Generar prenómina". El sistema propone código consecutivo, fecha de
  procesamiento y el título heredado de la nómina, que debe revisarse:
  el manual advierte que aceptar el título tal cual puede malograr la
  generación con un error, y sugiere quitar, por ejemplo, la referencia al
  mes.

## Descarga de retenciones

Vista orientada a periodos mensuales (no a periodos de pago), porque el
pago al banco u otra entidad es mensual. La primera ventana fija el mes
del documento, que siempre es el inmediato posterior al mes en que se
hicieron las retenciones; luego vienen los documentos (código, descripción,
fecha, estado), el árbol de áreas como filtro y los detalles
(trabajadores, retenciones, importes). Se pueden hacer tantos documentos
como convenga, desagregando por tipo de retención, área u otro criterio.

1. Crear el documento (código y título; fecha automática) y activar el
   asistente: elegir al menos un tipo de retención; el procedimiento
   considera todas las retenciones acumuladas hasta el último día del mes
   inmediato anterior, con la opción de excluir las de algunas nóminas
   (útil cuando se adelantan vacaciones y retenciones, p. ej. por cierre
   del centro y vacaciones masivas).
2. Seleccionar trabajadores con el filtro (si hay muchos, conviene
   construir los documentos por áreas) y terminar para agregar las
   combinaciones trabajador–retención.
3. **Depurar**: el tratamiento en lotes puede traer combinaciones que no
   cumplen lo exigido (p. ej. acumulado insuficiente para lo que el banco
   exige en el mes) o importes improcedentes por un error de programación.
   Desde el menú emergente, "Abrir" permite modificar el campo "A
   descargar"; si el acumulado no alcanza y la entidad está obligada a
   pagar al banco, hay que incrementar el acumulado desde la vista de
   Trabajadores con el procedimiento de ajuste al submayor de retenciones.
4. **Confirmar**: contablemente, debita el importe descargado en la cuenta
   de retención (el manual ejemplifica con la 460) y la contrapartida
   depende de la configuración: en el ejemplo, la transitoria 699, y en
   Finanzas se fija una obligación temporal con el banco por el total,
   con débito a esa misma transitoria. El segundo momento — el pago
   propiamente dicho y la liquidación de la obligación temporal — ocurre
   en Finanzas y es responsabilidad del área financiera.
5. El submayor de retenciones se consulta desde la vista de Trabajadores
   (filtro por trabajador, retención y cuenta). Al definir una retención
   como obligación con el banco, su cuenta pasa automáticamente a ser una
   cuenta controlada por Nóminas, y el saldo se obtiene desde el estado de
   operaciones.

## Trabajadores: datos y operaciones en lotes

Datos del trabajador: código de hasta 6 caracteres numéricos (el manual
recomienda longitud uniforme, rellenando con ceros a la izquierda: 0003,
0042, 0143); carnet de identidad con tipo de documento — CI (Carnet de
Identidad), CM (Código Militar) o DP (Documento Personal) —; solo los de
tipo CI se validan (11 caracteres y que los 6 primeros formen una fecha
válida); los demás admiten cualquier longitud sin restricción. Además:
fecha de alta, nombres y apellidos, dirección, correo, ocupación o cargo
(solo de los declarados en el codificador), tipo de contrato (Fijo o
Temporal), actividad (Directo o Indirecto), cuenta de gasto, centro de
costo, área (la que lo ubica en la unidad) y estado (Activo o Inactivo).

- **Filtros**: permiten caracterizar lotes (por área, por combinación
  cuenta–centro, por inicial del nombre, etc.) y aplicarse de forma
  acumulativa marcando "Mantener la búsqueda anterior"; F3 ejecuta la
  búsqueda y F4 limpia la ventana. Novedad: en las consultas, si se marca
  la opción de reporte por filtro de trabajadores, los resultados respetan
  el filtro aplicado a la vista.
- **Actualizaciones en lotes**: tras definir el lote con el filtro, se
  pueden modificar en masa atributos no únicos (ocupación, contrato,
  actividad, cuenta, centro, área) y también los complementos (impuestos,
  bonificaciones, penalizaciones, descuentos, retenciones).
- **Cajero automático**: la emisión del fichero exige elegir un periodo de
  pago o un rango de fechas (equivalentes cuando los periodos coinciden
  con los meses); permite decidir qué conceptos de pago se incluyen, a qué
  tipo de banco se emite y en qué moneda. Reporte nuevo: clic derecho
  sobre un trabajador → Imprimir → "Trabajadores sin reportar en el
  período…" (quienes no fueron incluidos en ninguna nómina del periodo).

## Ocupaciones y cargos: datos y lotes

Código consecutivo de 5 caracteres numéricos; descripción según la
plantilla; salario (lo que cobraría al 100% del fondo de tiempo); fondo de
tiempo (días u horas por los que se percibe el salario del periodo);
unidad de medida del fondo; jornada laboral diaria; tasa salarial
(salario / fondo de tiempo, usada en operaciones horaria y diaria);
categoría ocupacional; estado (Activo/Inactivo); y concepto de pago (el
que el sistema asume por defecto al insertar al trabajador en una nómina).
Filtros acumulativos iguales que en Trabajadores, y actualizaciones en
lotes, incluido el mismo procedimiento para las condiciones laborales
anormales.

## Notas operativas (errores frecuentes que el manual previene)

- No repetir en una segunda nómina del mismo periodo un complemento
  mensual ya aplicado completo (impuesto, bonificación, penalización,
  descuento o retención): es el error más repetido en todo el manual.
- No empezar a procesar sin la carga inicial del submayor de vacaciones
  cuadrada con Contabilidad: después ya no se puede contabilizar a esas
  cuentas desde Contabilidad.
- En sueldistas, declarar siempre el salario mensual en el puesto y usar
  el parámetro de parte del salario según el periodo; no declarar el
  salario de la quincena como si fuera mensual.
- En impuestos empresariales con la variante mensual, esperar a tener
  todas las nóminas del mes confirmadas (segunda quincena incluida) y
  tener creado el tipo de comprobante; sin la asociación impuesto–concepto
  de pago, ninguna variante calcula.
- En "Generar prenómina" desde una nómina, revisar el título propuesto
  antes de aceptar.
- En la descarga de retenciones, trabajar por documentos desagregados
  (por tipo o por área) cuando hay muchos trabajadores, y depurar antes de
  confirmar: un acumulado insuficiente no se arregla en el documento, sino
  ajustando el submayor desde Trabajadores.
- Cambios de precisión (LEEME 2021–2022): hasta 6 decimales para el
  concepto de pago de vacaciones, sus ajustes y su liquidación; tiempo de
  vacaciones con 3 decimales tanto en captura como en edición; mejoras en
  los reportes de impuestos salariales descontados y de retenciones por
  descontar, en los filtros de reportes (incluidas retenciones) y en el
  tratamiento de errores.
