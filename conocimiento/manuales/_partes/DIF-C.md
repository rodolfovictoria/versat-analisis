# DIF-C — Manual 2.10 de Finanzas, Caja y Banco vs. ayuda .chm vieja

> Manual: `8-4-Manuales-Versat_2.10.0-Finanzas-MC-.pdf` (179 págs., nov. 2023).
> Ayuda comparada: `~/workspace/goals/versat/conocimiento/rea/ayuda/Finanzas y Caja.md`
> (5.881 líneas). Método: búsqueda por términos en el texto completo de la ayuda
> (grep, insensible a mayúsculas). Solo se afirma «no está en la ayuda» cuando la
> búsqueda devolvió 0 ocurrencias; se indica el término buscado en cada caso.
> Advertencia de método: 4 temas de la ayuda aparecen truncados en la extracción
> (marca de recorte en el texto), por lo que una ausencia por grep es «no localizado en
> el texto extraído», no una prueba absoluta de ausencia en el .chm original.

## Hallazgo principal: el solapamiento es casi total

Contra lo que cabría esperar de una ayuda «vieja», la ayuda .chm ya contiene la inmensa
mayoría del contenido del manual 2.10, incluidas las funciones que el propio manual
presenta como «de esta versión» o «nueva disposición». Comprobado con grep en la ayuda:

- «Transferencia entre fondos»: 15 ocurrencias, incluida la frase «nueva disposición en
  esta versión relacionada con la transferencia entre fondos» en las vistas de Banco,
  Caja, Cobros y Pagos, Créditos y Otras Operaciones.
- Fondos reembolsables y su nuevo atributo («a partir de esta versión tendrán un nuevo
  atributo»): presente, con el asistente de reembolso y la regla de usar contrapartida
  tipo Reembolso y no Fondo de Caja.
- Vista Anticipos, Modelo de dieta, Modelo de pago menor, Modelo de liquidación de
  anticipos: presentes (dieta: 5 ocurrencias; pago menor: 2; liquidación de anticipos
  con sus códigos 100, 101, 21, 103 y 104: presentes en la ficha Caja de la configuración).
- Usuario Simplificado: 6 ocurrencias.
- Liquidación de obligaciones desde el menú contextual («nueva modalidad»): presente.
- Cambio de cuenta / mostrar cambio de cuentas: 11 ocurrencias; cuenta contable de
  último nivel, una sola por fondo: presente («a partir de esta actualización cuando se
  especifica la cuenta contable… tiene que ser de último nivel»).
- Estados de cuenta con cambio de lugar («en esta actualización… cambia el lugar»),
  diferencias/correcciones con el banco y fórmula de conciliación: presentes.
- Arqueo con regla de un solo arqueo por día, ajuste automático por faltante/sobrante y
  eliminación solo en edición: presentes.
- Flujo de caja (6 tipos de fila), financiamiento con sus 20 referencias, créditos
  solicitados/otorgados con remesas y prórrogas, fórmula de intereses
  (importe × tasa × 0,01 / 360): presentes.
- Letras de cambio (descuento antes del vencimiento, protesto), documentos bloqueados,
  documentos por adelantado, operaciones entre dependencias, cuentas controladas,
  caducidad de obligaciones (30 días): presentes.
- Los 21 tipos de documento de pago y los 10 tipos de obligación del manual coinciden
  con el índice de la ayuda.

Consecuencia práctica: **el manual 2.10 no aporta, frente a esta ayuda, un salto
funcional grande**. Su valor diferencial está en (a) cuatro contenidos verificados como
ausentes, (b) cambios de terminología y de contexto (post-CUC), y (c) la reorganización
y el mayor detalle expositivo de varios procedimientos. No debe presentarse al usuario
como «nuevo en 2.10» nada de la lista anterior.

## 1. Contenidos del manual 2.10 NO localizados en la ayuda (con término buscado)

### 1.1 Herramientas de conversión para la carga inicial (cierre del manual, págs. 175-176)
- El manual describe un **Conversor para el VL54** (sistema de tránsito de Contabilidad
  General) que convierte su información primaria a ficheros de texto con formato Versat,
  y una **herramienta en Excel** diseñada para la carga inicial de documentos primarios
  en Finanzas (o, en su defecto, una herramienta propia del implantador según la
  estructura de los ficheros de importación), con la nota de que la conversión es un
  servicio de consultoría adicional.
