# SKILL-D — Propuesta para el skill de experto (lote D: Facturación, Inventarios, Logística, Precios)

**Nota de alcance:** esto es una PROPUESTA. No se editó
`~/workspace/custom-skills/local-versat-expert/SKILL.md`; la edición queda a
decisión del agente principal. Cada propuesta indica dónde encajaría y qué
corregiría o añadiría, con la fuente (manual 2.10 y sección) para verificarla.

## 1. Correcciones a lo que el skill dice hoy

### 1.1. §6 "Dónde está el detalle": la ayuda ya no son "11 manuales" sin más
- El skill dice que `rea/ayuda/` contiene "el texto completo de los 11 manuales
  oficiales". Precisar: son 11 ayudas .chm de la build 2.0.0 y **no cubren
  Logística ni Precios** (tampoco Producción, Punto de Venta ni DReportes como
  .chm propios). Añadir a §6 la línea de los manuales 2.10:
  `conocimiento/manuales/` (17 manuales oficiales 2.10.0, noviembre 2023) y
  `conocimiento/manuales/RESUMENES/D-*.md` (resúmenes del lote D) y
  `conocimiento/manuales/_partes/DIF-D.md` (diferencias 2.10 vs. .chm).
- Fuente: inventario de `rea/ayuda/` (11 archivos) y de `manuales/` (17 PDFs).

### 1.2. §7.3 "manuales de usuario oficiales no públicos (se venden con la app)"
- **Corregir:** los 17 manuales 2.10.0 ya están descargados en
  `conocimiento/manuales/` (fuente: yhd.cu / wiki de Datazúcar). La laguna ya no
  es "manuales no públicos" sino: (a) Logística parece republicación de la línea
  2.9 (pie 04/06/2019) y está incompleto; (b) falta verificar qué partes de estos
  manuales existen en la instalación concreta del cliente (2.0.0 vs. 2.10).
- Mantener la cautela actual ("lo técnico de 2.10.0 se aplica con cautela"), pero
  ya no como "sin manuales".

### 1.3. §3 tabla de módulos: falta Logística, y Precios está infra-descrito
- La tabla de 18 módulos no incluye **Logística**, y la build 2.0.0 analizada
  tampoco trae su carpeta. Añadir una fila con estado explícito: "Logística —
  sin carpeta en la build 2.0.0 ni .chm; manual 2.10.0 disponible (con cautela de
  datación 2.9)". No afirmar que Logística es "nuevo en 2.10" hasta verificarlo
  contra otra build.
- La fila de Precios dice solo "Listas de precios, catálogos". Ampliar a: "Listas
  de precios, catálogo por monedas, configuración de clientes, precios de ventas
  (por moneda y contratados por grupo de entidad), historia de precios,
  importación/exportación (ListaPrecio.vsp, *.pvp, *.pvs, plantilla Excel)".
  Fuente: manual de Precios 2.10, §§6–11.

### 1.4. §5 glosario: dos entradas que el lote D precisa
- **Talón:** el skill lo define como "documento/plantilla de captura". Añadir la
  acepción de Facturación: tipo de talón = formato de numeración de las facturas
  (con posición del consecutivo), gestionado en Codificadores → Tipos de Talones
  y con reporte de facturas procesadas, canceladas y anuladas por talón; y el
  **pre foliado** (registro de folio + número inicial propuesto, final calculado
  y no editable). Fuente: Facturación §§6.4, 7.3, 8.1.
- Añadir **documento controlado (externo)**: documento de Inventarios generado
  desde Facturación (tipo Venta a Entidad) que no se puede eliminar ni editar en
  Inventarios — ni sus productos —; solo se ven y se tocan datos del encabezado.
  Fuente: Inventarios §6.3.5.

## 2. Secciones nuevas propuestas

