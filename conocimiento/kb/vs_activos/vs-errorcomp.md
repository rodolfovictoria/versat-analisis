# Error al confirmar documentos primarios (AFT, Inventario, Nómina, Finanzas)

- URL original: https://www.yhd.cu/kb/vs_activos/vs-errorcomp/
- Fecha de descarga: 2026-10-25
- Autor (según la página): Yohanlena Hartman Díaz, 2021-06-28

## Síntoma
Al confirmar por primera vez un documento primario recién creado, el sistema muestra un error y no genera el asiento.

## Causa
Falta configurar el comprobante contable asociado al documento en Comprobantes de Operaciones, con sus criterios por estado (Confirmación, Ajuste, Cancelación).

## Solución
Ruta por módulo origen: barra de herramientas del módulo → Procesos → Comprobantes (abre Comprobantes de Operaciones).

1. Crear o seleccionar el tipo de comprobante (F2 o icono de hoja en blanco para uno nuevo). La descripción viaja como comentario al módulo Contabilidad.
2. Asociar criterios por estado: con el tipo seleccionado, agregar criterio (F2 o icono "+") y definir el efecto/plantilla para cada estado que genera el documento origen: Confirmación, Ajuste y Cancelación, hasta cubrirlos todos.
3. Guardar y persistir: confirmar cada alta/edición con ENTER para bajar de nivel y grabar en la base de datos; luego cerrar la ventana.
4. Reintentar: volver al documento primario y confirmar; el sistema generará el asiento automático según la vinculación creada.

## Buenas prácticas
- Nomenclatura clara para los tipos (ej.: INV – Confirmación, NOM – Ajuste).
- Verificar cuentas automáticas/contrapartidas y centros de costo antes de confirmar.
- Asegurar período abierto y permisos del usuario.
- Documentar en el comentario el motivo y la referencia del documento origen.

## Si sigue fallando
- Sigue el error al confirmar → falta algún criterio por estado; completar los efectos en Comprobantes de Operaciones.
- No se guarda el criterio → no se pulsó ENTER tras editar; reabrir, confirmar con ENTER y guardar.
- Asiento en blanco o cuentas faltantes → revisar contrapartidas y cuentas automáticas del módulo.
- Tipo equivocado → el documento origen apunta a otro tipo de comprobante; corregir la selección o crear el correcto.
