# Facturar desde una Recepción de Inventario

- URL original: https://www.yhd.cu/kb/vs_precios/vs-fact-precios/
- Fecha de descarga: 2026-10-25

## Prerrequisitos
- Inventario: cada producto debe estar asociado a una Subcategoría.
- Precios: debe existir al menos una Lista de Precios y tener cargados los precios de venta de esos productos.

## Flujo sugerido
1. Verificar subcategorías del producto en Inventario.
2. Confirmar lista de precios activa (moneda, vigencia, unidad).
3. Abrir Facturación → crear Factura y seleccionar importar/traer desde Recepción.
4. Revisar precios, impuestos, descuentos/recargos y totales.
5. Confirmar y contabilizar la factura.

## Verificaciones clave
- Producto con subcategoría válida.
- Precio presente en la lista seleccionada.
- Moneda y vigencia correctas.
- Unidad/almacén y stock coherentes.
- Cliente y fecha de procesamiento del periodo activo.

## Errores comunes
- Producto sin subcategoría → no se importa.
- Sin precio en la lista → línea sin valor/alerta.
- Lista no activa o en moneda distinta.
- Fecha fuera de vigencia de la lista.
- Recepción ya facturada o de otro almacén.
- Impuestos no mapeados a la lista/concepto.

## Buenas prácticas
- Reportes previos de productos sin subcategoría o sin precio.
- Nombrar listas por canal/fecha (ej.: Minorista_2025Q3).
- Bloquear confirmación si hay precios en cero.
