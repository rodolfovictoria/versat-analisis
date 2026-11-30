# E — Configuración (Versat-Sarasola 2.10) — Resumen del manual oficial

**Fuente:** `3-1-Manuales-Versat_2.10.0-Configuracion-MC-.pdf` (93 pp., actualizado nov-2023; contenido hasta sep-2023).
Resumen redactado con palabras propias a partir del manual. Los nombres de opciones y mensajes se
conservan solo cuando son necesarios para identificar la función.

## 1. Propósito del módulo

Configuración es el subsistema base del sistema integrado: concentra lo que el resto de los subsistemas
necesita para funcionar con control interno — quién puede entrar, a qué unidades contables y con qué
permisos; qué codificadores generales usa toda la entidad; y con qué ejercicios, formatos, monedas e
idiomas se trabaja. El manual insiste en que es el único subsistema que no requiere licencia, y que junto
con Contabilidad General y Costos y Procesos forma el trío mínimo que debe instalarse para explotar el
sistema (por la definición de usuarios, formatos, cuentas, centros de costo, elementos y subelementos).

El manual describe un sistema cliente-servidor sobre SQL Server, multiusuario y en red, pensado para
entidades empresariales, presupuestadas u otros tipos. La Parte I-II (común a todos los manuales) aporta
además: historia del producto (origen en Datazúcar, Villa Clara; implantación piloto en 2001), requisitos
técnicos e instalación general, autenticación, registro y prórroga de licencias, y la descripción general de
funcionalidades del sistema (documentos primarios por subsistema, asientos patrones, multimoneda,
conciliaciones entre subsistemas, trabajo en varios ejercicios a la vez).

## 2. Requisitos e instalación (Parte I)

- Gestor exigido: SQL Server Enterprise Edition; mínimo 2017, recomendado 2019 (revisión 18).
  El manual desaconseja expresamente explotar sobre SQL 2012 o inferior (sin soporte) y recomienda
  2019 o superior para fortalecer la seguridad.
- El servidor de base de datos debe estar en un sistema operativo de servidor, físicamente protegido,
  nunca en una estación de trabajo; el acceso al gestor, restringido al administrador de red o persona
  designada; las salvas y restauras deben quedar registradas.
- Instalación en clientes con `VersatInstalacion.exe` (se eligen los subsistemas a instalar; crea accesos
  directos por subsistema; la desinstalación es desde el Panel de Control). La base de datos se crea o
  actualiza con `BDVersat.exe` (servidor, identificador y contraseña con permisos; elegir base existente
  o nueva; esperar a que concluya e informar errores al final).
- Advertencia de seguridad importante: el sistema trae controles que detectan modificaciones directas
  en el gestor no validadas por el propio sistema; esas alteraciones invalidan un grupo de operaciones
  hasta contactar al proveedor y quedan registradas para trazabilidad y auditoría. En la práctica: no se
  edita la base de datos por fuera del sistema.

## 3. Autenticación, licencia y usuario simplificado

- Cada subsistema autentica por separado con identificador y contraseña. La licencia se informa al
  entrar a cada subsistema; el uso libre dura hasta su término y la gestión (pago y prórroga anual) se
  recomienda hacerla con antelación a través del comercializador, que contacta a Datazúcar. Sin licencia
  vigente el producto no se puede seguir utilizando.
- Existe un tipo de usuario "SIMPLIFICADO" con configuración personalizada a la que se adecúa el
  comportamiento del sistema; el manual remite a un documento propio para ese perfil.
- La categoría de Administrador no da derecho a todo: solo a las funciones y opciones que
  funcionalmente le corresponden. Los niveles de acceso no son los cargos de la plantilla, sino una
  clasificación de tareas pensada para dividir funciones y cumplir control interno y auditoría.

## 4. Capítulo I — Características generales

El subsistema tiene cuatro actividades: Sistema, Seguridad, Codificadores y Parámetros (cada una con
sus funciones y opciones, desarrolladas en los capítulos II a V). Al iniciar sesión, el usuario administrador
ve la vista de actividades; desde ahí se trabaja todo el subsistema.

## 5. Capítulo II — Sistema

### 5.1 Datos de la organización
Se declaran una sola vez al inicio (y se corrigen si hubo error en la captura): código oficial de la
entidad, nombre, organismo superior, teléfonos, dirección oficial y logotipo (con su carpeta de
ubicación). La pestaña de Comunicación define el correo para el intercambio por el subsistema de
Mensajería (servidor, usuario, contraseña con requisitos de seguridad, dirección de correo). Modificar
estos datos se hace desde la barra de herramientas correspondiente.

