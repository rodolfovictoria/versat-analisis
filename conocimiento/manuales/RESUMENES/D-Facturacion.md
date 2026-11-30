# D — Resumen: Manual de Facturación 2.10.0 (64 págs.)

**Fuente:** `7-9-Manuales-Versat_2.10.0-Facturacion-MC-.pdf`, actualizado noviembre 2023
(wiki Datazúcar, última actualización 15/09/2023; recoge LEEME del último trimestre
de 2021 a diciembre de 2022; en 2023 no hubo nuevas versiones).
**Ayuda vieja de contraste:** `rea/ayuda/Facturacion.md` (Facturacion.chm, build 2.0.0).

> Resumen redactado con palabras propias. Solo se citan nombres exactos de opciones,
> menús y estados del sistema, que son los que el usuario necesita reconocer en pantalla.

## 1. Propósito del módulo

Emitir las facturas de todo lo que la entidad mercantiliza: servicios de todo tipo,
productos de insumo, mercancías para la venta, producción terminada y activos fijos.
Puede trabajarse solo, pero lo racional es integrarlo con Inventarios, Activos Fijos y
Finanzas/Caja/Banco, porque son esos subsistemas los que contabilizan lo que
Facturación genera.

Regla contable central, repetida en el manual: **Facturación NO genera comprobantes
contables**, salvo uno solo — el de la diferencia por venta de insumos por debajo o por
encima de su costo (ingreso, gasto, costo o faltante, contra la cuenta transitoria de
Inventarios). Todo lo demás (obligación de cobro en Finanzas, vale de salida en
Inventarios, movimiento en Activos Fijos) lo contabilizan los subsistemas destino.

Base normativa declarada: Instrucción 15-2006 del MFP sobre Factura Comercial, con
multimoneda añadida (clave para empresas mixtas que facturan en divisas). El formato
de impresión predeterminado sigue el modelo SC-2-18 anexo a esa instrucción, con
impresión foliada; la factura se imprime en la moneda original, mientras Inventarios y
Activos Fijos registran en moneda contable y Finanzas muestra los documentos de
obligación en la moneda original.

## 2. Roles de acceso (menú Sistema, vía Configuración)

- **Especialista Principal:** codificadores y configuración. No procesa ni confirma
  documentos; solo anula y cancela.
- **Contador:** confirma y elimina la factura.
- **Comercial:** procesa los documentos primarios (facturas y prefacturas) y termina
  la factura. Sin acceso a configuración, codificadores, confirmar, cancelar ni anular.
- **Operador de Contrato:** elabora los contratos; con este permiso aparece el campo
  contrato al elaborar la factura.
- **Consultor:** solo visualiza. Advertencia del manual: si un usuario necesita todos
  los permisos, NO se le asigna Consultor, porque invalida los demás.

## 3. Premisas antes de operar

1. Tener instalado Finanzas y configurados sus conceptos de obligación, cuentas
   bancarias y moneda contable.
2. Mantener actualizadas las tasas de cambio: la prefactura toma automáticamente la
   tasa declarada para la moneda elegida.
3. Cambiar la fecha de procesamiento una vez confirmadas las facturas del día.
4. Procesar Facturación en paralelo a Inventarios en cuanto a fecha: **la fecha de
   procesamiento de Inventarios no debe superar la de Facturación** cuando la factura
   incluye bienes (ver §7, trampa del consecutivo).

## 4. Secuencia de configuración (orden recomendado)

1. **Formatos de numeración:** en Codificadores, crear los Tipos de Talones y
   asignarles el formato decidido en Configuración como parámetro; si es tipo
   factura, indicar la posición del consecutivo en el formato.
