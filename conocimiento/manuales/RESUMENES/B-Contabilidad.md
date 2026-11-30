# B — Resumen: Manual de Contabilidad General (Versat 2.10.0)

- **Fuente:** `4-2-Manuales-Versat_2.10.0-Contabilidad-MC-.pdf` (91 págs., actualizado noviembre 2023; contenido actualizado hasta septiembre 2023, según su propio resumen final).
- **Alcance de este resumen:** paráfrasis y análisis. No reproduce el manual; las comillas solo se usan para nombres exactos de opciones o mensajes.
- **Versión de contraste:** ayuda integrada del ejecutable 2.0.0, `rea/ayuda/Contabilidad.md`.

## 1. Propósito del módulo

Contabilidad General es el subsistema rector del sistema integrado: recibe (tributa)
los hechos económicos ya procesados en los demás subsistemas en forma de
comprobantes, los asienta en los registros contables y de ahí salen los estados
financieros y los análisis. La captura manual directa de comprobantes queda
reservada, en la práctica, a ajustes y operaciones no contempladas en otros
subsistemas.

Dos ideas estructuran todo el manual:

1. **No se puede explotar Contabilidad sin Costos y Procesos.** El registro de
   una cuenta de gastos es inseparable de sus centros de costo; por eso el
   manual incluye, dentro de Contabilidad, acceso directo a las funciones de
   Costos (centros, cuentas de gastos, elementos/sub-elementos) y remite al
   manual de Costos para el detalle.
2. **Trabajo simultáneo en varios ejercicios y períodos.** El período de un
   comprobante lo determina su fecha (no hay un selector de período al
   capturarlo); el sistema avisa si esa fecha no coincide con el período en
   operaciones, para aceptar o no.

## 2. Acceso y niveles

Roles descritos en el manual (permisos definidos en Configuración):

- **Especialista Principal:** acceso total y al Nivel Empresarial.
- **Especialista en Contabilidad:** todo el subsistema dentro de una Unidad Contable.
- **Contador y Operador:** visualización y confección de comprobantes hasta
  el estado Terminado.
- **Contador Principal:** puede confeccionar comprobantes con cuentas controladas
  (las conciliadas contra otro subsistema).
- **Operador de Indicadores:** solo información real de indicadores.
- **Consultor:** solo visualización.

Regla de compartimentación: todo hecho económico se registra en la Unidad
Contable donde se produce, incluidas las modificaciones a operaciones ya
terminadas o asentadas. El **Nivel Empresarial** no genera movimientos en
cuentas, análisis ni centros: solo define clasificadores, consulta, consolida
(balance y estado de rendimiento a nivel de empresa), inicia/cierra ejercicios
y períodos, y gestiona definiciones empresariales (elementos, sub-elementos,
partidas, cuentas de gastos y en qué niveles registran por sub-elemento).

Al iniciar sesión el sistema verifica usuario y contraseña (con contador de
intentos fallidos), posibles vulnerabilidades y alteraciones de datos.

## 3. Apertura de operaciones (puesta en marcha)

Dos vías, según la entidad venga de contabilidad manual o automatizada:

**Vía manual:** capturar codificador de unidades, clasificador de cuentas,
codificadores de análisis (entidades, trabajadores, custodios, almacenes,
áreas de responsabilidad), relacionar cuentas con sus análisis, capturar el
clasificador de centros de costo y decidir qué cuentas son de gastos y en qué
apertura registran por sub-elementos, capturar elementos/sub-elementos/
partidas y su relación, activar la unidad e iniciar el ejercicio.

**Vía automatizada:** lo mismo, pero importando clasificadores y codificadores
y capturando el balance de apertura mediante un conversor; el balance se
captura como comprobante en la unidad correspondiente.

Detalles operativos que importan:

- El balance de apertura se captura en Comprobantes de Operaciones, tras
  iniciar el ejercicio desde el Nivel Empresarial.
- **Si la apertura no coincide con el inicio del ejercicio**, en las cuentas de
  gastos hay que desglosar todos los centros de costo con saldo, incluidos sus
  sub-elementos. **Si coincide con el inicio del ejercicio**, no hace falta ese
  desglose: solo existen saldos de proceso, que se reflejan en la subcuenta
  correspondiente analizada por el importe total de cada centro (las
  producciones que al cierre anterior quedaron en proceso, valoradas a su costo
  unitario calculado).
- Antes de asentar el comprobante de apertura: hacer salva del sistema, revisar
  e imprimir el balance capturado y compararlo con el de origen. El asiento es
  irreversible (ver §5).

## 4. Clasificador de cuentas