### 2.1. Nueva sección: "Facturación — reglas que deciden diagnósticos" (tras §4)
1. **Facturación no contabiliza (salvo una excepción).** El único asiento que
   genera es la diferencia por venta de insumos por debajo o por encima de su
   costo (por encima: ingreso; por debajo: gasto al resultado, sin subelemento),
   contra la cuenta transitoria de Inventarios. Todo lo demás lo contabilizan
   Finanzas (obligación de cobro), Inventarios (vale de salida) y Activos Fijos
   (movimiento). Si falta un comprobante, mirar el subsistema destino y si la
   factura está solo terminada o ya confirmada. Fuente: Facturación §§2, 6.7, 6.8.
2. **Estados y qué permite cada uno.** Edición: se modifica y se elimina (al
   eliminar, la prefactura origen vuelve a edición). Terminada: genera los
   documentos primarios en los subsistemas; se puede cambiar la fecha e imprimir;
   ya no se elimina, solo se anula (con causa y huella de usuario/fecha) o se
   cancela. Confirmada: genera la contabilización; Ver Documentos generados la
   rastrea. Cancelada: revierte (cancela la obligación si no está liquidada;
   genera entrada en Inventario por error o devolución); se puede imprimir
   mostrando su estado. Fuente: Facturación §7.3.
3. **La trampa del consecutivo Facturación↔Inventarios.** Al confirmar una
   factura de bienes cuyo vale en Inventarios tiene consecutivo posterior a
   documentos en edición en Inventarios, el sistema avisa y NO confirma. Remedio:
   confirmar primero los anteriores o mover los números en Inventarios. Y la
   fecha de procesamiento de Inventarios no debe superar la de Facturación.
   Fuente: Facturación §7.3.
4. **El impuesto que "no se aplica" casi siempre es el paso 6.** Crear el impuesto
   no basta: hay que asociarlo al concepto de venta (Sistemas → Configuración →
   Conceptos de ventas); sin esa asociación no se aplica en la factura. Añadir el
   resto del procedimiento en 10 pasos (cuenta de aporte al presupuesto en
   Finanzas, concepto por tipo de obligación, marcar Aplicar Impuestos sobre las
   Ventas, base con/sin recargos-descuentos, moneda contable o de la factura,
   variables IMPFAMC/IMPFAOM, Res. 357/2014 sin excepciones). Fuente:
   Facturación §10.
5. **Contratación.** Documento de contrato con 4 estados (edición, confirmado,
   cancelado, ajustado); control por monto y por surtido/servicio/grupo (con o sin
   tope); campo contrato en la factura (no obligatorio; si se usa, valida todas
   las restricciones); reportes de ventas contratadas, no contratadas y
   comportamiento. Rol Operador de Contrato (hace aparecer el campo contrato).
   Fuente: Facturación §9. **Marcar como novedad 2.10** (no está en la ayuda .chm).
6. **Precios que propone la factura.** La columna de precios solo es editable si
   la configuración General lo permite; si no, manda el catálogo de Precios; los
   porcientos de recargo/descuento pueden venir predefinidos de Precios; y
   prefacturar sin disponibilidad solo si el tipo de factura de Inventarios lo
   tiene marcado. Fuente: Facturación §§6.5, 7.2.

### 2.2. Nueva sección: "Inventarios — reglas que deciden diagnósticos" (tras §4)
1. **Documento controlado (ver §1.4).** Corolario práctico: un error en una venta
   facturada NO se corrige editando el vale en Inventarios; se corrige en
   Facturación (anular/cancelar) o con un documento de ajuste. Fuente: Inventarios
   §6.3.5.
2. **Estados y propagación de errores.** Con errores / OK / Confirmado. Al cambiar
   un producto en un documento, todos los posteriores sin confirmar que lo
   contengan pasan a Con errores y hay que revalidarlos. Confirmado no se edita
   ni se borra: se corrige con otro documento (ajuste asociado). Fuente:
   Inventarios §§6.3.1, 6.3.3.