2. **Iniciar procesamiento:** menú Procesos → Inicializar Procesamiento.
3. **Configuración del subsistema** (nivel de Unidad Contable, menú Sistema →
   Configuración), en cuatro diálogos:
   - *General:* permitir modificar el precio de venta propuesto al facturar; crear
     obligación por retenciones al terminar la factura (por defecto se genera al
     cambiar la fecha del día); decimales del precio (por defecto 5); crear la
     obligación en la moneda de cobro (facturar en una moneda y cobrar en otra,
     típico de exportadoras: factura en pesos mexicanos, cobro en euros); y la
     opción para ventas de insumos a precios estabilizados por debajo de dicho
     precio, cuyo resultado se refleja como obligación de adeudo (subsidio de la
     pérdida).
   - *Impuestos y Recargos:* aplicar porciento de recargo al precio de venta
     (modifica el precio del renglón, p. ej. +5 % sobre 10.00 → 10.50); aplicar
     impuesto sobre las ventas; aplicar recargo o arancel al importe total, con
     moneda y porciento modificables al editar la factura (exige declarar después
     el arancel en la prefactura/factura).
   - *Conceptos de Venta:* al menos un concepto por moneda. Cada uno lleva
     código consecutivo, concepto de obligación (debe coincidir con uno de
     Finanzas para obligación por factura emitida), descripción y cuenta por
     cobrar (hasta último nivel, previamente configurada en Finanzas para ese
     tipo de obligación). Si se factura también en moneda extranjera, añadir las
     cuentas de cobro en esas monedas; no se pueden asociar al mismo concepto
     dos cuentas con igual moneda. Desde aquí se relacionan además los
     impuestos aplicables a las ventas de ese concepto.
   - *Tipos de Facturas:* declarar solo aquellos para los que la entidad tiene
     autorización: Inventarios, Activos Fijos, Servicios, Bienes y Servicios.
   - *Impresión:* parámetros propuestos por el sistema según lo que se quiera
     obtener en la factura impresa.
4. **Codificadores propios** (Sistema → Codificadores): comerciales (dato
   obligatorio en el documento); facturación a otras empresas (facturar a través
   de un tercero, p. ej. un central que vende a través de Tecnoazúcar);
   indicadores de producción (para venta por calidad); formas de pago; operaciones
   (mayoristas, internas, activos fijos, consignación, según la Instrucción
   15-2006); transportistas; personal autorizado (por ficha del cliente);
   propiedades adicionales; precios contratados de insumos (no obligatorio, para
   precios estabilizados por grupos de entidades); tipos de talones; cuentas
   bancarias (hereda las de Finanzas y permite añadir cuentas que no son de la
   entidad pero donde se cobra la factura, más bancos corresponsales y su código
   de intercambio); retenciones (gravamen/arancel por tipo de factura, con
   fórmula); entidades bloqueadas (alerta editable por el usuario al facturar,
   p. ej. entidad morosa con cuenta congelada).

## 5. Los cuatro tipos de factura y su configuración específica

- **Inventarios:** consecutivo propio por almacén (opcional); realizar documento
  (registra el movimiento en Inventarios); realizar obligación (genera el documento
  de cobro en Finanzas al terminar la factura); venta por calidad (exige parámetros
  y fórmula en Codificadores → Indicadores de Producción); permitir prefacturar
  sin disponibilidad (sin chequear existencias); y el cuadro de diferencia en venta
  de insumos (cuentas de costo e ingreso, también para otras monedas).
- **Activos Fijos:** realizar documento (movimiento automático en Activos Fijos) y
  realizar obligación (Finanzas). El registro de la venta por encima o por debajo
  del valor residual lo hace Activos Fijos automáticamente.
- **Servicios:** solo realizar obligación en Finanzas.
- **Bienes y Servicios:** en una misma factura combina bienes y servicios, varias
  categorías (insumo, producción terminada, mercancía para la venta) y varios
  almacenes, con un único consecutivo. También activa el cuadro de diferencia en
  venta de insumos.

## 6. Conceptos de facturación: cómo se atan los tres subsistemas

Los conceptos se configuran en nivel de Unidad Contable, menú Sistema → Conceptos
de Facturación. Idea clave: Facturación reutiliza conceptos de contrapartida y de
movimiento de Finanzas, Activos Fijos e Inventarios (sus propiedades y funciones),
pero **las cuentas hay que configurarlas en Facturación aunque coincidan o no con
las del subsistema de origen**.

- **Servicios:** concepto de contrapartida nuevo en Finanzas, tipo de documento de
  obligación, contrapartida cuenta contable, variación de saldo en aumento, con
  cuentas de ingreso por moneda. Asiento en Finanzas: cuentas por cobrar / cuentas
  de ingreso.
