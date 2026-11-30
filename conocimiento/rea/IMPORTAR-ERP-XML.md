# Importar operaciones ERP — esquema XML (REA, Contabilidad 2.10 comp. 251028)

**Fecha de la investigación:** 2026-11-12
**Módulo:** `ContabVistas.ocx` (Contabilidad 2.10, compilación 251028), carpeta `Contabilidad/` del ejecutable.
**Método:** ingeniería inversa estática (objdump/readelf/strings + resolución de la tabla de importaciones del PE). Solo lectura; no se modificó el ejecutable ni se escribió en ninguna BD.

## Veredicto: FACTIBLE (con condiciones)

El formato XML que espera **Agregación → Importar desde ERP → Importar operaciones ERP** es **recuperable por completo a partir del código lector**: cada etiqueta, cada validación y cada conversión está en el binario. Un sistema externo **sí puede generar el XML** y Versat lo importará como comprobante, siempre que se respeten las reglas de este informe.

**Condiciones (las dos que hay que verificar en la primera prueba real):**

1. **Estructura de nivel superior (unknown nº 1, el más importante):** el importador busca `<agregacion>` y `<comprobantes>` como **hijos directos del documento** (no anidados uno dentro del otro). El ejemplo de este informe los pone como **dos elementos de nivel superior (fragmento, sin raíz envolvente)**. Si el importador lo rechaza con `Error en el formato del archivo.`, la alternativa es envolverlos en una raíz neutra (ver §7).
2. **Separador decimal del `<importe>`:** se convierte con `StrToCurr`, que usa el **separador decimal del Windows donde corre la importación** (en Cuba, normalmente `,`). Probar primero con un comprobante de un pase y verificar el importe resultante antes de enviar un lote.

El resto del esquema (etiquetas, formatos, validaciones) está verificado contra el código.

---

## 1. Dónde vive el código (evidencia)

| Pieza | Dirección / archivo | Qué hace |
|---|---|---|
| Función de importación (diálogo + validación + bucle) | `ContabVistas.ocx`, `0x45d00` | `TOpenDialog` Title `'Seleccione los comprobantes a importar'`, Filter `'Comprobantes (*.xml)|*.xml'` (string VMA `0x46d9c`), mensaje `'Importando comprobantes.'` |
| Importa UN comprobante desde un nodo XML | `ContabVistas.ocx`, `0x43d80` (1.346 líneas desensambladas en `/tmp/f43d80_annotated.txt`) | Lee cabecera, valida período, inserta pases y anexos de gastos |
| Parser XML propio | Unidad `XmlVersat`: `TXMLVersat`, `TXMLVersatElem`, `TXMLVersatElems`, `TXMLVersatProp`, `TXMLVersatProps` | Constructor `0x175d4`; carga `0x176cc` (`TMemoryStream.LoadFromFile` + parseo `0x1772c`) |
| Navegación XML | `0x17a98` (hijos), `0x17ce8` (hijo por nombre), `0x17cbc` (hijo por índice), `0x17ca8` (conteo) | El texto de un elemento vive en su campo `+0x14`; **todos los datos son elementos hijos con texto, no atributos** |
| Funciones RTL identificadas por la tabla de importaciones (IAT) | `Vcl50.bpl` | `0x11750` = `SysUtils.StrToCurr`, `0x11778` = `SysUtils.StrToDate`, `0x11790` = `SysUtils.StringReplace`, `0x111d0` = `System.@LStrCopy`, `0x111e0` = `System.@LStrPos`, `0x111b0` = `System.@LStrCmp`, `0x116d0` = `SysUtils.Trim`, `0x116e0` = `SysUtils.IntToStr`, `0x111a0`/`0x111a8` = `LStrCat3`/`LStrCatN`, `0x11720` = `SysUtils.ExtractFileName` |

**No existe** ningún procedimiento `con_ImportarERP` en la BD: la importación vive entera en la capa de aplicación. El manual de Contabilidad 2.10 no documenta la función (no menciona "ERP").

