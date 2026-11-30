# Exportar comprobantes asentados — qué escribe Versat (REA)

**Fecha de la investigación:** 2026-11-12
**Módulo:** `ContabVistas.ocx` (Contabilidad 2.10, compilación 251028) para la exportación de
comprobantes; `Contabilidad.exe` para la acción `actexportaroperacion`.
**Método:** ingeniería inversa estática (objdump/readelf/strings + resolución de la tabla de
importaciones del PE + procedimientos descifrados de la BD). Solo lectura; no se modificó el
ejecutable ni se escribió en ninguna BD.
**Evidencia de tierra:** `~/workspace/user/files/comprob1.cmp` (434 bytes, texto plano
Windows-1252, CRLF), exportado por el usuario con la acción nativa el 2026-11-12.

## Veredicto: NO hay exportación XML de comprobantes; la nativa es el `.cmp`

**La exportación nativa de un comprobante asentado es un fichero de texto `.cmp`**
(cabecera `clave=valor` + sección `[Pases]` con líneas `cuenta,importe`), un fichero por
comprobante, nombre `comprob<numero>.cmp`. La escribe la clase **`TExportImportComp`**
de `ContabVistas.ocx` (escritor `0x3cca4`, conductor `0x3ebac`). **No existe exportación
de comprobantes a XML**: el único XML de comprobantes que existe en Versat es el de
**importación** ERP (ver `IMPORTAR-ERP-XML.md`).

**Corrección importante:** la acción `actexportaroperacion` de `Contabilidad.exe` **no**
es la exportación de comprobantes. Exporta la **configuración de operaciones de cierre**
a XML (ver §6). El formulario que la contiene es el de operaciones (ListView
`lvoperconfiguradas`, acciones Subir/Bajar, `replicarOpAutomaticas`), no el de
comprobantes. La exportación de comprobantes vive en `ContabVistas.ocx` y se dispara
desde las vistas de comprobantes (dos puntos de entrada, `0x6fc11` y `0xc9b29`, que
llaman al mismo conductor `0x3ebac` con la lista de comprobantes a exportar).

---

## 1. Dónde vive el código (evidencia)

| Pieza | Dirección / archivo | Qué hace |
|---|---|---|
| Escritor de un comprobante a texto `.cmp` | `ContabVistas.ocx`, `0x3cca4`–`0x3d3b3` | Construye un `TStringList` con las líneas del `.cmp` y lo devuelve como texto |
| Conductor de la exportación | `ContabVistas.ocx`, `0x3ebac` | Pide la carpeta, recorre la lista de comprobantes, llama al escritor y guarda un `.cmp` por comprobante |
| Componente de exportación/importación | `ContabVistas.ocx`, clase `TExportImportComp` (VMT `0x3c92c`) | Objeto que lleva el flag de análisis (`+0x04`, setter `0x3fa54`: un `mov %dl,0x4(%eax)`) |
| Puntos de entrada (dos vistas) | `ContabVistas.ocx`, `0x6fc11` y `0xc9b29` | Arman la lista de comprobantes y llaman al conductor `0x3ebac` |
| Selector de carpeta | `0x37204` = `Filectrl.SelectDirectory`, título `'Localización para exportar archivos *.cmp'` (`0x3eef4`) | El usuario elige una **carpeta**, no un fichero |
| Progreso | `'Exportando comprobantes de operaciones'` (`0x3ef34`), `'Comprobante Nro. '` (`0x3ef64`), `'Exportó comprobante Nro: '` (`0x3ef80`) | Mensajes del conductor |
| Nombre de fichero | `'\\comprob'` (`0x3efa4`) + número + `'.cmp'` (`0x3efb8`) | P. ej. `comprob1.cmp` |
| Filtro de diálogo (importación) | `'Comprobantes (*.cmp)|*.cmp'` (`0x3f568`), título `'Seleccione los comprobantes a importar'` (`0x3f538`) | El mismo filtro se usa para importar `.cmp` (ida y vuelta) |
| Lectura de la opción de análisis | `'select expsinanal from con_configcomp where idunidad = %d'` (`0x70db0`), lector `0x70acc` | La opción vive en `con_configcomp.expsinanal` por unidad |

