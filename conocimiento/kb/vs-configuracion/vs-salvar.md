# Salvar datos (respaldo de la base de datos)
- URL original: https://www.yhd.cu/kb/vs-configuracion/vs-salvar/
- Fecha de descarga: 2026-10-24
- Fuente: Base de Conocimiento pública de Versat Sarasola (YHD Soluciones). Material de referencia interno del proyecto.

## Contenido traído

**Objetivo.** Generar una salva de la base de datos de Versat y verificar que el respaldo sea válido.

### Requisitos previos
- Permisos para ejecutar Sistema → Salvar Datos.
- Espacio libre suficiente en el destino (local o red).
- Ruta de carpeta accesible para el usuario/servicio.

### Procedimiento
1. Abrir la herramienta: Barra de herramientas → Sistema → Salvar Datos.
2. Elegir ubicación y nombre de archivo: clic en el botón … (tres puntos) → selecciona el directorio destino y asigna un nombre al fichero (ej.: VERSAT_EMPRESA_full_2025-08-25_2300.bak).
3. Ejecutar la salva: presiona Salvar/Iniciar y espera a que finalice la barra de progreso.
4. Verificar el resultado:
   - Debe aparecer el mensaje: "La salva terminó satisfactoriamente".
   - Alternativamente, verifica en el Explorador que el archivo existe y tiene tamaño en disco > 0.

### Resultado
- Archivo de respaldo generado en la carpeta indicada y listo para restauración.

## Buenas prácticas
- Convención de nombres con fecha y hora.
- Política 3-2-1: 3 copias, 2 medios, 1 fuera del servidor.
- Guardar en unidad distinta a la base de datos y, si es posible, copia externa/nube.
- Programar pruebas de restauración periódicas en ambiente controlado.

## Errores frecuentes y solución
- No se puede guardar: ruta sin permisos o sin espacio → usa otra carpeta o corrige permisos.
- Tamaño 0 bytes: el proceso falló → repite la salva y revisa el registro/eventos.
- Ruta de red inaccesible: valida credenciales y conectividad, prueba primero en disco local.
