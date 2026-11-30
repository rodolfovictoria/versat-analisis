# Nómina: emitir fichero para Cajero Automático (pago por tarjeta)

- **URL original:** https://www.yhd.cu/kb/vs_nominas/nom-acredita/
- **Fecha de descarga:** 2026-10-24
- **Fuente:** Base de Conocimiento pública de Versat Sarasola (yhd.cu). Material de referencia interno del proyecto.

**Ruta.** **Nómina → Trabajadores → Banco → Cajero Automático**

## Pasos

1. **Abrir asistente** desde la ruta indicada.
2. **Rango temporal**
   - Elija **Periodo de pago** **o** **Rango de fechas**.
   - Si los periodos de pago coinciden con periodos contables y meses calendario, **ambas opciones son equivalentes**.
3. **Conceptos de pago**: marque qué **conceptos** incluir en el archivo.
4. **Banco destino**: seleccione el **tipo de banco** (formato requerido).
5. **Moneda**: indique la **moneda** del fichero.
6. **Generar y guardar** el archivo en una carpeta con **permisos de escritura**.

## Verificación

- Totales del archivo = **total a pagar** en la nómina filtrada.
- **Cantidad de registros** = trabajadores con **cuenta bancaria válida** en el periodo/fechas.
- El banco/moneda seleccionados son los correctos para la **entidad bancaria**.

## Errores comunes

- Trabajadores **sin cuenta** o cuenta inválida → no se exportan.
- Selección de **conceptos** incompleta → diferencias en totales.
- **Banco** o **moneda** incorrectos → rechazo del archivo por la entidad.
- Nombre de fichero con **espacios/caracteres especiales** o carpeta **sin permisos** → fallo al guardar.
