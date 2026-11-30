# Fragmentación en SQL Server: diagnóstico y desfragmentación de índices
- URL original: https://www.yhd.cu/kb/vs-configuracion/vs-fragmentacion-bd/
- Fecha de descarga: 2026-10-24
- Fuente: Base de Conocimiento pública de Versat Sarasola (YHD Soluciones). Material de referencia interno del proyecto.

## Contenido traído

**Resumen.** La fragmentación ocurre cuando el orden lógico de un índice no coincide con su orden físico en disco. Esto incrementa lecturas y latencias, afectando el rendimiento. La solución es reorganizar o reconstruir (rebuild) los índices y mantener estadísticas actualizadas.

### 1) Diagnosticar la fragmentación
Ejecuta en la base objetivo (ajusta el nombre si filtras por DB). Umbrales recomendados (guía práctica):
- < 5 % → No hacer nada.
- 5–30 % → ALTER INDEX … REORGANIZE.
- > 30 % → ALTER INDEX … REBUILD (ideal fuera de horas pico).

### 2) Desfragmentar índices
#### Opción A — Reorganizar (operación ligera, en línea)
#### Opción B — Reconstruir (rebuild) (más efectiva)
Sugerencias:
- Usa ONLINE = ON si tu edición/licencia lo permite para minimizar bloqueos.
- SORT_IN_TEMPDB = ON reduce presión sobre la base; asegúrate de tener espacio en tempdb.
- Define FILLFACTOR si hay mucha inserción/actualización.

Nota: la extracción de texto no incluyó los bloques de código SQL de diagnóstico y de ambas opciones; quedan referenciados por nombre de operación en este archivo. Reintento 2026-10-25: la extracción volvió a omitir los bloques SQL (y la sección 4 sigue sin detalle) — el contenido textual coincide con lo ya guardado; los bloques de código no son recuperables por esta vía.

### 3) Plan de mantenimiento (automatizado)
1. Crea un Job de SQL Agent nocturno.
2. Paso 1: script de diagnóstico que guarda resultados en una tabla de control.
3. Paso 2: REORGANIZE para índices 5–30 %.
4. Paso 3: REBUILD para índices >30 % (ventana de baja carga).
5. Paso 4: UPDATE STATISTICS para tablas con mucha modificación (si solo reorganizaste).
6. Paso 5: Verificación y notificación (correo) con top índices aún fragmentados.

### 4) Verificar mejoras
(Sección presente en el artículo; su contenido detallado no quedó en la extracción de texto.)

### 5) Consideraciones y riesgos
- Crecimiento del log: en FULL recovery, asegúrate de espacio y políticas de backups de log.
- Bloqueos: planifica fuera de horas pico; ONLINE ayuda si está disponible.
- Espacio: REBUILD necesita espacio adicional (tabla, tempdb, log); monitorea disco.
