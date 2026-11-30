# Módulo PLANIFICACIÓN (pln) — Procedimientos clave

Análisis profundo de los 8 procedimientos (y funciones) más importantes del módulo,
leídos íntegros desde `~/workspace/goals/versat/bd/procedimientos_descifrados/`.

---

## 1. `dbo.pln_CopiarVersionNuevoEj` — el motor de clonación del presupuesto (procedure)

**Qué hace:** clona íntegra una versión del presupuesto hacia un **nuevo ejercicio fiscal**,
remapeando periodos y copiando configuración. Es el procedimiento más grande del módulo
(~230 líneas) y el corazón del ciclo presupuestario anual. Sus hermanos
`pln_CopiarVersion` (clon dentro del mismo ejercicio) y `pln_CopiarVersionEjecucion`
(clon hacia etapa de ejecución) comparten la misma maquinaria.

**Paso a paso:**
1. Crea la nueva `pln_version` en el ejercicio destino con la etapa indicada (`@IdEtapa`).
2. Clona `pln_Planes` (unidad↔versión) solo para unidades activas, guardando el mapa
   viejo→nuevo en `#PlanesOld`.
3. Clona `pln_Balance` y sus especializaciones (`BalanceCaptura` con entidad,
   `BalanceProduccion`, `BalanceArea`, `BalanceActividad`) con un cursor que reasigna IDs.
4. Clona en cascada, re-mapeando cada FK al ID nuevo: `FilaBalance` → `FilaBalPeriodo`
   → `FilaBalCta` → `FilaBalPartida` → `DesglosePartidas` → `DesgloseIngresos` →
   `DesgloseServicios(+Periodo)` → `DesgloseIndicadorGrupo(+Periodo)` →
   `FilaBalIndicador` → insumos (`FilaBalInsumos+Periodo`) → producción para insumos →
   deducciones de coproducto → costo deducido → ventas (`FilaBalVenta` + moneda/parte
   MLC/porciento + periodo) → materiales (normas, consumos, gastos, cuentas) → mano de
   obra (normas de tiempo, gastos unitarios, tiempos).
5. **Remapeo de periodos:** une `gen_periodo` origen y destino por `month(inicio)` y
   `day(inicio)`. Si la etapa destino es **0 (anteproyecto)**, colapsa todo al primer
   periodo del año (`sum(valor)`); si no, copia periodo a periodo.
6. Copia `pln_ConfigTasaCambio` (tasas plan), `pln_ParametrosNormaValor`, y arrastra la
   configuración anual vía `pln_copyConfImpMObra`, `pln_copyConfSalario`,
   `pln_copySalario`, `pln_copyConfMaterial`.
7. Todo dentro de una transacción (`set xact_abort on`).

**Por qué importa:** es el "año nuevo" del sistema. Sin él no hay forma de iniciar el
presupuesto del ejercicio siguiente. Detalle revelador: **clona las proformas
(documentos de captura) pero NO los pases consolidados** (`pln_MyCuentas`,
`pln_PlanIndicador`); esos se reconstruyen al confirmar cada balance
(`pln_ConfirmarBalance`) o con `pln_ReconstruyePresup`. Hay un comentario
`"Pendiente al nombre de la tabla que le de Contabilidad"` sobre las tasas: la
integración con el módulo contable quedó a medio nombrar.

**Tablas que toca:** `pln_version`, `pln_Planes`, `pln_Balance*`, `pln_FilaBalance*`,
`pln_Desglose*`, `pln_FilaBalVenta*`, `pln_FilaBalMaterial*`, `pln_FilaBalMObra*`,
`pln_ConfigTasaCambio`, `pln_ParametrosNormaValor`, `pln_ConfSalario`, `pln_ConfMaterial`.

---

## 2. `dbo.pln_CierreEjercicio` — cierre y apertura del ejercicio presupuestario (procedure)

**Qué hace:** (`@idejercicio`) crea la versión oficial **"Desagregación del Presupuesto"**
del próximo ejercicio. Es el procedimiento que el usuario ejecuta una vez al año.

**Paso a paso:**
1. Valida que existan **tasas plan** (`con_MonedaEjercicioTasaConstante`) para el próximo
   ejercicio si alguna unidad presupuesta en moneda no contable; si no, aborta con
   `raiserror`.
