# A — Gestión de la Información (manual 2.10, 14 pp., actualizado nov-2023)

Resumen propio del manual de usuario del subsistema de Gestión de la
Información de Versat-Sarasola 2.10. Nota sobre la fuente: el pie del PDF
enlaza por error a la página wiki del Diseñador de Reportes; el contenido,
sin embargo, corresponde íntegramente a este subsistema.

## Propósito del módulo

Visualizar y manipular la información enviada o recibida por cada uno de
los subsistemas, siempre que se tengan los permisos establecidos. Es el
mecanismo por el que la información resultante del procesamiento de cada
actividad viaja hacia entidades y niveles superiores (o inferiores): en la
práctica, el sistema de mensajería e intercambio de paquetes entre bases
de datos Versat. Sin él no hay agregación ni consolidación entre unidades.

## Acceso

Tres vías: desde la pantalla de presentación de Versat, desde el icono de
Versat en la barra de tareas, o desde el menú Sistemas de cualquier otro
subsistema que lo utilice (en ese caso solo se muestra la información
asociada a ese módulo). Permisos definidos en Configuración; cada actor
tiene sus opciones de trabajo definidas. Requerimientos, instalación,
registro y prórroga: remiten al manual de Configuración.

## Ventana de presentación

Tres zonas: barra de herramientas (iconos de las funcionalidades), barra de
filtros (para filtrar lo enviado y recibido) y panel informativo (la
información enviada y recibida según la página seleccionada). De cada
información se muestra: subsistema que la generó, tipo de información,
número consecutivo, descripción, fecha de procesamiento, estado, a quién se
envió, fecha de envío o recepción y fecha de respuesta. Se puede ordenar
por cualquiera de esas columnas. Si una información fue denegada, se
muestran en detalle las razones y cómo proceder.

## Concepción general: los dos circuitos y sus estados

### Información enviada

Se genera desde cada subsistema, o específicamente desde el proceso de
cierre, y queda en **En espera** hasta su envío. Con Enviar o Exportar
pasa a **Enviada**; entonces queda a la espera de que, al recibir o
importar en destino, se genere confirmación o denegación: estados
**Confirmada** o **Denegada**. Los estados problemáticos se alertan en rojo
al entrar a los subsistemas.

Regla especial: ante una denegación por "Falta de Paquete Anterior", el
subsistema reenvía automáticamente el paquete anterior, salvo que el envío
se haya hecho por la opción Importar; además existe Reenviar manual cuando
haga falta.

### Información recibida

Al recibir/importar, cada información se guarda en **Sin Procesar**: primero
se comprueba que exista la información anterior en orden de numeración
(prelación) y que ya esté procesada. Si no se cumple, pasa a **Sin Procesar
en Espera** y se envía denegación hasta que llegue la información anterior.
Si se cumple, se llama automáticamente al subsistema para que la procese
(si el usuario tiene permisos; si no, queda en ese estado con mensaje de
alerta). Si el subsistema no logra importar, se envía mensaje de errores y
pasa a **Denegada**, excepto errores internos, que la dejan en **Denegada
a Procesar** hasta que se solucionen en la misma unidad y luego se procese
manualmente con la opción Procesar. Si importa bien, se envía confirmación
automática y queda **Confirmada**.

### Recepción automática

La recepción está disponible como opción, y además se invoca al entrar a
cada subsistema con un usuario simplificado, alertando cuando haya
información pendiente. Configurado el subsistema, cada módulo que lo usa,
al iniciar con usuario simplificado, llama automáticamente a recibir y
enviar, alertando siempre que haya información pendiente.

## Configuración (en Configuración → Datos de la Organización → página de Comunicación)

- Para que enviar y recibir funcionen hay que marcar que se habilita el uso
  del correo electrónico.
- **Correo predeterminado**: usar la cuenta definida para el usuario de
  Windows. Si se marca para recibir, debe estar configurada como **POP3**:
  los mensajes se almacenan en la PC y Versat los lee y elimina; solo lee
  los no leídos.
- **Cuenta común** (sin marcar predeterminado): hay que configurar servidor,
  usuario, contraseña y correo. Para recibir desde una cuenta común los
  mensajes deben quedar en el servidor: configurarla como **IMAP**, y es el
  sistema quien recibe y elimina. Advertencia del manual: si esa cuenta
  común se configura por error como POP en alguna estación, puede haber
  pérdida de información, porque la aplicación estaría consultando contra
  el servidor.
