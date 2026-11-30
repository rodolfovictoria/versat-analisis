# B — Resumen: Manual de Costos y Procesos (Versat 2.10.0)

- **Fuente:** `5-3-Manuales-Versat_2.10.0-Costos-MC-.pdf` (81 págs., actualizado noviembre 2023; contenido actualizado hasta septiembre 2023).
- **Alcance de este resumen:** paráfrasis y análisis. No reproduce el manual; las comillas solo se usan para nombres exactos de opciones.
- **Versión de contraste:** ayuda integrada del ejecutable 2.0.0, `rea/ayuda/Costos y Procesos.md`.
- **Lectura conjunta:** el resumen B-Contabilidad.md cubre el ciclo del comprobante y el cierre; este resume la configuración de costos y el cálculo.

## 1. Propósito del módulo

Costos y Procesos registra los gastos por centros de costo, los distribuye
(traspasos de gastos indirectos) y calcula y ajusta el costo de la producción.
El manual declara los sistemas que soporta: costeo por procesos real con
ajuste de inventario, costeo por órdenes de trabajo real o normal, costos
predeterminados con ajuste al real, y costo estándar con sus ajustes.

El módulo no funciona solo: es inseparable de Contabilidad General. Sin la
asociación cuenta de gasto ↔ centro de costo no se puede registrar ningún
hecho económico que origine gasto. El orden lógico de implantación que el
propio manual resume es:

1. Decidir la variante del clasificador de centros (empresa o unidades).
2. Abrir los centros de costo.
3. Definir las cuentas de gastos desde el Clasificador de Cuentas.
4. Definir, por cuenta de gasto, qué subcuentas son de saldo al inicio del año
   y en cuáles se registran gastos por sub-elementos.
5. Asociar centros a las cuentas de gastos y definir cuáles deben quedar en
   saldo cero al cerrar el período.
6. Definir partidas, elementos y sub-elementos de gastos.
7. Asociar sub-elementos con partidas.

Antes, en Configuración, deben estar los codificadores, los permisos de los
usuarios y el Clasificador de Cuentas.

## 2. Acceso

Roles descritos (permisos en Configuración):

- **Especialista Principal:** acceso total y al Nivel Empresarial.
- **Especialista en Costos:** todo el subsistema en una Unidad Contable
  (salvo las opciones reservadas al Especialista Principal).
- **Contador y Operador:** visualización en una Unidad Contable.
- **Consultor:** solo visualización.

Como en Contabilidad, al iniciar sesión se verifican usuario, contraseña,
vulnerabilidades y alteraciones de datos. Las definiciones empresariales
(partidas, elementos, sub-elementos) son del Especialista Principal.

## 3. Funciones generales (menú Sistema)

- **Iniciar Procesamiento** (Sistema → Iniciar Procesamiento; solo
  Especialista Principal y con el Nivel Empresarial seleccionado): pone en
  marcha el procesamiento del mes correspondiente, que es el que Contabilidad
  tendrá en cuenta.
- **Cambiar Unidad Contable** (Sistema → Cambiar Unidad Contable): cambia
  entre unidad y Nivel Empresarial; en el nivel empresarial solo la habilita
  el Especialista Principal.
- **Cerrar Período Actual** (Sistema → Cerrar Período Actual; solo
  Especialista Principal en Nivel Empresarial): cierra el período de
  procesamiento una vez terminadas todas sus operaciones y pasa al siguiente.
  Es obligatorio para poder cerrar el subsistema, y permite el cierre del
  período económico cuando se ejecuta en Contabilidad. Es decir: Costos y
  Contabilidad cierran coordinados; cerrar en uno solo no basta.

## 4. Configuración general (Sistema → Configurar)

Dos pestañas principales:

**Pestaña Costos y Procesos:**

- *Elementos de Gastos:* longitud del código de elemento y de sub-elemento,
  elemento de traspaso y sub-elemento para el cierre en moneda contable. El
  manual advierte que la alternativa en moneda alternativa está eliminada
  (también lo repite al definir traspasos: la opción de sub-elemento en moneda
  alternativa ya no se aplica desde 2020).
- *Relación Área–Centro:* árbol de áreas a la izquierda, centros relacionados
  con el área seleccionada a la derecha. Se configura **a nivel de Unidad
  Contable**. Regla: un área puede tener varios centros, pero **un centro
  pertenece a una sola área**. Adicionar y eliminar la relación piden
  confirmación. Esta es la vía documentada en 2.10 para la asociación
  área–centro que el caso R y V resolvió por SQL en `cos_areacentro`: el
  manual confirma que la relación existe como función, a nivel de unidad, y
  que es uno a muchos en ese sentido (un centro, un área).