### 5.2 Codificadores (árbol de la entidad)
Desde Sistema → Codificadores se define la estructura en árbol de Actividades Económicas (NAE),
División Político Administrativa (DPA) y Registro de Empresas y Unidades Presupuestadas (REUP),
propios sobre todo de entidades presupuestadas. Los datos son propios de cada unidad declarada en el
codificador de Unidades: con clic derecho sobre una unidad se modifican sus datos y se añaden los
que falten (NAE, DPA, REUP).

### 5.3 Salir
Tres vías: opción Salir en la actividad Sistema, Alt+F4, o el botón Salir de la barra de herramientas.

## 6. Capítulo III — Seguridad (el capítulo más operativo)

### 6.1 Usuarios (3.2)
Se declaran desde la función Usuarios (tecla F2, clic derecho → Adicionar, barra de herramientas, o
menú Usuarios). Datos: nombre completo, identificador (la clave con la que entrará a cualquier
subsistema) y un escaque "reiniciar contraseña al iniciar sesión" que viene marcado; tras crear el
usuario, se desmarca con Modificar usuario. Hay usuarios de red y usuarios propios de Versat, y un
indicador de activo/inactivo.
Reglas que el manual subraya:
- Desde la versión 7.7, la contraseña debe tener al menos 8 caracteres y combinar letras, números y
  caracteres especiales (cambio motivado por brechas en SQL 2000).
- Eliminar un usuario solo es posible si no ha realizado operaciones; siempre pide confirmación.
- Activar/desactivar permite suspender el acceso temporal o definitivamente, y mostrar u ocultar al
  usuario en la vista. Modificar permite cambiar identificación y clave.

### 6.2 Permisos (3.3)
Es la función que decide la división de funciones. Orden de trabajo recomendado: primero tener
usuarios declarados, unidades contables actualizadas y subsistemas instalados.
1. Permisos de administración: se otorgan el administrador económico y el administrador informático
   (clic derecho o botón de permisos de configuración).
2. Permisos de trabajo: se elige unidad contable → subsistema → usuario → nivel(es) de acceso. Un
   usuario puede tener más de un nivel, un nivel puede asignarse a varios usuarios, y una misma opción
   puede estar en más de un nivel. La vista de descripción de niveles (cuarto icono de la barra) muestra
   qué opciones trae cada nivel en el subsistema seleccionado.
3. El manual lista los niveles de acceso de todos los subsistemas, incluidos los de Producción
   (Especialista Principal, Especialista en Costos, Contador Operador, Consultor) y los de Punto de
   Venta (Especialista Principal, Consultor, Contador Operador), además de Logística, Mensajería,
   Precios, Recepciones, Complementos y Diseñador de Reportes, entre otros.

### 6.3 Registro de accesos (3.3.3)
Cada inicio de sesión queda registrado con usuario, estación, subsistema, fecha y hora de inicio, y al
cerrar se actualiza la fecha y hora de terminación. Se puede filtrar por usuario, subsistema, intervalo
de fechas, día actual o todos, y restringir a conectados en ese momento, ejecuciones abortadas o
terminadas con normalidad.

### 6.4 Seguridad: parámetros y monitoreo (3.4)
Presentada como prestación nueva. El administrador configura la política de claves y otros parámetros:
longitud mínima, número de intentos fallidos antes de deshabilitar al usuario, desde qué día se avisa la
caducidad, tiempo de validez, composición exigida (mayúsculas, números, caracteres especiales),
permitir o no accesos simultáneos desde varias estaciones, tiempo de inactividad de la sesión,
historial de contraseñas guardadas y restricción de fechas de procesamiento en Facturación y Finanzas.
El resumen de novedades del manual añade que el tiempo de inactividad quedó limitado a 15 minutos y
que es obligatorio el reinicio de contraseña cuando la crea o modifica el administrador del sistema.
Otras opciones de esta actividad:
- Sesiones abiertas: quién está conectado en cada momento, desde qué aplicación y estación; permite
  cerrar una sesión seleccionada.
- Usuarios deshabilitados (SQL 2005 o superior): lista con fecha de creación y último acceso; la causa
  principal es superar los intentos fallidos; permite habilitar al usuario e imprimir el listado.
- Corregir usuarios huérfanos: un usuario existe en la base pero sin inicio de sesión asociado en el
  servidor (típico tras restaurar en un servidor nuevo o de versión superior, o por deterioro). Solo en
  SQL 2005 o superior; la opción solo se habilita si se detectan huérfanos.
- Estadísticas de conectividad (SQL 2012 o superior): sesiones por usuario, sesiones inactivas con
  transacciones abiertas, sesiones por instancia y por aplicación, trabajos deshabilitados, comandos en
  ejecución y estado de los servicios.
- Accesos al sistema: remite al registro descrito en 6.3.
- Actualizar compatibilidad de bases de datos: para migrar a un motor SQL superior tras una restaura.
  Exige copia de seguridad previa. Actualiza estadísticas, corrige tipos de campo y la integridad de los
  datos, rehace el recuento de páginas y filas, recupera los inicios de sesión perdidos y sube el nivel de
  compatibilidad. Advertencia: el cambio es irreversible; la base ya no podrá usarse en versiones
  anteriores al nuevo nivel.