---

## 2. El formato `.cmp` verificado línea por línea contra `comprob1.cmp`

El escritor (`0x3cca4`) añade las líneas a un `TStringList` (`TStrings.Add`, método
virtual `0x34`). En orden, con la evidencia de código y el valor real del fichero:

| Línea en el `.cmp` | Cómo la produce el código | Valor en `comprob1.cmp` |
|---|---|---|
| `Cierre=SI` o `Cierre=NO` | Constantes `0x3d3dc` / `0x3d3f0`; `SI` si un campo WideString (método virtual `0x40`) no está vacío | `Cierre=NO` |
| `Numero=<n>` | `'Numero='` (`0x3d404`) + `IntToStr` (`0x116e0`) del número (método virtual `0x98`) | `Numero=1` |
| `Descrip=<desc> (número: <n> unidad: <u>)` | `'Descrip='` (`0x3d414`) + descripción (virtual `0x54`) + `' (número: '` (`0x3d428`) + número + `' unidad: '` (`0x3d43c`) + unidad + `')'` (`0x3d450`); concatenación con `LStrCatN` | `Descrip=Obligación Aportes al Presupuesto-…del año. (número: 1 unidad: 001)` |
| `Fecha=<dd/mm/yyyy>` | `'Fecha='` (`0x3d45c`) + `DateToStr` (`0x11770`) de la fecha (virtual `0x90`) | `Fecha=31/10/2026` |
| `Unidad=<clave>` | `'Unidad='` (`0x3d468`, WideString) + clave de la unidad (virtual `0x68` → `0x1c`) | `Unidad=001` |
| `Subsistema=<nombre>` | `'Subsistema='` (`0x3d47c`) + nombre del subsistema (virtual `0x88` → `0x1c`) | `Subsistema=Finanzas` |
| `SumaClaves=<valor>` | `'SumaClaves='` (`0x3d498`) + valor de `con_comprobante.sumaclave` (virtual `0x5c`), **verbatim, sin tocar** | `SumaClaves=1275.43...` (ver §3) |
| `Debitos=<importe>` | `'Debitos='` (`0x3d4b8`) + `CurrToStr` (`0x11738`) de `con_comprobante.debito` (virtual `0x78`) | `Debitos=105016.27` |
| `Creditos=<importe>` | `'Creditos='` (`0x3d4cc`) + `CurrToStr` de `con_comprobante.credito` (virtual `0x80`) | `Creditos=105016.27` |
| `Comentario=<texto>` | `'Comentario='` (`0x3d4dc`) + comentario (virtual `0xa0`) | `Comentario=` (vacío) |
| `[Pases]` | Constante `0x3d4fc` | `[Pases]` |
| `<cuenta>,<importe>` (una por pase) | Clave de la cuenta (`con_cuenta.clave`, **sin guiones ni separadores**) + `','` (`0x3d508`) + `CurrToStr(con_pase.importe)`; el importe se escribe **con su signo tal como está guardado** (positivo = débito, negativo = crédito) | `8350003,105016.27` y `4400040,-105016.27` |

**Reglas del conductor (`0x3ebac`):**

- Solo se exporta si el comprobante está **asentado**: el escritor comprueba
  `estado == 5` (`cmpl $0x5` en `0x3cce2`; si no es 5, devuelve texto vacío).
- **Un fichero por comprobante**: `<carpeta>\comprob<numero>.cmp`.
- La carpeta se elige con `SelectDirectory` (el usuario no elige el nombre del fichero).
- El separador decimal de los importes es el de `CurrToStr` (configuración regional del
  Windows donde corre la exportación); en el fichero de tierra es el punto (`.`).
  La fecha es `DateToStr` (formato corto regional, `dd/mm/yyyy` en Cuba).
- **El `.cmp` nunca lleva moneda ni tasa**: no hay ninguna clave `Moneda`/`Tasa` en el
  escritor. Los importes van en la moneda del comprobante (CUP).