**Pestaña Ajuste al Costo** (solo si la entidad usa el ajuste; si no, no hace
falta configurarla):

- *General:* moneda del ajuste (el ejercicio y período activo se muestran
  automáticamente desde el inicio del procesamiento), concepto de producción
  terminada por el que se da entrada a la producción a ajustar, forma del
  ajuste (por conceptos de Inventario de producción terminada, o por una
  subcuenta de variación en la cuenta de producción terminada sin ajustar los
  surtidos en Inventario), conceptos de ajuste por aumento y disminución, y
  cuentas de proceso a utilizar, declarando para cada una su subcuenta de
  saldo de inicio de año y su subcuenta donde se registran los gastos.
- *Productos:* productos objeto de ajuste, que coinciden con la categoría de
  Producción Terminada en Inventario; se pueden definir por surtidos o por
  grupos de surtidos (con unidad de medida, código y descripción; al elegir
  unidad de medida se filtran los surtidos por ella). Modificar permite cambiar
  código, descripción y surtidos incluidos, pero no la unidad de medida.
  Eliminar un producto aquí solo rompe su asociación con el Ajuste al Costo,
  no lo borra de Inventario.
- *Destinos:* se definen a nivel empresarial (código, descripción y conceptos
  de contrapartida de salida de inventario como conceptos de destino); a nivel
  de unidad se les configuran las cuentas y subcuentas donde se registrará el
  ajuste — sin esa configuración de unidad no se puede ejecutar el ajuste.

## 5. Consultas

Requisito: haber iniciado procesamiento y estar procesando información.

**Predeterminadas** (menú Costos → Consultas → Predeterminadas). Para todas:
ejercicio, período, moneda (con tasa si no es la contable) y filtros propios.
Botón Calcular para mostrar los datos; botón Imprimir; clic derecho en la
zona inferior derecha para exportar a Excel lo mostrado. Páginas:

- Gastos por sub-elementos y partidas presupuestarias (filtrable por área y
  nivel de análisis).
- Anexo al Costo de Ventas (filtrable por área de responsabilidad).
- Submayor de Procesos (filtrable por área o cuenta de proceso).
- **Saldo de Producciones en Proceso** (filtrable por área o cuenta de
  proceso específica). Es la consulta que el caso R y V usa para verificar
  el saldo por entidad: el filtro por área es la vía que el manual ofrece
  para acotar a un grupo de centros, y el filtro por cuenta de proceso para
  acotar a la cuenta (p. ej. la de proceso de la entidad).
- Gastos por Partidas (filtrable por área y nivel).

En todas, el botón de incluir comprobantes OK cambia el alcance: presionado,
la consulta incluye comprobantes en estado OK; sin presionar, por defecto
solo comprobantes asentados. (En las configurables, al presionar ese botón se
limpian los datos y hay que recalcular.)

**Configurables** (menú Centro de Costo → Consultas → Configurables):
consultas definidas por el usuario con desgloses a elegir entre cuentas,
centros, partidas, elementos, sub-elementos y unidades o grupos de unidades.
Operaciones: nueva configuración (nombre + desgloses), abrir/modificar,
eliminar, exportar la configuración a un fichero `CostConfigReport.cfg`
(se elige si se exporta el reporte seleccionado o todos) e importar ese
fichero. Es la vía de "reporte a medida" dentro de Costos, distinta de los
reportes personalizados por SQL de Configuración (Editor SQL).

## 6. Clasificador de centros de costo

Clasificador independiente del de cuentas, más analítico que el contable, con
su propio formato (elegido entre los definidos en Configuración; solo a nivel
empresarial y solo antes de aperturar: una vez aperturado ya no se puede
cambiar). Mismas dos variantes de gobierno que en cuentas (empresa define
todo, o empresa define hasta un nivel y las unidades abren el resto), y misma
advertencia: la política se sostiene por disciplina, porque el sistema
siempre deja libres los niveles posteriores a la definición empresarial.

Reglas y procedimientos:

- Un centro se define una sola vez aunque se asocie a varias cuentas de gasto.
- Un mismo código de centro debe tener siempre la misma descripción; el
  sistema advierte si se intenta abrir el mismo código con otra descripción.
  Antes de abrir centros, revisar los existentes en las distintas cuentas de
  gastos para corregir estas colisiones.