---

## 2. Esquema XML (lo que el código lee, en orden)

El importador lee los elementos **por nombre, como hijos directos** del nodo indicado. Si falta un elemento obligatorio, el código desreferencia `nil` y la importación aborta con `Error en el formato del archivo.` (excepción controlada). **No hay atributos**: todo es elemento hijo con texto.

### 2.1 Nivel superior (hijos del documento)

| Elemento | Oblig. | Contenido | Evidencia |
|---|---|---|---|
| `<agregacion>` | Sí | Contenedor de `<tipo>` | `0x45f46` (`mov $0x471c8,'agregacion'`), `0x17ce8` desde el documento |
| `<tipo>` (hijo de `<agregacion>`) | Sí | Texto exacto `Operaciones` (sensible a mayúsculas/minúsculas, `LStrCmp`) | `0x45f55`, comparación con `'Operaciones'` (`0x471ec`); si no coincide: `'El fichero que está tratando de importar no corresponde a una exportación de operaciones.'` (`0x47200`) |
| `<comprobantes>` | Sí | Contenedor del comprobante (ver 2.2) | `0x45fa8` y `0x43e52` (`mov $0x453e4,'comprobantes'`) |

### 2.2 Dentro de `<comprobantes>` (UN comprobante por fichero)

| Elemento | Oblig. | Contenido | Evidencia |
|---|---|---|---|
| `<unidad>` | Sí | **Texto = clave de la unidad emisora**, tal como está configurada en Agregación (p. ej. `001`). Se busca por ese texto vía ADO/COM (`0x3f71c`); si no existe: `'- No se pudo importar la unidad <texto>'` (`0x47488`) | `0x45fb7` (`'unidad'`), texto leído en `0x45fc1`, lookup `0x45ff3` |
| `<fecha>` | Sí | Fecha ISO **`YYYY-MM-DD`** (10 caracteres). Se reordena a `dd/mm/yyyy` y se convierte con `StrToDate`; inválida → `'Fecha no válida.'` | `0x43e61` (`'fecha'`); `Copy(1,4)` año, `Copy(6,2)` mes, `Copy(9,2)` día (`0x43e87/0x43e9d/0x43eb3`); `StrToDate` `0x43ee1` |
| `<cierre>` | Sí | `SI` o cualquier otro valor (`NO`). `SI` toma otra vía de resolución del período (ver §3) | `0x43f28` (`'cierre'`), comparación con `'SI'` (`0x45444`) |
| `<subsistema>` | Sí | Nombre del subsistema (p. ej. `CONTABILIDAD`). Se guarda en el comprobante y se usa en el prefijo de la descripción (§4) | `0x440bb` (`'subsistema'`) |
| `<moneda>` | Sí | Código de moneda **que exista en el clasificador de monedas** (p. ej. `CUP`). Si no existe: `'- La moneda que se intenta importar <X> no existe en el clasificador de monedas'` | `0x440ea` (`'moneda'`), mensajes `0x4736c` + `0x4739c` |
| `<descripcion>` | Sí | Descripción del comprobante (texto libre). El importador la transforma (§4) | `0x44119` (`'descripcion'`) |
| `<pases>` | Sí | Contenedor de los pases; los pases se recorren **por índice** (el nombre de etiqueta del pase no se valida, solo su posición) | `0x446b7` (`'pases'`), acceso por índice `0x17cbc` |

### 2.3 Dentro de `<pases>`: cada pase (elemento `<pase>` por convención)

**Un pase debe tener EXACTAMENTE 3 hijos** (conteo verificado en `0x4499b–0x449a3`: `Count == 3`, si no, error). Ni uno más ni uno menos:

