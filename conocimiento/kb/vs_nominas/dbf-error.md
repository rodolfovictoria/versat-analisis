# Error al generar/guardar el fichero: causas y soluciones

- **URL original:** https://www.yhd.cu/kb/vs_nominas/dbf-error/
- **Fecha de descarga:** 2026-10-24
- **Fuente:** Base de Conocimiento pública de Versat Sarasola (yhd.cu). Material de referencia interno del proyecto.

## Error al generar/guardar el fichero: causas y soluciones

**Síntoma.** Al exportar o guardar el fichero, el sistema falla o no crea el archivo.

## Causas probables

1. **Faltan controladores de FoxPro** en la computadora (motores/driver OLE DB/ODBC).
2. **Ruta sin permisos de escritura** (Escritorio, USB u otras carpetas restringidas).
3. **Nombre de archivo inválido** (espacios, tildes o caracteres especiales).
4. **Datos incompletos/incorrectos** (CI con menos de **11** dígitos, cuentas bancarias con menos de **16** dígitos).

## Cómo solucionarlo

1. **Instalar/actualizar los controladores de FoxPro** y reiniciar el equipo.
2. **Cambiar la ubicación de guardado** a una carpeta con permisos (p. ej., *Documentos* o una ruta local creada con permisos).
3. **Renombrar el archivo** usando solo letras/números/guion o guion_bajo (**sin espacios, tildes ni símbolos**).
4. **Validar la data** antes de exportar:
   - Carné de identidad: **11** dígitos.
   - Cuenta bancaria: **16** dígitos.
   - Sin campos obligatorios vacíos ni formatos con guiones o espacios.
5. Si persiste, verifique **coincidencia 32/64 bits** (aplicación vs. driver) y que el **antivirus/UAC** no bloquee la escritura.

## Verificación

- Reintente la exportación.
- Confirme que el fichero se crea, **tiene tamaño > 0** y puede abrirse.

**Buenas prácticas**

- Mantenga un **checklist** de validación de datos antes de exportar.
- Use una **carpeta dedicada** (p. ej., `C:\Exportaciones\`).
