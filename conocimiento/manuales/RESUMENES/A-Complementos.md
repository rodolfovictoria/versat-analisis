# A — Complementos (manual 2.10, 32 pp., actualizado nov-2023)

Resumen propio del manual de usuario del subsistema de Complementos de
Versat-Sarasola. Ojo cronológico: aunque el PDF se presenta como 2.10, su
pie de wiki indica versión 2.9.0 y última actualización 01/06/2019, muy
anterior a los demás manuales de la serie (septiembre de 2023). Su contenido
describe las funciones de Excel clásicas del sistema.

## Propósito del módulo

Dar al usuario una herramienta para obtener información de la base de datos
de Versat directamente en Microsoft Excel, mediante funciones
predeterminadas, y aprovechar a la vez todas las facilidades de Excel
(formato, gráficos, combinación con fórmulas propias) para reportes de uso
interno o para niveles superiores. La concepción de registro del sistema
sigue siendo el documento primario; los Complementos solo consultan y
presentan.

## Acceso y permisos

Un único rol: **Operador de Complementos**, que puede realizar todas las
operaciones del módulo. El usuario debe existir como usuario del sistema
(en Configuración) y como usuario de SQL Server, porque la conexión se
autentica contra la base de datos.

## Interfaz: el menú Versat dentro de Excel

Instalado el complemento, Excel incorpora un menú Versat Sarasola con:

- **Conectarse**: pide servidor SQL (nombre registrado en la consola de SQL
  Server), base de datos (nombre de la BD Versat), usuario y clave. Al
  conectar, Excel incorpora dos cosas: una **barra de filtros** (cajas de
  selección de Ejercicio, Período y Unidad o unidades) y un submenú en el
  menú Insertar de Excel para incorporar funciones con el Asistente.
- **Restablecer Conexión**: reestablece la conexión interrumpida sin salir
  de Excel, con los mismos parámetros originales.
- **Mostrar Barra de Filtros**: vuelve a mostrar la barra si se ocultó.
- **Ayuda** y **Acerca de**.

La barra de filtros es la clave de la reutilización: un mismo diseño de
reporte sirve para distintos ejercicios, períodos y unidades cambiando solo
las cajas de selección.

## Asistente de funciones

Estando en una celda, se abre el Asistente de la categoría deseada
(Contabilidad y Costos, Planificación, Finanzas, Inventario, Activo,
Codificadores Versat). Las funciones se presentan en árbol: primero la
familia (cuentas contables, centros de costo, subelementos, elementos y
partidas de gasto), dentro de cada una el tipo de resultado (saldo, débito,
crédito o variación) y finalmente el marco de tiempo (ejercicio, período,
rango de fechas o en fecha). Elegida la función, el botón Siguiente recorre
todos sus parámetros.

También se puede insertar cualquier función directamente como función de
Excel (botón fx): hay que elegir la categoría "Todas" y buscar el nombre
Versat. Cada función devuelve un único valor (numérico o carácter) en la
celda seleccionada.

## Parámetros (los que recorren todas las funciones)

- **Grupo de unidades contables**: todos los grupos (valor por defecto),
  tomar el valor de la barra de filtros, o seleccionar uno o varios grupos,
  incluso un rango.
- **Ejercicio contable**: de la barra de filtros o de la caja de selección;
  marcando "Ejercicio Anterior" el resultado es del ejercicio anterior al
  seleccionado.
- **Período contable**: igual, con "Período Anterior". Si el ejercicio se
  tomó de la barra, el período también debe tomarse de ella.
- **Fecha** y **rango de fechas** (inicio y fin).
- **Cuentas contables, centros de costo, elementos, subelementos y
  partidas de gasto**: se elige una y se inserta en la lista, o se elige un
  rango ("hasta") y se inserta; se repite cuantas veces haga falta.
- **Incluir naturaleza de la cuenta**: añade a saldos o variaciones la
  naturaleza (acreedora o deudora).
- **Comprobantes OK**: incluye o no los comprobantes terminados ("OK") de
  Contabilidad General.
- **Moneda**: la seleccionada o ambas.
- **Entidades, trabajadores, cuenta bancaria, almacenes, custodios,
  categoría, productos, conceptos de inventario**: selección individual o
  por rango, según el caso.
