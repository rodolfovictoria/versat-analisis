# Procedimiento: comprobante generado por un sistema externo para la Contabilidad (Versat)

Fecha: 2026-11-12. Caso: R y V Instalaciones Eléctricas. Fuente: Manual de Contabilidad Versat 2.10, §5 (Comprobantes de operaciones) y §11 (Agregación).

## Actualización 2026-11-12 — SÍ existe importación desde un sistema externo (XML)

**La vía principal es ahora la importación ERP por XML** (hallazgo del mismo
día, por capturas del usuario + REA de `ContabVistas.ocx`): Contabilidad →
Agregación → **Importar desde ERP → Importar operaciones ERP**, que lee
ficheros `Comprobantes (*.xml)`. El esquema completo, recuperado del código
lector, y un ejemplo válido están en
`~/workspace/goals/versat/conocimiento/rea/IMPORTAR-ERP-XML.md` (veredicto:
**FACTIBLE con condiciones**: estructura de raíz y separador decimal a
verificar en la primera prueba). El `.agr` no hace falta: el XML se importa
directo. El procedimiento manual de los puntos 2–6 queda como **respaldo**
(si el XML no se puede usar), y la inserción directa en tablas (§7) deja de
ser la vía de automatización: la vía es el XML.

## 1. Punto de partida (antes de la actualización 2026-11-12): en Versat NO existe importación de comprobantes desde sistemas externos

La opción **Importar** de Versat solo acepta archivos `*.agr` de **agregación**,
que son de consolidación entre niveles de Versat (una unidad inferior exporta
sus operaciones resumidas y la unidad superior las importa). El fichero `.agr`
viene **encriptado** y lo genera únicamente Versat (exportación que exige todos
los comprobantes asentados en el período y homogeneidad de clasificadores de
cuentas, centros y sub-elementos). Un sistema externo que no sea Versat **no
puede generar un `.agr` válido**, y no existe importación de TXT, CSV ni ningún
formato plano de comprobantes.

Por tanto, el procedimiento es: **el sistema externo emite una planilla del
comprobante y el operador lo confecciona en Contabilidad**, siguiendo el mismo
ciclo que siguen los comprobantes generados por los demás subsistemas (llegan
en estado OK, pasan a Terminado y luego se asientan).

## 2. Lo que debe entregar el sistema externo (planilla del comprobante)

Cada comprobante que genere el sistema externo debe traer, como mínimo:

| Dato | Regla |
|---|---|
| Fecha del comprobante | Determina el período contable. Debe ser del período actual (solo los del período actual se pueden terminar y asentar). |
| Descripción detallada | Texto completo del hecho económico (qué, quién, según qué documento). Es la descripción que queda en el comprobante y la que usan las consultas de cuadre. |
| Pases (uno por línea) | Por cada pase: **cuenta** con su clave completa hasta el último nivel, **importe** y **lado** (débito o crédito). La suma de débitos debe igualar la suma de créditos. |
| Centro de costo | Obligatorio para las cuentas de gastos (700 y similares): el centro al que se carga el gasto (p. ej. 002 SERVICIOS). |
| Subelemento | Si el gasto lo lleva (p. ej. subelemento del gasto). |
| Documento de origen | Número y tipo del documento externo que respalda el comprobante (factura, obligación, etc.), para la traza. |

**Requisito previo:** todas las cuentas usadas deben existir abiertas hasta su
último nivel en el **Clasificador de Cuentas** y todos los centros deben
existir. Una clave de cuenta o de centro incorrecta es rechazada con
advertencia al capturar; si la cuenta no tiene la apertura necesaria, hay que
crearla antes en el Clasificador.

## 3. Captura en Versat (operador)

1. **Contabilidad → Comprobantes de Operaciones → Nuevo.** Solo se
   confeccionan comprobantes en una **Unidad Contable** (nunca en el Nivel
   Empresarial).
2. Capturar **fecha**, **descripción detallada** y los **pases** a las cuentas
   hasta su último nivel, con su importe.
3. Si la cuenta es de gastos, usar el botón al final de la sección para
   introducir los **centros de costo anexos a la cuenta** (vista de captura
   propia: nuevo pase / eliminar pase / imprimir).
4. Guardar el comprobante.

## 4. Validación (obligatoria, en dos fases)

1. **Validar** (botón Validar o **F4**): suma de control de claves y valores,
   y validación.
2. Si es correcta, el comprobante pasa a **OK**. Si no, el resumen de errores
   queda detallado en la parte inferior: corregir y revalidar hasta que quede
   OK. Un comprobante con errores **no se puede terminar**.

## 5. Estados y asiento

Estados, en orden: **Con Errores → OK → Terminado → Asentado.**

1. **Terminado:** un OK que se declara sin variaciones previstas. OK y
   Terminado aún se pueden abrir, modificar y eliminar.
2. **Asentar Comprobantes:** solo se asientan comprobantes en estado
   **Terminado**. Al asentar se comprueba que **el número anterior ya esté
   asentado**; si no, el sistema emite error. La consecutividad de la
   numeración es de estricto cumplimiento.
3. Se puede asentar uno o varios (consecutivos con Shift, alternos con Ctrl).

**Regla dura:** un comprobante **Asentado no se puede modificar ni eliminar**.
Cualquier cambio posterior se hace emitiendo otro **comprobante de
rectificación** (reversión espejo + comprobante correcto). Si al revisar el
comprobante se detectan errores antes de asentar, se corrige en el sistema de
origen y se genera un comprobante nuevo.

## 6. Verificación

Tras asentar, comprobar el pase en el **submayor** de la cuenta (y en los
saldos) y que el comprobante aparezca en el período correcto. En saldos y
submayores existe la opción de incluir comprobantes OK para una situación más
actualizada, aunque por defecto solo cuentan los asentados.

## 7. Si el volumen es alto: automatización (NO soportada, solo a estudiar)

La única vía técnica de automatización sería la inserción directa en las
tablas (`con_comprobanteoperacion`, `con_comprobante`, `con_pase`,
`con_registroanexo`, `cos_pasecentro`, `cos_pasesubelemento`), pero **no es un
procedimiento soportado**: la numeración consecutiva, los estados y el vuelco
a saldos los gestiona la aplicación, y una inserción incorrecta rompe la
consecutividad y el proceso de asentar. No se hace sin estudiar antes el
mecanismo exacto de numeración y de asentar (`con_AsentarCMPPeriodo`). Si el
volumen lo justifica, se estudia ese camino aparte; mientras tanto, el
procedimiento vigente es el de los puntos 2–6.