El clasificador se define a partir del **formato** declarado en Configuración
(niveles y cantidad de caracteres por nivel). Hay que diseñar formato,
clasificador y codificadores de análisis de forma integral antes de capturar,
porque la longitud de un análisis (p. ej. una entidad de 6 caracteres) tiene
que caber en el nivel del formato donde se hará ese análisis; el sistema avisa
si no cabe, y las salidas son cambiar el formato, acortar el análisis o elegir
otro nivel.

Dos variantes de gobierno (no son opciones del sistema, son política de la
entidad aplicada en la definición):

- **Variante 1:** la empresa define hasta cierto nivel y las unidades abren los
  niveles siguientes por su cuenta.
- **Variante 2:** la empresa define todos los niveles; las unidades no abren nada.
  La facultad se otorga por cuenta y por nivel, no para todo el clasificador a
  la vez.

Procedimientos cubiertos: apertura por niveles (primero todas las cuentas a
primer nivel y luego el resto, o cuenta completa con todos sus niveles),
apertura con análisis (los elementos vienen del codificador) y sin análisis,
eliminación de aperturas y de elementos de análisis, modificación de
propiedades, activación/desactivación de cuentas y de elementos de análisis.

Restricciones de borrado, repetidas en todo el manual: **no se puede eliminar
una cuenta, una apertura ni un elemento de análisis si tiene operaciones
registradas y asentadas**; el sistema lo impide e informa. Si una unidad intenta
eliminar un nivel definido por la empresa, también se emite mensaje.

Pestañas informativas de cada cuenta: Propiedades (formato, nivel de análisis,
naturaleza, moneda), Historia (movimientos por rangos de fecha, con los
comprobantes que originaron el saldo), Estado y Desglose por moneda origen.

## 5. Comprobantes de operaciones: el ciclo de estados

Solo se confeccionan en una Unidad Contable (nunca en el Nivel Empresarial).
Captura: fecha (determina el período), descripción detallada, y pases a las
cuentas hasta su último nivel, con importe por pase. Si la cuenta es de
gastos, un botón al final de la sección permite introducir los **centros de
costo anexos a la cuenta** en una vista de captura propia (nuevo pase /
eliminar pase / imprimir). Una clave de cuenta o de centro incorrecta es
rechazada con advertencia; si la cuenta no tiene la apertura necesaria, hay
que crearla antes en el Clasificador de Cuentas.

**Validación obligatoria, en dos fases:** suma de control de claves y valores,
y validación (botón Validar o F4). Si es correcta, el comprobante pasa a OK;
si no, queda detallado el resumen de errores en la parte inferior y hay que
corregir y revalidar hasta que quede OK.

Estados, en orden:

1. **Con Errores:** la validación detectó problemas; no se puede terminar.
   Se puede abrir para corregir o eliminar.
2. **OK:** sin errores de validación. Matiz: al Especialista Principal se le
   permite confeccionar comprobantes a cuentas controladas, y en ese caso el
   estado se muestra como "con advertencias" aunque el icono sea el mismo.
3. **Terminado:** un OK que se declara sin variaciones previstas. OK y
   Terminado aún se pueden abrir, modificar y eliminar.
4. **Asentado:** un Terminado que pasa a los registros contables con Asentar
   Comprobantes. **No se puede modificar ni eliminar.** Cualquier cambio
   posterior debe hacerse por las opciones de los subsistemas o emitiendo otro
   comprobante de rectificación.

Reglas de asiento:

- Solo se asientan comprobantes en estado Terminado.
- Al asentar se comprueba que **el número anterior ya esté asentado**; si no,
  el sistema emite error. La consecutividad de la numeración es de estricto
  cumplimiento: existen opciones para cambiar el número de un comprobante y
  para incrementar/decrementar números en selección múltiple.
- Se puede asentar uno o varios (consecutivos con Shift, alternos con Ctrl).
- Los comprobantes generados por otros subsistemas llegan a Contabilidad en
  estado OK (no se pueden asentar sin terminar), pasan a Terminados cuando el
  subsistema de origen cierra sus operaciones, y si al revisarlos se detectan
  errores, se comunica al subsistema de origen para que corrija y genere
  comprobantes nuevos.

Vistas de trabajo: Del Período (solo se pueden terminar y asentar los del
período actual), Mostrar un intervalo (se ven comprobantes de varios períodos,
se pueden rectificar errores, pero **no** terminar ni asentar, porque en los
registros no se pueden mezclar dos períodos) y Mostrar todos (consulta,
apertura, impresión, exportación e importación; nunca terminar ni asentar).
En saldos y submayores existe la opción de incluir comprobantes OK para una
situación más actualizada, aunque por defecto solo cuentan los asentados.
También hay comprobantes recurrentes (cargos diferidos, arrendamientos,
alquileres) que se confeccionan anticipadamente para varios períodos.