| Elemento | Oblig. | Contenido | Evidencia |
|---|---|---|---|
| `<cuenta>` | Sí | Cuenta en **formato ERP con guiones** (p. ej. `700-0020`). Se le quitan **todos** los `-` (`StringReplace` con `rfReplaceAll`, byte de flags `0x01` en `0x459b0`) y luego se traduce a la cuenta Versat vía ADO (`0x4a490`); si no existe: `'Error al importar la cuenta(<cuenta>)'`. Si la traducción difiere, queda en el log: `'  La cuenta: <orig> se importó como:<trad>'` | `0x446e1` (`'cuenta'`), `StringReplace` `0x446f5`, traducción `0x44755`, log `0x459e8`/`0x45a00` |
| `<importe>` | Sí | Número decimal, convertido con **`StrToCurr`** (tipo `Currency`: entero de 64 bits con 4 decimales; **los centavos NO se pierden**). Ver la advertencia del separador decimal en §5 | `0x44701` (`'importe'`), `StrToCurr` `0x4470e`, `fistpll` `0x44713` |
| `<gastos>` | Sí | Contenedor de los anexos de centro/subelemento. **Si el pase no lleva gastos, incluir `<gastos/>` vacío** (omitirlo dejaría al pase con 2 hijos y fallaría el conteo). Los gastos se recorren por índice | `0x449c9`/`0x449f7` (`'gastos'`), conteo `0x449d8` |

### 2.4 Dentro de `<gastos>`: cada gasto (elemento `<gasto>` por convención)

**Un gasto debe tener EXACTAMENTE 3 hijos** (conteo verificado en `0x44a65–0x44a6d`: `Count == 3`):

| Elemento | Oblig. | Contenido | Evidencia |
|---|---|---|---|
| `<centro_costo>` | Sí | Centro en **formato ERP con guiones** (p. ej. `002`). Se le quitan todos los `-` y se busca el centro (`0x4a954`); si no existe: `'Error al importar el centro(<centro>)'` | `0x44a21` (`'centro_costo'`), `StringReplace` `0x44a35`, lookup `0x44b10` |
| `<importe>` | Sí | Importe del anexo, **se mantiene como TEXTO** (no se convierte a número en el importador) y se concatena en la cadena del anexo (§2.5) | `0x44a41` (`'importe'`), guardado como string `0x44a4e` |
| `<elemento_gasto>` | Sí | Subelemento en formato ERP **`partida-elemento-subelemento`** (el mismo que produce `dbo.SubelementoERP`: `trim(p.codigo)+'-'+trim(e.codigo)+'-'+s.codigo`, p. ej. `001-0001-00001`). Se parte por el **primer** `-` en dos mitades (partida | resto) y ambas se pasan a la búsqueda del subelemento (`0x4aec0`); si no existe: `'Error al importar el subelemento(<resto>)'` | `0x44a76` (`'elemento_gasto'`), `Pos('-')` `0x44a93`, `Copy` antes/después `0x44aa9`/`0x44ac2`, lookup `0x44c30` |

### 2.5 El anexo (lo que se inserta en BD por cada gasto)

Por cada gasto el importador construye la cadena **`centro,subelemento,importe`** (centro y subelemento ya resueltos en BD, importe como texto) y la inserta como anexo al pase (método virtual `0x34` en `0x44ca4`). Si falla: `'El registro anexo al pase a la cuenta (<cuenta>centro: <centro>) no pudo ser importado.'`

### 2.6 Formato de las claves ERP (para que el sistema externo las genere igual)

Las funciones de la BD que **exportan** a formato ERP definen el formato que la importación espera:

- **Cuenta:** `dbo.FormateaCtaERP` — toma la clave sin guiones y la parte según la máscara del clasificador, uniendo los segmentos con `-` (p. ej. `7000020` → `700-0020`). La importación hace el camino inverso (quita todos los `-`).
- **Centro:** `dbo.FormateaCtroERP` — igual, con la máscara de `cos_clasificador` (p. ej. `002`).
- **Subelemento:** `dbo.SubelementoERP` — `partida-elemento-subelemento` (tres partes con `-`).
- Las funciones `FormateaCtaERP` / `FormateaCtroERP` / `SubelementoERP` **no** aparecen como strings en `ContabVistas.ocx`: la importación no las llama; solo comparte el formato con la exportación.