---

## 3. `SumaClaves`: qué es y por qué termina en `...`

**No es un truncado del escritor.** El escritor escribe el valor de la columna
`con_comprobante.sumaclave` tal cual. El valor `1275.43...` ya está así guardado en la
BD: lo calcula `dbo.con_comprobante_sumactrl` (procedimiento descifrado) al asentar.

Cómo se calcula (en `con_comprobante_sumactrl`, `@ID` = idcomprobante):

1. Toma la máscara del formato de cuentas (`gen_mascara` del `idformato` de
   `con_clasificador`): cada segmento de la máscara tiene posición y longitud.
2. Por cada segmento, suma los valores numéricos de ese segmento en las claves de
   **todas** las cuentas de los pases del comprobante:
   `SUM(CONVERT(bigint, SUBSTRING(c.clave, desde, longitud)))`.
3. Concatena los resultados con el separador del formato (`gen_formato.separador`,
   `.`): `@Clave = @Clave + (suma si <> 0, si no '') + separador`, **un separador
   después de cada segmento, incluido el último**.
4. Guarda el resultado en `con_comprobante.sumaclave` (y de paso fija
   `debito = credito = SUM(importe) de los pases positivos`).

**Comprobación aritmética con `comprob1.cmp`** (cuentas `8350003` y `4400040`):

- Segmento 1 (3 caracteres): `835 + 440 = 1275`.
- Segmento 2 (4 caracteres): `0003 + 0040 = 43`.
- Segmentos 3 y 4 (más allá de la longitud de la clave): suman `0` → aportan `''`.
- Resultado: `'1275' + '.' + '43' + '.' + '' + '.' + '' + '.' = '1275.43...'`.

Los tres puntos finales son los separadores de los segmentos 2, 3 y 4; la máscara del
formato de cuentas tiene 4 segmentos y estas cuentas de 7 dígitos solo usan los dos
primeros. Es una **suma de control** (checksum) de las cuentas del comprobante: al
importar el `.cmp`, el receptor puede recalcularla y verificar que las cuentas llegaron
intactas.

El mismo procedimiento calcula además la suma de control de los **gastos** (análisis):
por cada `cos_registrogasto` del comprobante, `sumaclave` = sumas por segmento de las
claves de centro + suma de los códigos de subelemento + separador. Es decir, la
suma de control también cubre centro/subelemento cuando el comprobante lleva análisis.

---

## 4. La variante CON análisis: sí existe y sí lleva centro/subelemento

La opción **"Exportar comprobantes sin 'Análisis' de la Unidad"** es el campo
`con_configcomp.expsinanal` (casilla `CheckBox2`, `DataField = expsinanal`,
`DataSource = DSConfComp`, en el formulario de configuración de Contabilidad).
El flujo completo, verificado en código:

1. Los dos puntos de entrada (`0x6fc11`, `0xc9b29`) leen `expsinanal` con la función
   `0x70acc` (query `select expsinanal from con_configcomp where idunidad = %d`).
2. **Invierten el valor** (`xor $0x1,%dl`) y lo guardan con el setter `0x3fa54`
   (`mov %dl,0x4(%eax)`) en el byte `+0x04` del objeto `TExportImportComp`.
   Es decir: `+0x04 = 1` significa **exportar CON análisis**; `0` significa sin análisis.
3. El escritor (`0x3cca4`, en `0x3ccec`) comprueba ese byte: si es `0` (sin análisis),
   salta el bloque de activación; si es `1` (con análisis), ejecuta el bloque de
   `0x3ccf5–0x3cd13`: `QueryInterface` del comprobante con el GUID
   `{DB129844-848D-45A1-AE80-062D2E5C7C41}` (`0x3d3c4`) y llamada a su método virtual
   `0x20` con parámetro `1` (activación de los datos de análisis del comprobante).
