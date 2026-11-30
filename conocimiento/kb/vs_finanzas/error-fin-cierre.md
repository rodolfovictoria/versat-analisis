# Error: Falló la exportación de los Reportes de Finanzas. No tiene configurado el grupo de Exportación

- URL original: https://www.yhd.cu/kb/vs_finanzas/error-fin-cierre/
- Fecha de descarga: 2026-10-24

## Síntoma
Al cerrar periodo aparece el mensaje y el proceso se detiene.

## Causa
Está activada la agregación de subsistemas en el cierre y no hay un grupo de exportación configurado para Finanzas.

## Solución (recomendada)
1. Abra Contabilidad a nivel empresarial.
2. Vaya a Sistema → Configuración.
3. En el apartado de Cierre, desmarque las opciones de agregación de subsistemas.
4. Guarde y reintente el cierre.

## Alternativa (si desea mantener la agregación)
1. En Finanzas, vaya a Sistema → Configuración → General.
2. Configure un Grupo de exportación válido para los reportes.
3. Guarde y ejecute nuevamente el proceso.

## Verificación
El cierre se completa sin el mensaje de error. Si mantiene la agregación, los reportes de Finanzas se exportan correctamente.