---

## 3. Validaciones y reglas de negocio

1. **Período:** la fecha debe caer en un período que **exista** (`'No existe período para la fecha que se está importando .'` — nótese el espacio antes del punto) y que sea el **período actual de contabilidad** (`'La fecha a importar no se encuentra en el período actual de contabilidad.'`). Con `<cierre>SI</cierre>` la resolución del período toma otra vía (primero intenta un período de cierre, `0x43f4a–0x43fd8`); la semántica exacta del cierre no quedó totalmente determinada (unknown nº 4).
2. **Duplicados:** la descripción resultante (§4) no puede repetirse en el mismo período: hay un conteo previo (`0x4b3a4`, con diálogo al usuario) y un chequeo duro (`0x3fa58`): `'Ya existe un comprobante con esa descripción para ese período.'` Reimportar el mismo fichero es rechazado.
3. **Consecutividad / estado:** el comprobante importado entra por la vía normal de comprobantes (se asienta después, con la consecutividad estricta habitual). Un comprobante asentado no se modifica ni se elimina (solo rectificación), igual que los manuales.
4. **Un comprobante por fichero:** el bucle de la función `0x45d00` procesa **solo la primera** `<unidad>` (`esi = 1`, sin modificación dentro del bucle; `dec esi; jne` en `0x468a7`). Un fichero = un comprobante = una unidad. Si el fichero trae más de una `<unidad>`, las demás se **ignoran en silencio** (no es error). El plural de `'Reporte de unidades importadas'` viene de importar varios ficheros en una sesión.
5. **Un solo `<comprobantes>`:** `0x17ce8` devuelve el **primer** hijo con ese nombre; si hubiera varios, solo se lee el primero.
6. **Sin cuentas inexistentes:** cada cuenta, centro y subelemento debe existir en la BD receptora; si no, la importación de ese comprobante falla con los errores de §2.3/§2.4.
7. **El fichero se elige por diálogo** (`TOpenDialog`, filtro `*.xml`); el título es `'Seleccione los comprobantes a importar'` (en plural, sugiere multiselección, no verificado si está activada).

---

## 4. Descripción que queda en el comprobante importado

El importador **no** guarda la `<descripcion>` tal cual; construye:

```
Importado (<subsistema>) <descripcion>-importación no.<n>
```

o, sin subsistema, `Importado <descripcion>-importación no.<n>`.

- Prefijo `'Importado ('` (string `0x3e9b8`) y sufijo `'-importación no.'` (string `0x41e24`).
- `<n>` es un correlativo de importación (el cálculo exacto no quedó totalmente resuelto; ver unknown nº 5). Es el que hace única la descripción y el que bloquea la reimportación (§3.2).
- El log de la sesión anota por comprobante: `'Importó comprobante agregado: <n> del período <período>'` y `'En la unidad "<unidad>" se importó un comprobante de agregación. '`, y cierra con `'Reporte de unidades importadas'` y `'Reporte de elementos agregados'`.

---

## 5. El importe: lo que hay que saber (¡leer antes de generar!)