3. **Validaciones comunes de todo documento** (lista de 7: productos no vacía, sin
   repetidos, sin descuadres existencia final = actual ± movimientos, suma de
   control, ubicación completa, unidad de medida coincidente, nada en cero) y
   **regla del número**: marca el orden cronológico en el almacén; no hay salida
   antes que su entrada. Fuente: Inventarios §§6.3.1, 6.3.3.
4. **Carga inicial no genera comprobantes.** Solo actualiza existencias; el cuadre
   con Contabilidad es comparar saldos por cuenta de inventario (y con cuentas
   controladas). Fuente: Inventarios §6.3.2.
5. **Conceptos: códigos de ejemplo, no estándar.** El manual 2.10 ejemplifica con
   1108 Venta de Insumos (Venta a Entidad, Insumos, Salida), 107/307 devoluciones
   (Ajuste de aumento, Entrada). **Nunca afirmar que un código concreto de una
   implantación (p. ej. un 2100 "Ventas a Clientes") es el del manual**: los
   conceptos se crean por entidad; hay que leer su ficha (tipo de documento,
   categoría, operación, cuentas). Fuente: Inventarios §§6.2.2, 8.2.
6. **Contrapartida del encabezado: prohibiciones.** No puede ser cuenta de
   inventario, ni estar controlada por otro subsistema, ni analizada por centros
   de costo; debe ser de último nivel. Esto explica por qué ciertos detalles
   (p. ej. entidad) no pueden viajar en la contrapartida. Fuente: Inventarios
   §6.3.3.
7. **Transferencias con margen y precio de costo inicial** (novedad 2.10): la
   emitida calcula el margen sobre el costo inicial y lo arrastra por la cadena;
   la recibida conserva ambos; cuenta de margen configurable como constante;
   importación de precios de costo inicial desde Excel (exportar categoría,
   añadir columna inicial de almacén y final de precio en texto, importar, repetir
   por categoría). Advertir que sin esta herramienta el margen acumulado suele
   superar el pactado al llegar al destino final. Fuente: Inventarios §§6.3.5,
   6.3.11.
8. **Recodificación** (novedad 2.10): procesos secuenciales, conceptos de entrada
   y salida por categoría (almacenes y custodios), cuentas transitorias por
   unidad, importación de códigos desde texto, cambio de formato con listado de
   incumplidores y reentrada obligatoria al subsistema. Fuente: Inventarios
   §6.3.13.
9. **Reservas, Pre-Entrega/Pre-Recepción, SGESTMAN, inconsistencias** (novedades
   2.10): reservar cantidad por X días con aviso de vencimiento al cambiar de
   fecha; pre-despacho solo en salidas y recepción a ciegas solo en recepciones;
   en salidas a gastos, indicar si la orden la generó SGESTMAN o el VERSAT;
   opción de inconsistencias en existencias por fallos de red/energía. Fuente:
   Inventarios §§6.3.3–6.3.5, 6.3.11.
10. **Inventario físico del 10 %** (receta mes a mes: Porciento 10 % + Existencia
    hasta + Sin Inventario con el intervalo acumulado, hoja a TERMINADO cada mes;
    en la validación no cuentan los documentos del día del conteo; diferencia
    positiva = sobrante, negativa = faltante; ajustes con documentos propios o
    generados por el sistema si existen los conceptos de sobrantes/faltantes por
    categoría). Fuente: Inventarios §§6.3.10–6.3.12.
11. **Lotes sin precio propio** y **categorías**: un producto puede estar en más
    de una categoría del mismo almacén; en consignación, una entidad y un sentido
    por almacén; los productos en lote siguen a precio promedio. Fuente:
    Inventarios §§6.3.9, 6.3.11.

### 2.3. Nueva sección: "Precios — el módulo sin ayuda vieja" (tras §4 o en §3)
- Flujo en tres pasos (listas → catálogo por monedas con precio, % y volumen de
  descuento → configuración por cliente) y la regla de oro para diagnósticos: si
  el precio propuesto en la factura no es el esperado, mirar primero la
  configuración del cliente en Precios (lista para productos y para servicios,
  excepción por almacén/categoría/subcategoría o por servicio, tipo de
  facturación normal / grupo de entidades / listas).
