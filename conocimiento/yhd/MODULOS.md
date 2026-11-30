# Versat-Sarasola — Módulos / Subsistemas

**Proyecto VERSAT · Frente 1 — 2026-10-23.** Todo lo descrito proviene de fuentes públicas (ver `REFERENCIAS.md`). Donde la fuente es antigua o parcial, se indica.

> **Conteo de módulos:** 10 (2010) → 12 (literatura académica ~2010) → **14** (prensa/Datazúcar, 2022). La **2.10.0 "Edición TCP"** trae solo **8 subsistemas** (LEEME oficial dic-2021). La lista de 14 se reconstruye a partir de todas las fuentes; el nombre exacto de cada uno puede variar según versión.

## Mapa general (14 subsistemas, versión completa)

1. **Configuración General** (núcleo: codificadores, parámetros, seguridad, salvas)
2. **Contabilidad General** (núcleo contable: comprobantes, períodos, estados financieros)
3. **Finanzas** (banco, caja, cobros/pagos, créditos bancarios)
4. **Inventarios** (almacenes, kárdex, custodios)
5. **Activos Fijos** (AFT: altas, movimientos, depreciación)
6. **Nómina de Salarios** (conceptos de pago, asistencias, tratamientos por lotes)
7. **Planificación** (presupuestos por etapas, talones/proformas, normas)
8. **Costos y Procesos** (+ Producción)
9. **Facturación** (tipos de factura, conceptos, talones, integración con Inventarios/Finanzas/Contabilidad)
10. **Contratación** (ventas, compras; precios contratados)
11. **Útiles y Herramientas** (custodios)
12. **Análisis Económico Empresarial**
13. **Precios** (listas de precios, catálogos por moneda, descuentos)
14. **Punto de Venta** (ventas minoristas; cajas registradoras o resúmenes)
(+ **Diseñador de Reportes** — talones con expresiones, reportes a conveniencia — incluido en la edición TCP como subsistema propio)

---

## 1. Configuración General — el núcleo

> "Constituye el núcleo de la gestión de todo el sistema… su objetivo: que se cumplan los principios de control interno de las Normas y Principios Generales de Contabilidad, la seguridad de los datos y la definición de usuarios y accesos por subsistema y unidad contable." (LEEME 2.10.0)

- **Tres actividades clásicas** (documentación 2014): **Codificadores** (Unidades Contables, Áreas de Responsabilidad, Trabajadores, Almacenes, Custodios de Útiles y Herramientas, Proveedores y Clientes), **Parámetros** (Ejercicios, Formatos, Monedas) y **Seguridad** (Usuarios, Permisos).
- Parámetros generales de la entidad; **salvas automáticas y manuales**; revisión de salvas/restauras en el servidor; restauración de BD desde la herramienta integrada.
- **Niveles/unidades:** multiempresa: *unidad contable*, *entidades*, *grupos de entidad* (ej. 0100 Unidades Presupuestadas, 0101 Empresas del Poder Popular).
- Monedas: CUP / CUC / USD aparecen en la configuración histórica (los ejemplos públicos usan las tres; el estado actual del CUC no se verificó).

## 2. Contabilidad General — la columna vertebral

> "Núcleo contable… centralizar el registro, control y clasificación de las operaciones económico-financieras." (LEEME 2.10.0)

- **Clasificador de cuentas** común a todos los subsistemas (alineado al Plan Contable Cubano).
- Estructuración de **comprobantes contables**; **comprobantes patrones y recurrentes**; definición de **períodos contables y su cierre**.
- Recibe (previa revisión) todos los comprobantes generados por los demás subsistemas.
- Conciliación de saldos de cuentas controladas por otros subsistemas; chequeo de **cuentas transitorias**.
- Reportes: **Balance de Comprobación, Estado de Ganancia o Pérdida**, estados financieros parametrizables ("diseño y obtención de los estados financieros que se establezcan").
- Operaciones automáticas en los **cierres de ejercicio** (la comp. 220917 de la 2.10.0 trajo una herramienta específica para optimizarlo).
- ⚠️ Error típico documentado por YHD: *"Esta operación introduce errores en el comprobante… Débitos-Créditos"* al confirmar.

## 3. Finanzas

- Actividades: **Banco, Caja, Cobros y Pagos, Créditos Bancarios y Otras operaciones financieras**.
- Trabaja sobre **documentos primarios** con **conceptos de cobros y pagos definidos por el usuario** (modelan la actividad económico-financiera de cada entidad).
- Tributa sus operaciones a Contabilidad en forma de **comprobantes**; **recibe las obligaciones** generadas por Inventarios, Activos Fijos y Punto de Venta.
- Conciliación bancaria (prensa: "se lleva diariamente"); control de obligaciones por pagar/cobrar.
- ⚠️ Documentado por YHD: habilitar **tipos de documento y conceptos de contrapartida por actividad**; error *"Falló la exportación de los Reportes de Finanzas. No tiene configurado el grupo de Exportación"*.

## 4. Inventarios