### 6.5 Editor de SQL (3.5) — sección clave
Prestación nueva con dos objetivos: ejecutar scripts de reparación validados y hacer consultas a la
base de datos para informaciones que los subsistemas no brindan. La vista tiene tres paneles: opciones,
edición, y resultados/mensajes de ejecución.
- Ejecutar script (3.5.1): solo el usuario con permiso de administración del sistema, y nunca el usuario
  `sa`. Los scripts llevan extensión propia del producto y deben estar elaborados o certificados por el
  productor: el sistema los valida antes de ejecutar (descripción, subsistema afectado, procedencia con
  empresa y usuario autor, y un código de verificación que detecta alteraciones). Al ejecutarse deja
  traza (fecha, usuario, estación, subsistema) y al terminar calcula códigos de verificación de las filas
  afectadas.
- Consultas propias: se puede crear una consulta nueva (pide título y subsistema de procedencia),
  abrir una existente, guardarla y ejecutarla.
- Ver scripts ejecutados (3.5.2): muestra la trazabilidad de los scripts corridos en la base (fecha,
  subsistema, descripción, procedencia, usuario que lo ejecutó) y permite imprimir el reporte.
- Relación con los Reportes personalizados (conocimiento del proyecto, no texto del manual): las
  consultas guardadas aquí con título y subsistema son el mecanismo por el que aparecen en el menú de
  Reportes personalizados de cada subsistema. El manual en sí no nombra la tabla donde se guardan;
  esa correspondencia debe confirmarse contra el esquema antes de afirmarla como contenido del manual.

## 7. Capítulo IV — Codificadores

Son los listados maestros compartidos por todo el sistema; toda alta, baja o cambio debe hacerse aquí
para mantener uniformidad. Se exceptúan el Clasificador de Cuentas y el de Centros de Costo, propios
de Contabilidad y de Costos y Procesos. Vías habituales: F2, clic derecho, botón de la barra o menú del
codificador activo. Reglas generales: un elemento solo se elimina si no tiene operaciones realizadas y
asentadas (siempre con confirmación, y el cambio es irreversible); modificar un elemento actualiza
todo el sistema (por ejemplo, el nivel de análisis en el Clasificador de Cuentas) sin alterar las
operaciones ya hechas con él; todos los codificadores pueden exportarse, importarse e imprimirse
(imprimir también con F3).
Codificadores que detalla el capítulo:
- Unidades: el primero en confeccionarse, porque almacenes, trabajadores y custodios dependen de él.
  Código, nombre oficial, dirección, correo, NAE, DPA y REUP. Organiza la entidad en unidades
  empresariales, presupuestadas u otros tipos, cada una con registro contable independiente.
- Almacenes: código interno (que luego aparece como análisis en el Clasificador de Cuentas y en
  Inventarios para compatibilizar saldos), nombre, unidad a la que pertenece, jefe de almacén y dirección.
- Custodios: personas o áreas responsables de útiles y herramientas en uso; código (también análisis
  contable), nombre y unidad.
- Entidades y personas (clientes y proveedores): código (habitualmente los últimos 4 o 6 dígitos del
  código REU), código REU, nombre, abreviatura, dirección, email, teléfono y fax, NIT, identificador del
  registro comercial central, provincia y país. Incluye la opción Grupos para clasificar entidades
  (provincias, municipios, sectores, ministerios) y obtener información de cobros y pagos por grupo, y la
  captura de las cuentas bancarias de cada cliente o proveedor por moneda.
- Trabajadores: código (debe coincidir con el de la nómina), nombres y apellidos según expediente
  laboral, número de identidad, dirección personal y correo.
- Áreas de responsabilidad: subdivisión de la estructura de dirección para controlar planes y
  presupuestos. Cada área debe pertenecer a una única unidad contable y tener al menos un centro de
  costo. Se abren según el formato previamente definido (clave con la longitud del formato, descripción
  igual a la estructura interna, unidad, dirección); modificar y eliminar siguen las vías generales
  (eliminar también con F5 y confirmación).
- Bancos: código y nombre; luego, por cada banco, sus sucursales (código y nombre), usadas después
  en cobros y pagos (transferencias y otros instrumentos).

## 8. Capítulo V — Parámetros

- Ejercicios (5.2): el ejercicio es el período económico (normalmente un año) y dentro de él se declaran
  los períodos (normalmente meses, pero sin fecha predeterminada: cada entidad los define). Se puede
  crear un ejercicio estándar (automático, con todos sus períodos) o uno personalizado. Los períodos se
  añaden en la sección inferior; el sistema propone la fecha de inicio de cada período y exige que la
  fecha de fin del último período coincida con la del ejercicio, si no, no permite continuar. Se pueden
  modificar y eliminar (eliminar: barra, clic derecho o F5). Fuera de los ejercicios y períodos declarados
  no se pueden realizar operaciones, pero se puede trabajar en varios ejercicios y períodos a la vez.