- **El pase:** `<importe>` se convierte con `StrToCurr` (`0x11750`, confirmado por la IAT) a `Currency` (entero de 64 bits escalado por 10^4). **Los centavos NO se pierden**: un importe `1234.56` (o `1234,56`, según el locale) llega íntegro a la BD. La conversión trunca a 4 decimales (más que suficiente para moneda).
- **Separador decimal (caveat real):** `StrToCurr` usa el **separador decimal del Windows donde se ejecuta la importación**. En un Windows con configuración regional cubana (`es-CU`) ese separador es normalmente la **coma** (`,`). Si el sistema externo escribe `1234.56` con punto y el Windows espera coma, la conversión falla y la importación aborta. **Primera prueba: importar un comprobante de un solo pase con importe `100,50` y otro con `100.50`, y comprobar cuál de los dos queda con el importe correcto.** No hay preprocesado del importe en el código (los `StringReplace` de la función son solo para quitar `-` de cuenta y centro).
- **El gasto:** su `<importe>` **no** se convierte en el importador; viaja como texto dentro de la cadena `centro,subelemento,importe` del anexo. Usar el mismo formato decimal que en el pase.
- **Signo:** el código no invierte ni valida el signo; el lado (Debe/Haber) lo determina la cuenta y el importe tal como viene (un importe negativo en el XML llegaría negativo; no se verificó cómo lo interpreta la inserción del pase — unknown nº 6).

---

## 6. Ejemplo XML

Fragmento con los dos elementos de nivel superior que el importador lee del documento (ver §7 sobre la raíz). Valores de ejemplo coherentes con R y V (centro `002` SERVICIOS, cuenta `700-0020`, moneda `CUP`): cambiar la fecha por una del **período actual** antes de importar.

```xml
<?xml version="1.0" encoding="UTF-8"?>
<agregacion>
  <tipo>Operaciones</tipo>
</agregacion>
<comprobantes>
  <unidad>001</unidad>
  <fecha>2026-11-12</fecha>
  <cierre>NO</cierre>
  <subsistema>CONTABILIDAD</subsistema>
  <moneda>CUP</moneda>
  <descripcion>Servicios de instalaciones eléctricas noviembre 2026</descripcion>
  <pases>
    <pase>
      <cuenta>700-0020</cuenta>
      <importe>150000,00</importe>
      <gastos>
        <gasto>
          <centro_costo>002</centro_costo>
          <importe>150000,00</importe>
          <elemento_gasto>001-0001-00001</elemento_gasto>
        </gasto>
      </gastos>
    </pase>
    <pase>
      <cuenta>183-0001</cuenta>
      <importe>150000,00</importe>
      <gastos/>
    </pase>
  </pases>
</comprobantes>
```

Notas sobre el ejemplo:

- `<unidad>001</unidad>`: sustituir `001` por la **clave exacta de la unidad emisora** configurada en Agregación del Versat receptor.
- `<elemento_gasto>001-0001-00001</elemento_gasto>`: sustituir por un subelemento real (`partida-elemento-subelemento` existente en `cos_subelementogasto` del receptor).
- El segundo pase muestra el caso sin gastos: `<gastos/>` **vacío pero presente** (el pase debe tener exactamente 3 hijos).
- Los importes del ejemplo usan **coma** decimal; ajustar al separador del Windows receptor según §5.
- El nombre de etiqueta de `<pase>` y `<gasto>` no se valida (se accede por índice); se usa `<pase>`/`<gasto>` por convención.
- El orden de los hijos dentro de cada elemento **no** importa (se buscan por nombre), salvo que cada pase/gasto tenga exactamente 3 hijos.

---

## 7. Unknowns (qué no quedó demostrado y qué lo desbloquearía)