- Búsquedas en la ayuda: «VL54» → 0; «Conversor» → 0. («herramienta» da 52 ocurrencias,
  pero todas corresponden a «barra de herramientas», no a una herramienta de conversión;
  «tránsito» solo aparece en cuentas transitorias, no en el sistema VL54.)

### 1.2 Resumen de los LEEME 2021-2022 (pág. 177)
- El manual cierra con el resumen de los LEEME del último trimestre de 2021 a diciembre
  de 2022 (en 2023 no hubo nuevas versiones): arreglos en contrapartidas de liquidación
  de obligaciones, mejor tratamiento de errores, incidencias de certificación y de
  usuarios, optimización del proceso de obligación de cuentas bancarias y obligaciones,
  mejora del mecanismo de cambio de fecha y arreglo del diálogo de error en el arqueo.
- Búsquedas en la ayuda: «LEEME» → 0; «2021» → 0. La ayuda no trae historial de versiones.

### 1.3 Tipos de contrapartida que generan obligaciones automáticamente (Cap. II, § Codificadores)
- El manual define tres tipos nuevos: **Creación de obligación por Factura**,
  **Creación de Aporte/Adeudo con el Presupuesto** y **Creación de Obligación a
  trabajador**: al usarse en un cobro o pago, generan la obligación automáticamente, sin
  documento previo.
- Búsquedas en la ayuda: «Creación de obligación» → 0; «generan obligaciones» → 0;
  «obligaciones automáticamente» → 0; «Creacion» (sin tilde) → 0 en ese sentido (solo
  «creación del Fondo fijo»).

### 1.4 Códigos 105 y 106 del arqueo de caja (Cap. II, § Configuración, ficha Caja)
- El manual nombra los conceptos de la página Arqueo de Caja: **105-Faltante de medios
  monetarios** y **106-Sobrante de medios monetarios**, y explica que al confirmar el
  arqueo se genera automáticamente un documento de Otros Pagos con el concepto
  configurado.
- Búsquedas en la ayuda: «105» → 0; «106-» → 0; «Faltante de medios» → 0;
  «Sobrante de medios» → 0. Matiz: la ayuda sí describe el ajuste automático por
  faltante/sobrante al confirmar el arqueo y sí trae los códigos vecinos 100, 101, 21,
  103 y 104 de la liquidación de anticipos; lo ausente es específicamente la
  codificación 105/106 del arqueo.

## 2. Cambios de terminología y de contexto (mismo concepto, distinta presentación)

### 2.1 «Cheque Bancario» frente a «Cheque Nominativo»
- El manual 2.10 titula los tipos 1 y 2 como **Cheque Bancario Emitido** y **Cheque
  Bancario Recibido**. Búsqueda en la ayuda: «Cheque Bancario» → 0; la ayuda usa
  «Cheque Nominativo Emitido/Recibido» (12 ocurrencias). Es el mismo documento (mismos
  requisitos de talonario y mismos atributos); cambia el nombre. Conviene responder con
  ambos nombres para no confundir a un usuario de la ayuda vieja.
- El resto de nombres de documento coincide (cheque certificado, transferencia
  electrónica, modelos 150-520, 107-528, CR-09, compra/venta de moneda, cobro/pago
  automático, recibo de ingreso, modelo de depósito, otros cobros/pagos, liquidación de
  cobros/pagos).

### 2.2 Contexto post-CUC
- El manual 2.10 afirma que los mecanismos de dualidad monetaria **ya no se utilizan**
  tras la eliminación del CUC, y que la moneda contable puede no ser el CUP.
- La ayuda vieja aún presenta la dualidad como vigente: «una Moneda Alternativa si
  existe dualidad monetaria (CUC para nuestro país)». Búsqueda: «CUC» → 8 ocurrencias
  en la ayuda. Para preguntas actuales, manda el manual: no invocar la dualidad CUC/CUP
  como esquema vigente.

### 2.3 Reorganización de capítulos
- Manual 2.10: Parte I Fundamentos (introducción, generalidades, requisitos,
  autenticación, registro/prórroga) → Cap. I Estructura (6 actividades) → Cap. II
  Configuración y procesamiento de documentos → Cap. III Glosario al final.
- Ayuda vieja: Cap. I Aspectos Generales (introducción, **instalar/desinstalar el módulo
  de Finanzas, protección**, glosario al inicio) → Cap. II Estructura → Cap. III
  Configuración y procesamiento.
