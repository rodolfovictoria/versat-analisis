# Reportes y controles — R y V Instalaciones Eléctricas

Documento abierto: catálogo de reportes por módulo y controles de cierre
de mes. Se amplía a medida que se validen en el piloto. Versat 2.10,
BD RYV, centro 002 SERVICIOS.

## Por qué personalizados

Los reportes del sistema existen y sirven dentro de cada módulo, pero no
cruzan en una sola vista lo que el cuadre necesita: **por entidad,
proceso (costo en 700), facturado y cobrado**. Por eso se diseñan
reportes personalizados en Configuración → Editor SQL (igual que los de
cuadre que ya tienen), sin tocar los del sistema.

Leyenda: ✅ se puede hacer ya · 🔍 fuente a confirmar en el piloto.

## Reportes por módulo

### Producción

- **Órdenes por cliente** ✅ — Grano: una fila por orden. Muestra número
  de orden, cliente (entidad), tipo servicio, estado (En ejecución,
  Terminada, Cerrada, Cancelada) y fechas. Fuente verificada:
  `prd_Ordenes` + `prd_OrdenCliente` (IdOrden, IdCliente, Facturar) +
  `gen_entidad`.
- **Órdenes pendientes de facturar por cliente** ✅ — Grano: una fila por
  orden. La lógica ya existe en el sistema
  (`prd_TomarOrdenesFacturarCliente`): órdenes en estado facturable, con
  Facturar = 1 y sin factura asociada. Fuente verificada:
  `prd_Ordenes` + `prd_OrdenCliente` + `prd_OrdenesFactura`.
- **Órdenes cerradas y canceladas del mes** ✅ — Grano: una fila por
  orden. Para el control de cierres y cancelaciones del período.

### Inventario

- **Vales sin orden (control de oro)** 🔍 — Grano: una fila por vale.
  Vales de Salida a obra que no citan ningún número de orden: deben ser
  **cero**. Un vale sin orden es un costo huérfano. Campo del número de
  orden en el documento de Inventario: a confirmar en el piloto.
- **Vales por orden** 🔍 — Grano: una fila por vale. Todos los vales de
  una orden, con fecha, almacén y material. Es la traza Inventario →
  orden.
- **Saldos de almacén (183)** ✅ — Grano: una fila por producto/almacén.
  Existencia contable contra física (para el ajuste de inventario).
- **Ajustes y devoluciones del mes** ✅ — Grano: una fila por documento.
  Ajustes de aumento/disminución y devoluciones con su vale de origen.

### Costos y Procesos

- **Saldo 700 por centro y subelemento** — Grano: centro 002 por
  subelemento. El saldo en proceso del mes.
- **699 pendiente de pasar a la 700** — Grano: una fila por vale. Lo
  que Inventario ya movió a la 699 y Costos todavía no llevó a la 700.
- **Gasto por orden y subelemento** — Grano: una fila por orden y
  subelemento. El costo acumulado de cada orden.
- **Órdenes con costo sin facturar** — Grano: una fila por orden.
  Costo acumulado mayor que lo facturado: alerta de subfacturación.

### Facturación

- **Facturado por entidad** ✅ — Grano: una fila por entidad y período.
  Importe facturado, impuestos y cantidad de facturas. Fuente:
  `Fac_Factura` (identidad, fecha, estado) + `gen_entidad`. Columna del
  importe total: a confirmar en el piloto.
- **Facturas por orden** ✅ — Grano: una fila por factura y orden.
  Qué factura cubre cada orden. Fuente verificada:
  `prd_OrdenesFactura` (idfactura, id) + `Fac_Factura`.
- **Facturas anuladas y notas de crédito del mes** ✅ — Grano: una fila
  por documento. Para que lo anulado no se confunda con lo facturado.
- **Pendiente por facturar por entidad** ✅ — Grano: una fila por orden.
  Es el reporte de órdenes pendientes de facturar, agrupado por cliente.

### Finanzas

- **Cobrado por entidad** ✅ — Grano: una fila por entidad y período.
  Cobros aplicados contra facturas.
- **Cuentas por cobrar pendientes por entidad** ✅ — Grano: una fila por
  entidad (y por factura si se quiere el detalle). Facturado menos
  cobrado. Es el saldo que el cliente debe.
- **Anticipos aplicados y pendientes** ✅ — Grano: una fila por cliente.
  Anticipos recibidos, aplicados a facturas y pendientes de aplicar.

### Contabilidad

- **Comprobantes del mes por origen (control cero manual)** ✅ — Grano:
  una fila por comprobante. Tipo Manual/Automático por
  `con_comprobanteoperacion.idsubsistema` (Contabilidad = manual, otro
  subsistema = automático). **Los manuales deben ser cero** (salvo los
  autorizados). Es el control de que el procedimiento se cumple.
- **Comprobantes sin asentar** ✅ — Grano: una fila por comprobante.
  Todo lo que quedó en estado distinto de 5 al cierre: debe explicarse
  antes de cerrar el período.
- **Balance de comprobación y saldos 699/700/810** ✅ — Los saldos del
  mes para el cuadre contable general.

## El cuadre combinado de fin de mes (la vista estrella)

Una fila por **entidad** (y detalle por orden si se quiere), con:

- **En proceso:** costo acumulado en la 700 de sus órdenes abiertas.
- **Facturado:** importe facturado en el período y acumulado ✅.
- **Cobrado:** cobros aplicados ✅.
- **Pendiente por cobrar:** facturado menos cobrado ✅.
- **Pendiente por facturar:** órdenes facturables sin factura ✅.
- **Margen:** facturado menos costo (por orden cerrada).

Con esa vista se responde de un vistazo, por cliente: qué tengo en
proceso, qué facturé, qué me falta por facturar y qué me deben.

## Checklist de cierre de mes (controles, en orden)

1. Vales sin orden: cero.
2. Comprobantes manuales del mes: cero (salvo autorizados).
3. Comprobantes sin asentar: cero o explicados.
4. 699 pendiente: igual a los vales pendientes de Costos (explicable).
5. 700 por orden: cuadra con el gasto por orden.
6. Facturado por entidad: cuadra con Facturación.
7. Cobrado por entidad: cuadra con Finanzas; CxC pendiente explicada.
8. Órdenes abiertas viejas: revisadas (sin cerrar o sin facturar).
9. Órdenes cerradas con costo mayor que lo facturado: revisadas.
10. Balance de comprobación: cuadrado; período listo para cerrar.

## Abierto: por agregar

- Reporte de costo real contra costo estimado por orden (cuando usen
  fichas de costo).
- Reporte de mano de obra por orden (cuando se costee la mano de obra).
- Reporte de antigüedad de CxC por tramos (30/60/90 días).
- Cualquier otro que aparezca en el piloto: se agrega aquí con su módulo,
  su grano y su fuente.

---

*Documento abierto, 2026-11-01. Las fuentes marcadas "verificada" salen
del código del sistema (procedimientos descifrados); las marcadas "a
confirmar" se confirman en el piloto antes de escribir el SQL definitivo.*