4. Por cada pase, el escritor mira si tiene anexos (método virtual `0x28` = conteo de
   anexos; si es `0`, no hay bloque). Si tiene, resuelve el anexo con el ayudante
   `0x3d518` (búsquedas ADO/COM) y escribe **tres líneas**:

   ```
   (
   <centro>,<subelemento>,<importe>
   )
   ```

   - `'('` es la constante `0x3d514`; `')'` es `0x3d450`.
   - La línea central es **una línea por anexo** con **tres campos separados por
     coma**: clave del centro (`cos_centro.clave`), código del subelemento
     (`cos_subelementogasto.codigo`) e importe del anexo. **Verificado con fichero
     real** (`comprob260.cmp`, comprobante 260, pase `7000020,20000` con anexo
     `002,110113,20000`): la forma anterior (`<clave-concatenada>,<importe>`) era
     incorrecta y quedó corregida el 2026-11-12.
   - **El bloque lleva una línea en blanco antes del `)`** (así lo escribe el
     escritor: `'('`, líneas de anexo, línea vacía, `')'`).
   - La importación confirma el formato: el parser divide la línea por comas; el
     importe del anexo se convierte con `StrToCurr`; el centro y el subelemento se
     resuelven contra el árbol de elementos de análisis (`0x3f7b8`; en la rama con
     análisis usa `CtrlCuentas.bpl: TCuentaAnal.WElemento` con un
     `TElementoAnalisis`).

**Consecuencia práctica:** con la opción **desmarcada** (`expsinanal = 0`, exportar CON
análisis), el `.cmp` lleva, después de cada pase con gastos, el bloque `( … )` con las
líneas `centro,subelemento,importe`. Con la opción **marcada** (`expsinanal = 1`),
el `.cmp` lleva solo cabecera + `[Pases]` (como el `comprob1.cmp` de tierra, que no
tiene bloques de anexo porque ese comprobante no lleva gastos con análisis o porque la
opción estaba marcada). El `.cmp` nunca lleva moneda. El separador de `SumaClaves`
es el de `gen_formato.separador` y puede variar: `*` en `comprob260.cmp`
(`1399*40***`, mayo 2026) y `.` en `comprob1.cmp` (`1275.43...`, octubre 2026).

---

## 5. La importación del `.cmp` (ida y vuelta)

El mismo `TExportImportComp` importa `.cmp` (diálogo `'Seleccione los comprobantes a
importar'`, filtro `'Comprobantes (*.cmp)|*.cmp'`). El parser (función alrededor de
`0x3df00`) reconoce por comparación de líneas (`LStrCmp`): `[Pases]`, `pase`, `anexo`,
`'('`, `')'`, `','`, `' : '`. Acepta además una sección **`[Subsistemas]`**
(`0x41ee4`, referencia en `0x4094d`) que el escritor **nunca emite**: es para ficheros
de otras procedencias (o de versiones anteriores). El `.cmp` es, por tanto, el formato
nativo de intercambio de comprobantes **entre instalaciones Versat** (exportar aquí,
importar allí), no un formato para un sistema distinto.

---

## 6. Qué exporta realmente `actexportaroperacion` (corrección)

`actexportaroperacionExecute` (`Contabilidad.exe`, `0x467a8`, tabla de métodos del
formulario en el offset de fichero `0x2f854`, 58 métodos) **no toca comprobantes**. Construye un documento `TXMLVersat`
(constructor `0x37234`; VMT de `TXMLVersat` en `0x369f8`, verificado por el nombre de
clase en `VMT-44`):

- Raíz con nombre `'Operaciones'` (`0x469d8`), hijo `'unidad'` (`0x469ec`) con el
  valor de la unidad.
- Por cada elemento del `TListView` de operaciones configuradas
  (`TListItems.GetCount`/`GetItem`, `0x126d0`/`0x126d8`): un hijo `'Operacion'`
  (`0x469fc`) con `'cuentaorigen'` (`0x46a10`), `'cuando'` (`0x46a28`) y
  `'cuentadestino'` (`0x46a38`).
- Pide el fichero con un diálogo (nombre por defecto `'OperacionesdeCierre'`,
  `0x469bc`) y lo guarda con `TXMLVersat.SaveToFile` (`0x37484`: `FileExists` +
  `TFileStream` + serialización).