- Para enviar siempre se usa la cuenta predeterminada configurada.
- Para el usuario simplificado que usa el cierre centralizado, se decide
  por subsistema si la información se genera automáticamente en la
  mensajería; eso se configura en Contabilidad, en el cierre centralizado.
- Para enviar hacia un nivel inferior hay que configurar el correo en la
  unidad contable; hacia un nivel superior, configurar un grupo de unidades
  para la agregación con su correo.

La forma de configurar las cuentas en el gestor de correo depende del
gestor y del proveedor (servidores IMAP o POP3 que implementen).

## Funcionalidades (barra de herramientas, habilitadas según corresponda)

- **Enviar**: envía por correo la información pendiente de cada subsistema,
  más las confirmaciones o denegaciones de lo recibido, si todo está bien
  configurado.
- **Recibir**: revisa en el servidor todo lo dirigido a Versat (información
  recibida y confirmaciones/denegaciones de lo enviado) y le da el
  tratamiento adecuado. Comprueba que no venga de un correo distinto al
  configurado o que pertenezca al menos al mismo servidor, y que la
  información no exista ya, eliminando lo necesario. Al final invoca Enviar
  por si el procesamiento generó confirmaciones o denegaciones.
- **Reenviar**: reenvía las informaciones enviadas seleccionadas, o las
  confirmaciones/denegaciones de las recibidas. Varias a la vez con Ctrl.
- **Procesar**: ordena procesar la información del subsistema. Solo en la
  página de Información Recibida y en estado Denegada, Denegada a Procesar
  o Sin Procesar. Se ejecuta automáticamente al recibir, pero cuando algo
  queda en Denegada a Procesar hay que resolverlo en el subsistema y luego
  procesarlo a mano.
- **Salvar Fichero**: guarda el fichero que importará el subsistema para
  ejecutar la importación manualmente, excepto el Listado de Activos, que
  es un fichero Excel.
- **Recuperar Fichero**: para problemas en el fichero adjunto: se salva con
  Salvar Fichero, se arregla con la herramienta de desencriptar, se vuelve
  a encriptar y se recupera. Hay que respetar el nombre del archivo.
  Después se puede mandar a procesar.
- **Marcar como Leída**: quita la alerta roja de las informaciones que
  exigen revisión y decisión del usuario.
- **Eliminar**: elimina informaciones enviadas seleccionadas (avisa si
  están en estado Enviada, porque esperan respuesta) y recibidas (avisa en
  los estados en que no deben eliminarse).
- **Refrescar**: actualiza enviadas y recibidas; se invoca automáticamente
  al cambiar de página.
- **Imprimir**: reporte con las informaciones seleccionadas en la vista,
  imprimible o salvable en otros formatos.
- **Exportar**: exporta a la carpeta indicada las enviadas seleccionadas y,
  de las recibidas, las confirmaciones o denegaciones pendientes de enviar.
  Es la vía a usar cuando el correo no funciona y hay que usar otros
  medios de comunicación.
- **Importar**: importa desde la carpeta indicada las nuevas informaciones
  recibidas (mismo tratamiento que al recibir) y, de las enviadas, las
  confirmaciones o denegaciones, cambiando su estado y fecha de respuesta.

## Filtros disponibles

- **Ver Todos**: muestra todas las recibidas, ignorando el rango de fechas.
- **Rango de Fechas**: desde y hasta qué fecha de procesamiento mostrar
  enviadas y recibidas.
- **Subsistemas**: solo la información del subsistema elegido o todas. No
  disponible si se accede desde un subsistema (por defecto solo muestra lo
  suyo).

## Unidades y grupos de unidades

Se muestran las unidades activas a las que el usuario tiene permisos (o
todas por defecto) y los grupos de unidades existentes. Si se accede desde
otro subsistema a nivel de unidad, solo se muestra la información de esa
unidad y estos paneles no se muestran, excepto para usuario simplificado.

## Tipos de información por subsistema (tabla del manual)

- **Contabilidad → Contabilidad**, destino MINREX, siempre en cada cierre.
- **Activos Fijos → Listado de Activos**, destino MINREX, en el cierre de
  período.
