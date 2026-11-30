# Importar talón al Diseñador de Reportes (desde un diseño previo)

- URL original: https://www.yhd.cu/kb/vs_reportes/imp-talon/
- Fecha de descarga: 2026-10-24
- Fuente: Base de Conocimiento pública de Versat Sarasola (yhd.cu)

## Contenido de referencia

Objetivo: reutilizar el talón de un informe anterior en un nuevo diseño, manteniendo formato y datos a cargar.

### Requisitos

- Acceso al Diseñador de Reportes y al archivo del diseño previo.
- El informe destino debe tener fuente de datos compatible (mismos campos o posibilidad de mapear).

### Importar desde archivo

1. Menú Talones → Importar → Talón (o similar).
2. Selecciona el archivo del diseño previo.
3. Mapea campos si cambian los nombres (Asistente de mapeo con clic derecho modificar).
4. Ajusta propiedades como nombres o columnas.
5. Cerrar, guardar y previsualizar.

### Verificación

- Previsualiza varias páginas (correlaciona con los saldos contables).
- Comprueba márgenes, alineación, tamaño de papel y corte del talón.
- Valida que el talón genere la proforma lista para su exportación.

### Buenas prácticas

- Trabaja sobre una copia del informe destino.
- Renombra controles importados.
- Duplica en casos necesarios para mantener versiones.

### Errores comunes y solución

- "Campo no encontrado" → mapea al nuevo nombre o crea una expresión regular equivalente.
- Fuentes/Logos faltantes → importa los recursos al proyecto.
- Talón pisa el pie de página → reduce altura o revisa las configuraciones de impresión.
