# Normas contables cubanas para la configuración de Versat-Sarasola
**Frente 2 — Proyecto VERSAT · 2026-10-23 · Agente de investigación (subagente)**

Versat-Sarasola es un ERP cubano desarrollado originalmente por el antiguo Ministerio de la Industria Azucarera (MINAZ), comercializado por DESOFT y hoy por la empresa DATAZUCAR (Villa Clara). Es descrito como el sistema más desplegado del país; su módulo más fuerte es el de Contabilidad (12 módulos: configuración y seguridad, contabilidad general y de gastos, costos y procesos, análisis económico empresarial, control de activos fijos, etc.). Para que responda como experto sobre su **configuración contable**, la base normativa que debe conocer es el sistema de Normas Cubanas de Información Financiera (NCIF) del Ministerio de Finanzas y Precios (MFP).

## 1. El marco: NCIF, NCC y NEC

- **NCIF (Normas Cubanas de Información Financiera)**: conjunto de normas, interpretaciones e instrumentos para el registro contable, aprobados por el MFP a propuesta del **Comité de Normas Cubanas de Contabilidad (CNCC)**, constituido el 2 de mayo de 2002. Están **armonizadas con las NIIF**, adaptadas a la economía cubana.
- Comprenden: a) Normas Cubanas de Contabilidad (NCC); b) NCC para la Actividad Presupuestada; c) NCC Gubernamental; d) NCC de Costo.
- Aplican a entidades públicas, privadas, asociaciones económicas internacionales y sector cooperativo/campesino, y a la administración financiera del Estado.
- **NCC (Normas Cubanas de Contabilidad)**: generales, de armonización internacional. La **Resolución 235/2005** (30/09/2005) puso en vigor las NCIF como base del registro y aprobó las primeras 6 NCC:
  - NCC 1: Presentación de Estados Financieros
  - NCC 2: Estado de Flujo de Efectivo
  - NCC 3: Información Financiera Intermedia
  - NCC 4: Políticas contables, cambios en estimaciones y errores
  - NCC 5: Hechos ocurridos después de la fecha del Balance
  - NCC 6: Operaciones con Moneda Extranjera
  - NCC 7: Activos Fijos Tangibles (Res. 1038/2017)
  - NCC 9: Inventarios (Res. 360/2018)
  - (NCC 8: no verificada — ver lagunas)
- **NEC (Normas Específicas de Contabilidad)**: dan respuesta a hechos no regulados en las generales. Se integran a la **Sección II del Manual NCIF** (p. ej. NEC 3, NEC 4, NEC 12, NEC 17).

## 2. Estructura del Manual NCIF (verificada en resoluciones de la Gaceta)

| Sección | Contenido | Norma que la define/actualiza |
|---|---|---|
| II | Normas Específicas de Contabilidad (NEC) | Res. 20/2009 (NEC 3), Res. 60/2009 (NEC 4), Res. 935/2018 (NEC 12), Res. 373/2025 (NEC 17) |
| III | Actividad presupuestada | Res. 343/2006, mod. Res. 314/2010 (derogada por Res. 496/2016) |
| IV | Nomenclador y Clasificadores (actividad empresarial) | Res. 235/2005 orig.; actualizada por Res. 1100/2015 y vigente **Res. 494/2016** |
| V | Normas Cubanas de Contabilidad Gubernamental | Res. 303/2011 (organización del Sistema de Contabilidad Gubernamental) |
| VI | Nomencladores y Clasificadores para la Contabilidad Gubernamental | Res. 315/2010; Clasificador vigente **Res. 500/2016** |

## 3. El Plan de Cuentas (nomenclador empresarial) — Res. 494/2016

Publicada en **Gaceta Oficial No. 39 Extraordinaria, 5 de diciembre de 2016 (GOC-2016-977-EX39)**. Aprueba el Clasificador de Cuentas para la actividad empresarial, unidades presupuestadas de tratamiento especial y el sector cooperativo agropecuario y no agropecuario (Anexos 1: Nomenclador; 2: Uso y Contenido). Aplica desde el ejercicio contable 2017; deroga la Res. 1100/2015. Detalle completo en `PLAN-DE-CUENTAS.md`.

Reglas clave para configurar un ERP:
- **Subcuentas de uso obligatorio**: deben respetarse; la entidad NO puede habilitar otras sin autorización expresa del MFP. Donde no hay subcuentas obligatorias, la entidad sí puede abrir las suyas (subcuentas, análisis, etc.).
- **Ceros a la izquierda**: los sistemas informáticos pueden adaptar la codificación (p. ej. `0010` → `10`).
- **Exclusión del costo de producción**: los impuestos, tasas y contribuciones se excluyen del costo (Resuelve Tercero).
- **Período contable = cierre mensual**; **ejercicio contable/económico = cierre al final del año** (Anexo 2, Uso y Contenido).
- **999 Resultado** (naturaleza mixta): cuenta de cierre; las cuentas nominales cancelan sus saldos contra ella al final del año.
- Las **unidades presupuestadas de tratamiento especial** aplican lo de la actividad empresarial.

## 4. Reglas operativas que el ERP debe respetar

