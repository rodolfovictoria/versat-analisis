# Submayor de una cuenta e Historial de cuenta

- URL original: https://www.yhd.cu/kb/vs_contabilidad/submayo-cta/
- Fecha de descarga: 2026-10-25

## Objetivo
Consultar y auditar el movimiento de una cuenta contable: ver saldo inicial/variaciones y exportar el detalle para informes o conciliaciones.

## Alcance
Módulo de Contabilidad, por dos vías: el informe Submayor y, desde el Clasificador de Cuentas, la vista Historia.

## Rutas de acceso
- Informe Submayor: barra de herramientas → Cuentas → Submayor.
- Historia de la cuenta: Clasificador de Cuentas → seleccionar cuenta → Historia.
- Requisito recomendado: tener definido el rango de fechas del análisis y confirmar asientos pendientes si se buscan cifras definitivas.

## A) Informe Submayor (consulta por reporte)
1. Abrir: Cuentas → Submayor.
2. Filtros principales: rango de fechas (Desde/Hasta); cuenta(s): una específica, rango o incluir subcuentas; opcionales: centro de costo, área/unidad, moneda, tercero/proveedor/cliente, documento/comprobante.
3. Opciones comunes: mostrar saldo inicial del período; solo confirmados (excluir provisionales, según políticas); agrupar u ordenar por fecha, comprobante o referencia.
4. Ejecutar y revisar: columnas típicas Fecha, Débito, Crédito, Saldo; comprobar totales y saldo final.
5. Imprimir/exportar: a PDF, Excel (.xlsx) o Word (.docx) desde el visor; nombrar el archivo con convención (ej.: Submayor_1101_Caja_2025-08_Reporte.xlsx).

## B) Historia de la cuenta (desde el clasificador)
1. Abrir el clasificador y seleccionar la cuenta objetivo (mayor, auxiliar o analítico).
2. Clic en Historia.
3. Definir el periodo (Desde/Hasta) y aplicar filtros disponibles.
4. Navegación de movimientos: doble clic para ver el comprobante o detalle del asiento (según permisos); revisar el estado del comprobante (confirmado/terminado/edición).
5. Imprimir/exportar desde la propia vista.

Diferencia práctica: Submayor es un informe flexible para impresión/envío; Historia es una vista ágil para rastrear movimientos y saltar al comprobante.

## Interpretación de resultados
- Saldo inicial: arrastre del período anterior (revisar que coincida con el balance).
- Movimiento del período: sumatoria de Débitos y Créditos.
- Saldo final: saldo inicial + Débitos − Créditos.
- Conciliación: comparar con mayor/balance y, si aplica, cruzar por centro de costo o tercero.

## Ejemplos rápidos
- Caja (101), mes actual: Submayor → Cuenta 101, fechas del mes actual, solo confirmados; verificar arqueos y traslados.
- Proveedores, facturas del trimestre: Submayor → rango de cuentas 0010–0080, fechas del trimestre, filtro Tercero; exportar a Excel para conciliar con Cuentas por Pagar.

## Buenas prácticas
- Antes de cerrar: ejecutar Submayor con solo confirmados y validar saldos por cuentas clave (Caja, Bancos, Impuestos, Ingresos/Costos).
- Filtros claros: documentar en el reporte el periodo y criterios usados.
- Trazabilidad: desde Historia abrir el comprobante ante cualquier diferencia.
- Versionado: guardar reportes con fecha y usuario responsable.
- Plantillas: si el sistema lo permite, guardar los reportes diseñados frecuentes (mensual, trimestral, auditoría).

## Errores frecuentes y solución
- "No aparecen movimientos": periodo incorrecto; cuenta distinta (mayor vs. analítica) o filtro adicional activo; asientos no confirmados (habilitar su visualización o confirmar los pendientes).
- Saldo no coincide con el balance: falta arrastre/saldo inicial correcto; asientos posteriores al periodo filtrado que afectan el saldo actual; filtro por centro de costo/tercero activo que limita la muestra.
- Doble conteo o líneas duplicadas: combinación de filtros incompatible (limpiar y ejecutar); verificar si un ajuste se registró dos veces (revisar Historia y el comprobante).
- Problemas al exportar: falta de permisos de escritura en la carpeta destino; archivo abierto previamente (cerrarlo y volver a exportar).

## Resultados esperados
Informe Submayor o Historia con detalle completo, listo para imprimir/exportar; conciliación de saldos y trazabilidad hacia comprobantes individuales o resumidos según la configuración de cada módulo que tributa a la contabilidad.
