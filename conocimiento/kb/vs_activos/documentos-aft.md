# ¿Cuáles son los tipos de documentos que se pueden ejecutar en AFT?
- URL original: https://www.yhd.cu/kb/vs_activos/documentos-aft/
- Fecha de descarga: 2026-10-24
- Fuente: Base de Conocimiento pública de Versat Sarasola (YHD Soluciones). Material de referencia interno del proyecto.

## Contenido traído

### Tipos de Documentos en Activos Fijos (Versat Sarasola)

**Resumen.** Los documentos se agrupan por afinidad en Altas, Bajas, Procesos y Modificaciones. Cada tipo define su flujo, validaciones y efectos contables.

### 1) Grupos de documentos

#### A. Documentos de Altas
- Compras
- Altas por sobrantes
- Otras altas

> **Alta por traspaso entre unidades Versat:** permite incorporar activos enviados desde otra unidad.
> **Ruta rápida:** en el documento de Alta → Botón "Recibir traspaso".
> Pasos: completa el encabezado (fecha, concepto, cuentas de contrapartida); clic en Recibir traspaso; selecciona unidad emisora y concepto del traspaso; elige el documento y Aceptar; verifica y actualiza: Área de responsabilidad, Cuentas de gasto y Centro de costo.
> Nota: si el documento ya tiene movimientos, el botón se deshabilita.

#### B. Documentos de Bajas
- Bajas de Activos Fijos
- Ventas de activos
- Bajas por faltantes
- Otras bajas

**Contabilización y particularidades**
- Llevan a gasto el valor residual según la causa (obsolescencia, deterioro, etc.).
- Las cuentas de contrapartida deben configurarse según la normativa aplicable.
- En empresas presupuestadas sin capital propio, pueden existir aportes al presupuesto sobre el valor residual.
- Si Finanzas está integrado, las obligaciones pueden generarse automáticamente al Confirmar.

#### C. Documentos de Procesos
- Carga Inicial
- Depreciación (en algunas interfaces nombrado Amortización)
- Inventarios Físicos

**Depreciación (Amortización)**
- Base de cálculo: días transcurridos entre la última depreciación y la fecha actual del sistema.
- No depende del cambio de período contable; puede ejecutarse en cualquier momento.
- Frecuencia (según Sistema → Configuración):
  - Diaria: sin control de obligatoriedad por período.
  - Primer/Último día del período: ejecución obligatoria en la fecha definida (recomendada si se deprecia una vez por período).
- Requisitos previos: definir porcentajes por centro de costo en Proceso → Ciclos de amortización; contar con un Concepto de documento tipo "Amortización" en Codificadores/Conceptos.
- Ejecución: Proceso → Documento de depreciación (o botón de la barra).
- Salidas del documento: desglose por activo (depreciación y, si aplica, reparación capital); consolidado por área de responsabilidad; consolidado por centro de costo.
- Notas: el resultado es no editable; si existen múltiples métodos, se muestran separados; para Unidades de producción, primero capture la producción real del mes y luego Calcular; si corresponde aportar depreciación al presupuesto y está integrada Finanzas, las obligaciones se generan al Confirmar.

#### D. Documentos de Modificaciones
- Cambio de grupo de activos: solicita Número de inventario; muestra grupo actual y permite elegir el nuevo grupo; sin cuenta de contrapartida (las cuentas dependen del grupo); en el desglose verás propiedades adicionales del grupo para actualizar.
- Modificación del valor de adquisición: excepcional; requiere justificación y parametrización contable; encabezado estándar con cuentas de contrapartida; en el desglose: número de inventario, valor anterior y nuevo valor (siempre > 0).
- Modificación de la reposición / depreciación acumulada: para revalorizaciones o ajustes; encabezado con cuentas de contrapartida; en el desglose: número de inventario, depreciación acumulada y nuevo valor (puede ser cero).
- Traslados internos (áreas de responsabilidad): cambia el área de uno o varios activos; sin contrapartida (no genera asiento al confirmar); encabezado: Área origen y Área destino (el sistema valida último nivel para destino); barra de herramientas: seleccionar activos desde el área origen (filtra por número de inventario o descripción); eliminar para quitar activos del documento.
- Traslados de centros de costo: flujo análogo al traslado de áreas; actualiza la asignación de costos.
- Otras modificaciones: cambios combinados de área y centro de costo, u otras propiedades operativas.

### Confirmación y efectos contables
- Tras Confirmar un documento válido: se generan asientos automáticos según contrapartidas y cuentas configuradas; pueden dispararse obligaciones en Finanzas (si aplica); quedan bloqueadas ediciones según políticas de seguridad.

### Buenas prácticas
- Define conceptos claros y revisa contrapartidas antes de cargar movimientos.
- En Altas por traspaso, actualiza área, gastos y centro de costo inmediatamente.
- En Bajas, valida valor residual, impuestos y aportes normativos.
- Ejecuta Depreciación después de altas/bajas/traslados del período.
- Mantén bitácora (fecha, usuario, motivo) y respaldo 3-2-1 antes de procesos masivos.

### Errores frecuentes
- Botón de traspaso deshabilitado: el documento ya tiene movimientos.
- Importes en cero en depreciación: falta vida útil/método o parámetros incompletos.
- Cuentas faltantes: completa cuentas automáticas/contrapartidas.
- Destino no válido: el área de responsabilidad destino no es de último nivel.
- Obligaciones no generadas: revisar integración y Concepto del documento.
