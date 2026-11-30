# Procedimiento de operación integrada — R y V Instalaciones Eléctricas

**Objetivo: cero asientos manuales en Contabilidad.** Todo asiento nace de un
documento de un módulo. Versat 2.10, BD RYV.

## 1. Decisiones base (tomadas, no se discuten en cada operación)

- **Centro de costo único: 002 SERVICIOS.** El 003 PROYECTOS no se usa en el
  flujo nuevo; queda solo con el histórico ya registrado. No se borra.
- **Llave de traza: el número de orden de producción.** Cada trabajo
  (cada casa, cada instalación) es una orden de producción tipo **servicio**
  en el módulo Producción. Todos los documentos de ese trabajo citan ese
  número. Esa es la llave que une Inventario → Costos → Facturación →
  Finanzas. No se usa la descripción como llave (eso era el remedio del
  flujo viejo).
- **La 699 sigue existiendo** como puente Inventario → Costos, por diseño.
  No es un problema; es el camino del material hacia la 700.
- **Nada se teclea en Contabilidad.** Si un asiento no nació de un documento
  de módulo, no se hace. Los errores se corrigen en el módulo que los
  originó (ver §4).

## 2. El flujo detallado por módulo (una instalación, de punta a punta)

### Módulo Producción

1. **Crear la orden.** Tipo servicio, cliente (entidad), descripción del
   trabajo (la casa), centro 002, fecha. Al guardarla sale el **número de
   orden**. Ese número es la llave de todo lo que sigue. La orden solo
   recibe gastos mientras está en ejecución.

### Módulo Inventario

2. **Comprar.** Si los materiales no están, entrada al almacén por compra.
   Asiento automático: 183 contra proveedor.
3. **Sacar a obra.** Vale de Salida **citando el número de orden**. Asiento
   automático a la 699 transitoria. **Regla de oro: si el vale no cita la
   orden, los materiales NO entran a la orden** y el costo queda huérfano.
   Verificarlo antes de seguir.

### Módulo Costos y Procesos

4. **Registrar el costo.** El gasto queda en la orden: 700, centro 002,
   subelemento del material. Mano de obra, si se costea en esta fase, se
   registra a la orden como mano de obra manual (no por Nóminas todavía).
5. **Cerrar la orden.** Al terminar el trabajo, se cierra la orden y se
   ajusta su costo: el costo acumulado de la 700 pasa al costo de ventas
   810. (En órdenes de servicio no hay pestaña de "producción terminada":
   el cierre es por ajuste de la orden.)

### Módulo Facturación

6. **Facturar.** Factura al cliente **citando el número de orden**. Asiento
   automático: cuenta por cobrar contra ingreso más impuestos. Se puede
   facturar aunque el costo esté pendiente: la venta no depende del costo.

### Módulo Finanzas

7. **Cobrar.** Cobro aplicado contra esa factura. Asiento automático: banco
   contra cuenta por cobrar.

### Módulo Contabilidad

8. **Cerrar el mes.** Asentar los comprobantes automáticos (Inventario,
   Costos, Facturación, Finanzas), revisar los controles del documento de
   Control y cerrar el período. Nada tecleado.

## 3. La traza, en una línea

Orden (cliente + trabajo) → vales que la citan → gasto en 700 (centro 002)
→ factura que la cita → cobro contra la factura → cierre de la orden a
810. Desde cualquier asiento se camina hacia atrás hasta la orden, y desde
la orden se camina hacia adelante hasta el cobro.

## 4. Excepciones del día a día (así se resuelven, sin asiento manual)

**Regla general (vale para todas):** todo error se corrige **en el módulo
que lo originó**, con el documento que el sistema prevé para eso. **Nunca**
con un asiento manual en Contabilidad y **nunca borrando** un documento:
se anula, se ajusta o se revierte, y queda rastro. Cada documento de
excepción cita el número de orden cuando afecta a un trabajo, igual que el
flujo normal.

### 4.1 Devolución de materiales a almacén

**Cuándo:** sobraron materiales de una obra y vuelven al almacén, o se
devolvió una compra al proveedor. **Módulo:** Inventario.

**Pasos:** Vale de Entrada por devolución, citando el **número de orden**
y el **vale de origen** (el sistema lo pide). Verificar que la devolución
quedó asociada a la misma orden del vale original.

**Qué contabiliza (automático):** revierte el movimiento: el material
vuelve al almacén (183) y se descuenta de la 699 transitoria; la reversión
del gasto en la orden (700) corre por Costos.

**Qué NO hacer:** no hacer un Vale de Salida negativo ni un asiento
manual para "quitar" el material.

### 4.2 Factura con error

**Cuándo:** la factura salió con importe, cliente, concepto o impuesto
mal. **Módulo:** Facturación.

**Pasos:** si todavía no se entregó ni se cobró: **anular/cancelar la
factura** y emitirla de nuevo, citando la orden. Si ya se entregó o se
cobró parcial: **nota de crédito** por el importe del error, y factura
nueva correcta (o nota de crédito total + factura nueva, si el error lo
exige).

