# Configurar Impuestos en Facturación (tipo impositivo y base imponible)

- URL original: https://www.yhd.cu/kb/vs_facturacion/vs-fact-impuestos/
- Fecha de descarga: 2026-10-24

## Objetivo
Definir impuestos aplicables a ventas de productos/servicios, con su tasa y base imponible, integrados con Finanzas/Contabilidad.

## Requisitos previos (en Finanzas)
1. Crear Conceptos para: Aporte al Presupuesto (obligación tributaria) y Por Cobrar (si el flujo exige registro específico).
2. Asignar las cuentas contables correspondientes (pasivo por impuestos, cuentas por cobrar, etc.).

## Ruta
Facturación → Codificadores → Impuestos.

## Procedimiento
1. Nuevo impuesto (F2 o ícono "+").
2. Identificación: Código y Descripción (p. ej., "Impuestos sobre las Ventas y Servicios 10%").
3. Tipo impositivo: ingresa la tasa (%).
4. Base imponible: elige sobre qué se calcula (p. ej., Subtotal, Neto tras descuento, por línea o documento).
5. Ámbito: aplica a Productos, Servicios o ambos; permite limitar por grupos/categorías.
6. Integración financiera: vincula el impuesto a los Conceptos de Aporte y/o Por Cobrar creados en Finanzas.
7. Vigencia: establece fecha de inicio sin documentos en edición.
8. Guardar y probar con una factura de ejemplo.

## Verificación
Emitir una factura y comprobar: línea/total del impuesto correcto; generación de la obligación en Finanzas (Aporte al Presupuesto); asiento en Contabilidad acorde a las cuentas configuradas.

## Buenas prácticas
Mantén una nomenclatura consistente o separa por tipos de impuestos. Evita solapar impuestos que apliquen sobre la misma base sin definir prioridad. Versiona cambios de tasa con nueva vigencia (no edites retroactivamente). Documenta la norma/soporte del impuesto en la descripción.

## Errores frecuentes y solución
- No calcula → base imponible mal definida o concepto de venta sin impuesto asignado.
- No integra a Finanzas → faltan Conceptos o cuentas en Finanzas.
- Monto distinto → revisa incluyente/excluyente, descuentos y redondeo.
- Doble cálculo → impuesto aplicado a nivel línea y documento simultáneamente.