- **Activos Fijos:** concepto de obligación por cobrar (Finanzas) con contrapartida
  cuenta contable y variación en disminución, con cuentas transitorias deudoras
  por moneda (Finanzas: por cobrar / por cobrar transitoria); más concepto de
  movimiento de venta en Activos Fijos (transitoria / activos fijos).
- **Inventarios — venta de insumos:** concepto de obligación por cobrar con
  variación en disminución y cuentas transitorias deudoras por moneda; concepto
  de Inventarios para venta de insumos (tipo de documento Venta a Entidad,
  categoría Insumo, operación Salida; transitoria / inventario); y concepto de
  reversión: devolución de venta en Inventarios (tipo Ajuste de aumento,
  categoría Insumo, operación Entrada; inventario / transitoria). **Aquí vive el
  único asiento de Facturación:** si el precio de venta difiere del costo, por
  encima va a cuenta de ingreso y por debajo a cuenta de gasto al resultado, sin
  subelemento.
- **Inventarios — mercancía para la venta y producción terminada:** igual esquema,
  pero el concepto de Finanzas va en aumento (por cobrar / ingreso) y el de
  Inventarios es venta de mercancías (costo / inventario), con reversión por
  devolución (inventario / gasto de devolución y rebajas en ventas). Para
  producción terminada se procede igual con sus conceptos propios.

Ejemplo del manual: al concepto 110-Obligación por cobrar, fletes y seguros
nacionales, Facturación le configuró la cuenta 907 por monedas, mientras en
Finanzas ese mismo concepto tenía la 951 — prueba de que las cuentas se
configuran por separado en cada subsistema.

## 7. Procesamiento: ofertas (prefacturas) y facturas, paso a paso

Secuencia propuesta: (1) prefacturas si la venta está asociada a pedidos;
(2) convertir a factura las prefacturas con cobro confirmado o venta ejecutada;
(3) terminar las facturas (registra en Inventarios, Activos Fijos y Finanzas, y ya
puede imprimirse para el cliente); (4) confirmar; (5) cambiar la fecha de
procesamiento al cerrar el día.

**Ofertas (vista Ofertas):** se elaboran con la misma filosofía que las facturas
(combinan bienes y servicios y varias categorías). Datos y reglas: si la moneda no
es la contable, se muestra la tasa de cambio y se puede elegir otra cuenta
bancaria; se propone la fecha de procesamiento; hay que especificar una operación
del codificador (mayorista, interna, activos fijos, consignación); se puede marcar
reserva de mercancía por un número de días; si hay aranceles configurados, se
activan sus diálogos. En los renglones: +R/-D aplica recargo o descuento al
importe (el descuento con signo negativo; los porcientos pueden venir
predefinidos de los precios de venta); Vol+R/-D lo aplica al volumen, no al
importe; la columna Precios solo es editable si la configuración permite modificar
el precio de venta. Conversión: clic derecho → Convertir a Factura; la prefactura
pasa de Edición a Facturada y se genera la factura en Edición con su consecutivo.

**Facturas (vista Facturas):** aquí se hacen efectivos los movimientos de
existencias y los ingresos. Una factura convertida puede modificarse (añadir o
quitar servicios, importes, fecha) o eliminarse solo en estado de edición — al
eliminarla, la prefactura origen vuelve a edición — y toma la fecha de
procesamiento vigente aunque la prefactura sea de fecha anterior. Si la unidad
aplica pre foliado, al crearla se elige el registro de folio y el número inicial
(el sistema calcula el final y no permite editarlo). **Terminar** genera los
documentos primarios en los subsistemas vinculados; para terminar una factura
convertida desde oferta hay que abrirla y completar Forma de pago. En estado
terminada se puede cambiar la fecha e imprimir, pero ya no eliminarse, solo
anularse. **Anular** elimina los documentos generados en los subsistemas y exige
dejar constancia de la causa, con huella de fecha y usuario. **Confirmar** es lo
que genera la contabilización de los primarios (obligaciones en Finanzas, vales de
salida en Inventarios, movimientos en Activos Fijos). **Cancelar** revierte lo
registrado (cancela la obligación por cobrar en Finanzas si no se ha liquidado;
genera una entrada en Inventario por error de anotación o devolución en venta);
una factura cancelada puede imprimirse, pero siempre mostrando su estado.
Eliminar solo es posible en estado de edición.

