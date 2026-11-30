# Reportes Configurables de subelementos de gasto

- URL original: https://www.yhd.cu/kb/vs_costos/vs-informegasto/
- Fecha de descarga: 2026-10-24
- Fuente: Base de Conocimiento pública de Versat Sarasola (yhd.cu)

## Contenido de referencia

Objetivo: diseñar informes a la medida del registro de subelementos de gastos, filtrando por cuentas, centros de costo, partidas, elementos, subelementos y unidades/grupos.

### Ruta de acceso

Desde Contabilidad o Costos y Procesos → Costos → Consultas → Configurables. Se abrirá la ventana Configuración de Reportes.

### Crear un reporte nuevo (7 partes)

1. Encabezado del reporte: clic en hoja en blanco (arriba izquierda). Asigna Nombre y marca qué quieres mostrar (p. ej., Centro, Cuenta, Partida, Elemento, Subelemento, Periodo y Acumulado). Ej.: si marcas Centro, el reporte mostrará importes en Periodo y Acumulado por centro de costo según lo definido en los pasos 2–7.
2. Cuentas de gasto: hoja en blanco → añade las cuentas (y/o rangos) que alimentarán el informe.
3. Centros de costo: hoja en blanco → agrega CC y define hasta qué nivel se mostrarán (ej.: nivel analítico).
4. Partidas: hoja en blanco → selecciona las partidas a incluir. Las partidas determinan los elementos y subelementos disponibles en los pasos 5 y 6.
5. Elementos de gasto: hoja en blanco → elige elementos (filtrados por las partidas del paso 4).
6. Subelementos de gasto: hoja en blanco → selecciona subelementos (según elementos/partidas elegidos).
7. Unidades o grupos: hoja en blanco → añade unidades/grupos organizativos a incluir en el informe.

### Ejecutar, guardar y exportar

- Guardar la configuración (plantilla) y Ejecutar para ver resultados.
- Exportar/Imprimir desde el visor (PDF, Excel, Word).

### Buenas prácticas

- Define primero periodo y alcance (empresa/unidad).
- Evita mezclar cuenta madre y subcuentas si el sistema suma jerárquico (para no duplicar).
- En Centros de costo, fija claramente el nivel de detalle.
- Guarda plantillas por frecuencia: mensual, trimestral, auditoría.

### Errores comunes y solución

- Sin datos: faltan partidas o no coinciden con cuentas seleccionadas.
- Duplicados: incluiste nivel padre y hijos a la vez (cuentas/CC).
- Columnas vacías: marcaste Centro/Elemento/Subelemento en encabezado pero no los agregaste en sus pasos.
- Exceso de detalle: limita el nivel de CC o subelementos para un reporte legible.
