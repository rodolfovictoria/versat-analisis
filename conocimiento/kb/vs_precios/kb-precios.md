# Subsistema de Precios: objetivo, roles y uso

- URL original: https://www.yhd.cu/kb/vs_precios/kb-precios/
- Fecha de descarga: 2026-10-25

## Objetivo
Estandarizar la facturación a clientes con comportamiento similar mediante listas de precios y reglas de descuentos.

## Configuración clave
- Listas de precios vinculadas a clientes por:
  - Precio de venta fijo.
  - % de descuento.
  - Descuento por volumen.
- Cada lista define moneda, vigencia, surtidos y condiciones aplicables en Facturación.

## Roles y permisos
- Especialista de precio: define/crea/actualiza la política de precios.
- Operador importador de precio: importa y consulta precios.
- Consultor: acceso a reportes del subsistema.

## Historia de precios (auditoría y consulta)
Vista que muestra la evolución de precios por lista y surtidos, con filtros:
- Categoría: Servicios, Mercancía para la Venta, Insumo, Producción Terminada.
- Surtido: artículos/servicios de la categoría.
- Moneda: disponibles en el sistema.
- Lista de precio: activas o no.
- Usuario: creador/modificador.
- Fecha: toda la historia o rango personalizado.

## Flujo sugerido
1. Crear lista (moneda, vigencia, alcance).
2. Cargar precios / reglas de % y volumen.
3. Vincular clientes a la lista.
4. Validar en Historia de precios y reportes.

## Buenas prácticas
- Nombrar listas por canal/periodo (ej.: Mayorista_2025Q1).
- Usar fechas de vigencia y monedas consistentes.
- Revisar trazabilidad en Historia antes de publicar.

## Errores comunes
- Lista sin precios cargados.
- Moneda o vigencia incorrectas.
- Cliente no asociado a la lista adecuada.
- Descuento por volumen sin tramos definidos.
