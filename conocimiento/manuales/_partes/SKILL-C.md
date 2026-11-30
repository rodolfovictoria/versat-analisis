# SKILL-C — Propuesta para el skill de experto (desde el manual 2.10 de Finanzas)

> Propuesta, NO aplicada: no se editó `~/workspace/custom-skills/local-versat-expert/SKILL.md`.
> Fuente: manual 2.10 de Finanzas, Caja y Banco (179 págs.) y su comparación con la ayuda
> .chm vieja (ver `DIF-C.md`). El hallazgo central condiciona esta propuesta: la ayuda
> vieja ya contiene casi todo el manual, así que la mayoría de lo que sigue es
> **precisión y añadidos puntuales**, no una reescritura del skill.

## 1. Añadir: sección «Finanzas — mapa del módulo» (si no existe con este nivel)

Resumen de una página, en este orden, porque es el orden en que un usuario pregunta:
- Las 6 actividades y qué vista usar para cada necesidad (Banco / Caja / Financiamiento /
  Cobros y Pagos / Créditos Bancarios / Otras Operaciones). Incluir la correspondencia
  de vistas de cobro y pago por actividad (p. ej. Banco → Ingreso/Egreso; Caja → Ingreso
  en efectivo/Egreso en efectivo; Financiamiento → Entrada/Envío; Créditos → Cobros/Pagos
  de Créditos; Otras → Otros Cobros/Pagos).
- Regla de nivel: operar solo como Unidad Contable; el nivel empresarial solo consulta
  e imprime. Lista de opciones que exigen unidad: crear cuentas, fondos, talonarios,
  créditos, estados de cuenta, iniciar procesamiento, gestionar comprobantes.
- Secuencia de puesta en marcha: Configuración Predeterminada → Codificadores →
  Configuración → Carga Inicial → Iniciar Procesamiento (fecha irreversible) → operación.
  Subrayar que la Configuración Predeterminada debe ejecutarse antes de la Carga inicial
  y antes de Configuración, y que su botón Comprobantes solo se activa tras iniciar
  procesamiento.

## 2. Añadir: «Conceptos de contrapartida» como concepto central del módulo

Hoy el skill explica bien cuentas y comprobantes; el manual muestra que la pregunta
«¿por qué no me aparece / no me contabiliza?» casi siempre se responde desde aquí:
- Definición: el concepto es la otra pata de la partida doble y el nivel mínimo de
  codificación; su importe se desglosa según su tipo.
- Reglas de oro: cuentas solo a nivel de unidad; cuentas solo si el tipo es cuenta
  contable; en Carga Inicial, cuentas transitorias (salvo anticipados, que llevan la
  cuenta real: pagos 146/147, cobros 430); concepto de tipo Cobros y Pagos exige tipo de
  fondo asociado o no aparece en el documento; concepto no modificable/eliminable si ya
  se usó; cada criterio de contabilización (concepto × operación: confirmación, ajuste,
  cancelación) solo se asocia a un tipo de comprobante.
- Catálogo de tipos con documento típico y efecto al confirmar (fondos de caja, cuenta
  bancaria, crédito bancario, intereses bancarios, cuenta contable, recibos de ingreso,
  cheques recibidos, operaciones anticipadas, cheques certificados, liquidación de
  anticipadas, obligación por factura/reclamación/pendiente a documentación/trabajador,
  anticipos, liquidación de anticipos).
- **Nuevo (verificado ausente en la ayuda):** los tres tipos que generan obligaciones
  automáticamente al usarse en un cobro/pago: Creación de obligación por Factura,
  Creación de Aporte/Adeudo con el Presupuesto, Creación de Obligación a trabajador.
  Marcar como «confirmar en el ejecutable 2.10» antes de presentarlo como definitivo.

## 3. Añadir: procedimientos paso a paso con sus reglas duras (tabla de consulta)

Incorporar como recetas, no como prosa, estos procedimientos del manual:

| Procedimiento | Reglas duras que el skill debe citar |
|---|---|
| Crear cuenta bancaria | Un fondo mínimo; una sola cuenta contable de último nivel por fondo; sin modificar/eliminar con operaciones; cambio de cuenta contable solo por comprobante de transferencia de saldo |
| Estado de cuenta y conciliación | Un estado por día; saldo inicial editable solo en el primero; solo se elimina el último; fórmula saldo final = inicial + créditos − débitos ± diferencias ± correcciones; marcar sin Aceptar no adiciona operaciones; causas de descuadre en orden |
| Talonarios (banco y recibos) | Estados Disponible/En uso/Terminado; no modificar/eliminar en uso; fichas Procesados/no Usados/Cancelados/en Tránsito (o por Depositar); recibos: consecutivo nuevo cada año |
| Transferencia entre fondos | Invocar desde la actividad del fondo origen; mismo tipo/misma moneda → Otros Pagos (OP-XXX); mismo tipo/distinta moneda → Compra de Moneda (CMON-XXX); nunca para reembolsos ni financiamiento; requiere conceptos y tipos de transferencia en Codificadores |
| Arqueo de caja | Un arqueo por día; por fondo independiente; límite aprobado en el cuadre de fondos fijos; diferencia → ajuste automático (Otros Cobros/Pagos) con conceptos 105-Faltante / 106-Sobrante (códigos nuevos frente a la ayuda); solo se elimina en Edición; preliminar sin confirmar, oficial confirmado |
| Reembolso de fondo fijo | Solo con contrapartida tipo Reembolso (Fondo de Caja solo modifica el límite o liquida anticipos); asistente con egresos marcados; documento típico cheque nominativo; no recomendable si la extracción es en moneda distinta a la del fondo |
| Anticipos | Ciclo pendiente → liquidado → reembolsado; no utilizado → cancelado no utilizado (reversión del asiento); anular liquidación deja huella de Cancelación en la historia; fecha tope obligatoria; si el control va por Modelo de dieta/pago menor, cuentas de anticipo con tipo ANTICIPO, sin aperturas de análisis y sin saldo en carga inicial |
| Operaciones anticipadas | Definición (al menos un concepto de tipo anticipada); debe liquidarse; dos vías: documento de liquidación o opción Liquidar de la vista; liquidación total o parcial con importe por defecto = mínimo (pendiente, documento) |
| Créditos y remesas | Estados Aprobada → En proceso → Amortizada, con Prorrogada y Vencida (nueva tasa, asientos); remesa modificable/eliminable solo sin recibir/enviar; crédito no eliminable con dinero recibido/enviado; intereses = importe por amortizar × tasa × 0,01 / 360, hasta el día anterior a la fecha de proceso, inhabilitado hasta cambiar de fecha |
| Financiamiento | Tabla de 4 casos para el documento de entrada (transferencia/efectivo × misma/distinta moneda); ajuste = transferencia entre fondos corrientes/inversiones; 20 referencias del estado con sus fórmulas |
| Documentos | Estados Editado (OK/error) → Confirmado → Ajustado → Cancelado; Validar antes de confirmar; Guardar = salvar en edición / ajustar en confirmado; eliminar solo en edición; documentos por adelantado quedan en edición hasta alcanzar su fecha; cambio de cuentas solo para obligaciones, letras, anticipadas y anticipos |
| Letras de cambio | 4 variantes; descuento al vencimiento y antes del vencimiento no automatizados como estados; descuento anticipado = Cobro Automático + concepto de anticipadas, liquidar al vencimiento; protesto = ajuste a efectos en litigio, desde aceptada |

## 4. Añadir: configuración de Finanzas (fichas y cuentas de ejemplo)

- Ficha General → Actividades (qué documento/concepto/fondo ve cada actividad),
  Cheques recibidos (un fondo por moneda si hay dos monedas), Multimoneda (matriz de 4
  combinaciones valuación diaria × siempre firme; Caja/Banco siempre firme y automática;
  obligaciones firmes solo al cierre del ejercicio), Otras (IVA no concebido en territorio
  nacional; gasto financiero en compra/venta de moneda).
- Ficha Cobros y Pagos → Cuentas por tipo de obligación y moneda (factura emitida
  135/136; recibida 410/411/420; aporte 440; adeudos 164/165; pagar a trabajadores 565;
  reclamación emitida 334; reclamación recibida 565); Conceptos de Obligación (habilita
  Liquidar en vistas y paginado por tipo); Caducidad (30 días general, o Días Cobro/Pago
  por entidad); Subsistemas (92 por pagar / 93 por cobrar de subsistemas, que NO se
  muestran en documentos propios de Finanzas: si se necesitan ahí, crear dos pares
  nuevos); Letra de cambio (tipos y cuentas por estado y moneda).