## 6. Costos y Procesos desde Contabilidad (resumen, no detalle)

El manual remite al manual de Costos para el detalle, pero lista lo accesible
desde Contabilidad, con los mismos permisos que en el subsistema de Costos
(salvo consultas de resultados: propiedades, consultas, historia):

- **Centros de Costos:** apertura, eliminación, modificación de propiedades,
  desactivación, mostrar activos/todos, impresión, exportación e importación
  del clasificador, búsqueda; más propiedades, historia por fecha o rango,
  cuentas asociadas, y consultas.
- **Consultas disponibles desde el centro de costo:** reportes de gastos por
  sub-elementos, Anexo al Costo de Ventas, **Saldo de las Producciones en
  Proceso** y Balance de Comprobación de las cuentas de gastos por centros de
  costo y sub-elementos.
- **Cuentas de Gastos:** definirlas, eliminarlas, definir qué subcuenta es la
  de inicio del año, definir en qué subcuentas se registran gastos por
  sub-elementos, desactivar las subcuentas que no registrarán por sub-elementos,
  exportar e importar.
- **Elementos de Gastos:** definir partidas, elementos y sub-elementos, y las
  asociaciones partida–sub-elemento; eliminar cada uno de ellos; imprimir.

Lectura clave para el caso R y V: el sistema distingue subcuentas que
registran gastos por sub-elementos de subcuentas que son destinos de los
gastos acumulados. **El sub-elemento no es un dato obligatorio de todo pase
de gasto**: solo aplica en las subcuentas marcadas para registrar por
sub-elementos; en las demás, el gasto se registra por centro sin ese desglose.
Esto es coherente con la solución adoptada para R y V (centros de costo por
entidad en la cuenta de proceso, sin forzar sub-elemento).

## 7. Análisis de las cuentas

Además de los codificadores de Configuración (entidades, trabajadores,
custodios, almacenes), Contabilidad permite crear **análisis propios** no
contemplados en esos codificadores (nombre de hasta 35 caracteres, longitud
coherente con sus elementos, de hasta 10 caracteres de código y 30 de
descripción). Procedimientos: apertura de análisis, apertura de sus elementos,
eliminación (solo sin saldos acumulados; los elementos de codificadores de
Configuración no se eliminan aquí, solo se desactivan), activación/
desactivación, exportación e importación de elementos de análisis.

## 8. Indicadores reales

Función para grupos e indicadores de gestión con sus valores reales:
crear/modificar/eliminar grupos e indicadores, editar, activar, importar,
exportar e imprimir. Los datos de cada indicador son obligatorios al crearlo.
Los indicadores reales se validan en los cambios de fecha y cierres
centralizados (ver §10).

## 9. Consultas y controles (menú Cuentas)

- **Saldos de las Cuentas:** por cuenta hasta cualquier nivel del formato,
  con rango de fechas (período actual, rango, todo desde la apertura), opción
  de incluir comprobantes OK, cálculo (F5), impresión (F3), exportación a
  Excel (.xlsx) y selección de área y de unidad (a nivel empresarial).
- **Submayores de Análisis:** todos los movimientos de las cuentas desde su
  apertura, con las mismas opciones de rango e inclusión de OK, y apertura del
  comprobante seleccionado desde el submayor.
- **Saldos inversos a su naturaleza:** tres consultas separadas — cuentas,
  **centros de costo** y **elementos de gasto** con saldo inverso a la
  naturaleza de la cuenta asociada —, cada una con opción de incluir
  comprobantes OK, calcular e imprimir. Son controles previos al cierre (ver §10).
- **Balance de Comprobación:** por unidad o consolidado (solo en Nivel
  Empresarial), hasta cualquier nivel del formato, por ejercicio y período,
  en la moneda elegida, con opción de incluir comprobantes OK o Terminados.
- **Estado de Rendimiento Financiero:** igual alcance; las cuentas de ingresos
  y egresos se definen en el Clasificador de Cuentas (menú Cuentas).
- **Resumen de comprobantes por subsistema y estado:** vista de Estado de
  Operaciones (Sistema), por ejercicio y período.

## 10. Cierre de período, cierre de ejercicio y retorno

**Cerrar Período** (desde Estado de Operaciones) cambia la fecha de
procesamiento al período siguiente. Antes valida, en orden:

1. Todos los comprobantes asentados (que no queden operaciones fuera).
2. Todos los subsistemas con sus operaciones cerradas.
3. No existen saldos inversos a su naturaleza en las cuentas.
4. Cuadre entre las cuentas transitorias.
5. Valuación de medios monetarios, que se revierte para el período siguiente
   (excepto en diciembre/cierre del año, donde queda firme), si hay cuentas
   configuradas a valuar.
6. Si se cierra el período de cierre: operaciones de cierre configuradas y
   valuación de activos y pasivos, asumiendo ya realizado el cierre de las
   cuentas nominales.

**Cerrar Ejercicio:** se usa el período 13 del año natural, concebido solo para
operaciones de cierre: cierre de cuentas nominales, cierre de la cuenta de
resultados según la regulación de cada ejercicio, y cierre de las subcuentas
de las cuentas de proceso traspasando su saldo a las de inicio del año. El
manual de Contabilidad añade, en su introducción, el cierre de otras cuentas
mediante configuraciones y la apertura del nuevo ejercicio.

**Retornar Período:** permite volver al período anterior **solo si no hay
ningún comprobante asentado en el período actual**. Es la única marcha atrás
que el sistema ofrece una vez avanzado el período, y no existe equivalente
para un comprobante ya asentado (ahí solo cabe rectificación, §5).

**Iniciar Ejercicio:** solo en Nivel Empresarial, al comenzar a explotar el
sistema o al pasar de un ejercicio al siguiente.

## 11. Agregación (consolidación entre niveles)

La agregación resume operaciones de unidades de un nivel inferior para
importarlas en un nivel superior. Requisito: homogeneidad de clasificadores
de cuentas, centros y sub-elementos (las aperturas inferiores deben nacer de
las del nivel superior).

- **Configuración** (solo en el nivel que importa): grupo de unidades a
  exportar (definido en Configuración), centro de costo consolidador (recoge
  las operaciones de centros inferiores sin agregación natural; no debe tener
  apertura subordinada en ninguna unidad, y después no se le podrá hacer),
  sub-elemento agregador por elemento (recoge sub-elementos inferiores que no
  existen arriba ni están agregados en otro) y agregaciones de sub-elementos
  (qué sub-elementos inferiores se incluyen en cada uno superior).
- **Exportación** (solo el nivel que exporta): un comprobante resumen de un
  período o los saldos hasta un período; exige todos los comprobantes
  asentados en el período. Genera un fichero `.agr` encriptado, con código de
  unidad igual al del grupo y descripción del tipo "Agregación … en el nivel
  inferior". La vista permite ver el registro anexo con el desglose por centros
  y sub-elementos.
- **Importación** (en la unidad superior cuyo código corresponde al grupo):
  el resumen entra como comprobante en estado Terminado. Errores posibles de
  inconsistencia: período que no incluye la fecha del comprobante, falta de
  homogeneidad de clasificadores, o código de unidad que no coincide; el
  usuario puede corregir la mayoría sin que el nivel inferior vuelva a exportar.
- **Importación de Saldos:** igual que la anterior, pero genera
  automáticamente un comprobante que **revierte todos los saldos** que la
  unidad tenía hasta ese momento; exige que no existan comprobantes sin asentar.
- Otras opciones del menú: Imprimir Registro de Comprobantes e Histórico de
  Incidencias (integridad de los datos de agregación).

## 12. Configuraciones a nivel empresarial y operaciones automáticas

Ficha General (válida para todas las unidades): importación de comprobantes
con monedas distintas a la contable (tasa a usar en el nuevo tipo de
agregación), dos tipos de agregación — "Todos los Comprobantes" (exporta cada
comprobante desde la fecha actual hasta la deseada) y "Comprobantes
Resúmenes" (la agregación estándar) —, validación de saldos (invalidar la
importación si los saldos resultantes en destino no coinciden con los
enviados desde el origen), cierre centralizado de subsistemas, agregación de
subsistemas durante el cierre centralizado (elegir qué subsistemas exportan:
Activos Fijos, Nómina, Planificación, Finanzas), y activar/desactivar la
edición de comprobantes para el usuario con permisos simplificados.

Ficha Valuación: cuentas a valuar de medios monetarios y de activos/pasivos,
con sus cuentas por moneda donde registrar las fluctuaciones. Ficha Monedas
y Tasas: moneda de presupuesto por unidad y tasas de presupuesto por moneda
para la importación de comprobantes.

**Otras Operaciones Automáticas:** operaciones de cierre de ejercicio no
automatizadas (posteriores al cierre de cuentas nominales), configuradas por
unidad con cuentas origen a cualquier nivel y cuentas destino a nivel de hoja,
según la naturaleza del saldo; en el cierre se genera un comprobante por
unidad y por operación configurada, en el orden establecido.

