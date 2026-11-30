# Error al confirmar: La fecha del comprobante no puede ser menor a la de Procesamiento

- URL original: https://www.yhd.cu/kb/vs_finanzas/vs-error-fecha/
- Fecha de descarga: 2026-10-24

## Síntoma
Al confirmar un documento aparece el error y no se genera el comprobante contable.

## Causa
Tras retornar periodo, Contabilidad queda por defecto en el último día del periodo. Si es en otro subsistema (Finanzas, Facturación, Inventario, Nómina, AFT) se trabaja con una fecha de procesamiento anterior, el comprobante queda con fecha menor que la de Contabilidad y el sistema no permite confirmarlo. También ocurre si se cambia manualmente la fecha en Contabilidad.

## Solución
1. No cambie la fecha en Contabilidad.
2. En el subsistema origen del documento, vaya a Sistema → Cambiar fecha de procesamiento y póngala igual o mayor que la de Contabilidad o genere el documento en la fecha de procesamiento del módulo en cuestión.
3. Reintente la confirmación.

## Verificación
Consulte la fecha de procesamiento actual (barra de estado o Sistema → Configuración/Fecha). Confirme que Debe=Haber y el comprobante se genera sin errores.

## Buenas prácticas
Mueva las fechas desde los subsistemas; nunca desde Contabilidad. Al retornar periodo, alinee inmediatamente la fecha de procesamiento de todos los subsistemas con Contabilidad. Evite trabajar con documentos cuya fecha sea anterior a la fecha de procesamiento vigente.