Es la exportación de la **configuración de operaciones (de cierre)** — coherente con
las acciones vecinas del mismo formulario (`actimportar`, `actduplicar`, `actSubir`,
`actBajar`, `replicarOpAutomaticas`) y con su gemela `actimportarExecute`
(`0x46a70`): es el mecanismo para replicar las operaciones automáticas/de cierre
entre unidades, no para sacar comprobantes. **No sirve para importar comprobantes en
otro sistema.**

Aparte, existe otra exportación distinta en `ContabVistas.ocx` (alrededor de `0x7ec00`):
`'Exportando clasificador de cuentas.'` (`0x7ee08`) a fichero `'\Cuentas.cla'`
(`0x7ee4c`), con línea `'Analisis='` (`0x7ee30`): es la exportación del **clasificador
de cuentas**, no de comprobantes.

---

## 7. Cómo usar la exportación nativa (resumen operativo)

1. En el formulario de configuración de Contabilidad, la casilla **"Exportar
   comprobantes sin 'Análisis' de la Unidad"** decide la variante: marcada = `.cmp`
   sin anexos; desmarcada = `.cmp` con bloques `( … )` de centro/subelemento por pase.
2. En la vista de comprobantes, seleccionar los comprobantes (solo se exportan los
   **asentados**, estado 5) y ejecutar la exportación.
3. Elegir la **carpeta** destino (`'Localización para exportar archivos *.cmp'`).
4. Se genera un fichero por comprobante: `comprob<numero>.cmp`.
5. Para llevarlos a otro Versat: en el receptor, Agregación/Importar con el filtro
   `'Comprobantes (*.cmp)|*.cmp'`.

## 8. Unknowns (qué no quedó demostrado)

1. **Composición exacta de la `<clave-elemento>` del anexo**: RESUELTA el 2026-11-12
   con `comprob260.cmp` (comprobante real 260): la línea del anexo tiene tres campos
   (`centro,subelemento,importe`, p. ej. `002,110113,20000`) y el bloque lleva una
   línea en blanco antes del `)`. Ver §4.
2. **Comportamiento con comprobantes no asentados en la lista**: el escritor devuelve
   texto vacío si `estado != 5`; no se verificó si el conductor escribe igualmente
   un `.cmp` vacío o si la lista de entrada ya filtra por asentados.
3. **Identidad exacta de la interfaz del GUID `{DB129844-848D-45A1-AE80-062D2E5C7C41}`**
   (bloque de activación de análisis, §4): se sabe que es la vía por la que el
   comprobante expone sus anexos, no su nombre publicado.
4. **Qué lista de comprobantes pasa cada vista** (seleccionados en la rejilla vs. todo
   el período): los dos puntos de entrada (`0x6fc11`, `0xc9b29`) reciben una lista de
   IDs ya armada por la vista; no se siguió hasta el menú. Para exportar un período
   completo por fecha existe el respaldo SQL ya entregado (`Exportar-Comprobantes-XML.sql`).

## 9. Qué permiso habilita la acción «Exportar operación»

**Respuesta corta: ninguno en el código de la acción.** El `OnUpdate` no consulta
ningún permiso, tabla ni función de seguridad: el botón se habilita simplemente
cuando la lista de operaciones configuradas no está vacía. Tampoco hay un código
de permiso de la exportación determinable desde los binarios de Contabilidad; la
única puerta es poder abrir el subsistema Contabilidad y llegar al formulario de
operaciones (eso lo decide el shell de Configuración con los permisos del usuario).

### 9.1 `actexportaroperacionUpdate` (`0x46a48`): solo cuenta la lista

Desensamblado completo (VA, `Contabilidad.exe`):

