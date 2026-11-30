# Análisis profundo: módulos GENERAL y misceláneos (gen / mb / rep / misc)

Catálogo completo: `gen-misc.json` (643 objetos: 480 procedures, 93 triggers, 67 functions, 3 views).

## 1. Familia `Formatea*` — el núcleo transversal de máscaras

**Objetos:** `FormateaCta`, `FormateaCtaERP`, `FormateaCtaSpace`, `FormateaCtro`, `FormateaCtroERP`, `FormateaCtroSpace`, `FormateaAreaERP`, `FormateaProd`, `SubelementoERP` (9 funciones).

**Qué hace paso a paso** (`FormateaCta`, la canónica): recibe una clave "plana" (ej. `110101`), lee de `con_clasificador` + `gen_formato` + `gen_mascara` el separador y la longitud de cada segmento, y reconstruye la clave insertando el separador entre segmentos (ej. `1.10.10.1`). Las variantes `*ERP` usan un algoritmo distinto (bucle por posición, con `trim`), y las `*Space` rellenan con espacios en vez de separador.

**Parámetros:** `@clavein varchar(100)` → retorna `varchar(100)` formateado.

**Tablas que toca:** `con_clasificador`, `gen_formato`, `gen_mascara` (+ `cos_clasificador` para centros).

**Por qué importa:** es LA convención de presentación de códigos del ERP. Cuentas, centros de costo, áreas, productos y subelementos se guardan sin formato y se muestran formateados; toda la reportería y la UI dependen de estas funciones. Hay dos implementaciones paralelas (`FormateaCta` vs `FormateaCtaERP`) que hacen lo mismo con distinto algoritmo: señal de que el "ERP" (probablemente la capa nueva/web) reimplementó el formateo en vez de reutilizarlo.

## 2. `subroleTieneAcceso` — seguridad por roles (con trampa)

**Qué hace:** recibe `@usuario int, @role sysname`; crea `#tmprole`, y debería llenarla con `sp_helprolemember @role` para luego cruzar `gen_nivelacceso` → `gen_usuariopermiso` y devolver los `idunidad` a los que el usuario accede con ese rol.

**El detalle:** la línea `--insert #tmprole exec sp_helprolemember @role` está **comentada**. Con la tabla temporal vacía, el `SELECT` final siempre devuelve cero filas: la verificación de acceso por rol está desactivada en la práctica (o se movió a la app Delphi).

**Tablas:** `gen_nivelacceso`, `gen_usuariopermiso`.

**Por qué importa:** es el punto donde el control de acceso a nivel de BD fue "apagado" sin borrar el procedimiento. Cualquiera que audite permisos debe saber que este proc hoy no filtra nada.

## 3. `gen_oprMasterKey` — la llave maestra de SQL Server

**Qué hace paso a paso:** según `@opr`: 0 = `CREATE MASTER KEY ENCRYPTION BY PASSWORD` en `master`; 1 = `BACKUP MASTER KEY TO FILE`; 2 = `RESTORE`; 3 = cambio; 4 = drop. Todo vía `EXEC()` dinámico con la contraseña en texto claro como parámetro.

**Por qué importa:** revela que Versat usa cifrado a nivel de BD (Service Master Key / Database Master Key), coherente con que todos los objetos estén `WITH ENCRYPTION` y con columnas `varbinary` de claves en `sys_register`. Es infraestructura de instalación, no de operación diaria.

## 4. `opt_CargaInicial` — el motor de "optimización" (tablas precalculadas)

**Qué hace paso a paso:** borra y reconstruye ~20 tablas `opt_*` agregando los comprobantes **asentados** (`con_comprobanteoperacion.idestado = 5`): débito/crédito por cuenta, centro, subelemento, partida y elemento de gasto, por período y unidad; duplica todo el cálculo para moneda original (`*MO`, vía `con_comprobanteMO`); y llena `opt_cuenta_PeriodoOK` / `opt_centro_sub_PeriodoOK` con los pases en estados 3–4 (no asentados pero válidos).

**Tablas que toca (lectura):** `con_comprobanteoperacion`, `con_pase`, `con_comprobante`, `con_registroanexo`, `cos_registrogasto`, `cos_pasecentro`, `cos_pasesubelemento`, `cos_subelementogasto`, `cos_partida`, `cos_elementogasto`, `gen_periodo`, `gen_ejercicio`. **(Escritura):** `opt_cuenta_periodo`, `opt_centro_periodo`, `opt_cuenta_centro_periodo`, `opt_cuenta_centro_sub_periodo`, `opt_cuenta_sub_periodo`, `opt_cuenta_partida_periodo`, `opt_cuenta_elemento_periodo`, `opt_subelemento_periodo`, `opt_elemento_periodo`, `opt_partida_periodo` (+ variantes `MO`) y `opt_*_PeriodoOK`.

