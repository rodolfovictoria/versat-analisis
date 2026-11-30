# Operaciones por módulo — R y V Instalaciones Eléctricas

Catálogo general: qué operaciones permite cada módulo, con qué
documento/concepto y qué contabiliza. No es el procedimiento del día a
día (ese está en el documento de Procedimiento): aquí está todo lo que
el módulo puede hacer, y marcado si R y V lo usa en su flujo o no.

Versat 2.10, BD RYV. Leyenda: ✅ se usa en el flujo R y V · ⛔ no se usa
en el flujo R y V · ◐ solo en casos concretos.

## Producción

Las órdenes son el concepto central, para bienes y servicios. Estados:
En edición → En ejecución (recibe gastos) → Terminada (ya no recibe
gastos, salvo indirectos) → Cerrada (puede ajustarse) → o Cancelada
(desde En ejecución o Terminada; se conserva, no se borra).

| Operación | Qué hace | Uso R y V |
|---|---|---|
| Crear orden de servicio | Abre el trabajo: cliente, descripción, centro 002, fechas. Da el número de orden, llave de toda la traza | ✅ |
| Crear orden de producto (bien) | Igual, para fabricar un bien. Tiene pestaña de producción terminada | ⛔ (R y V hace servicios) |
| Orden interna | Orden para trabajos propios, no para un cliente | ◐ solo si hay trabajo interno |
| Ficha/plantilla de costo | Costos estimados por producto/servicio que se copian a la orden | ◐ opcional, se puede agregar después |
| Traspaso a producción terminada | Pasa el bien terminado al almacén (solo bienes) | ⛔ (servicios no tienen esta pestaña) |
| Ajuste al costo por órdenes | Liquida el costo de la orden cerrada: a la 810, o a la cuenta de pérdida si se canceló sin pago | ✅ |
| Reversión de ajuste | Revierte un ajuste mal hecho; no se edita, se revierte y se rehace | ◐ si hay error en el ajuste |
| Cancelar orden | Detiene un trabajo que no se termina; se conserva para traza | ✅ (ver excepciones) |
| Historial de la orden | Sucesos de la orden (cambios de cantidad, etc.) | ✅ consulta |

## Inventario

**Principio:** el concepto es el codificador más importante; por él pasan
todas las operaciones, mínimo un concepto por cada tipo de documento, y
cada concepto lleva sus cuentas configuradas. Al crear un documento, lo
primero que pide es el concepto, y el sistema propone las cuentas.
Elegir el concepto ES elegir la contabilización.

| Operación | Concepto / vía | Qué contabiliza (automático) | Uso R y V |
|---|---|---|---|
| Entrada por compra | Entrada por compra | 183 contra proveedor | ✅ |
| Vale de Salida a producción | Salida a producción (distinto del 2100), citando el número de orden | 699 (puente a la 700 por Costos) | ✅ |
| Vale de Entrada por devolución de obra | Entrada por devolución, citando orden y vale de origen | Vuelve a 183, baja la 699; Costos revierte esa parte de la 700 | ✅ |
| Ajuste de aumento | Ajuste por aumento | 183 contra cuenta de diferencia | ✅ (conteo) |
| Ajuste de disminución | Ajuste por disminución | 183 contra cuenta de diferencia | ✅ (conteo) |
| Devolución al proveedor | Salida por devolución a proveedor | Revierte la compra (sale del almacén) | ◐ si ocurre |
| Transferencia entre almacenes | Transferencia | Mueve entre almacenes, sin efecto en cuentas | ⛔ hoy un solo almacén |
| Venta directa de mercancía | 2100 Ventas a Clientes | 699\*0010 contra 183; el ingreso va por la factura | ◐ solo venta directa real |
| Salida a producción con 2100 | 2100 usado para obra | 699\*0010 sin orden ni traza | ⛔ **en desuso para instalaciones** |
| Duplicar documento | Copia cambiando el concepto | Según el concepto nuevo | ◐ útil si entró por concepto errado |
| Asociar ajuste a documento | Liga el ajuste al documento original con error | Revierte el movimiento errado y registra el correcto | ✅ (vale con error) |
| Inventario físico (conteo) | Conteo + ajustes de aumento/disminución | Regulariza el 183 | ✅ |

**Por qué el 2100 para obra quedó en desuso:** al sacar material de
obra con 2100, el sistema lo trataba como una venta: lo mandaba a la 699
sin orden, sin trabajo y sin factura amarrada. De ahí venía el enredo
(costo en tránsito, 700 alimentada a mano). En desuso no es borrado: el
2100 se queda en el codificador para el histórico y para una venta
directa real, si la hay.