2. Si el próximo ejercicio aún no tiene versión oficial en etapa > 0:
   - Elige la versión fuente según el flag `pln_configuracion.versioncopia`: si es 0,
     la desagregación oficial vigente del año que cierra (etapa 2, sin periodo); si es 1,
     la versión oficial actual ("Importada del Presupuesto Maestro").
   - Ejecuta `pln_CopiarVersionNuevoEj` con etapa 1 y la marca `oficial=1`.
   - Actualiza las tasas de la nueva versión con las tasas constantes del nuevo ejercicio.
   - Si no hay versión fuente, crea una versión vacía en etapa 1 y oficial.

**Por qué importa:** implementa la política de "el presupuesto del año N+1 nace del
presupuesto vigente del año N". El flag `versioncopia` distingue dos realidades de
empresa cubana: la que desagrega el plan dentro de Versat (copia su propia
desagregación) y la que lo importa del Presupuesto Maestro estatal (copia la versión
oficial importada).

**Tablas:** `pln_version`, `pln_configuracion`, `pln_ConfigTasaCambio`,
`gen_ejercicio`, `con_MonedaEjercicioUnidad`, `con_MonedaEjercicioTasaConstante`.

---

## 3. `dbo.pln_ConfirmarBalance` — el "commit" del plan (procedure)

**Qué hace:** (`@iddb`, `@Op`, `@Dependientes out`) confirma una proforma (balance) y
**vuelca su contenido a los pases del plan**. Es el procedimiento operativo más
importante del día a día: nada de lo capturado en una proforma existe para el
presupuesto consolidado hasta que se confirma. Con `@Op=-1` desconfirma (revierte).

**Paso a paso:**
1. Determina el tipo de balance por `pln_talon.tipo`: 7=actividad, 6=área, 3–5=producción,
   resto=captura; lee su `estado` (1=editable, 2=confirmado). Si ya está en el estado
   pedido, sale sin hacer nada.
2. Extrae **pases de ingresos** (directos + desglosados por cuenta) y **pases de gasto**
   (directos + desglosados por cuenta/centro/subelemento), multiplicados por `@Op`
   (+1 confirma, −1 revierte).
3. Inserta las cuentas nuevas en `pln_MyCuentas` y acumula saldos; luego recorre los
   pases de gasto con cursor llamando a `pln_paseMyCentros` (que a su vez crea
   `pln_MyCentros` y `pln_MySubElementos`).
4. Extrae **pases de indicadores**: filas-indicador directas, desglosadas por centro, e
   indicadores con incidencia desde filas editadas/calculadas; más los indicadores de
   venta MN/MLC derivados de `pln_ConfProduccion`/`pln_ConfSurtido` según la moneda de
   cada venta.
5. Actualiza `pln_PlanIndicador.total`: **suma** si el indicador `totaliza=1`, o toma el
   valor (promedio/último) si no; actualiza periodos y centros-periodo.
6. Calcula `@Dependientes`: los indicadores **calculados** cuya fórmula menciona a los
   confirmados (búsqueda de `'I'+codigo+';'` en `dependencia`), para que la UI los
   recalcule en cascada.
7. Marca `estado=2` (o 1 al desconfirmar) y, al revertir, ejecuta `pln_EliminaPasesCero`.

**Por qué importa:** es la frontera entre "borrador" y "plan oficial". Todo el
andamiaje de `pln_My*` (el mayor paralelo de planificación) se alimenta aquí. El
mecanismo de `@Op` ±1 hace que confirmar/desconfirmar sea simétrico y reversible.

**Tablas:** `pln_balance*`, `pln_filabalance`, `pln_filabalcta`, `pln_filabalpartida`,
`pln_Desglose*`, `pln_FilaBalVenta*`, `pln_MyCuentas`, `pln_MyCentros`,
`pln_MySubElementos`, `pln_PlanIndicador*`, `pln_Indicador`, `pln_ModoCalculado`.

---

## 4. `dbo.pln_EvaluaIndicador` + `dbo.pln_ResultadoIndicador` — el motor de fórmulas (procedure + function)

**Qué hacen:** evalúan los **indicadores calculados**, el equivalente a las fórmulas de
celda de una hoja de cálculo dentro del ERP.

- `pln_ResultadoIndicador(@indicador, @version, @unidad)`: si el modo del indicador
  **no** es calculado, devuelve la suma del plan (`pln_PlanIndicador`); si **sí** es
  calculado, devuelve la **expresión** sin evaluar.
- `pln_EvaluaIndicador(@cod, @version, @unidad)`:
  1. Toma `expresion` y `dependencia` de `pln_ModoCalculado` para el indicador `@cod`.
  2. En bucle: busca los indicadores referenciados (`'I'+codigo+';'` dentro de
     `dependencia`), obtiene su valor con `pln_ResultadoIndicador`, y hace
     `REPLACE` en la expresión.
  3. Repite con las dependencias de segundo nivel hasta que no queden referencias
     (o corta el bucle).
  4. Ejecuta la expresión final con `exec('select '+@exp)` — **SQL dinámico**.