```
46a48: push   %ebx
46a49: mov    %eax,%ebx                 ; Self = el formulario
46a4b: mov    0x534(%ebx),%eax          ; Self+0x534 = el ListView de operaciones configuradas
46a51: mov    0x20c(%eax),%eax          ; +0x20c = Items (TListItems)
46a57: call   0x126d0                   ; Vcl50.bpl Comctrls.TListItems.GetCount
46a5c: test   %eax,%eax
46a5e: setg   %dl                       ; dl = 1 si Count > 0
46a61: mov    0x580(%ebx),%eax          ; Self+0x580 = la propia TAction actexportaroperacion
46a67: call   0x117e8                   ; Vcl50.bpl Actnlist.TCustomAction.SetEnabled
46a6c: pop    %ebx
46a6d: ret
```

Es decir: `actexportaroperacion.Enabled := (lvOperacionesConfiguradas.Items.Count > 0)`.
No hay ninguna consulta a `gen_usuariopermiso`, a `gen_nivelacceso`, a un rol de BD
ni a una función de seguridad. `actexportaroperacionExecute` (`0x467a8`, ver §6)
tampoco comprueba nada antes de construir el XML y guardarlo.

### 9.2 El `OnShow` del formulario tampoco filtra por permiso

`FormShow` (`0x4270c`, tabla de métodos en el offset `0x2f854`): 302 llamadas
resueltas contra la IAT. Todas son VCL/ADO/COM de interfaz: `TDataSet.Open` (×16),
`SetItemIndex` en combos y radiogroups, rellenado de los `TListView`, creación de
los objetos COM `CoCuentasObj` (`ContabIntf.bpl`) y `CoCostosObj`
(`CostosIntf.bpl`), `TEditorCuenta.SetVersat` / `TEditorCentro.SetVersat`,
`TADOConnection.SetConnectionObject`, un `MessageBox` y ajustes de cursor/fuente.
**Ninguna** es una función de permisos, ninguna consulta toca
`gen_usuariopermiso` y no hay ningún `SetEnabled`/`SetVisible` sobre la acción
o el botón condicionado por un rol. (El único `SetEnabled` del formulario es el
del `OnUpdate` de §9.1.)

### 9.3 Ni `Contabilidad.exe` ni `ContabVistas.ocx` importan funciones de permisos

- IAT de `Contabilidad.exe` (1.171 entradas, `/tmp/ce_iat.json`): **cero**
  funciones con `Acceso`, `Permiso`, `Rol`, `Nivel`, `Usuario` o `Segurid` en el
  nombre.
- IAT de `ContabVistas.ocx` (`/tmp/cv_iat.json`): lo mismo (los únicos 3
  aciertos son `WClaveNivel`, `ProxNivel` — niveles del clasificador de cuentas —
  e `IAccesoInf`, una interfaz de correo; ninguno es seguridad).
- La cadena `gen_usuariopermiso` **no aparece** en `Contabilidad.exe` ni en
  `ContabVistas.ocx`. Sí aparece en `ActivosAuditoria.ocx`, `VersatIntf.dll`,
  `VersatVistas.ocx` (Configuración), `Correo.ocx` e `Inventarios.exe`.

### 9.4 Dónde vive el modelo de permisos (y por qué no se ve aquí)

Manual de Configuración 2.10 §3.3 y §3.3.2, confirmado en los procedimientos
descifrados:

- El permiso es una terna **(Unidad Contable, subsistema, Nivel de Acceso)** en
  `gen_usuariopermiso` (`idunidad, idsubsistema, idusuario, idnivelacceso`).
- Cada nivel se corresponde con un **rol de BD SQL Server**
  (`gen_nivelacceso.rolebasedatos`); los de Contabilidad vistos en el código son
  `con_contadoper`, `con_especcontab`, `con_simplificado` y `con_especprinc`.
- Niveles de **Contabilidad General** según el manual §3.3.2: 1. Especialista
  Principal, 2. Especialista en Contabilidad, 3. Contador Operador, 4. Consultor,
  5. Operador de Indicadores, 6. Contador Principal.
- Cada nivel tiene sus **«opciones de trabajo»**, que «se distribuyen con el
  Sistema» (§3.3); la vista que las muestra es la «Descripción de Niveles de
  Acceso» (4.º icono de la barra de Permisos). El manual en texto **no enumera**
  qué opciones tiene cada nivel.