**Qué contabiliza (automático):** la anulación o la nota de crédito
revierte la cuenta por cobrar, el ingreso y el impuesto en la misma
proporción. El cobro, si lo hubo, se reaplica a la factura correcta.

**Qué NO hacer:** no corregir el comprobante contable de la factura a
mano ni hacer un asiento manual de reversión en Contabilidad.

### 4.3 Vale con error

**Cuándo:** un Vale de Salida o de Entrada quedó con material, cantidad,
almacén u orden mal citados. **Módulo:** Inventario.

**Pasos:** si todavía no está confirmado/asentado: corregirlo o anularlo
y rehacerlo bien, citando la orden correcta. Si ya está confirmado:
**documento de ajuste asociado** al documento con el error de anotación
(el sistema liga el ajuste al documento original). Nunca se borra el vale.

**Qué contabiliza (automático):** el ajuste revierte el movimiento errado
y registra el correcto, por la misma vía (699 y almacén). Si el vale ya
había alimentado un gasto, el ajuste del costo en la orden corre por
Costos.

**Qué NO hacer:** no tocar el vale a mano una vez confirmado, no borrarlo
y no compensarlo con un asiento manual.

### 4.4 Faltantes y sobrantes

**Cuándo:** el conteo físico no coincide con el sistema. **Módulo:**
Inventario (ajuste de inventario físico).

**Pasos:** conteo físico y comparación; documento de ajuste: **de
aumento** si sobra (diferencia positiva) o **de disminución** si falta
(negativa). Si afecta a un trabajo, el ajuste cita la orden.

**Qué contabiliza (automático):** el ajuste regulariza el almacén (183)
contra la cuenta de diferencia que tenga configurada el concepto de
ajuste. Si afecta el costo de una orden, ese efecto corre por Costos.

**Qué NO hacer:** no ajustar con un Vale de Salida/Entrada común (esos
son movimientos reales, no diferencias de conteo) ni con asientos
manuales.

### 4.5 Gasto directo sin almacén

**Cuándo:** un servicio de un tercero para la obra (alquiler, flete,
subcontrato) que no pasa por el almacén. **Módulo:** Costos y Procesos.

**Pasos:** registrar el gasto en Costos contra la **orden** del trabajo,
con centro 002 y su subelemento. El documento de respaldo (factura del
tercero) se archiva con el número de orden como referencia.

**Qué contabiliza (automático):** el gasto entra a la 700 de la orden y
sigue el mismo camino que el material: cierre de la orden a la 810.

**Qué NO hacer:** no registrarlo como gasto general sin orden (se pierde
la traza del trabajo) ni con asiento manual en Contabilidad.

### 4.6 Anticipo del cliente

**Cuándo:** el cliente paga por adelantado, antes de la factura final.
**Módulos:** Finanzas / Facturación.

**Pasos:** registrar el anticipo (queda como anticipo, **no** como
ingreso). Al emitir la factura final (citando la orden), aplicar el
anticipo contra ella: la cuenta por cobrar queda por el saldo pendiente.

**Qué contabiliza (automático):** el anticipo entra como pasivo a favor
del cliente; al aplicarlo se descuenta de la cuenta por cobrar de la
factura. El ingreso se reconoce solo con la factura, no con el anticipo.

**Qué NO hacer:** no registrar el anticipo como ingreso ni descontarlo
con un asiento manual.

### 4.7 Órdenes canceladas

**Cuándo:** un trabajo se cancela y no se va a ejecutar o no se va a
terminar. **Módulo:** Producción.

**Pasos:**
1. Cancelar la orden en Producción. La orden cancelada **se conserva**
   para trazabilidad: no se borra.
2. Una orden cancelada ya no recibe más gastos.
3. Los gastos ya registrados **no se revierten en general**: el material
   ya instalado o consumido no vuelve solo. Solo se revierte lo que el
   cliente devuelva físicamente, total o parcialmente (ver §4.1): Vale de
   Entrada por devolución citando la orden, y esa parte sí descuenta el
   gasto de la orden.
4. El resto no recuperado es **pérdida de la empresa**: se liquida por la
   vía del ajuste de la orden, a la cuenta de pérdida que se define en la
   configuración del ajuste (Producción → Sistema → Configuración →
   Ajuste al Costo). No se borra, no se deja colgando en la 700 y no se
   "revierte" como si no hubiera ocurrido.

**Qué contabiliza (automático):** la cancelación detiene la orden y el
ajuste liquida su saldo: lo devuelto vuelve al almacén y lo no recuperado
va a pérdida.

**Qué NO hacer:** no borrar la orden, no seguir cargándole vales y no
saldarla con un asiento manual.

#### Caso especial: el cliente cancela pero paga todo lo pendiente

Esto **no** es una cancelación: es un **cierre anticipado**. La orden no
se cancela, se cierra antes de tiempo, porque el trabajo hecho se cobra:

1. No se cargan más gastos a la orden.
2. Se emite la factura final por lo pendiente de facturar (si lo hay),
   citando la orden.
3. Se cierra la orden: su costo acumulado pasa a la 810.
4. Se cobra lo pendiente en Finanzas contra esa factura.

Y listo: orden cerrada, costo liquidado y cobro completo. La cancelación
pura (sin pago) es otro caso: ahí el costo queda a pérdida (ver arriba).

## 5. Casuística de cierre de órdenes

Estados de una orden: En edición → En ejecución (recibe gastos) →
Terminada (ya no recibe gastos, salvo indirectos) → Cerrada (puede
ajustarse) → o Cancelada (desde En ejecución o Terminada; se conserva,
no recibe más gastos).

| # | Caso | Costo (700) | Facturación | Cobro | Estado final |
|---|------|-------------|-------------|-------|--------------|
| 1 | Cierre total normal | → 810 | Completa | Completo | Cerrada |
| 2 | Cierre anticipado con pago total | → 810 | Factura final | Completo | Cerrada |
| 3 | Facturación parcial (avance) | Sigue en 700 | Parcial | Parcial o pendiente | En ejecución |
| 4 | Cobro parcial (abonos) | → 810 | Completa | Parcial | Cerrada + CxC abierta |
| 5 | Cancelación sin pago, devolución total | Revierte lo devuelto | Ninguna | Ninguno | Cancelada |
| 6 | Cancelación sin pago, devolución parcial | Revierte lo devuelto, resto → pérdida | Ninguna | Ninguno | Cancelada |
| 7 | Cancelación sin pago, sin devolución | Todo → pérdida | Ninguna | Ninguno | Cancelada |
| 8 | Cierre con margen negativo | → 810 (completo) | Completa pero menor que el costo | Según cobro | Cerrada (margen negativo) |
| 9 | Trabajo en curso a fin de mes (sin cierre) | Queda en 700 | Según avance | Según cobro | En ejecución |
| 10 | Cierre/ajuste con error | Se revierte el ajuste y se rehace | Según caso | Según caso | Según caso |

Notas de los casos que más confunden:

- **Caso 3 (avance):** el trabajo sigue en curso y se factura por partes;
  la orden sigue En ejecución y el costo sigue acumulando. Al terminar,
  factura de saldo y cierre a la 810.
- **Caso 4 (abonos):** la orden **sí se puede cerrar** aunque quede CxC
  pendiente: el cierre del costo no depende del cobro. Orden cerrada no
  es lo mismo que cobrado.
- **Caso 5 (devolución total):** revierte lo devuelto, pero otros gastos
  ya consumidos (mano de obra, servicios) van a pérdida (casos 6/7).
- **Caso 8 (margen negativo):** el costo pasa completo a la 810; la
  pérdida es margen negativo (ingreso < costo), no una cuenta separada.
  Distinto del caso 7, donde no hubo venta.
- **Caso 9 (en curso a fin de mes):** el saldo queda en la 700. No es
  pérdida ni es cierre: el cierre de mes no obliga a cerrar órdenes.
- **Caso 10 (ajuste con error):** un ajuste mal hecho **no se edita**: se
  revierte desde Ajustes Realizados y se vuelve a ajustar.

## 6. Controles antes de cerrar el mes (resumen)

El detalle y los reportes están en el documento de Control. Resumen:

- Vales sin número de orden: deben ser cero.
- Comprobantes manuales del mes: cero (salvo autorizados).
- Comprobantes sin asentar: cero o explicados.
- 699 pendiente: igual a los vales pendientes de pasar a la 700.
- 700 por orden: cuadra con el gasto por orden.
- Facturado por entidad: cuadra con Facturación.
- Cobrado por entidad: cuadra con Finanzas; CxC pendiente explicada.
- Órdenes abiertas viejas: revisadas.
- Órdenes cerradas con costo mayor que lo facturado: revisadas.
- Balance de comprobación: cuadrado; período listo para cerrar.

## 7. Arranque (cómo se pone en marcha)

- **Fecha de corte:** inicio de un mes limpio, a definir. Lo histórico
  (002 y 003) no se toca; el flujo nuevo corre desde la fecha de corte.
- **Piloto:** configuración del documento de Configuración (una sola
  vez) + una orden piloto con un trabajo real corriendo todos los pasos
  (orden, vales citando la orden, costo, cierre a la 810, factura, cobro,
  cierre de mes). Se verifica cada paso contra los reportes de Control.
- **Después del piloto:** se replica el mismo guion en todos los
  trabajos. El procedimiento no cambia por trabajo; cambia solo la orden.

---

*Documento de trabajo, 2026-11-01. Base: manuales Versat 2.10, base de
conocimiento yhd.cu y análisis del código del sistema (procedimientos
descifrados). La llave de traza (número de orden citado en el documento de
Inventarios) está documentada en el manual de Producción.*
