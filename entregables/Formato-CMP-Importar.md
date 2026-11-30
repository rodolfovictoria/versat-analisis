# Formato `.cmp` de comprobantes — importar y exportar (solución guardada)

**Fecha:** 2026-11-12. **Estado:** guardado para otro momento, por pedido de Rodolfo.
**Fuente:** fichero de tierra `~/workspace/user/files/comprob1.cmp` (exportado por el
usuario) + REA de `ContabVistas.ocx` (informe completo en
`~/workspace/goals/versat/conocimiento/rea/EXPORTAR-OPERACION.md`).

## Qué es

El `.cmp` es el **formato nativo de intercambio de comprobantes entre instalaciones
Versat** (exportar aquí, importar allí). No es un formato para un sistema distinto:
el otro sistema no lo lee salvo que lo implemente. Para un sistema no-Versat la vía
sigue siendo el XML (`Exportar-Comprobantes-XML.sql`).

- **Exportar:** desde las vistas de comprobantes, clase `TExportImportComp`
  (`ContabVistas.ocx`, escritor `0x3cca4`, conductor `0x3ebac`). Solo comprobantes
  **asentados** (estado 5). Se elige una **carpeta** (`Localización para exportar
  archivos *.cmp`); se genera **un fichero por comprobante**: `comprob<numero>.cmp`.
- **Importar:** el mismo componente, diálogo `Seleccione los comprobantes a importar`,
  filtro `Comprobantes (*.cmp)|*.cmp`.

## Formato (verificado línea por línea contra `comprob1.cmp`)

Texto plano, codificación Windows-1252, líneas terminadas en CRLF, un comprobante
por fichero:

```
Cierre=NO
Numero=1
Descrip=Obligación Aportes al Presupuesto-... (número: 1 unidad: 001)
Fecha=31/10/2026
Unidad=001
Subsistema=Finanzas
SumaClaves=1275.43...
Debitos=105016.27
Creditos=105016.27
Comentario=
[Pases]
8350003,105016.27
4400040,-105016.27
```

| Línea | Contenido |
|---|---|
| `Cierre=` | `SI` o `NO` (período de cierre o no) |
| `Numero=` | Número del comprobante |
| `Descrip=` | Descripción + ` (número: <n> unidad: <u>)` al final |
| `Fecha=` | `dd/mm/aaaa` (formato corto regional) |
| `Unidad=` | Clave de la unidad |
| `Subsistema=` | Nombre del subsistema |
| `SumaClaves=` | Suma de control (ver abajo); el escritor la copia tal cual de `con_comprobante.sumaclave` |
| `Debitos=` / `Creditos=` | Totales del comprobante |
| `Comentario=` | Comentario (puede ir vacío) |
| `[Pases]` | Sección de pases; una línea por pase: `<cuenta>,<importe>` — cuenta **sin guiones**, importe con **punto** decimal y **signo** (positivo = débito, negativo = crédito) |
| Nunca lleva | Moneda ni tasa |

### `SumaClaves`: suma de control

La calcula `dbo.con_comprobante_sumactrl` al asentar: por cada segmento de la máscara
del formato de cuentas (`gen_mascara`), suma los valores numéricos de ese segmento en
las claves de **todas** las cuentas de los pases, y concatena los resultados con el
separador del formato (`.`), un separador después de cada segmento, incluido el último.
Ejemplo verificado: cuentas `8350003` y `4400040` → segmento 1: `835+440=1275`;
segmento 2: `0003+0040=43`; segmentos 3 y 4 vacíos → `1275.43...`. Al importar, el
receptor puede recalcularla y verificar que las cuentas llegaron intactas. La misma
suma cubre los gastos (centro + subelemento) cuando el comprobante lleva análisis.

### Variante CON análisis (centro / subelemento) — forma corta, verificada

La casilla **"Exportar comprobantes sin 'Análisis' de la Unidad"** es el campo
`con_configcomp.expsinanal` por unidad (configuración de Contabilidad).
**Desmarcada** (`expsinanal = 0`) exporta CON análisis: tras cada pase con anexos,
un bloque `( … )` con una línea por anexo y una línea en blanco antes del `)`.

La línea del anexo tiene **tres campos**: `centro,subelemento,importe` — p. ej.
`002,110113,20000`, donde `110113` es el código único del subelemento
(`cos_subelementogasto.codigo`). **Verificado con fichero real** (`comprob260.cmp`,
comprobante 260) y **confirmado por la prueba de importación del 2026-11-13**.

**Forma larga REFUTADA:** la hipótesis de escribir la clave desglosada en cinco
campos (`002,001,0001,00001,85000`: centro, partida, elemento, subelemento,
importe) fue rechazada por el importador al probar el ejemplo: `No se pudo
importar el archivo comprob-ejemplo (1).cmp` / `El registro anexo al pase a la
Cuenta (7000020) no pudo ser importado.` / `Error en pase al centro (002,001)` /
`'0001,00001,85000' is not a valid floating point value`. El parser no acepta
cinco campos: toma `002,001` como centro y el resto como importe, y falla. El
ejemplo descargable `comprob-ejemplo.cmp` usa la forma corta.

Con varios anexos en un pase, una línea por anexo dentro del mismo bloque; los
importes de los anexos suman el importe del pase.

Ojo: el separador de `SumaClaves` es el de `gen_formato.separador` y **puede variar**:
en `comprob260.cmp` (mayo 2026) es `*` (`1399*40***`) y en `comprob1.cmp` (octubre
2026) es `.` (`1275.43...`); usar el vigente al generar el fichero.

## El parser de importación (lo que acepta al leer un `.cmp`)

Reconoce por comparación de líneas: `[Pases]`, `pase`, `anexo`, `'('`, `')'`, `','`,
`' : '`. Acepta además una sección **`[Subsistemas]`** que el escritor **nunca emite**
(para ficheros de otras procedencias o versiones anteriores); su semántica no está
documentada.

## Para generar un `.cmp` a mano (importar en Versat)

1. Construir el fichero con la cabecera y los pases según el formato de arriba.
2. Si el comprobante lleva centro/subelemento, incluir los bloques `( … )` (opción
   desmarcada) — o dejar el `.cmp` sin análisis si el receptor no lo necesita.
3. Incluir `SumaClaves` calculada con la fórmula de arriba (es la suma de control;
   el receptor la verifica).
4. Importar en el receptor con el filtro `Comprobantes (*.cmp)|*.cmp`.

## Pendientes (sin verificar)

- **Composición de la línea del anexo**: tres campos, `centro,subelemento,importe`
  (`002,110113,20000`), verificada con `comprob260.cmp` y confirmada por la prueba
  de importación del 2026-11-13. La forma larga de cinco campos
  (`002,001,0001,00001,85000`) quedó **refutada**: el importador la rechazó
  (`'0001,00001,85000' is not a valid floating point value`). El ejemplo
  `comprob-ejemplo.cmp` usa la forma corta.
- Si el importador **valida** `SumaClaves` o solo la guarda.
- El estado en que entra el comprobante importado (el manual indica que los
  comprobantes de otros subsistemas llegan en estado OK; para el `.cmp` no quedó
  verificado en código).
- Comportamiento con comprobantes no asentados en la lista de exportación (el
  escritor devuelve texto vacío si `estado != 5`).