1. **Raíz del documento (el más importante).** El importador busca `<agregacion>` y `<comprobantes>` como hijos directos del documento (`0x45f46`, `0x45fa8`, `0x43e52`, todos vía `doc+0x28 → 0x17a98 → 0x17ce8`). Un XML estándar de una sola raíz no puede tener dos hijos directos del documento; por tanto el fichero real es, o bien un **fragmento con dos elementos de nivel superior** (lo que pone el ejemplo de §6), o bien el parser `TXMLVersat` desenvuelve una raíz (en cuyo caso el ejemplo seguiría funcionando si la raíz se ignora, pero no hay evidencia de ese desenvolvimiento). **Desbloqueo:** probar el ejemplo de §6 tal cual; si el importador responde `Error en el formato del archivo.` o `El fichero que está tratando de importar no corresponde a una exportación de operaciones.`, probar la variante envuelta en una raíz neutra (`<versat>…</versat>`) y, si tampoco funciona, pedir al proveedor del ERP externo un XML de ejemplo real.
2. **Separador decimal del importe** (§5): depende del locale del Windows receptor. Desbloqueo: la prueba de `100,50` vs `100.50` descrita en §5.
3. **Traducción de cuenta (`0x4a490`) y lookups de centro (`0x4a954`) y subelemento (`0x4aec0`):** son rutinas ADO/COM; el SQL exacto que ejecutan no se recuperó estáticamente. Se sabe que devuelven la clave canónica (y que el log `' La cuenta: <orig> se importó como:<trad>'` aparece cuando difiere), pero no si existe una tabla de equivalencias ERP↔Versat. Desbloqueo: importar una cuenta que no exista y una que exista con formato ERP, y leer los mensajes; o trazar las consultas SQL en el servidor en el momento de la importación.
4. **Semántica exacta de `<cierre>SI</cierre>`:** cambia la resolución del período (`0x43f4a–0x43fd8`: intenta primero un período de cierre vía método virtual `0x40`), pero el chequeo final contra el período actual sigue aplicándose en el camino leído. Desbloqueo: probar un comprobante de cierre con fecha del período de cierre.
5. **Cálculo de `<n>` en `'-importación no.<n>'`:** el sufijo se genera en el importador; no se resolvió si `<n>` es el conteo de comprobantes ya importados con esa descripción o un correlativo de sesión. Desbloqueo: importar dos veces el mismo fichero (la segunda debe fallar por duplicado) y leer la descripción resultante del primero.
6. **Importes negativos y lado Debe/Haber:** el código no trata el signo de forma explícita; no se verificó cómo la inserción del pase (método virtual `0x2c`) interpreta un importe negativo. Desbloqueo: prueba con un pase en negativo.
7. **Multiselección del diálogo:** el título es plural pero no se verificó si el `TOpenDialog` tiene activada la multiselección. No afecta al formato; solo al flujo (un fichero por comprobante en cualquier caso).
8. **El par `'E'` / `' '`** en el bucle de unidades (`0x46047`/`0x4606c`, métodos virtuales `0x1c`/`0x24` del objeto unidad): son marcadores de línea del reporte (`'E'` = error, `' '` = informativa, por el contexto de `'Reporte de unidades importadas'`). Detalle interno del log; no afecta al XML.
9. **Nombre de archivo temporal `.agr`:** tanto la importación de operaciones (`0x45e39–0x45e5e`) como la de saldos (`0x47660`) construyen un nombre temporal `tmp<aleatorio>.agr` en la carpeta Temp de Windows (`0x3bdec`: `Trim('tmp') + IntToStr(RandInt(99999)) + 'agr'`; `0x3bea8`: `GetTempPath` + nombre). No se encontró uso de esa ruta en el código legible de la importación (ni escritura ni borrado); podría ser código muerto heredado de la plantilla de importación o usarse en una zona oscurecida por bytes de datos. No afecta al XML: **el XML se importa directamente, sin pasar por un `.agr`**.

---

## 8. Sección secundaria: el `.agr` y "Importar saldos ERP"

### 8.1 El `.agr` (agregación Versat a Versat) — antecedente, no es el objetivo

- El `.agr` es el fichero de **agregación entre dos Versat** (unidad → consolidador), **encriptado y con checksum**; no es el camino para un sistema externo. No hubo muestra `.agr` (sin permisos) y no se intentó fabricar uno.
- Evidencia en el árbol: `ContabCtrl.ocx` contiene la ruta `\AgregacionContabilidad.agr` (×3) — es el nombre del fichero de agregación que genera la exportación.
- El importador XML **no** lee ni escribe `.agr` para importar el comprobante (ver unknown nº 9): el XML va directo a comprobante. El `.agr` queda como antecedente secundario.
- Precedente: el descifrado de `WITH ENCRYPTION` por RE estática ya fracasó antes (múltiples keystreams); no se reintentó para el `.agr` porque el XML lo hace innecesario.