- Apertura: primero a Nivel Empresarial y luego en cada unidad según sus
  necesidades. Se recomienda definir todos los centros hasta el primer nivel
  y luego el resto. Las aperturas se crean y modifican en su propio nivel
  (una apertura empresarial no se modifica en unidad, ni viceversa).
- **Nuevo** (F2), **Modificar** (F3), **Eliminar** (F5), **Activar/Desactivar**,
  **Mover apertura hacia la Empresa o la Unidad**, **Imprimir**, **Importar**
  (fichero `Centros.cla`) y **Exportar** el clasificador.
- Cambiar la clave de un centro no afecta a las operaciones ya almacenadas:
  las referencias internas hacen el cambio transparente. Alternativa
  documentada: si se quiere conservar la historia con la clave anterior, se
  desactiva el centro viejo y se abre uno nuevo, que empieza su historia desde
  la apertura.
- La apertura exige: usuario Especialista Principal o Especialista en Costos,
  formato ya definido, no estar en el último nivel del formato, estar en el
  nodo donde se creó la apertura y que el nodo no tenga saldo (si lo tiene, se
  informa).
- El árbol solo muestra centros activos salvo que se active Mostrar
  Inactivos; lo mismo para partidas, elementos y sub-elementos (Mostrar Todos).
- Páginas del centro seleccionado: **Propiedades** (incluye elegir el formato),
  **Cuentas Asociadas** (nueva asociación / eliminar asociación) y **Usuarios
  Asociados** (qué usuarios pueden trabajar con ese centro; nueva/eliminar
  asociación) e **Historia** (por rango de fechas y por cuenta o todas las
  cuentas: fecha, número y descripción del comprobante, debe, haber y saldo;
  con Abrir Comprobante e Imprimir).

## 7. Cuentas de gasto

Página en la vista del Clasificador de Centros de Costo. A la izquierda, las
cuentas de gasto (distinguiendo las de proceso); a la derecha, la apertura de
la cuenta seleccionada con todas sus subcuentas; debajo, en páginas, los
centros, elementos y áreas asociados a la subcuenta seleccionada.

**Los tres tipos de subcuenta, por color en la apertura:**

- **Rojo:** subcuentas que representan gastos por sub-elementos.
- **Verde:** subcuentas que representan los saldos al inicio del año de los
  centros de costo en las distintas cuentas de gasto asociadas.
- **Negro:** el resto: destinos de los gastos acumulados en el ejercicio.

**Definir una cuenta de gasto:** se elige del Clasificador de Cuentas. Requisitos
que el sistema comprueba e informa si no se cumplen: **no tener saldo, ser
deudora y no tener más de 2 niveles** (cuenta, subcuenta). Eliminar una cuenta
de gasto solo es posible sin operaciones registradas y asentadas.

**Subcuenta de proceso / de inicio de año** (verde): se marca con la opción
de menú contextual o el botón de activar/desactivar subcuenta de proceso; la
cuenta queda identificada con icono de cuenta de proceso. Si ya había otra
marcada, se desmarca y se marca la nueva. Son las cuentas donde se acumulan
los gastos de los centros de las producciones a las que se calcula costo y
que, por la continuidad del proceso entre ejercicios, necesitan identificar
una apertura que acumule los gastos con que se inicia el ejercicio, para el
cálculo y ajuste de costos y otros indicadores. Desmarcarla la devuelve a
negro.

**Gasto por sub-elemento** (rojo): se activa/desactiva por subcuenta. Activar
define en qué subcuentas se registrarán los gastos por sub-elementos; las
demás subcuentas no registran por sub-elementos sino destinos de los costos,
necesarios después para calcular los submayores en proceso y hacer los
ajustes. **Una subcuenta de gasto por sub-elemento desactivada no acumula más
gastos y las operaciones que intenten usarla son rechazadas.** Esta es la
validación documentada más cercana a "obligatoriedad de sub-elemento": no es
que todo pase exija sub-elemento, sino que cada subcuenta tiene un régimen
(rojo/verde/negro) y el sistema rechaza operar contra el régimen incorrecto.

**Asociaciones por subcuenta** (cada una con adicionar y eliminar; la
eliminación exige que no haya operaciones registradas y asentadas):