**Trampa del consecutivo (importante):** al confirmar una factura de bienes que
generó movimientos en Inventarios con un consecutivo posterior a documentos en
edición que ya existen en Inventarios, el sistema avisa y NO permite confirmar.
Soluciones: confirmar primero los documentos de Inventarios con consecutivos
anteriores, o mover los números en Inventarios para que el vale de la factura
quede justo después del último documento confirmado.

**Trazabilidad:** tras confirmar, Ver Documentos generados (clic derecho sobre el
documento) muestra los documentos creados en cada subsistema, y con doble clic
se abre cada uno en su subsistema. Ver desglose de moneda muestra el desglose
por monedas de la factura. También se puede enviar la factura por correo
electrónico al cliente. El **Histórico de Factura** registra cada cambio de estado:
qué usuario, en qué fecha y desde qué estación de trabajo.

## 8. Reportes y consultas

- **Gestión de talones:** facturas asignadas a cada talón, canceladas y anuladas
  (reporte de facturas procesadas, canceladas y anuladas).
- **Consultas:** prefacturas ya facturadas; resumen de venta por renglones
  (filtrable por estado, almacén y categoría para ventas de Inventarios; por
  servicios y por Inventarios); resumen de ventas por clientes (por estados y
  cliente).
- **Consultas múltiples:** diseñador de formato propio de factura — orientación y
  márgenes, encabezamiento (logotipo, imagen, variables predeterminadas,
  etiquetas, tipos de letra), columnas (título, ancho, decimales, operación:
  agrupar, sumar, contar, promedio), resumen (totales, mensaje de alerta por
  recargo por mora) y pie de firma. Y generador de reportes: se elige título, tipo
  de reporte (ventas a un grupo de entidades desglosadas por surtidos, por
  entidades, grupos de surtidos por entidades o por surtidos, etc.) y columnas;
  cada columna se liga a un objeto y una propiedad (numérica o carácter) con
  título, ancho, decimales, posición, letra de columna y de título, y operación
  (Group by con orden y total opcional, Sum, Count, Ave). El resultado se ejecuta
  con filtro, se imprime o se exporta a Excel. Crear, modificar, eliminar o
  ejecutar reportes desde la vista Consultas Múltiples (botones o clic derecho).

## 9. Actividad de contratación (capítulo 9)

Vista para controlar la ejecución de los contratos según dos variables: el monto
general (si está acotado en cifra) y los productos/servicios o agrupaciones
implicados (acotados o no). El documento de contrato transita por cuatro estados:
edición, confirmado, cancelado y ajustado (un confirmado puede modificarse y pasa
a ajustado).

- *Segmento principal:* número (admite caracteres), entidad (lupa o código
  directo), fecha inicial (por defecto la de procesamiento; no admite fechas
  inferiores) y fecha final (no admite la misma fecha de inicio), observaciones.
- *Detalle por moneda:* monedas en que se ejecuta (más de una, siempre que una
  sea la contable; opcional) e importe marco si el contrato está acotado (solo si
  se eligió controlar monedas; opcional).
- *Detalles del contrato:* tipo de detalle — surtido, servicio, grupo de surtidos
  o grupo de servicios —; solo con surtido o servicio se habilita el campo código;
  moneda (si no se controló nada en el segmento de monedas, asume la contable)
  e importe tope por producto/servicio/grupo (vacío = controlar solo lo detallado,
  sin tope).
- Al guardar, el sistema pregunta si se guardan los cambios. Como resultado, en la
  captación de la factura aparece el campo contrato (no obligatorio); si se usa,
  el sistema valida todas las restricciones definidas en el contrato.
- Reportes: ventas contratadas (ejecución por contrato, filtros cliente, fecha de
  inicio, fecha final, contrato), ventas no contratadas (ventas sin campo contrato)
  y comportamiento de las ventas (todo lo vendido, cuánto está contratado y su
  comparación con lo planificado), filtrables por fechas y monedas, con impresión.

