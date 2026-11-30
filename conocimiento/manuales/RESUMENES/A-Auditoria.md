# A — Auditoría (manual 2.10, 7 pp., actualizado nov-2023; wiki 15/09/2023)

Resumen propio del manual de usuario del subsistema de Auditoría de
Versat-Sarasola 2.10. Es el manual más breve de la serie: describe una
herramienta de consulta, no un módulo de captura.

## Propósito del módulo

Permitir analizar y controlar el origen y destino de todos los recursos que
una entidad haya manipulado en un período definido: humanos, materiales y
servicios. Sirve tanto a la propia entidad como a organismos externos cuya
misión es auditar (el manual menciona expresamente a la Contraloría
General de la República, auditores de entidades especializadas y auditores
internos de los organismos).

La idea central: un auditor con los permisos necesarios y conocimientos
elementales del software puede revisar integralmente una base de datos sin
tener que entrar a cada subsistema que la entidad esté usando. El módulo
reúne, como vistas, las actividades más importantes y desde cada vista se
puede navegar hasta el documento primario que originó cada operación.

## Acceso y permisos

Dos vías de entrada: desde la pantalla de presentación de Versat-Sarasola o
desde el icono de Versat en la barra de tareas. Solo acceden usuarios con
los permisos otorgados en Configuración; en la práctica, auditores externos
o internos designados. Requerimientos técnicos, instalación, registro y
prórroga: el manual remite en los tres casos al manual de Configuración
(no los detalla aquí).

## Configuración: ninguna específica

Dato explícito del manual (sección 6.4): a partir de la versión 2.10 el
subsistema de Auditoría está incluido y **no requiere configuraciones
específicas**; basta crear usuarios con los permisos establecidos para
acceder a la base de datos. Esos usuarios pueden ser trabajadores designados
por el propio organismo, personal de organismos especializados
(básicamente la Contraloría) u otras entidades autorizadas.

## Las 15 actividades (vistas)

El panel izquierdo de la ventana presenta 15 actividades o subsistemas
desde los que se audita una parte de la operación económico-financiera.
El manual no las enumera en texto (las muestra en una figura), pero el
ejemplo desarrollado y la estructura descrita permiten identificar el
alcance: contabilidad general (con el clasificador de cuentas), banco, caja,
costos, activos, inventarios, finanzas, nóminas, obligaciones de cobro y
pago, operaciones anticipadas y usuarios, entre otras. La filosofía es
idéntica en las 15: vista general → operación → documento primario.

## Cómo se usa: la navegación hasta el documento primario

El manual lo explica con dos ejemplos, que son el procedimiento genérico
del módulo:

1. **Contabilidad General.** Desde el clasificador de cuentas se toma una
   cuenta (el ejemplo usa la 042, valor de los activos fijos) y se obtiene
   su historia completa para el período que se seleccione.
2. Se hace clic sobre una operación de esa historia (el ejemplo: el
   comprobante n.º 5 de septiembre de 2015, un "Alta por Donaciones") y se
   llega al documento primario: en el ejemplo, el detalle de los activos
   recibidos (3 datashow por $ 3.150,00 en total).
3. **Banco.** En la vista de Banco se selecciona un cheque emitido (el
   ejemplo: n.º 22155553 por $ 196,74); con doble clic aparecen su receptor
   (ETECSA en el ejemplo) y el comentario con el destino del importe.

Es decir: en cada vista se selecciona el período, se examina la operación y
se desciende hasta el último nivel, el documento primario que la originó.
El manual no documenta filtros, reportes imprimibles ni exportación
propios del módulo; todo el trabajo es visual y de navegación.

## Notas operativas útiles

- Es un módulo de solo consulta en la práctica: no captura documentos ni
  contabiliza; su valor es la trazabilidad completa sin entrar a los
  subsistemas operativos.
- La limitación principal del manual es su brevedad: no detalla qué
  reportes u opciones ofrece cada una de las 15 vistas, ni permisos por
  vista, ni cómo se auditan períodos cerrados. Para ese detalle hay que ir
  a la ayuda vieja del módulo (Auditoria.chm), que sí desarrolla las
  vistas una por una (ver DIF-A.md).
- El manual indica que fue actualizado con las funcionalidades nuevas
  hasta septiembre de 2023.