- *Centros Asociados:* qué centros pueden registrar gastos por sub-elementos
  en esa cuenta/subcuenta. Un centro puede servir a más de una cuenta y, en
  ella, a más de una subcuenta. La misma asociación puede hacerse desde la
  página de Cuentas Asociadas del centro.
- *Elementos Asociados:* qué elementos de gasto se asocian a esa subcuenta
  de gasto por sub-elemento.
- *Áreas Asociadas:* qué áreas se asocian a esa subcuenta de gasto por
  sub-elemento.

## 8. Partidas, elementos y sub-elementos de gasto

Página de Elementos del Gasto: a la izquierda las partidas empresariales, a
la derecha los elementos y debajo, del elemento seleccionado, sus
sub-elementos, cada uno con su partida. Solo el Especialista Principal opera
aquí (adicionar, modificar, eliminar, imprimir, activar/inactivar).

- **Adicionar:** partida o elemento piden código y descripción; el
  sub-elemento pide además su elemento padre y su partida (la moneda se toma
  por defecto de la contable).
- **Modificar:** código y descripción (y en sub-elementos, también elemento,
  partida y moneda).
- **Eliminar:** solo si el sub-elemento no tiene operaciones asociadas; en
  ese caso solo se puede inactivar. Diálogo de confirmación en todos los casos.
- **Imprimir:** clasificador de partidas o elementos (sencillo o incluyendo
  sub-elementos) y clasificador de sub-elementos (todos o solo activos).
- **SC-5-03 Análisis de Gastos:** del sub-elemento seleccionado, todas las
  operaciones efectuadas en la cuenta de gasto y el centro de costo
  seleccionado, en un período, hasta un período o en todo el ejercicio (según
  el botón presionado); permite cambiar de elemento, abrir el comprobante de
  la operación e imprimir. Es la consulta operativa de detalle por
  sub-elemento que complementa a las consultas agregadas del §5.

## 9. Traspasos (distribución de gastos indirectos)

Vista Traspasos, a nivel de unidad, en dos páginas: Secuencias de Traspasos
(definir y ejecutar) y Comprobantes Generados (ejecuciones realizadas y sus
comprobantes).

**Por qué existen:** asignar los gastos indirectos de producción al cierre
del período es laborioso y técnico; automatizado da rapidez, confiabilidad y
comprobantes sistemáticamente actualizables. También permiten traspasos entre
centros directos por sub-elementos de traspaso creados al efecto.

**Principios que debe cumplir la secuencia:** que los centros que deben
quedar en cero al ejecutar los traspasos queden en cero; que cada centro
reciba el importe que le corresponde según la base definida; que la
asignación siga el orden que la contabilidad de costos establece; y que cada
centro–unidad de costo reciba los gastos necesarios para calcular bien los
costos unitarios.

**Trabajo previo (imprescindible):** definir qué cuentas y centros traspasan
gastos o parte de ellos, el orden de traspaso (un centro que traspasa puede
también recibir, pero la secuencia debe dejarlo en cero o en el saldo que le
corresponde), las cuentas y centros destino, las bases de distribución y, por
traspaso, el elemento de gasto con que se registrarán contablemente las
operaciones.

**Las cuatro bases de distribución:**

1. **Por Saldos:** la más usada; distribuye el saldo de los centros origen
   entre los destinos según el peso de cada destino en el total de destinos,
   calculado automáticamente. Limitación documentada: si los destinos no
   tienen saldo o su suma es cero, no realiza el ajuste y hay que usar otra base.
2. **Por Porcientos:** exige un solo centro origen; los porcientos los define
   el usuario antes de ejecutar (modificando el traspaso).
3. **Por Volumen:** para gastos medibles en cantidades (horas de maquinaria,
   hectáreas, toneladas…); requiere controlar por centro origen los volúmenes
   y en qué destinos se aplican.
4. **Por Sub-elementos:** distribuye según un sub-elemento determinado de los
   centros destino (el ejemplo del manual: gastos de dirección según el gasto
   de salario de los destinos).

**Definir un traspaso:** número (determina el orden de ejecución; el manual
recomienda dejar intervalos — 5, 10, 15… — para poder insertar traspasos
nuevos sin rehacer la secuencia), descripción, criterio de distribución,
porciento a traspasar (puede no ser el total del centro origen), sub-elemento
de traspaso en moneda contable, y orígenes y destinos (configurables en la
creación o después). Modificar y eliminar siguen el mismo patrón; las
secuencias se importan y exportan en ficheros `.sec` (la exportación usa por
defecto nombre de entidad y código de unidad; la importación exige que los
elementos necesarios existan ya en el sistema).