**Menú Operaciones Automáticas:** agrupar secuencias de operaciones
automáticas (de cierre o no) y ejecutarlas cuando el usuario decida, marcando
qué grupos y en qué unidades; al final se crea un reporte de revisión.

**Cambiar Fecha de Procesamiento (cierre centralizado):** si la entidad usa
cierre centralizado, desde Contabilidad se invocan los cierres de todos los
subsistemas en orden lógico. Dentro del período: valida indicadores reales,
asienta comprobantes con fecha anterior a la deseada, cambia la fecha y
exporta comprobantes e indicadores del intervalo. Con cambio de período:
además chequea cuentas transitorias con saldo, saldos inversos y cierre de
todos los subsistemas, y actualiza acumulados de reales de indicadores. Con
cierre de ejercicio: lo anterior más cierre de diciembre, paso al período de
cierre, cierre automático de cuentas nominales y resto de operaciones
configuradas, y envío automático por correo (herramienta de Gestión de la
Información) de la información generada; en Contabilidad eso se traduce en
uno o dos comprobantes (moneda origen y complemento a moneda contable), por
lo que todas las vistas de comprobantes incorporan ver solo moneda origen y
ver solo moneda de presupuesto. El usuario simplificado no pasa visualmente
por el período de cierre.

## 13. Notas operativas para responder a un usuario

- **"Me equivoqué en un comprobante ya asentado":** no se edita ni se borra.
  Opción: comprobante de rectificación (o corrección por el subsistema de
  origen). Antes de asentar, en cambio, todo es reversible: corregir y
  revalidar (Con Errores), modificar o eliminar (OK/Terminado).
- **"No me deja asentar":** verificar en orden: que esté Terminado (no basta
  OK), que el número anterior ya esté asentado, y que no sea un comprobante
  visto en intervalo o en "todos" (ahí nunca se puede terminar ni asentar).
- **"No me deja cerrar el período":** la lista de chequeos del §10 es el
  diagnóstico: comprobantes sin asentar, algún subsistema sin cerrar, saldos
  inversos (usar las tres consultas del §9), cuentas transitorias sin cuadrar.
- **"No me deja volver al período anterior":** solo es posible si en el
  período actual no hay ningún comprobante asentado.
- **"Un pase de gasto no acepta el centro":** primero, que la cuenta tenga la
  apertura necesaria en el Clasificador; segundo, que el centro esté asociado
  a esa cuenta/subcuenta de gasto (eso se define en Costos, ver resumen
  B-Costos-y-Procesos.md); tercero, que ni la cuenta ni el centro ni el
  sub-elemento estén desactivados.
- **"¿El gasto tiene que llevar sub-elemento siempre?":** no. Solo las
  subcuentas marcadas como de gasto por sub-elemento registran por
  sub-elementos; las demás subcuentas de la misma cuenta son destinos. Si una
  subcuenta de gasto por sub-elemento se desactiva, deja de acumular gastos y
  las operaciones que la usen son rechazadas.
- **"¿Dónde veo las producciones en proceso?":** en las consultas de centros
  de costo (desde Contabilidad o desde Costos): Saldo de las Producciones en
  Proceso, filtrable por área y por cuenta de proceso; por defecto solo
  comprobantes asentados, con opción de incluir los OK.
- **Importar comprobantes solo acepta ficheros `.agr` encriptados de
  agregación** (además de las importaciones propias de cada función): no es
  una vía para cargar CSV o texto plano.
- **El manual no nombra cuentas concretas del plan (ni 699 ni 700):** trabaja
  a nivel genérico de "cuenta de gastos" y "cuenta de proceso". Cualquier
  afirmación sobre una cuenta numerada concreta debe venir del plan de
  cuentas de la entidad o de su configuración, no de este manual.

## 14. Límites del manual

- No documenta reportes personalizados por SQL (eso vive en Configuración →
  Editor SQL, según trabajo previo del proyecto) ni el detalle de Costos
  (remite a su manual).
- Las capturas de pantalla no siempre reproducen los iconos en el texto
  extraído; los nombres de opciones citados arriba son los que el texto
  nombra explícitamente.
- El resumen de LEEME al final (trimestre 2021–diciembre 2022; en 2023 no hubo
  versiones nuevas) lista solo: mejoras en importación de agregación para uno
  o varios grupos de unidades, posibilidad de eliminar comprobantes en edición
  o terminados en el nivel empresarial, eliminación del cifrado RC4 en la
  agregación y mejora de la exportación a Excel de los reportes.