- Formatos (5.3): definen la estructura (niveles, longitudes y separador) de los codificadores de todos
  los subsistemas. Cada formato tiene nombre, longitud total acumulada, separador y niveles (cada nivel:
  nombre, longitud en caracteres y abreviatura para reportes). Los niveles pueden venir de organismos
  superiores (obligatorios), de la entidad (obligatorios para sus unidades) o de la propia unidad contable
  (si tiene facultad). Definirlos bien es crítico: después no habrá correspondencia si en Contabilidad o
  Costos se abren análisis no previstos.
- Monedas (5.4): codificador de monedas internacionales para revalorizar estados financieros y
  reclasificar partidas de cobro y pago con la tasa vigente (ganancia o pérdida por diferencia cambiaria).
  La dualidad monetaria (CUC/CUP) rigió hasta diciembre de 2020 y quedó eliminada en enero de 2021;
  queda la multimoneda. Solo puede existir una moneda contable (por defecto, la primera que se
  introduce); las demás son otras monedas, y la categoría de moneda alternativa ya no tiene uso. La
  última tasa introducida es la vigente. Tasas de Banco (fecha única por moneda y sucursal) y tasas
  Contratadas (fecha única por moneda, entidad y número de contrato; con vigencia propuesta de un año
  y entidad contratante). En la vista de tasas se ve qué usuario las creó y desde qué subsistema. Una tasa
  solo se elimina si ningún documento primario la ha usado.
- Idiomas (5.5): para imprimir codificadores básicos en varios idiomas (sobre todo en Facturación). El
  español viene por defecto como idioma nativo; se puede añadir, modificar, eliminar y marcar un idioma
  como nativo. Por idioma se declaran: nombre y dirección de cada unidad, nombre/abreviatura/dirección
  de cada entidad o persona, y nombre del jefe de almacén y dirección de cada almacén.
- Salvas (5.6): salva directa o programada automáticamente. Se elige archivo y nombre, y se ejecuta
  con "salvar ahora"; la programación automática se añade con el icono de programación de salvas.
- Registro de salvas y restauras (5.7): muestra el histórico de salvas y restauras del gestor de bases de
  datos y el histórico propio del sistema; se abre desde el menú Sistema.

## 9. Novedades del resumen LEEME (2021–2022; en 2023 no hubo versiones nuevas)

Funcionalidades generales: instalación única para cualquier edición; copiar y pegar; correcciones en
licencias, registro de subsistemas y generación de códigos para licencias; adecuación del cambio de base
de datos para usuarios no administradores; optimización para SQL Server 2019; registro anual de licencia
para todos los subsistemas; optimización de inicios de sesión y de la seguridad; límite de inactividad de
15 minutos; reinicio obligatorio de contraseña creada o modificada por el administrador; incorporación
del Punto de Venta a las ediciones para MIPYMES y TCP, y de Precios, Producción y Diseñador de
Reportes a esas mismas ediciones; y corrección del registro al cambiar la fecha de la PC. En
Configuración en particular: caracteres especiales en los datos de conexiones externas y corrección de
la asignación de permisos (que solo mostraba la Mensajería).

## 10. Notas operativas para responder a un usuario

1. Orden de implantación: primero Configuración (unidades, áreas, trabajadores, almacenes, entidades,
   bancos), luego formatos, ejercicios y monedas; sin eso, Contabilidad y Costos no pueden abrir sus
   clasificadores con correspondencia.
2. Definir usuarios y permisos con los responsables económicos antes de operar: la división de funciones
   es el control interno del sistema, no un trámite posterior.
3. Si un usuario queda deshabilitado, casi siempre es por intentos fallidos: se rehabilita desde Seguridad
   → Usuarios deshabilitados; si aparece la opción de huérfanos, casi siempre es por una restaura en otro
   servidor.
4. Antes de migrar de motor SQL: salva obligatoria; el cambio de compatibilidad no tiene vuelta atrás.
5. Nunca modificar datos directamente en el gestor: el sistema lo detecta, invalida operaciones y deja
   traza. Los scripts de reparación solo corren por el Editor de SQL, certificados por el productor.
6. Si un codificador no se deja eliminar, verificar que no tenga operaciones asentadas; si un dato cambió
   de nombre, las operaciones viejas no se alteran, solo se muestra el nuevo identificador.
7. La moneda contable solo se puede intercambiar entre monedas si aún no se han usado en
   comprobantes ni tienen tasas utilizadas; lo mismo rige para borrar tasas.