- Roles (especialista, operador importador, consultor; exportar/importar vetados
  al consultor); historia de precios como auditoría (quién, cuándo, qué lista,
  moneda y UM); plantilla Excel (columna B, fila 2; categorías 0–3 = Servicio,
  Insumo, Mercancía para la Venta, Producción Terminada); formatos de intercambio
  (`ListaPrecio.vsp` vs. `*.pvp`/`*.pvs` vs. Excel de catálogo) y su diferencia;
  eliminar lista = inactivar (la historia permanece) y exige no tener clientes
  configurados; copiar/pegar bidireccional entre precio por moneda y precio
  contratado por grupo; replicación de configuración a entidades similares.
  Fuente: Precios §§6–11. **Marcar todo como novedad respecto a la ayuda .chm**
  (la única mención previa de precios estaba en la ayuda de Facturación §2.4).

### 2.4. Nueva sección: "Logística — módulo sin ayuda vieja, con cautela" (tras §4)
- Propósito (almacenes, existencias, estadística, solicitudes y órdenes de
  compra), 8 roles, configuración (consecutivos de OC/SC y formato por
  indicadores entre corchetes), 8 codificadores, fases (actúan sobre SL/SC/OC/OD;
  si la entidad no trabaja por proyectos, al menos una fase), proyectos
  (campos, longitudes máximas 50/150/350, reglas de fecha inicio ≤ cierre ≤
  entrega, y qué se puede modificar si ya está en uso), departamentos (con
  centros de costo y cuenta de gasto obligatoria), usuarios por departamento (5
  permisos, incluido autorizar entregas en almacén), proveedores principales
  (si la entidad compra directamente, debe especificarse ella misma) y
  solicitudes (encabezado obligatorio: suministrador, centro de costo, título,
  tipo, modo de expedición, origen, Incoterms, fechas en oferta/cierre/proyecto,
  posibles proveedores; operaciones según tipo: aprobar, rechazar, cancelar).
- **Cautelas obligatorias en la misma sección:** (a) no hay carpeta ni .chm de
  Logística en la build 2.0.0; (b) el manual 2.10 remite en su pie a la wiki 2.9.0
  (2019) y trae el índice de la Parte I roto; (c) el capítulo de solicitudes está
  incompleto (sin detalle de surtidos desarrollado, sin capítulos de OC/LC).
  Antes de prometer este flujo en una instalación, verificar que el módulo esté
  instalado y licenciado. Fuente: Logística §§7–14.

### 2.5. Añadir a §7 "Cómo responder" una regla de diagnóstico transversal
- **"¿De qué versión es esto?"**: ante una pregunta sobre Facturación,
  Inventarios, Logística o Precios, indicar la fuente (ayuda .chm 2.0.0 vs. manual
  2.10 vs. resumen D-*) y, si el rasgo es novedad 2.10 (contratación, impuestos,
  documento controlado explicado, margen comercial, recodificación, reservas,
  Precios completo, Logística entera), advertir que puede no existir en la
  instalación 2.0.0 del cliente y pedir confirmación de versión antes de dar el
  procedimiento por seguro. (Ver DIF-D.md para la lista verificada de novedades.)

## 3. Qué NO cambiar
- No tocar la arquitectura técnica verificada por REA (§2) ni las normas (§4):
  el lote D es documentación funcional de usuario, no evidencia de binarios ni de
  esquema de BD.
- No añadir al skill los códigos de concepto de ejemplo (1108, 107, 307) como si
  fueran estándar: van como ejemplos, con la advertencia de §2.2 punto 5.
- No presentar el manual de Logística como fuente firme: va siempre con sus tres
  cautelas (§2.4).
- No reproducir textos largos de los manuales en el skill: solo reglas,
  procedimientos resumidos y nombres exactos de opciones (mismo criterio que
  los resúmenes D-*).