- Control de la documentación primaria de **almacenes**; inventario **perpetuo multi-almacén**; control estricto de existencias, reservas y disponibilidad.
- Documentos de **entrada**: compras, devoluciones, producción terminada. Documentos de **salida**: vales de consumo, facturas, transferencias (a producción o ventas).
- Genera **obligaciones de pago** hacia Finanzas por las adquisiciones.
- Reportes: **Kárdex (existencias y costos), Existencias, Movimientos, Documentos**; conciliación de saldos de almacén; inventario físico; reclasificación contable; **custodios** (alta, cuentas y conceptos).
- ⚠️ Comp. 220801 (2.10.0): corrigió el *falso error al confirmar documentos* y la *creación de documentos desde Facturación y Punto de Venta*.

## 5. Activos Fijos (AFT)

- Control de AFT **por área y responsable**; movimientos según lo normado en el país; consulta de cada documento en cualquier momento.
- **Asientos automáticos** según el tipo de movimiento; **depreciación automática**; **cuadres contables con Contabilidad** en valor y depreciación acumulada por grupo de AFT.
- Codificadores: estados de los activos, grupos de activos, codificador de AFT, conceptos de documentos, consecutivos.
- Desde Facturación se puede vender un AFT: genera el documento en Activos y la obligación en Finanzas automáticamente (si está configurado).

## 6. Nómina de Salarios

- Modela el ambiente real mediante **documentos primarios, configuración de procedimientos y vocabulario cotidiano**; adaptable a cambios en procedimientos y legislación de pagos.
- Al configurar se definen: **impuestos, bonificaciones, condiciones anormales, retenciones, descuentos, penalizaciones**, etc., con sus parámetros numéricos.
- **Conceptos de pago**: definen todas las variantes de cálculo y su tratamiento contable (ej. "Trabajadores Contratados en el Mantenimiento", pago con Fondo de Ciencia y Técnica).
- Valores y procedimientos a nivel de **trabajador, ocupación o cargo** (por defecto).
- Nóminas por **tratamientos por lotes**: selecciones masivas, filtros, asistentes, cortar/pegar desde nóminas anteriores o patrones; excepciones puntuales por trabajador.
- Intercambio con **Excel** para cálculos complejos (exportar tiempo/importe, completar el resto en el subsistema).
- ⚠️ YHD documenta: *"Nómina: importar asistencia desde CSV con el asistente"*.

## 7. Planificación (el más documentado académicamente)

Fuente principal: Moya Romero (2009, eumed.net) + página de Datazúcar. Orientado a la **esfera presupuestada** (generalizable al sector empresarial).

- **Objetivos:** cubrir todas las etapas de elaboración de planes (presupuestado, empresarial, cooperativo); integrar **Plan y Ejecución bajo la misma concepción contable-financiera** (mismas cuentas, centros de costo, subelementos); **una única BD con Plan y Real** para comparar y analizar; alimentar a Finanzas/Tesorerías.
- **Etapas:** *Anteproyecto → Desagregación → Ejecución*. Versiones del plan (una sola **oficial** por ejercicio).
- **Niveles de acceso:** Rector / Especialista / Consultor de Planificación.
- **Interfaz:** menú principal, barra de herramientas, panel vertical izquierdo (Presupuestos, Indicadores, Proformas, Restricciones), panel informativo derecho; ayuda con F1.
- **Cierres encadenados:** iniciar el procesamiento en Planificación hace que el cierre de Contabilidad espere por el cierre del período en Planificación.
- Reportes: totales por SRG (Sector-Rama-Grupo), por Unidad-SRG, gastos por inciso/epígrafe, reporte de normas, PITS, restricciones por normas; cifras en unidades, miles o millones.

## 8. Costos y Procesos / Producción

- Citado en la literatura (EICMA 2010) y en el diagnóstico YHD ("Inventario, Producción, Costos, Finanzas, Contabilidad").
- La comp. 220801 de la 2.10.0 menciona el "actualizador" de Producción (detalle no publicado).
- Un caso de estudio externo (1library) confirma que la entidad "se limita al empleo de órdenes de taller" cuando no usa el sistema de costos del Versat — es decir, el subsistema contempla planificación, cálculo y registro del costo.

## 9. Facturación

Fuentes: ejercicio práctico en Scribd ("Facturación en VERSAT Sarasola") + video de YouTube (17 min) + LEEME.