## 10. Configuración y trabajo con los impuestos (capítulo 10, 10 pasos)

Objetivo: incorporar múltiples impuestos o contribuciones sobre la venta de cada
producto; el cálculo multiplica el tipo impositivo por el precio de venta.

1. En Finanzas (nivel de Unidad, Sistema → Configuración, pestaña cobros y pagos,
   obligaciones) asociar la cuenta o cuentas al tipo de obligación de aporte al
   presupuesto.
2. Opcional: crear un concepto por cada tipo de obligación (útil para liquidarlas
   por separado); asociar los conceptos a un comprobante (Procesos →
   Comprobantes).
3. En Facturación (nivel de Unidad, Sistemas → Configuración → Impuestos y
   recargos) marcar Aplicar Impuestos sobre las Ventas.
4. Crear los impuestos en nivel de Unidad, Sistemas → Codificadores → Impuestos,
   opción adicionar: código y descripción únicos; tipo impositivo en porciento;
   base imponible — total de ventas con recargos/descuentos, o sin ellos —;
   concepto de contrapartida para la obligación de cobro en Finanzas; moneda en
   que se genera — contable (suma las monedas y aplica el impuesto al total) o
   moneda de la factura (una obligación por cada moneda presente, p. ej. CUP y
   otra); concepto de la obligación de pago con el presupuesto; concepto de
   contrapartida para el documento de obligación en Finanzas; y si se aplica a
   todos los surtidos / todos los servicios. Nota del manual: para la
   Resolución 357/2014 ningún producto o servicio se exceptúa, así que ambas
   opciones deben quedar marcadas.
5. Si no se marcó aplicar a todos, declarar en el mismo diálogo qué productos o
   servicios quedan gravados.
6. Asociar los impuestos a los conceptos de venta (Sistemas → Configuración →
   Conceptos de ventas): sin esta asociación, el impuesto NO se aplica en la
   factura aunque todo lo demás esté configurado.
7. Al guardar la factura, el impuesto ya se calcula y aparece en ella.
8. Reporte parametrizable por fechas, estados de factura y tipos de impuesto, con
   la información por factura y por renglones de las obligaciones contraídas.
   Para facturas prediseñadas existen las variables IMPFAMC (impuestos en moneda
   contable) e IMPFAOM (impuestos en la moneda de venta).
9. La liquidación de las obligaciones de impuestos sigue el procedimiento
   tradicional de liquidación de obligaciones, con filtro para localizarlas.

## 11. Cambios recogidos en los LEEME 2021–2022 (cierre del manual)

Corrección del selector de fecha al cambiar la fecha de procesamiento; mejoras en
la facturación de órdenes de servicios; mejor tratamiento de errores;
facturación de órdenes de producción de servicios (funcionalidad nueva);
corrección de la numeración en facturas terminadas y confirmadas; y mejoras en
las validaciones de los contratos por monedas al editar facturas.

## 12. Notas operativas para responder preguntas

- "¿Por qué no me deja confirmar la factura?": revisar primero el consecutivo en
  Inventarios (documentos en edición anteriores al vale) y la fecha de
  procesamiento de Inventarios frente a la de Facturación.
- "¿Por qué no se contabilizó nada?": Facturación solo contabiliza la diferencia
  de venta de insumos; si falta un comprobante, el problema está en el subsistema
  destino (obligación en Finanzas, vale en Inventarios) o en que la factura no
  está confirmada, solo terminada.
- "¿Por qué no se aplica el impuesto?": casi siempre falta el paso 6 — asociar el
  impuesto al concepto de venta — aunque el impuesto esté creado.
- "¿Puedo cambiar el precio al facturar?": solo si la configuración General lo
  permite; si no, el precio viene del catálogo de Precios.
- "¿Puedo facturar sin existencias?": solo si el tipo de factura de Inventarios
  tiene marcada la opción de prefacturar sin disponibilidad; y aun así, la
  confirmación exige resolver el movimiento en Inventarios.
- "¿Una factura terminada se puede borrar?": no; solo anularse (con causa y
  huella) o cancelarse. Borrar solo en estado de edición.