- **Moneda**: CUP. Moneda extranjera a tasa del BCC; NEC 17 "Operaciones con Moneda Extranjera resultantes del Mercado Cambiario" (modif. 1 por **Res. 373/2025**): registro de compra/venta de divisas en el mercado cambiario (segmento III, tasa flotante publicada por el BCC; Decreto Ley 113 "Sobre las transacciones en divisas"). **Res. 374/2025**: el ingreso financiero por participar en el mercado cambiario se excluye de la base del Impuesto sobre Utilidades (hasta la utilidad contable). Cuenta 698 "Ganancia o pérdida no realizada" muestra saldos de partidas monetarias revaluadas al cierre y se revierte al inicio del período siguiente.
- **Activos fijos (NCC 7, Res. 1038/2017)**: la depreciación comienza cuando el activo está disponible para su uso y cesa en la fecha más temprana entre su clasificación como mantenido para la venta y su baja en cuentas. Tasas máximas anuales deducibles: **Res. 701/2015** (vigente); **Res. 200/2026** autoriza tasas superiores (depreciación acelerada) para activos de producción/procesamiento de alimentos, deducibles del ISU. Modelo **SC-1-07** (Res. 10/07 MFP): control permanente de AFT, uso obligatorio en todas las entidades. Venta de AFT: Res. 446/2002 (compra-venta).
- **Inventarios (NCC 9, Res. 360/2018)**; movimientos de la Reserva Estatal: **Res. 221/2022**. (Métodos de valoración admitidos: pendiente de verificación en el texto de la norma — ver lagunas.)
- **Contabilidad de gestión (NEC 12, Res. 935/2018, mod. Res. 56/2021)**: cada entidad debe tener sistema de costos con centros de costo/gasto/áreas de responsabilidad, elementos de gasto, partidas de costo y bases de distribución de gastos indirectos. Vigente desde 1/1/2019, aplicación plena desde 1/1/2020.
- **Pérdidas, faltantes y sobrantes (NEC 3, Res. 20/2009)**; tarjetas prepagadas de combustible (**NEC 4, Res. 60/2009**).
- **Reserva para Pérdidas y Contingencias (Res. 49/2004)**: obligatoria para empresas estatales, sociedades mercantiles de capital totalmente cubano, UBPC, CPA, CCS fortalecidas, inversionistas en AEI y empresas mixtas/de capital totalmente extranjero (cuenta 645).
- **Certificación de software contable**: la Resolución Conjunta MFP-MIC de 8/4/2004 y la Resolución de 24/1/2005 exigen requisitos y **certificación obligatoria** de los sistemas contable-financieros sobre TI (dictamen de comisión ad-hoc sobre seguridad y adaptación a las normas cubanas).
- **Retención documental**: libros, registros, submayores, comprobantes y modelos del sistema informativo: **5 años** desde el cierre del ejercicio; respaldos y programas de sistemas informáticos: **3 años** en condiciones de operatividad.
- **Nóminas**: cuentas 455–459 Nóminas por Pagar, 460–469 Retenciones por Pagar, 480–489 Gastos Acumulados por Pagar (usable al cierre de cualquier mes), 492 Provisión para Vacaciones, 500 Provisión para pagos de subsidios de seguridad social. Modelos de nómina específicos: no verificados (ver lagunas).
- **Proformas de Estados Financieros**: **Res. 498/2016** (actividad empresarial, UP de tratamiento especial, cooperativo; modif. 4; actualizada por Res. 407/2019 con definiciones de la proforma EFE 5920-04 "Estado de Situación") y **Res. 499/2016** (actividad presupuestada; modif. 5).

## 5. Particularidades sector azucarero / Datazúcar

- Versat-Sarasola nació en el MINAZ (años 80, consolidado desde 1988); "Sarasola" homenajea al guía de los contadores azucareros cubanos por ~50 años. Hoy lo desarrolla/comercializa DATAZUCAR (Villa Clara); documentación y videos en **https://www.yhd.cu/**.
- IPLUS (sistema de Datazúcar) elabora "la contabilidad azucarera" de la zafra (módulos empresa/provincia/nación).
- Referencia de precios: Acuerdo 10284/2026 del Consejo de Ministros establece el precio base de la **caña de azúcar** (CUP/ton).
- Histórico: la Res. 348/2010 obligó a CPA y UBPC cañeras a un impuesto mínimo del 5% de sus ingresos por ventas (vigencia no verificada — ver lagunas).

## 6. Qué NO se pudo verificar (lagunas)

1. Texto íntegro de la NCC 9 (métodos de valoración de inventarios admitidos: promedio/PEPS).
2. Existencia/contenido de la NCC 8.
3. Modelos y numeración obligatoria de comprobantes contables en la norma cubana (el PCI No. 4, Res. 268/2018, cubre control interno en subsistemas contables; el detalle de comprobantes no se localizó en fuente primaria).
4. Modelos oficiales del subsistema de nóminas.
5. Vigencia actual de la Res. 348/2010 (impuesto mínimo cañero).
6. Año y texto de la Res. 337 (NEC 8 "Tratamiento Contable"), citada en mfp.gob.cu/noticia/548.

Ver `REFERENCIAS.md` para las fuentes oficiales de cada afirmación.