- Ficha Financiamiento (vistas, cierre por destino, cierre; cuentas de fluctuación),
  Crédito Bancario (tipos a nivel de empresa; cuentas por estadio: crédito, prórroga,
  vencimiento, intereses; solo créditos no revolventes), Caja (liquidación de anticipos:
  100, 101, 21, 103, 104; arqueo: 105, 106; cuentas matriz por tipo de fondo), Banco
  (caducidad de cheques y causa de cancelación, previa en Codificadores).
- Cuentas controladas: al configurar cuentas para obligaciones, letras, créditos,
  anticipados, fondos y cuentas bancarias, solo Finanzas afecta sus saldos.

## 5. Corregir en el skill (si lo dice de otro modo)

- **Terminología:** añadir el sinónimo «Cheque Bancario Emitido/Recibido (manual 2.10) =
  Cheque Nominativo Emitido/Recibido (ayuda vieja)». Responder con ambos nombres.
- **Contexto monetario:** eliminar cualquier resto de dualidad CUC/CUP como esquema
  vigente. Redacción correcta: multimoneda con una sola moneda contable (en Cuba, el CUP,
  que puede no ser la moneda contable si la entidad define otra funcional) y resto de
  monedas con tasa actualizable; la dualidad y el CUC están eliminados.
- **Remisión de instalación/protección:** si el skill remite la instalación de Finanzas
  a este manual, corregir: el manual 2.10 remite requisitos, instalación, registro y
  prórroga al manual de Configuración; la ayuda vieja sí traía instalar/desinstalar y
  protección como temas propios.
- **No presentar como «nuevo en 2.10»** (ya estaban en la ayuda): transferencia entre
  fondos, fondos reembolsables, vista Anticipos, usuario simplificado, liquidación de
  obligaciones desde el menú, cambio de cuenta a nivel de fondo, conciliación con
  diferencias/correcciones, flujo de caja, créditos otorgados, letras con protesto y
  descuento anticipado. Ver `DIF-C.md` § 1-2 para la lista completa verificada.

## 6. Añadir: herramientas de conversión y nota histórica (sin valor operativo diario)

- Conversor VL54 (Contabilidad General en tránsito → ficheros de texto Versat) y
  herramienta en Excel para la carga inicial de documentos primarios en Finanzas;
  conversión por personal capacitado, como servicio de consultoría adicional del
  implantador. Útil solo para preguntas de migración/carga inicial.
- Nota histórica: LEEME 2021-2022 (arreglos en contrapartidas de liquidación, tratamiento
  de errores, incidencias de certificación, optimización de obligación de cuentas
  bancarias, cambio de fecha, diálogo de error del arqueo); en 2023 no hubo nuevas
  versiones. No usar para diagnosticar la 2.10.

## 7. Guion de respuestas rápidas (preguntas frecuentes que el manual deja cerradas)

- «No puedo modificar/eliminar X» → regla general + vía alternativa (comprobante de
  transferencia de saldo, ajuste o cancelación según el caso).
- «No me cuadra la conciliación» → orden de verificación (no registrado / no marcado /
  saldo mal tecleado / diferencia no declarada) + trampa de Aceptar.
- «El concepto no aparece» → actividad habilitada + tipo de documento correcto +
  tipo de fondo asociado.
- «El documento no confirma» → validar: desglose = concepto, conceptos = documento,
  cuentas de débito/crédito correctas.
- «¿Reembolso o fondo de caja?» → fondo fijo reembolsable solo con Reembolso.
- «¿Qué documento uso?» → tabla de financiamiento (4 casos), descuento de letra,
  depósito de cheques/recibos, transferencia entre fondos.
- Atajos: F2 nuevo, F3 abrir, F5 eliminar, Ctrl+G guardar/ajustar, Ctrl+H historia,
  Ctrl+P imprimir talonarios de caja, barra espaciadora para marcar en diálogos.

## 8. Verificación pendiente antes de dar por definitivo el § 2 (tipos que generan obligaciones)

- Comprobar en el ejecutable 2.10 (Codificadores → Tipos de contrapartida) si existen
  «Creación de obligación por Factura», «Creación de Aporte/Adeudo con el Presupuesto» y
  «Creación de Obligación a trabajador». Es la única novedad funcional localizada frente
  a la ayuda; si no existen en el ejecutable, bajarla a «documentada en el manual, no
  confirmada en el sistema».
