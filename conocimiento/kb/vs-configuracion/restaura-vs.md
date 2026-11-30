# Restaurar base de datos de Versat Sarasola (vía interfaz)

- URL original: https://www.yhd.cu/kb/vs-configuracion/restaura-vs/
- Fecha de descarga: 2026-10-25

## Objetivo
Restaurar una salva de la base de datos de Versat desde la herramienta integrada, validando conexión y resultado del proceso.

## Requisitos previos
- Credenciales del gestor SQL Server con permisos de sa / superadmin.
- Copia de seguridad (salva) ubicada y accesible (red/local).
- Estaciones desconectadas del sistema durante la restauración (evitar sesiones activas).

## Ruta rápida
Clic derecho sobre el icono de Versat en la barra de tareas → Herramientas → Restaurar Base de Datos.

## Procedimiento
1. Abrir Restaurar Base de Datos (clic derecho en el icono de Versat → Herramientas → Restaurar Base de Datos).
2. Conexión al servidor: verificar/ingresar Servidor, Usuario y Contraseña; si no aparece la cadena por defecto, escribirla manualmente; Autenticar.
3. Seleccionar la salva: clic en el icono de tres puntos (…), buscar el archivo de respaldo en el explorador del sistema, Aceptar / Abrir.
4. Ejecutar la restauración: confirmar el destino (base a sobrescribir o nueva, según la política), iniciar el proceso y monitorear la barra de progreso. Al finalizar, el sistema muestra Éxito o Error.

## Resultado esperado
- Mensaje Éxito y base disponible para conexión.
- Bitácora interna con fecha/hora, usuario, origen del archivo y estado del proceso.

## Buenas prácticas
- Antes de restaurar en producción, realizar una salva previa (regla 3-2-1).
- Verificar que no haya usuarios conectados a la base destino.
- Conservar un registro: nombre del archivo, tamaño, hash/fecha y ubicación.
- Tras restaurar, abrir Versat y validar empresa, período e integridad de catálogos.

## Solución de problemas
- No conecta al servidor: validar instancia/puerto, credenciales y firewall.
- Archivo inaccesible: revisar permisos del servicio SQL y rutas.
- Error de versión: confirmar compatibilidad entre la salva y la versión de SQL/Versat.
- Base en uso: cerrar sesiones; si procede, poner la base en modo SINGLE_USER y reintentar (solo DBA).
- Éxito pero datos inconsistentes: verificación funcional (reportes clave) y, si aplica, prueba técnica (DBCC/VERIFYONLY en ambiente controlado).
