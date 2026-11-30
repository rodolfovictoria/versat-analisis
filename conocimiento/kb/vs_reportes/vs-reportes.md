# Diseñador de Reportes: visión general y capacidades

- URL original: https://www.yhd.cu/kb/vs_reportes/vs-reportes/
- Fecha de descarga: 2026-10-24
- Fuente: Base de Conocimiento pública de Versat Sarasola (yhd.cu)

## Contenido de referencia

Objetivo: permitir al usuario organizar y explotar información contable mediante talones (plantillas) y un generador de expresiones flexible.

### Capacidades clave

- Generador de expresiones: construye fórmulas para recuperar saldos y totales (cuentas, elementos, filas, rangos). Ej.: C919, E590126, F01+F02, R[C916,C919].
- Talones editables: puedes modificar talones aun si ya se han generado proformas desde su configuración (sin bloqueo).
- Informes personalizados: arma reportes por periodo y ejercicio con el detalle que necesites.
- Exportación SIGELite (XML): genera archivos XML compatibles para el sistema estadístico SIGELite.
- Codificador de expresiones globales: define expresiones generales (p. ej., Activo Circulante, Activo Fijo, Total de Activos). Si modificas una expresión en el codificador, se actualizan indirectamente todos los talones que la usen.

### Cómo se usa (flujo rápido)

1. Crear talón: define filas y columnas del modelo.
2. Insertar expresiones: aplica referencias a cuentas, elementos o filas, y usa rangos si corresponde.
3. Previsualizar y ajustar (formatos, totales, cortes de página).
4. Guardar como plantilla; ejecutar por periodo/ejercicio.
5. Exportar (PDF/Excel/Word) o XML para SIGELite.

### Buenas prácticas

- Usa nombres semánticos en el codificador (p. ej., EXP_ACTIVO_CIRCULANTE).
- Documenta cambios en expresiones globales (impactan múltiples talones).
- Prueba con periodos cortos antes de publicar.
- Versiona talones (v1, v2…) y respalda antes de editar si existen proformas generadas.

### Errores comunes y solución

- "Referencia no válida" → corrige código/forma (respetar ceros y formato).
- Rangos mal definidos (R[C920,C900]) → invierte a R[C900,C920].
- Totales incoherentes → evita mezclar cuenta madre y subcuentas si el plan suma jerárquico.
- XML rechazado → valida el esquema SIGELite y campos obligatorios antes de exportar.