## Costos y Procesos

| Operación | Qué hace | Uso R y V |
|---|---|---|
| Registrar gasto de material a la orden | El vale que cita la orden alimenta la 700, centro 002, subelemento | ✅ |
| Registrar mano de obra manual a la orden | Mano de obra cargada a la orden sin pasar por Nóminas | ✅ (si se costea) |
| Registrar gasto directo sin almacén | Servicio de un tercero (alquiler, flete, subcontrato) a la orden, con subelemento | ✅ |
| Gastos indirectos al final del período | Indirectos que entran a órdenes terminadas al cierre | ◐ si los hay |
| Cierre de cuentas de proceso | Liquida las cuentas de proceso al cierre del período | ✅ (cierre de mes) |
| Consulta "Saldo de las producciones en Proceso" | Saldo 700 por área/centro; filtra por área asociada | ✅ (control) |
| Definir centros, subelementos y áreas | Codificadores del módulo; el área se asocia al centro | ✅ (configuración) |

## Facturación

| Operación | Qué hace | Uso R y V |
|---|---|---|
| Factura citando la orden | Factura al cliente amarrada a la orden (`prd_OrdenesFactura`); solo órdenes con marca Facturar y sin factura | ✅ |
| Factura directa (sin orden) | Venta sin orden asociada | ◐ solo venta directa real |
| Tomar órdenes para facturar al cliente | Lista las órdenes facturables de un cliente (estado facturable, Facturar = 1, sin factura) | ✅ |
| Anular/cancelar factura | Cancela una factura no entregada ni cobrada; se reemite correcta | ✅ (error) |
| Nota de crédito | Corrige una factura ya entregada o cobrada, total o parcial | ✅ (error) |
| Impuestos y contrapartidas | CxC, ingreso e impuestos según la configuración del tipo de factura | ✅ (configuración) |

## Finanzas y Caja

| Operación | Qué hace | Uso R y V |
|---|---|---|
| Cobro contra factura | Cobra la factura que cita la orden: banco contra CxC | ✅ |
| Anticipo del cliente | Entra como pasivo a favor del cliente, no como ingreso; se aplica a la factura final | ✅ |
| Pago a proveedores | Paga la compra que entró al almacén | ✅ |
| Movimientos de banco/caja | Depósitos, extracciones y movimientos de las cuentas | ✅ |
| Arqueo de caja | Control de la caja contra el sistema | ◐ si usan caja |

## Contabilidad

| Operación | Qué hace | Uso R y V |
|---|---|---|
| Asentar comprobantes automáticos | Pasa a estado 5 los comprobantes que nacieron de los módulos | ✅ |
| Cierre de período | Cierra el mes con los automáticos asentados y los controles revisados | ✅ |
| Comprobante manual | Tecleado directo en Contabilidad | ⛔ **el procedimiento lo prohíbe** (solo autorizados, si los hay) |
| Rectificación de comprobante asentado | Un asentado no se modifica ni se borra: se revierte y se hace el correcto | ◐ si hay error en un asentado |
| Consultas: submayor, clasificador de cuentas, balance | Saldos y movimientos por cuenta, centro, entidad | ✅ (control) |
| Reportes personalizados (Editor SQL) | Consultas en Configuración → Editor SQL, visibles en Reportes personalizados | ✅ (ver documento de Control) |

## Configuración (módulo)

| Operación | Qué hace | Uso R y V |
|---|---|---|
| Codificadores (conceptos, almacenes, áreas, centros, subelementos) | Las listas que usan todos los módulos | ✅ (configuración) |
| Editor SQL | Crea y mantiene los reportes personalizados | ✅ |
| Usuarios y seguridad | Roles por módulo; parámetro de inactividad de sesión (hasta 15 min) | ✅ |
| Ajuste al Costo (Producción) | Cuentas de proceso, destinos y subcuenta del ajuste (incluye la de pérdida) | ✅ (configuración) |

## Fuera del flujo actual (fase 2, si se decide)

- **Nóminas:** mano de obra por nómina a las órdenes (hoy manual, si se
  costea).
- **Activos Fijos:** depreciación y medios básicos (no tocan el flujo de
  obra).
- **Planificación y Presupuestos:** presupuestos por orden (si se quieren
  comparar estimado contra real).

---

*Documento de trabajo, 2026-11-01. Base: manuales Versat 2.10, base de
conocimiento yhd.cu y análisis del código del sistema. El documento de
Procedimiento dice cuáles de estas operaciones se usan en cada paso del
flujo; este catálogo dice qué permite cada módulo.*
