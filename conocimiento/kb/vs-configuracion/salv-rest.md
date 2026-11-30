# Revisión de salvas y restauras en el servidor (Módulo Configuración)
- URL original: https://www.yhd.cu/kb/vs-configuracion/salv-rest/
- Fecha de descarga: 2026-10-24
- Fuente: Base de Conocimiento pública de Versat Sarasola (YHD Soluciones). Material de referencia interno del proyecto.

## Contenido traído

**Objetivo.** Verificar que los respaldos y restauraciones de la base de datos de Versat se ejecutaron correctamente y son recuperables.

**Alcance.** Módulo Configuración de Versat (bitácora) y verificación técnica en SQL Server (msdb).

### 1) En Versat – Bitácora del Módulo Configuración
**Ruta:** Configuración → (Registro de salvas y restauras)
1. Filtra por empresa/base, rango de fechas y tipo (Respaldo/Restauración).
2. Revisa columnas clave: fecha/hora, usuario, equipo, resultado, ruta de archivo y tamaño.
3. Confirma el estado "Correcto" y que la ruta existe y es accesible.
4. Exporta la bitácora (PDF/Excel) y guarda evidencia del periodo.
> Esperado: al restaurar desde Versat, el registro muestra éxito y la base objetivo correcta.

### 2) En SQL Server – Validación técnica (opcional pero recomendable)
> Requiere permisos en el servidor (SSMS) y conocer el nombre de la base (ej. VERSAT_EMPRESA).
#### 2.1 Últimos respaldos realizados
#### 2.2 Historial de restauraciones
#### 2.3 Verificabilidad del .BAK (sin restaurar)
#### 2.4 Integridad de la base actual (en línea)

Nota: la extracción de texto no incluyó las consultas SQL de las secciones 2.1–2.4; quedan referenciadas por tema en este archivo. Reintento 2026-10-25: la extracción volvió a omitir las consultas — el contenido textual coincide con lo ya guardado; las consultas no son recuperables por esta vía.

## Checklist de revisión (rápido)
- Existe backup completo reciente (p.ej., ≤ 24–48 h).
- Si usas diferenciales/logs, la cadena está completa (Completo → Diferencial/Logs).
- VERIFYONLY con CHECKSUM OK.
- Bitácora de Versat y msdb coinciden en fecha/usuario/ruta.
- Evidencia guardada (PDF/Excel y scripts).

## Buenas prácticas
- Política 3-2-1: 3 copias, 2 medios, 1 fuera del sitio.
- Prueba de restauración periódica en ambiente controlado.
- Estándar de nombres y retención por normativa interna.
- Alertas del SQL Agent / monitor de jobs y espacio en disco.

## Errores frecuentes y solución
- Archivo no encontrado/ruta inválida: validar permisos/red y ruta en bitácora.
- VERIFYONLY falla: backup corrupto o sin checksum → rehacer backup con WITH CHECKSUM.
- Cadena incompleta: falta backup completo previo → programa nuevo Completo y reinicia cadena.
- Restauración sobre base incorrecta: confirma base destino antes de ejecutar.