- **Tipos de factura:** Inventario, Servicios, Activos Fijos (y Punto de Venta). Cada tipo se habilita con opciones: *realizar documento* (en Inventario/AFT) y *realizar obligación* (en Finanzas).
- **Configuración por niveles** (Sistema → Configuración): Ficha General (modificar precio de venta, decimales), Ficha Conceptos de Venta, Ficha Tipos de Facturas, Ficha Impresión (papel 27.9×21.6 cm, márgenes 1.4 cm, orientación vertical).
- **Conceptos de facturación por tipo** (Sistema \ Conceptos de Facturación): cada concepto mapea cuentas por **moneda** (ejemplos históricos: 135/136/137 Cuentas por Cobrar CUP/CUC/USD; 901 Ventas; 810 Costo de Venta; 800 Devoluciones y rebajas; 950*19 Otros ingresos).
- **Talones** de facturas: código, descripción, categoría, formato de consecutivo (ej. `001 Facturas emitidas, categoría Factura, formato Año*Cons, posición del consecutivo 2`).
- Integración: *Afecta Módulo Contabilidad / Inventarios / Cuentas por Cobrar* (casillas); última factura/recibo/nota de crédito impresa; caja por defecto; moneda de facturación.
- Criterio de contabilización: *"Diferencia en Venta productos de insumo"* (por debajo/encima del costo).

## 10. Contratación

- Gestión de **ventas, compras y facturación** (agrupación usada en el "Versat ERP" nuevo).
- Precios contratados de insumos por entidad/grupo (Configuración → Entidades → Ficha Precios Contratados Insumos; ej. insumo `183010001 Pintura Oxido Rojo` a $10.00 CUP).

## 11. Útiles y Herramientas

- Submódulo con **custodios**: alta de custodios, cuentas y conceptos asociados. Aparece también como codificador dentro de Configuración.

## 12. Análisis Económico Empresarial

- Citado en la literatura como uno de los 12 módulos (EICMA 2010). Detalle funcional no encontrado en fuentes públicas.

## 13. Precios (nuevo en 2.10)

- Control de **precios de venta** mayoristas y minoristas; **listados de precios y catálogos por moneda** según características del cliente; **descuentos**.
- Intrínsecamente ligado al **Punto de Venta**: control centralizado de precios.

## 14. Punto de Venta (nuevo en 2.10)

- Gestión de **ventas minoristas** de productos y servicios; estrecha interrelación con **Inventarios y Finanzas** (elabora documentos para ambos).
- Opera con **cajas registradoras** o por **resúmenes de ventas**; informes detallados en plataforma unificada.

## 15. Diseñador de Reportes (nuevo en 2.10)

- El usuario confecciona **talones** (filas × columnas) y con **expresiones** obtiene información del sistema: reportes propios para uso interno o de terceros, independiente del tipo de entidad.

---

## Glosario de términos propios del sistema

| Término | Significado |
|---|---|
| **Subsistema** | Cada módulo del Versat (Configuración, Contabilidad, Finanzas…) |
| **Unidad contable** | Empresa/entidad dada de alta en el sistema; se puede "cambiar de unidad contable" para trabajar en otra |
| **Documento primario** | Documento fuente de la operación (factura, vale, nómina…); todo nace de él |
| **Comprobante (contable)** | Asiento generado (manual o automáticamente) que tributa a Contabilidad General |
| **Comprobante patrón / recurrente** | Plantilla de comprobante reutilizable |
| **Tributar** | Enviar/transferir información o comprobantes de un subsistema a otro (ej. "tributa a Contabilidad") |
| **Talón** | Plantilla/modelo de captura o reporte (filas a llenar por el usuario); también talonario de facturas |
| **Proforma** | Talón ya llenado con datos por las unidades |
| **Concepto** | Regla configurable que mapea una operación a cuentas contables (conceptos de cobro/pago, de facturación, de venta, de documentos de AFT…) |
| **Contrapartida** | Cuenta contraria en el asiento; "conceptos de contrapartida por actividad" (Finanzas) |
| **Codificador / nomenclador** | Catálogo maestro (cuentas, almacenes, trabajadores, proveedores…) |
| **Grupo presupuestario** | Equivale al **centro de costo** (Planificación) |
| **Inciso / Epígrafe / Partida** | Equivalen a **partida / elemento / subelemento** del gasto (Planificación, sector presupuestado) |
| **SRG** | Sector-Rama-Grupo (clasificadores presupuestarios) |
| **Norma / Parámetro normable** | Nivel de gasto unitario establecido; las normas agrupan parámetros para restringir el gasto |
| **Custodio** | Responsable de útiles/herramientas o de inventario en un almacén |
| **Kárdex** | Reporte de movimientos y existencias (de existencias y de costos) |
| **Salva** | Copia de seguridad / respaldo de la base de datos |
| **Restaura** | Restauración de una salva |
| **Cierre (de período/mes/ejercicio)** | Bloqueo irreversible del período: solo consulta; los ajustes van por rectificación |
| **Rectificación** | Corrección que no borra el hecho original (trazabilidad anti-fraude) |
| **Obligación** | Cuenta por cobrar/pagar generada por una operación (ej. "obligación por factura emitida") |
| **AFT** | Activo Fijo Tangible |
| **TCP** | Trabajador por Cuenta Propia (sector privado cubano); da nombre a la "Edición TCP" |
| **CUP / CUC / USD** | Monedas configurables (peso cubano, peso convertible —histórico—, dólar) |
| **ONAT** | Oficina Nacional de Administración Tributaria (cumplimiento fiscal) |
| **MFP** | Ministerio de Finanzas y Precios |
