# Complementos VERSAT para Excel: conexión, filtros y reconexión

- URL original: https://www.yhd.cu/kb/vs_reportes/vs-complementos/
- Fecha de descarga: 2026-10-24
- Fuente: Base de Conocimiento pública de Versat Sarasola (yhd.cu)

## Contenido de referencia

Objetivo: trabajar la información contable desde Microsoft Excel con el menú de VERSAT: conectar, filtrar periodos/unidades, insertar funciones y restablecer conexión.

### Requisitos

- Microsoft Excel de 32 bits.
- El usuario debe estar declarado como Usuario del Sistema en VERSAT.
- Copiar las funciones de VERSAT en la carpeta XLSTART de la instalación de Microsoft Office.
- Si Excel no encuentra las funciones, verifique la copia en XLSTART.

### Conectarse

1. En el menú de VERSAT en Excel, clic en Conectarse.
2. Autentíquese (servidor, usuario y contraseña).
3. Se agrega una Barra de Filtros con Ejercicio, Periodo y Unidad(es). Un mismo diseño de reporte sirve para distintos periodos/unidades cambiando estos filtros.

### Asistente de funciones

- Tras conectar, aparece un submenú con un Asistente para insertar funciones y parámetros.
- Incluye categorías: Contabilidad y Costo, Planificación, Inventario, Finanzas, etc.

### Restablecer Conexión

- Use Restablecer Conexión cuando la sesión se desconecte, sin cerrar Excel.
- Se reutilizan los mismos parámetros de conexión en la misma ventana.

### Si no carga la información desde la base de datos

1. Excel 32-bit: confirme que la instalación es de 32 bits.
2. Funciones en XLSTART: verifique que los archivos de funciones VERSAT estén en XLSTART.
3. Actualizar vínculos en Excel: Datos → Editar vínculos → Actualizar valores / Cambiar origen si fuera necesario.
4. Permisos: asegúrese de que su usuario esté habilitado en VERSAT y las credenciales sean correctas.

### Notas

- Los filtros (Ejercicio/Periodo/Unidad) determinan el contexto de cálculo de todas las funciones insertadas.
- Puede guardar sus archivos de Excel como plantillas para reutilizar filtros y estructura.