- El manual 2.10 **no trae como temas propios** la instalación/desinstalación ni la
  protección: los remite al manual de Configuración (requisitos técnicos, registro y
  prórroga también se remiten allí). La ayuda sí los trae como temas 1.1 y 1.2. En
  sentido inverso, el manual desarrolla como secciones propias la autenticación por
  roles (Especialista Principal) y la descripción general de funcionalidades, que en la
  ayuda aparecen dispersas (protección y niveles de acceso sí están, pero sin la
  estructura Parte I/II del manual).

## 3. Mayor detalle expositivo en el manual (tema presente en la ayuda, pero el manual lo desarrolla más)

Estos puntos existen en la ayuda pero el manual 2.10 los explica con un nivel de detalle
útil para responder con precisión; se listan para que el skill los tome del manual y no
de la ayuda:

- **Conciliación bancaria:** fórmula completa con diferencias y correcciones, método de
  saldo ajustado según libro vs. según banco, y las tres causas típicas de descuadre
  ordenadas (operaciones no registradas, operaciones no marcadas, saldo final mal
  tecleado), más la advertencia de que marcar operaciones sin pulsar Aceptar no las
  adiciona al estado.
- **Transferencia entre fondos:** matriz completa (mismo tipo/misma moneda → Otros Pagos;
  mismo tipo/distinta moneda → Compra de Moneda), regla de desde qué actividad invocar
  según el fondo origen, papel de los conceptos Origen/Destino, y códigos OP-XXX/CMON-XXX.
- **Financiamiento:** las 20 referencias del Estado de Financiamiento Recibido con sus
  fórmulas (disponible, por recibir, sobrantes a fin de año) y la tabla de 4 casos para
  elegir el documento de entrada (transferencia/efectivo × misma/distinta moneda).
- **Valuación multimoneda:** las 4 combinaciones de «valuar diario» × «siempre firme» y
  la regla de que la valuación diaria de Caja y Banco es automática y siempre firme,
  mientras que la de obligaciones se hace firme solo al cierre del ejercicio.
- **Cuentas de la configuración de obligaciones:** tabla por tipo de obligación con
  cuentas de ejemplo (135/136, 410/411/420, 440, 164/165, 565, 334) y por moneda.
- **Conceptos de contrapartida:** ejemplos resueltos paso a paso (servicio prestado;
  servicio bancario) y el catálogo de tipos con su documento típico y su efecto al
  confirmar (fondos de caja, cuenta bancaria, crédito bancario, intereses, recibos,
  cheques recibidos/certificados, anticipadas, liquidación de anticipadas, obligaciones
  por factura/reclamación/pendiente a documentación/trabajador, anticipos).
- **Letras de cambio:** las 4 variantes (emitida/recibida × para cobrar/pagar), la no
  automatización de los estados de descuento, las dos variantes de tratamiento de la
  diferencia en el descuento anticipado, y el protesto como ajuste a efectos en litigio.
- **Glosario final (Cap. III):** definiciones operativas de Renovar, Estado de Cuenta
  inicial, Carga Inicial, cuentas controladas, operación entre dependencias y criterio
  de contabilización, reunidas en un solo capítulo (en la ayuda el glosario abre el
  manual y es más breve).

## 4. Lo que el manual 2.10 NO trae frente a la ayuda (diferencia inversa)

- Instalación/desinstalación del módulo y protección como temas propios (ver § 2.3):
  la ayuda los trae; el manual remite a Configuración. No es una pérdida funcional, es
  una remisión, pero un usuario que busque «cómo instalar Finanzas» no lo encontrará en
  este manual.

## 5. Conclusión para el trabajo posterior

- Base de conocimiento: la ayuda .chm y el manual 2.10 son, en contenido funcional,
  prácticamente el mismo texto con reorganización y actualización de contexto. No hay
  que reescribir el skill desde cero por este manual.
- Añadir al skill únicamente: § 1.1 (conversor VL54 / herramienta Excel de carga
  inicial), § 1.2 (nota histórica LEEME 2021-2022, sin valor operativo), § 1.3 (tipos que
  generan obligaciones automáticamente), § 1.4 (códigos 105/106), § 2.1 (sinónimo Cheque
  Bancario = Cheque Nominativo) y § 2.2 (dualidad CUC superada). El detalle del § 3
  sirve para precisar respuestas, no para crear secciones nuevas.
- Verificación pendiente (fuera de este análisis documental): confirmar en el ejecutable
  2.10 si los tipos de contrapartida del § 1.3 existen realmente como tales en
  Codificadores, ya que son la única novedad funcional localizada.