**Ejecutar la secuencia:** se elige la lista de traspasos a ejecutar (F9),
con ventana de progreso y, al final, un reporte de ejecución que explica qué
sucedió en cada traspaso. Las ejecuciones quedan guardadas y visibles en
Comprobantes Generados, con sus comprobantes autogenerados (consultables e
imprimibles). **Eliminar una ejecución solo es posible si sus comprobantes
no están asentados.**

## 10. Ajuste al costo

Marco conceptual del manual (útil para entender las cuentas 700/800):

- **Grupo 700:** cuentas de los costos de las producciones y servicios y su
  movimiento; recogen los gastos directos y los indirectos que al final del
  período se traspasan a los centros de las cuentas de proceso, y al cierre de
  cada período representan el inventario de productos en proceso.
- **Grupo 800:** cuentas de gastos cuyos saldos se cierran al concluir cada
  período (costo de ventas, gastos de operaciones, de dirección, financieros
  y otros).
- En la cuenta de proceso (700) siempre se habilita una subcuenta para los
  costos incorporados del año, analizada por centro de costo y elementos del
  gasto. El último eslabón del registro son los sub-elementos, que informan
  qué se consumió o registró en cada producto, servicio o actividad.
- **Costo unitario** = total de gastos registrados en el centro/unidad de
  costo dividido por el volumen de producción hasta el período seleccionado.
- Métodos de costeo tratados: por órdenes, por proceso y A.B.C. El manual
  desarrolla el de **por proceso**: registrar a costos reales los volúmenes
  terminados y sus destinos (almacenados, vendidos, insumidos por centros,
  faltantes/sobrantes, en proceso), obtenidos automáticamente de Inventario.

**Premisas del ajuste:** producciones materiales; todos los movimientos de
entrada/salida controlados por Inventario; si se empieza a usar el ajuste en
un mes cualquiera del año, el control de destinos de producción terminada
debe venir usándose desde enero de ese año; los surtidos deben estar en la
categoría de Producción Terminada en Inventario; y el ajuste se hace
**después** de procesar todos los documentos primarios del período y de
ejecutar los traspasos (cualquier operación posterior alteraría el resultado).

**Resultados del ajuste:** documentos de Inventario que modifican solo el
importe de las existencias (y, con costos predeterminados, una subcuenta de
variación en producción terminada para la diferencia real–predeterminado), y
un comprobante contable que ajusta los importes registrados en períodos
anteriores y en el actual en los distintos destinos, por haberse usado precios
distintos del costo real calculado.

**Cálculo del costo real acumulado** (fórmula del manual): volumen total =
existencia final + destinos + producción en proceso (o equivalente al final
del mes, volumen reportado que se captura mensualmente); importe total =
saldo inicial del período a ajustar + gastos del período; costo unitario real
= importe total / volumen total. El importe que debe quedar como existencia =
cantidad × costo unitario real acumulado; la diferencia contra el submayor
es lo que se ajusta.

**Flujo operativo en la vista de Ajuste al Costo (nivel de unidad):**

1. **Productos de la Unidad:** terminar de configurar los productos a ajustar
   (cuenta de proceso, subcuenta para el documento de ajuste, unidad de costo
   — puede no ser el último nivel —, centro de costo donde se ajustará — este
   sí, último nivel — y cuenta de contrapartida o de variación si no media
   documento de inventario). Incluir/no incluir conceptos de inventario por
   producto y destino (por defecto todos incluidos).
2. **Costo Unitario:** capturar la producción equivalente y calcular (o
   introducir directamente) el costo unitario del producto.
3. **Determinar Costo Unitario:** cálculo para todos los productos o solo el
   seleccionado (requiere la producción equivalente capturada antes).
4. **Validar posible ajuste:** diálogo que dice qué falta por configurar o si
   todo está listo para el cierre informativo.
5. **Cierre Informativo:** copia del submayor de Inventarios con, por producto,
   destinos y existencias con los valores a ajustar. **Obligatorio que todos
   los documentos de Inventario estén confirmados antes**; un documento hecho
   después no se tiene en cuenta, aunque se puede reabrir la ventana para
   recalcular y guardar. Por defecto toma saldos de comprobantes OK (se puede
   desmarcar).
6. **Imprimir Cierre:** consulta/impresión del cierre informativo del período
   elegido.
