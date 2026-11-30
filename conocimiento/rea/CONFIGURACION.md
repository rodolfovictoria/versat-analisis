# Configuración — Versat Sarasola 2.0.0

Cómo se configura el sistema, dónde guarda sus parámetros y cómo se conecta a la base de datos.
Todo verificado por análisis estático de los binarios y la ayuda oficial.

## 1. Base de datos: Microsoft SQL Server

- Proveedor OLE DB: **`SQLOLEDB.1`** (aparece en `Versat.exe`, `Configuracion/Configuracion.exe`,
  `Configuracion/VersatIntf.dll`, `Configuracion/VersatSeguridad.dll`, `Contabilidad/ContabIntf.dll`).
- Plantilla de cadena de conexión encontrada en los binarios:
  `Provider=SQLOLEDB.1;Persist Security Info=True;Data Source=<servidor>;Initial Catalog=<bd>;`
  con variante `Integrated Security=SSPI` (autenticación Windows).
- **Cambio de conexión (ayuda oficial, Configuracion.chm §2.2):** clic derecho sobre el icono de
  VERSAT → vista con dos campos: *Servidor* (nombre del servidor/estación con SQL Server) y
  *Base de datos* (nombre de la BD a usar). Permite trabajar con más de una BD.
- El sistema valida la versión del servidor con
  `SELECT cast(cmptlevel/10 as int) ... from master..sysdatabases where name = '%s'`
  y lee `BackupDirectory` del registro vía `xp_instance_regread`.

## 2. Dónde vive la configuración

| Lugar | Contenido |
|---|---|
| Registro `HKCU/HKLM\Software\Datazucar\Versat\` | Claves por módulo: `Configuracion`, `Contabilidad\Accesos`, `Contabilidad\Cierre`, `Correo\Accesos`, `Finanzas\Accesos`, `Finanzas\Configuracion`, `Finanzas\Vistas`... |
| `appconfig.cfg` (raíz, 2576 bytes) | Binario cifrado (alta entropía, sin texto legible). |
| `*.vst` (uno por módulo, 6.4–7.8 KB) | Blob cifrado por módulo (`CONTABVRST.vst`, `FINVRST.vst`, `NOMINAVRST.vst`, `INVENTVRST.vst`, `COSTOVRST.vst`, `FACTVRST.vst`, `PLANVRST.vst`, `PRECIOVRST.vst`, `PRODVRST.vst`, `PVTAVRST.vst`, `ACTIVOVRST.vst`, `REPORTVRST.vst`). Cabecera `01 1b 00 7e 1b 00 ...`, resto indistinguible de aleatorio → cifrado, no simple ofuscación. |
| Tablas `gen_*` en la BD | Codificadores y parámetros (ver TABLAS-REFERENCIADAS.md): `gen_empresa`, `gen_unidadcontable`, `gen_periodo`, `gen_ejercicio`, `gen_moneda`, `gen_tasacambio`, etc. |

## 3. Seguridad y licenciamiento

- Los archivos `*.security` **son DLL de Delphi renombradas** (PE32, usan `DCPcrypt2`: `TDCP_hash`,
  `TDCP_cipher`), una por módulo: `CONTABVRST.security`, `ACTIVOVRST.security`.
- **Licencia basada en certificados de SQL Server:** `VersatSeguridad.dll` ejecuta
  `CREATE CERTIFICATE <nombre> WITH SUBJECT='<sujeto>', EXPIRY_DATE='<fecha>'` en `master`
  (con TRY/CATCH) y consulta `sys.certificates` (`certificate_id, name, subject, expiry_date, start_date`).
- Formato de clave de licencia observado en los strings:
  `VS210*2022*DaTaZuCaR*Grupo.VERSAT-Sarasola*` y `Grupo.VERSAT-Sarasola*DaTaZuCaR*2025*VS210*`.
- **Usuarios en la BD** (`gen_usuario`: `loginusuario`, `intentos`, `expira`, `idusuario`, `activo`):
  `select intentos from gen_usuario where loginusuario='%s'`,
  `select idusuario from gen_usuario where loginusuario = '%s' and activo = 1`.
  La columna `expira` es **caducidad de contraseña**, no de licencia:
  *"Hoy expira su contraseña... ha expirado. Para trabajar en el sistema debe cambiarla."*
  (`update gen_usuario set expira=getdate() where loginusuario='%s'`).
- **Registro de uso ("phone-home" interno):** inserta en `master..spt_server_register`
  `(dateuser, db, type, check_one..check_four, username, ip, loginnt, proceso)` con `getdate()`.
- Gestión de logins SQL desde la app: `sp_helpuser`, `sp_dropuser`, `sp_defaultdb`, `sp_helpdb`,
  `sp_password`, y control de roles fijos **`gen_admbase`** y **`gen_admeconomia`**
  (`... u2.name in ('gen_admbase','gen_admeconomia')`).
- Además: `sp_updatestats`, `msdb..sp_delete_job @job_name=...` (limpieza de jobs).

## 4. Instalador y misceláneas

- `unins000.dat`/`unins000.exe` → el paquete se distribuye con **Inno Setup**.
- Referencia a `Software\Borland\Database Engine` (BDE) en los strings: resto legacy; la conexión
  real de datos es SQLOLEDB.
- Contacto del fabricante en los binarios: `https://www.datazucar.cu`, `mailto:versat@datazucar.cu`.
- Punto de Venta incluye `curl.exe`, `optidriver.exe`/`qdriver.exe` (drivers de impresora fiscal por
  puerto COM: `qdriver.TXT` trae las cadenas "Error Opening COM port", "Records", etc.).

## 5. No determinado (requiere la BD o ejecución)

- Algoritmo/clave del cifrado de `appconfig.cfg` y los `*.vst` (solo análisis dinámico o el
  instalador que crea la BD lo aclarará).
- Valores por defecto de los parámetros (viven en las tablas `gen_*` de la BD).