**Por qué importa:** es el motor de inteligencia del módulo: ratios, totales derivados
y validaciones cruzadas viven como texto en `pln_ModoCalculado.expresion`. El propio
código admite la deuda técnica (`-- Pendiente el reemplazo de la Condicional ?:; por
IIf(,,)`). Nota de seguridad: las expresiones se ejecutan como SQL dinámico, así que
solo usuarios privilegiados deben poder editarlas.

**Tablas:** `pln_Indicador`, `pln_ModoCalculado`, `pln_ModoIndicador`,
`pln_PlanIndicador`, `pln_Planes`.

---

## 5. `dbo.pln_TraspasoInsumos` — traspaso contable entre producciones (procedure)

**Qué hace:** (`@idprof_que_insume`, `@idunidad`) ejecuta el traspaso de insumos: una
producción consume como insumo la producción de otra, y el costo debe **salir de la
producción insumida y entrar en la que insume**, por periodo.

**Paso a paso:**
1. Lee los insumos declarados en el balance que insume (`pln_FilaBalInsumos`) y la
   configuración de traspaso (`pln_ConfTraspasoProduccion`: cuenta/centro/subelemento
   destino).
2. En la proforma que insume, crea la cuenta de gasto (`idsubctagastosmn`) y la partida
   correspondiente.
3. En cada producción insumida (versión oficial), crea si no existe la **fila tipo 17**
   (fila de traspaso) con su cuenta y partida.
4. Con un cursor por periodo: **rebaja** `volumen × costo plan` en el desglose de la
   insumida y **carga** el mismo importe en la que insume (`pln_DesglosePartidas`).
   El costo unitario sale del indicador de costo plan (`idIndicadorCostoPlan` de
   `pln_ConfProduccion`).
5. Recalcula totales de `pln_FilaBalPeriodo` y `pln_FilaBalance` en ambos lados.

**Por qué importa:** es la implementación del costeo por traspasos entre producciones
(encadenamiento productivo), típico de empresas con producción propia que se
autoabastece. El comentario del código lo dice todo: *"Puedo hacer insert en la que
insume porque si los traspasos no están ejecutados esta fila no existe"* — los
traspasos son acumulativos y re-ejecutables.

**Tablas:** `pln_FilaBalInsumos(+Periodo)`, `pln_ConfTraspasoProduccion`,
`pln_ConfProduccion`, `pln_DesglosePartidas`, `pln_FilaBalPartida`, `pln_FilaBalCta`,
`pln_FilaBalance`, `pln_balanceproduccion`.

---

## 6. `dbo.pln_Destinotraspasoarea` — distribución de gastos indirectos (procedure)

**Qué hace:** (`@idtraspaso`, `@idversion`, `@idunidad`) calcula **cómo se reparten los
gastos indirectos de un área** entre las producciones y actividades destino, por
periodo, devolviendo porcientos.

**Paso a paso:**
1. Lee la base de distribución de `pln_ConfTraspasoAreasdeGastos`: si `base=1`, solo
   considera los subelementos base MN/MA configurados; si no, todo el gasto del área.
2. Para cada destino (producciones vía `pln_ConfDestinoProduccion`, actividades vía
   `pln_ConfDestinoActividad`) suma el gasto real de sus desgloses en los periodos del
   traspaso.
3. Convierte cada suma en **porciento del total del periodo**
   (`valor = valor*100/valortotal`).

**Por qué importa:** es el prorrateo de gastos indirectos (las "áreas" son los centros
de gastos indirectos: administración, mantenimiento, etc.). Junto con
`pln_AjusteTraspasoGastosInd` (que cuadra lo rebajado vs lo distribuido) y
`pln_origentraspasoarea` (que determina el origen: cuentas/subelementos/periodos),
forma el ciclo completo de distribución secundaria de costos del módulo.

**Tablas:** `pln_ConfTraspasoAreasdeGastos`, `pln_ConfTraspasoAreasPeriodo`,
`pln_ConfDestinoTraspaso`, `pln_ConfDestinoProduccion`, `pln_ConfDestinoActividad`,
`pln_DesglosePartidas`, `pln_FilaBalPartida`.

---

## 7. `dbo.pln_CalcularConsumo` — del plan de producción al plan de compras (procedure)