**Por qué importa:** es el corazón del rendimiento de reportes: los 169 `rep_*` leen estas tablas agregadas en vez de escanear millones de pases. `opt_ActualizarOptimizacion` + `opt_crearJob` (job de SQL Agent) mantienen el refresco. Los triggers `OPT_ins/upd/del_*` sincronizan los pases con estas tablas al momento.

## 5. `gen_OprPaquete` / `gen_PaquetesnoConfirmados` — sincronización entre unidades

**Qué hace paso a paso:** `gen_OprPaquete` (`@idOp`: 0 inserta, 1 actualiza, otro elimina) crea un paquete en `gen_paquete` con numeración automática `max(NroPaquete)+1` por tipo y unidad, excluyendo los ya recibidos (`gen_PaqueteRecibido`). `gen_PaquetesnoConfirmados` y `gen_ListaPaquetes` listan paquetes por estado (6/9 = por procesar, 5 = por confirmar). `gen_PaqueteAnterior` da el anterior de la secuencia (control de orden de aplicación).

**Tablas:** `gen_paquete`, `gen_PaqueteTipo`, `gen_PaqueteRecibido`.

**Por qué importa:** es el mecanismo de **replicación offline entre unidades contables**: se generan paquetes, se transportan (probablemente en archivos) y la unidad receptora los procesa y confirma. Diseño de ERP distribuido pre-siempre-conectado.

## 6. Consecutivos: `Log_Consecutivo`, `GetDocsRecCode`, `Nom_GetDocsCode`

**`Log_Consecutivo`** (función): arma un consecutivo compuesto a partir de una plantilla en `log_configgeneral.consecutivo`: cada carácter `P`/`D`/`I`/`M` se sustituye por el consecutivo de proyecto/departamento/tipo-solicitud/modo-expedición; el resto se copia literal. Numeración configurable por máscara.

**`GetDocsRecCode`** (procedure): calcula `MAX(cast(str_codigo as int))+1` sobre `nom_documento` (tipos 7 y 14) del año del `fechaprocesamiento` de la unidad; si no hay, hereda la longitud del año anterior. `Nom_GetDocsCode`, `Nom_GetPreDocsCode`, `Nom_GetAdjustDocsCode` hacen lo mismo para documentos, predocumentos y ajustes de nómina.

**Por qué importa:** dos filosofías conviven: consecutivos por plantilla (logística) y `MAX+1` por año/unidad (nómina, facturas vía trigger `numero_fac_factura`). El patrón `MAX+1` sin bloqueo es propenso a duplicados bajo concurrencia; la numeración "oficial" la imponen los triggers `*_numero_documento` al insertar.

## 7. `sys_oprregeister` / `sys_isregeister` — licenciamiento

**Qué hace:** `sys_oprregeister` hace `MERGE` en `sys_register` (`idsubsistema`, `keyreg`, `parameter`, `register` como `varbinary(max)`): instala/actualiza la licencia de cada subsistema. `sys_isregeister` verifica el registro y, de paso, detecta la instalación buscando en `sysSecurity` la traza de actualización "a la version: 2.10" y "Compilacion 220917". `sys_versatsystem` desactiva las trazas de SQL Server del sistema.

**Por qué importa:** confirma el modelo comercial: licencia por subsistema con clave binaria, versión 2.10.0.0 compilación 220917 (17-sep-2022). La auditoría de seguridad (`syssecurity`, tabla temporal con `FOR SYSTEM_TIME`) es inmutable por diseño: los triggers `wdu_syssecurity_Update/Delete` hacen `ROLLBACK` a cualquier intento de modificar o borrar trazas.

## 8. Motor de reportes `rep_*`: el "report builder" de talones

**Qué hace:** ~40 procedimientos `rep_Sel*/rep_Opr*` implementan un CRUD genérico (`@iddb out, @idOp`: 0=alta, 1=modifica, otro=elimina) sobre el metamodelo de reportes: `rep_talon` (plantilla) → `rep_filatalon`/`rep_columnatalon` → `rep_celdacalculada`, `rep_expresion`, `rep_validacion`. Los ~120 restantes son motores de cálculo: `rep_OperacionCuenta*` agregan saldos por cuenta/centro/elemento/partida/subelemento en período/ejercicio/rango; `rep_Plan*`/`rep_Real*`/`rep_Saldo*` comparan plan vs real; `rep_Vac_*`, `rep_Compras*`, `rep_Tasa_salarial` son reportes específicos.

**Tablas núcleo:** `gen_unidadcontable`, `gen_grupounidad`, `gen_unidadagrupada`, `gen_periodo`, `gen_ejercicio`, `cos_centro`, `cos_subelementogasto`, `pln_MyCentros`, `pln_MyCuentas`, `pln_Indicador`, `opt_centro_sub_periodoOK` (lee los agregados precalculados).

**Por qué importa:** es un generador de reportes **definido por datos** (talones), no reportes hardcodeados: el usuario arma filas/columnas/expresiones y el motor las evalúa. Patrón típico de ERPs que necesitan cientos de formatos oficiales sin recompilar.

---

# HALLAZGOS