- **Seleccionar fecha hasta** (inventarios): fecha de procesamiento de
  inventario, fecha actual o fecha elegida.

Truco importante para escribir funciones a mano: los parámetros que pueden
tomarse de la barra de filtros (ejercicio, período, unidades, y según la
familia entidades, trabajadores, almacenes, productos, custodios,
categorías y conceptos) se indican con un asterisco entre comillas dobles
en el argumento correspondiente.

## Familias de funciones (todas empiezan por "vst")

El manual lista los nombres (sin describir una por una sus argumentos, que
se recorren con el Asistente). La estructura del nombre dice qué devuelve:

- **Contabilidad y Costo**: combinación de dimensión (cuenta, centro,
  subelemento, elemento, partida y sus cruces: cuenta–centro,
  cuenta–subelemento, cuenta–elemento, cuenta–partida, elemento–centro,
  subelemento–centro, partida–centro, cuenta–centro–subelemento) × medida
  (saldo, débito, crédito, variación) × marco (ejercicio, período, fecha,
  rango de fechas). Además funciones de resultado: ingresos, gastos y
  ganancia por ejercicio, período y rango; descripciones (cuenta, centro,
  elemento, partida, subelemento); y de contexto: unidad activa, período
  activo, ejercicio activo y nombre de unidad.
- **Planificación**: misma lógica de dimensiones, con "Plan" en el nombre
  y marcos de ejercicio y período, más acumulados por período y rangos de
  períodos. Incluye indicadores (plan, real, estimado base, acumulado,
  anterior, descripción, unidad de medida, rangos), "otras" magnitudes
  (ingreso, gasto, ganancia, egreso, costo), normas unitarias (inciso y
  epígrafe, por unidad) y servicios (tarifa, nivel de actividad, descripción).
- **Finanzas**: saldos de cuenta bancaria y de tipo de fondo; cobros y
  pagos por entidad o trabajador, por edad de la deuda (hasta X días, mayor
  de X días, no vencidos, vencidos, rango de días) y por operaciones
  anticipadas; obligaciones y operaciones anticipadas pendientes por
  concepto hasta fecha; contrapartidas y documentos por concepto y cuenta
  en rango de fechas o ejercicio hasta fecha; diferencia de valuación por
  tipo de fondo; financiamiento (tasa plan y tasa real en moneda).
- **Inventarios**: por almacén o custodio: existencia, importes en moneda
  nacional y en moneda libremente convertible, débitos, créditos y saldos
  (fecha actual, hasta fecha, rango de fechas); por concepto: importe en
  ambas monedas y cantidad en rango de fechas.
- **Activos Fijos**: solo tres funciones listadas en el manual: compras del
  período, compras del ejercicio y compras acumuladas del período.
- **Codificadores Versat**: funciones que devuelven listas de codificadores
  para diseñar reportes: indicadores, entidades, productos, servicios,
  trabajadores, almacenes, custodios, conceptos de movimiento, categorías,
  grupos de unidades, tipos de fondo, unidades, ejercicios, períodos,
  cuentas, centros, elementos, subelementos y partidas.

## Notas operativas útiles

- El manual no explica instalación ni registro de las DLL en Excel, ni
  requisitos de versión de Office: solo el uso una vez instalado. (El
  proyecto anterior de Complementos de Excel de Rodolfo ya resolvió esa
  parte: registro COM, DllSurrogate para Excel de 64 bits y conexión ADO
  por la propiedad de conexión.)
- El Asistente es la vía recomendada para no equivocarse en el orden de los
  argumentos; escribir la función a mano exige conocer el orden exacto y
  usar el asterisco entre comillas para los valores de la barra de filtros.
- La familia de Activos es llamativamente pobre (solo compras) frente a
  las demás: si un usuario pide depreciación, valor o reposición de activos
  en Excel, el manual no ofrece función para ello; habría que obtenerlo
  vía Contabilidad (cuentas de valor/reposición) o pedirlo como hueco.
- La antigüedad del texto (2019, serie 2.9) frente al resto de manuales
  (2023) aconseja verificar los nombres de función contra las DLL reales
  antes de afirmar que una función existe en 2.10.