**Qué hace:** (`@idVersion`) calcula el **plan de compras consolidado de materiales**
de la versión: cuánto hay que comprar de cada material.

**Paso a paso:**
1. Toma los balances confirmados (estado=2) de la versión.
2. Suma por material tres fuentes de consumo: `pln_OtrosConsMaterial` (consumos
   directos), `pln_NormaConsMaterial` (norma × nivel de actividad) y los consumos ya
   declarados por las unidades en `pln_PlanCompras`.
3. Sincroniza `pln_PlanCompras` a nivel empresarial (`idunidad is null`): elimina
   materiales que ya no se consumen, inserta los nuevos; la primera vez copia las
   existencias inicial/final y el desglose por proveedor desde las unidades.
4. Recalcula por material: `Necesidad = Consumo − ExistInicio + ExistFinal`.

**Por qué importa:** es el puente entre planificar producción y planificar compras
(MRP criollo): convierte normas técnicas de consumo en necesidades de compra
consolidadas a nivel de empresa, con existencias y proveedores. La fórmula de la
necesidad es el corazón logístico del procedimiento.

**Tablas:** `pln_PlanCompras`, `pln_NormaConsMaterial`, `pln_OtrosConsMaterial`,
`pln_FilaBalMaterial`, `pln_DesgProveedor`, `pln_balance*`, `pln_Planes`.

---

## 8. `dbo.pln_RestriccionesVigentes` — el sistema de límites presupuestarios (procedure)

**Qué hace:** (`@idejercicio`, `@idunidad`, `@idalcance`, `@estado`, ...) calcula las
**restricciones (límites) vigentes**: topes de gasto que la empresa/unidad no puede
exceder, combinando modificaciones y notificaciones oficiales.

**Paso a paso:**
1. Delega en `pln_ExtraeRestriccionesGrupo`, `pln_ExtraeRestriccionesUnidad` o
   `pln_ExtraeRestriccionesEntidad` según el alcance; cada una vuelca a las tablas
   temporales globales `##Temp1`/`##Temp2` los valores de `pln_filaModificacion` y
   `pln_filaNotificacion` (con su clasificación de límite) para los conceptos que
   tienen agregación (`pln_ConceptoRestAgr`).
2. Su variante `pln_RestriccionesVigentesEjec` añade además el **ejecutado** del periodo.
3. `pln_CalcularRestriccion*` (Unidad/Entidad/general) calculan el **planificado** del
   concepto desde balances confirmados; `pln_CalcularPlanEjecConceptoRest` devuelve el
   par planificado/ejecutado; `pln_AprobadoActualConcepto` resuelve el valor aprobado a
   una fecha aplicando la última modificación/notificación anterior a esa fecha.

**Por qué importa:** es el control presupuestario en sentido estricto (el "techo" que
no se puede pasar). El diseño refleja la realidad cubana: los límites llegan por dos
vías — **modificaciones** internas y **notificaciones oficiales** (del nivel superior)
— y el sistema las fusiona por fecha y clasificación. `pln_RpteUnidadesRestricciones`
reporta quién las incumple.

**Tablas:** `pln_ConceptoRest`, `pln_ConceptoRestAgr`, `pln_Modificacion*`,
`pln_Notificacion*`, `pln_FilaModificacion`, `pln_FilaNotificacion`,
`pln_FilaModeloNotif`, `pln_ClasificacionLimite`.

---

## HALLAZGOS

### Convenciones de nombres (muy sistemáticas)
- **`pln_Opr*`** — CRUD con `@idOp` (0=insertar, 1=modificar, 2=eliminar); ~90 procedimientos, uno por entidad. El estándar de la app Delphi para mantenimiento de nomencladores.
- **`pln_Sel*`** — consultas de lectura (listas o detalle por id), espejo de cada `Opr`.
- **`pln_Rep*`** — reportes (~30): siempre construyen `#Temp` con columnas dinámicas `P<idperiodo>` por periodo vía cursor + `ALTER TABLE` + SQL dinámico.
- **`pln_Calcular*`** — cálculos del motor (agregaciones, restricciones, consumos).
- **`pln_Import*` / `pln_Exportar*`** — carga/descarga masiva (los Complementos de Excel de 32 bits atacan por aquí).
- **`pln_AgregarFila*`** — helpers que suman una fila de talón sobre balances confirmados (devuelven `@Total` + desglose por periodo).
- **`pln_pase*`** — posteo de pases al mayor de planificación (`paseMyCuentas/Centros/SubElementos`, `pasesCuentaEj/CentroEj`).
- **`pln_copy*`** — arrastre anual de configuraciones (salarios, impuestos, materiales).
- **Triggers** `pln_elim_*` / `pln_mod_*` / `pln_ins*` — reglas de integridad referencial "a mano" (no dejan borrar/modificar lo usado); `*duplicado` — unicidad (una sola proforma por producción/área/actividad/entidad+talón en el mismo plan).
- Inconsistencia de mayúsculas en nombres de tablas entre procedimientos (`pln_Planes` vs `pln_planes`): funciona por collation insensible a mayúsculas, pero revela muchos autores/años.