## Convenciones de nombres: por qué hay dos estilos

- **Minúsculas con guion bajo** (`gen_`, `mb_`, `rep_`, `con_`, `inv_`, `fac_`, `nom_`, `fin_`, `cos_`, `pln_`, `cos_`, `gct_`, `prc_`, `opt_`, `log_`, `drep_`): el código **original** del ERP. Prefijo = módulo, luego verbo (`Sel`/`Opr`/`ins`/`mod`/`elim`/`add`/`upd`) o tema. Tablas en el mismo estilo (`mb_documento`, `gen_paquete`).
- **CamelCase** (`Fac_`, `Nom_`, `Fin_`, `Inv_`, `Formatea*`, `Get*`, `Log_*`, `CtaBanco*`, `TRG_*`, `OPT_*`): capa **posterior**, escrita por otro equipo/época. Son helpers que viven *encima* de los módulos en minúscula: las funciones `Fac_*` leen tablas `fac_*`/`gen_*`/`inv_*` para armar el impreso de la factura; `Nom_GetDocsCode` numera documentos de `nom_documento`. Incluso hay híbridos (`dbo.fac_Comercial1`: prefijo viejo + resto CamelCase).
- **Regla práctica:** si empieza en minúscula con `_`, es lógica del módulo; si empieza en mayúscula, es utilidad transversal o de presentación/reportes agregada después.

## Tablas núcleo transversales (las que todo toca)

- `gen_unidadcontable`, `gen_grupounidad`, `gen_unidadagrupada` — la jerarquía empresa→grupo→unidad; casi todo filtra por `idunidad`.
- `gen_periodo`, `gen_ejercicio`, `con_periodo` — el calendario contable; cada módulo (`mb_periodo`, `gct_periodo`) espeja el suyo y lo valida contra contabilidad (`mb_EjerPerIgualContab`).
- `gen_area`, `cos_centro`, `cos_subelementogasto`, `con_cuenta` — las cuatro dimensiones analíticas (área / centro de costo / subelemento-partida-elemento / cuenta).
- `gen_formato`, `gen_mascara`, `con_clasificador` — el sistema de máscaras que gobierna el formato de todos los códigos (vía `Formatea*`).
- `gen_usuario`, `gen_nivelacceso`, `gen_usuariopermiso` — seguridad; `sysSecurity`/`gen_trazas` — auditoría inmutable.
- `opt_*` — la capa de agregados precalculados que alimenta los reportes.

## Lógica que contradice o completa conocimiento previo

1. **`mb_` no es "misceláneo": es Medios Básicos (activos fijos tangibles).** 176 objetos con su propio ciclo: documentos (compra/venta/traslados/cambios), depreciación/amortización, valor de reposición, inventarios físicos y contabilización (`mb_ImoCpmCambioGpo`, `mb_impcmpamort`). Es un submódulo completo, no utilidades sueltas.
2. **Las contraseñas de conexiones externas son reversibles y se muestran en claro.** `gen_cnxexterna.password` es `varbinary`, pero `gen_selCnxExterna`/`gen_BucarCnxExterna` la devuelven con `dbo.Gen_HextoString(password)` en texto plano. No es hash: es ofuscación reversible.
3. **`gen_BucarCnxExterna` concatena `@campo` directo al SQL dinámico** (`' where '+@campo+' = '...`): inyección SQL si el campo viene de la UI.
4. **`GetDireccionIP` usa `xp_cmdshell` + `ping`** para resolver la IP del cliente: requiere `xp_cmdshell` habilitado en el servidor (superficie de ataque innecesaria).
5. **El control de acceso por rol está desactivado en código** (`subroleTieneAcceso` con el `insert ... sp_helprolemember` comentado): la seguridad real vive en la app, no en la BD.
6. **`rep_*` confirma que los reportes leen `opt_*`, no las tablas base**: cualquier inconsistencia entre `opt_ActualizarOptimizacion` y los pases se traduce en reportes con datos viejos; el job de refresco es crítico.
7. **Versión fijada en código:** `gen_version` → `2.10.0.0`, `gen_compilacion` → `251028`, `gen_variante` → `220815`; el licenciamiento valida la traza de "Compilacion 220917". Todo apunta a build de octubre 2022.
8. **Unificación monetaria cubana visible en el esquema:** `gen_estadounificacion` (vista sobre `gen_cfgunificamoneda`), `mb_ConciliarCtasCUC`, columnas `valormn`/`valormlc` y `debitoMN/creditoMN/debitoMLC/creditoMLC` por todas partes: el ERP carga con la dualidad MN/CUC→MLC del ordenamiento monetario.
9. **Triggers `gen_acc_system_Delete` y `wdu_*` hacen inmutables las auditorías** (accesos y trazas de seguridad): ni siquiera un admin puede borrarlas sin deshabilitar el trigger (y `gen_cdc_update` registra en `sysSecurity` cuando alguien reactiva un trigger CDC, con el texto literal "SEGURIDAD DESACTIVADA PARA LA TABLA").