- **Planificación → AgregacionPlan**, destino MINREX, siempre en cada cierre
  si hay modificaciones en las proformas, o manualmente al enviar la
  exportación de proformas; **Notificación** y **Modificación**, destino
  Misión, enviadas manualmente desde el subsistema.
- **Finanzas → Finanzas**, destino MINREX, en el cierre de período.
- **Nómina → Nómina_Misión**, destino MINREX, siempre en cada cierre si hay
  una nómina nueva; **Salario categoría** y **Tasa nomina**, destino Misión,
  enviadas manualmente si hay cambios.

(Los destinos MINREX/Misión reflejan el origen azucarero del sistema; en
otras entidades los destinos serán sus niveles superiores equivalentes.)

## Posibles denegaciones

Una común a todos: **Falta de Paquete Anterior** (con reenvío automático,
salvo envío por Importar). Por tipo:

- **Contabilidad**: la unidad a importar no existe en la base receptora
  (grupo de exportación mal configurado en la Misión); falta de
  homogeneidad en clasificadores de cuenta, centro de costo o subelementos;
  saldos de cuentas que no coinciden con los recibidos (previa configuración
  de invalidez de saldos); indicadores del real no homogéneos; moneda de
  presupuesto de la unidad distinta de la de exportación; definición de
  cuentas de gastos o asociación de centros y elementos no homogénea entre
  base emisora y receptora; falta de cuentas de "redondeo monedas" cuando
  son necesarias.
- **Agregación Plan**: no coincide el ejercicio o no está en etapa de
  ejecución; no coincide unidad y moneda; incompatibilidad en los talones;
  adecuaciones en proformas que no se ajustan a las restricciones de las
  notificaciones y modificaciones; anteproyecto denegado porque en la base
  agregadora no se creó el ejercicio del año siguiente, o se creó pero sin
  versión en anteproyecto (quedó como oficial para el año nuevo).
- **Notificación**: no coincide el ejercicio o no está en etapa de
  desagregación; no coincide la unidad; no coincide la moneda.
- **Modificación**: no coincide el ejercicio o no está en etapa de
  ejecución; no coincide la unidad; no coincide la moneda.
- **Nomina_Misión**: la unidad a importar no existe en la base receptora
  (grupo de exportación mal configurado); no existe la moneda del documento
  resumen proveniente de la misión; falta el carné de identidad de algún
  trabajador en el documento resumen.

## Servicio automático ServiceMailVersat

Servicio de Windows que recibe y envía automáticamente cada cierto tiempo.
Se instala con instalar.exe, se desinstala con desintalar.exe, se inicia con
Start.exe y se detiene con Stop.exe (instalar/desinstalar exigen permiso de
administrador). Pasos: entrar con el usuario que ejecutará el servicio,
conectarse a la base de datos, configurar la cuenta de correo en Outlook
Express y ponerla como predeterminada, ejecutar CorreoVersat.exe (se
sugiere ponerla en el menú de inicio) para configurar cada cuánto corre el
servicio y en qué carpeta se guardan los archivos que genera en cada
ejecución para monitorearlo; luego instalar el servicio, configurarlo para
que corra por defecto con ese usuario de Windows y ejecutarlo. Antes de
actualizar Versat hay que detenerlo con Stop.exe y reiniciarlo después; si
cambia la aplicación del servicio, hay que desinstalarlo y volver a
instalarlo y configurarlo.

## Notas operativas útiles

- La causa más común de atasco es la prelación: una información no se
  procesa hasta que lleguen y se procesen las anteriores en orden de
  numeración. Ante un "Sin Procesar en Espera", lo primero es verificar
  qué paquete anterior falta, no forzar el procesamiento.
- "Denegada a Procesar" no es un error definitivo: significa que hay que
  corregir algo dentro del subsistema en la misma unidad y luego usar
  Procesar manualmente.
- El circuito por correo y el circuito por ficheros (Exportar/Importar)
  son intercambiables: si el correo falla, se exporta a carpeta y se
  importa en destino, con el mismo tratamiento de estados.
- El riesgo de pérdida de datos está en la cuenta común mal configurada
  como POP: Versat borra del servidor lo que lee, así que una estación
  extra leyendo como POP puede hacer desaparecer paquetes.