### Tablas núcleo del módulo
| Tabla | Rol |
|---|---|
| `pln_version` | Versión del presupuesto por ejercicio (etapas: 0=anteproyecto, 1=desagregación, 2=ejecución; flags `oficial`, `validada`) |
| `pln_Planes` | Plan = unidad × versión |
| `pln_Balance` + `BalanceProduccion/Area/Actividad/Captura` | Proforma (documento de captura); `estado` 1=editable, 2=confirmado |
| `pln_Talon` / `pln_FilaTalon` | Plantilla con filas tipadas (`tipo_fila`: 17=traspaso insumos, 20/10=distribución indirectos…) |
| `pln_FilaBalance*` / `pln_Desglose*` | Valores capturados y sus desgloses (cuenta, centro, subelemento, servicio, indicador, venta, material, mano de obra) |
| `pln_MyCuentas` / `pln_MyCentros` / `pln_MySubElementos` | **Mayor paralelo de planificación**: los pases consolidados (separado de la contabilidad) |
| `pln_PlanIndicador*` / `pln_RealIndicador*` | Plan y real de indicadores, por periodo y centro |
| `pln_Indicador` / `pln_ModoCalculado` / `pln_ModoAgr` | Definición de indicadores y sus modos (directo, calculado por fórmula, agregado) |
| `pln_ConceptoRest(+Agr)` / `pln_Modificacion*` / `pln_Notificacion*` | Límites presupuestarios y sus dos vías de actualización |
| `pln_ConfTraspaso*` / `pln_ConfDestino*` | Configuración de traspasos entre producciones y distribución de indirectos |
| `pln_configuracion` | Fila única global (trigger `pln_VerificaConfiguracion` lo garantiza) |
| `pln_ConfigTasaCambio` | Tasas plan por moneda y versión (multimoneda MN/MLC) |

### Lógica que completa o matiza conocimiento previo
1. **Planificación lleva su propio mayor.** El módulo no escribe en la contabilidad: confirma proformas contra `pln_My*` (sus "pases") y lee el **ejecutado** desde contabilidad/nómina (`con_`, `cos_`, `nom_`) solo en reportes (`pln_EpigrafePorUnidad`, `pln_CHKGastosEjec`, `pln_RepPlanCtaEjec`). Esto explica por qué el caso del cliente R y V (pérdida de entidad al reclasificar 699→700 en contabilidad) no destruye el plan: **las proformas de captura sí guardan `identidad`** (`pln_BalanceCaptura.identidad`, `pln_EntidadAsoc`), así que el presupuesto conserva la dimensión entidad aunque la contabilidad la pierda.
2. **El ciclo de vida es versión→proforma→confirmación→pases.** Nada existe para el consolidado hasta `pln_ConfirmarBalance`; la clonación anual copia documentos, no saldos.
3. **Fórmulas como texto ejecutable.** Los indicadores calculados y las validaciones son expresiones T-SQL en texto evaluadas con `exec('select '+@exp)`; las dependencias se rastrean por `charindex('I'+codigo+';', dependencia)`. Potente pero frágil (un cambio de código de indicador rompería fórmulas si no fuera por los triggers `pln_mod_Indicador`/`pln_elim_Indicador`).
4. **Acoplamiento por temporales globales** (`##Temp1`, `##Temp2`, `##TemporalPlan`): varios procedimientos se pasan resultados por tablas temporales globales en vez de parámetros — funciona en sesiones Delphi dedicadas, pero es frágil ante ejecuciones concurrentes.
5. **Restos de CUC y multimoneda real.** Existe `pln_ChequeoParaEliminarCUC`, el flag `umvalor` marca filas en moneda extranjera, y `pln_AjustaTasas`/`pln_ValuarVersion` re-expresan versiones completas ante cambios de tasa — el módulo está diseñado para operar con MN/MLC en paralelo.
6. **El nomenclador SRG** (`pln_LlenarSRG`: sectores/ramas/grupos de la economía cubana) confirma que el presupuesto se estructura también por la clasificación ramal estatal, no solo por cuentas contables.