- La aplicación de ese modelo vive en el **shell de Configuración**
  (`VersatVistas.ocx` + `VersatIntf.dll`, que expone las interfaces COM
  `LUsuarioPermiso` / `LNivelAcceso` con `idsubsistema, idusuario, idunidad,
  idnivelacceso, rolebasedatos`), que construye los menús y vistas según los
  permisos del usuario. Es decir: la puerta de la exportación es **poder abrir
  el subsistema Contabilidad y el formulario de operaciones**; dentro de él no
  hay una segunda puerta por acción.

### 9.5 En el servidor tampoco hay una puerta activa para esto

- La única comprobación de permiso cercana a los comprobantes está en el trigger
  `con_ins_comprobanteoperacion` (INSERT en `con_comprobanteoperacion`,
  descifrado): exigiría los roles `con_contadoper`, `con_especcontab`,
  `con_simplificado` o `con_especprinc` para crear comprobantes de Contabilidad…
  pero **ese bloque está COMENTADO** (`/* … */`) en el código vigente, con el
  mensaje `RAISERROR ('El usuario no está autorizado a modificar
  comprobantes.', 16, 1)` desactivado. Ni siquiera la modificación de
  comprobantes tiene hoy una puerta activa en el servidor.
- La exportación es además **solo lectura** (SELECTs): ningún trigger de
  inserción/modificación se dispara al exportar, ni en el `.cmp` ni en el XML
  de operaciones de cierre.

### 9.6 «Permisos simplificados»: no tiene que ver con exportar

- Existe el rol `con_simplificado` (y `mb_simplificado` en Activos Fijos) y la
  casilla del formulario «Habilitar edición de comprobantes para usuarios con
  permisos simplificados» (`CBCMPSimplifClick`, `0x479a8`), cuyo cuerpo es
  únicamente `movb $0x1, 0x666(%eax); ret`: pone a 1 un flag de «modificado»
  del formulario. Es una **opción de configuración sobre la EDICIÓN de
  comprobantes**, no una puerta de la exportación; no hay evidencia de que
  afecte a exportar.

### 9.7 Lo que NO se puede determinar desde el código

**A qué nivel u «opción de trabajo» pertenece la exportación** (es decir, si
algún nivel de Contabilidad — p. ej. Consultor — la tiene o no entre sus
opciones): esa asignación vive en los datos del shell de Configuración y en la
vista «Descripción de Niveles de Acceso», no en los binarios de Contabilidad.
No hay un código de permiso de la exportación que consultar en
`Contabilidad.exe` ni en `ContabVistas.ocx`, y el manual no enumera las
opciones por nivel en texto. La comprobación práctica es en la aplicación: con
qué usuario/nivel se ve habilitado el botón «Exportar operación» (y, en su
caso, el botón «Exportar» del formulario de comprobantes para el `.cmp`).

## 10. Archivos de trabajo de esta investigación

- Desensamblado completo: `/tmp/cv_code.asm` (268.146 líneas, `objdump -d
  --no-show-raw-insn` de `ContabVistas.ocx`).
- Strings: `/tmp/cv_strings.txt`, `/tmp/cv_strings16.txt`; IAT resuelta:
  `/tmp/cv_iat.json`.
- IAT de `Contabilidad.exe`: `/tmp/ce_iat.json` (1.171 entradas);
  desensamblado de `FormShow`: `/tmp/formshow.asm`.
- Fichero de tierra: `~/workspace/user/files/comprob1.cmp` (434 bytes).
- Procedimiento de la suma de control (BD, descifrado):
  `~/workspace/goals/versat/bd/procedimientos_descifrados/dbo.con_comprobante_sumactrl.sql`.
- Trigger con el chequeo de permiso comentado (BD, descifrado):
  `~/workspace/goals/versat/bd/procedimientos_descifrados/dbo.con_ins_comprobanteoperacion.sql`.
- Informe de la importación XML (para contrastar): `~/workspace/goals/versat/conocimiento/rea/IMPORTAR-ERP-XML.md`.