7. **Ajustar los Costos:** con todo configurado, costo unitario y cierre
   informativo hechos; se fija fecha de cierre dentro del período actual,
   observaciones y productos a ajustar. Proceso con ventana de progreso y
   diálogo final de productos ajustados o de lo que falta. Los productos
   ajustados no se pueden volver a ajustar en ese período salvo que se
   cancele el ajuste.
8. **Ajustes Realizados:** ajustes del período (o todos), con debajo el
   comprobante generado y los documentos de ajuste de Inventario (abribles
   con doble clic; solo consulta/impresión). **Cancelar Registro de Ajuste**
   (solo en el período actual) invierte el comprobante asociado y crea un
   documento de Inventario con conceptos contrarios. Abrir Comprobante y
   Abrir Documento de Inventario son solo consulta.

## 11. Glosario del manual (Anexo I, resumido)

- **Ajuste al costo:** valorar a costo real producciones terminadas y en
  proceso y todos sus destinos, y registrarlo contablemente.
- **Centro de costo:** subdivisión mínima del registro de gastos para medir
  recursos usados en un objetivo, área o subárea a controlar.
- **Costo unitario:** lo que cuesta producir una unidad (gastos del centro /
  volumen hasta el período).
- **Costos predeterminados:** importe anticipado por estudios previos, que
  permite obtener el costo de ventas en cualquier momento.
- **Producción equivalente:** equivalencia en productos terminados de una
  cantidad en proceso, según grado de terminación y costos incurridos (lleva
  una determinación empírica).
- **Producción terminada:** productos elaborados y entregados para la venta
  en un período o hasta un período.
- **Unidad de costo:** centro (o suma de centros) donde se resumen todos los
  gastos de producir un bien o servicio en un período.

## 12. Notas operativas para responder a un usuario

- **"Quiero seguir un trabajo/proyecto por entidad dentro de la 700":** la
  vía del sistema es abrir centros de costo por entidad (un centro puede
  asociarse a varias cuentas) y, si hace falta agruparlos, relacionarlos con
  un área en Configuración → Relación Área–Centro (un centro, un área). La
  consulta Saldo de las Producciones en Proceso, filtrada por área o por
  cuenta de proceso, muestra el saldo resultante. Esto es exactamente el
  esquema aplicado en R y V.
- **"¿Puedo corregir un centro ya usado?":** cambiar su clave es transparente
  para las operaciones almacenadas; pero si se quiere conservar la historia
  con la clave anterior, se desactiva el viejo y se abre uno nuevo.
- **"¿Puedo borrar una asociación centro–cuenta o un sub-elemento?":** solo
  sin operaciones registradas y asentadas; si las tiene, el sub-elemento solo
  se puede inactivar y la asociación no se elimina.
- **"El traspaso no distribuyó nada":** revisar primero la base Por Saldos:
  si los destinos no tienen saldo o suman cero, no ajusta y hay que usar otra
  base; revisar también el orden de la secuencia (números con intervalos) y
  que los centros que deben quedar en cero queden en cero.
- **"El ajuste no me deja ajustar":** orden de verificación: configuración
  empresarial y de unidad completa (destinos con sus cuentas), productos de
  la unidad, producción equivalente y costo unitario, Validar posible ajuste,
  cierre informativo con inventarios confirmados, y que el producto no esté
  ya ajustado en el período.
- **"¿Por qué mi consulta no muestra un comprobante reciente?":** por defecto
  las consultas solo incluyen asentados; activar la inclusión de comprobantes
  OK.
- **"¿Puedo cerrar Costos sin cerrar Contabilidad?":** no es el flujo: el
  cierre del período actual en Costos es obligatorio para cerrar el
  subsistema y coordina con el cierre del período económico en Contabilidad.
- **El manual no nombra la cuenta 699 ni cuentas concretas del plan** salvo
  la descripción genérica de los grupos 700 y 800: no sirve para justificar
  por sí solo un traspaso 699→700 ni el uso de una cuenta numerada; eso
  depende del plan de la entidad y de su configuración.
- **El manual no documenta reportes personalizados por SQL** (viven en
  Configuración → Editor SQL) ni el ciclo del comprobante (ver resumen
  B-Contabilidad.md).
- El resumen de LEEME al final (trimestre 2021–diciembre 2022; en 2023 no hubo
  versiones nuevas) es escueto: mejoramiento del tratamiento de errores y
  arreglos de incidencias de certificación y de usuarios.