### 8.2 "Importar saldos ERP" (la otra opción del menú)

- Existe una segunda función de importación, en `0x4754b` (diálogo) y `0x49079` (validación/bucle), con el **mismo diálogo** (`'Seleccione los comprobantes a importar'`, filtro `'Comprobantes (*.xml)|*.xml'` — segunda ocurrencia del string, VMA `0x49fa4`, sin referencia directa en código, probablemente fijada por DFM) y mensaje de progreso `'Importando saldos.'` (VMA `0x48a48`, referenciado en `0x475cd`).
- Valida raíz igual (`'agregacion'` → `'tipo'`), pero exige **`Saldos`** en vez de `Operaciones` (string `0x4a180`, comparado en `0x491ee`); si no: `'El fichero que está tratando de importar no corresponde a una exportación de saldos.'`
- Reutiliza la **misma rutina de importación de comprobante `0x43d80`** (segundo llamador, `0x4943e`) y construye el mismo nombre temporal `.agr`. Su semántica de saldos (qué representan los pases en ese contexto) **no se revirtió**: queda fuera del alcance de este informe. No confundir con `dbo.con_ExportarERP` / `dbo.con_ExportarERPSaldo`, que exportan **saldos** (cuenta/centro/subelemento/Debe/Haber) y son el contraparte de esta importación, no del XML de operaciones.
- La comprobación de **cuenta transitoria** (`'No se ha definido la cuenta transitoria para la importación de los subsistemas.'`, con `INVENTARIOS` / `PLANIFICACION`) vive en otra función (`~0x4233c`, con llamadas a `0x4ccc4`/`0x4cf04`/`0x4cbb8`) que **ni `0x43d80` ni `0x45d00` llaman**: pertenece a otra vía de importación (probablemente la del `.agr`), no a la del XML de operaciones. No se incluye como requisito del XML.

---

## 9. Cómo probar en Windows (pasos)

1. En el Versat receptor, verificar que existe el período actual y que la unidad emisora está configurada en Agregación (anotar su clave exacta para `<unidad>`).
2. Copiar el ejemplo de §6 a un `.xml`, con fecha del período actual, una cuenta/centro/subelemento/moneda reales del receptor, y el importe con el separador decimal del Windows receptor.
3. Contabilidad → Agregación → Importar desde ERP → Importar operaciones ERP → elegir el `.xml`.
4. Si importa: revisar el comprobante creado (descripción `Importado (CONTABILIDAD) …-importación no.<n>`, pases y anexos) y el reporte (`Reporte de unidades importadas`).
5. Si falla con `Error en el formato del archivo.` o con el mensaje de `no corresponde a una exportación de operaciones.`: probar la variante con raíz envolvente y, en paralelo, revisar el separador decimal (§5).
6. Probar la reimportación del mismo fichero: debe fallar por duplicado (`'Ya existe un comprobante con esa descripción para ese período.'`).

## 10. Archivos de trabajo de esta investigación

- Desensamblado completo: `/tmp/cv_code.asm` (268.146 líneas, `objdump -d --no-show-raw-insn` de `ContabVistas.ocx`).
- Función `0x43d80` anotada (strings resueltos): `/tmp/f43d80_annotated.txt` (1.346 líneas).
- Función `0x45d00` anotada: `/tmp/f45d00_annotated.txt`.
- Strings: `/tmp/cv_strings.txt`, `/tmp/cv_strings16.txt`.
- Funciones de formato ERP (BD, descifradas): `~/workspace/goals/versat/bd/procedimientos_descifrados/dbo.FormateaCtaERP.sql`, `dbo.FormateaCtroERP.sql`, `dbo.SubelementoERP.sql`, `dbo.con_ExportarERP.sql`, `dbo.con_ExportarERPSaldo.sql`.
