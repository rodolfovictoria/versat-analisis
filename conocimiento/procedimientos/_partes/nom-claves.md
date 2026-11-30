# Nómina (nom) — Procedimientos clave

Análisis profundo de los procedimientos más importantes del módulo Nómina de Versat-Sarasola,
a partir del T-SQL descifrado (`WITH ENCRYPTION`). Fuente: `~/workspace/goals/versat/bd/procedimientos_descifrados/dbo.nom_*.sql`.

El catálogo completo de los 386 objetos está en `nom.json` (misma carpeta `_partes/`).

---

## 1. `dbo.nom_wzd_sueldista` — cálculo del pago de un sueldista (núcleo del cálculo)

Es el motor de cálculo de la nómina para trabajadores asalariados fijos ("sueldistas").
Los `wzd_*` son los "wizards" (asistentes) que la app Delphi invoca por cada trabajador al
confeccionar la nómina; hay variantes por tipo de pago: `nom_wzd_jornalero` (por jornal/horas),
`nom_wzd_p_salario`, `nom_wzd_ps_cpto` (por concepto, con tiempo no ausente), `nom_wzd_import_op_e_dep`
(operaciones entre dependencias) y `nom_wzd_Import_pago` / `nom_wzd_Import_descuentos` (importados).

**Parámetros de entrada:** id del documento, trabajador, puesto, concepto de pago, cuenta,
centro de costo, área, tiempo entrado, salario básico, fondo de tiempo, tarifa salarial,
base de tiempo, jornada, días, a cobrar y tasa de nómina. **Salidas:** `@iddb` (idlinea generada),
`@identrada1` (identrada de vacaciones).

**Paso a paso:**
1. Resuelve el criterio de contabilización del concepto para documentos tipo 1 (nómina) y la
   unidad del documento. Genera `idlinea` como `MAX(idlinea)+1` **global** (no por documento).
2. Inserta la línea base en `nom_documento_detalle_pago` con todos los totales en cero.
3. Inserta las **condiciones anormales** del puesto (`nom_puestostrb_canormales` activas).
4. Inserta las **bonificaciones** activas del trabajador en 5 pasadas según `idbasevalor`/`idaplica`:
   importe fijo (base 100), % sobre salario básico (aplica=1), % sobre a cobrar o a cobrar+CA
   (aplica 2/3), importe proporcional al a cobrar (base 3) y con tope (base 4). Suma el total
   desde la vista `nom_documento_Bonificaciones`.
5. Inserta las **penalizaciones** activas en 3 pasadas análogas (importe, % sobre básico, % sobre a cobrar).
6. Calcula `salacobrar = cobrar + bonif − penaliz − imp` y llama a `nom_pago_addretencion_mx`
   para aplicar las **retenciones programadas** del trabajador.
7. Congela los **impuestos empresariales** del concepto en `nom_documento_detalle_impempresarial`
   ("para conservar los impuestos aplicados aun después de modificar el concepto de pago").
8. Inserta la entrada de **acumulación de vacaciones** (tipo 1) en
   `nom_documento_detalle_subvacaciones` — "siempre se acumula algo, aunque se acumule cero".
9. Inserta los **impuestos salariales** activos del trabajador y calcula el total como
   `SUM(ROUND(n_valor * devengado / 100, 0))` — nótese el redondeo a **cero decimales**.
10. Actualiza los totales de la línea (`n_TotalRetenciones`, `n_TotalBonificaciones`,
    `n_TotalPenalizaciones`, `n_TotalImpSal`).

**Fórmulas canónicas del módulo** (usadas también en `nom_doc_detallepago_vw`):
- `Devengado = n_Cobrar + n_TotalBonificaciones + n_TotalCA − n_TotalPenalizaciones − n_TotalDescuentos`
- `Pagado = Devengado − n_TotalRetenciones − n_TotalImpSal + n_Liquidado`

**Por qué importa:** es EL cálculo de la nómina. Todo lo demás (asientos, reportes, pagos)
lee de las líneas que este procedimiento genera. Las variantes `nom_ajuste_*` replican esta
misma lógica para documentos de ajuste.

---

## 2. `dbo.nom_generar_asientos` — contabilización de la nómina hacia Contabilidad

Es el puente Nómina → Contabilidad. Genera los asientos primarios de un documento y los
consolida en `nom_asiento`. Tiene variantes: `_mx` (moneda extranjera, conserva tasa anexa e
importe en CUC), `_uf` (unificación monetaria), `_descargas` (descarga de retenciones),
`_doc_ret` (documento de retenciones) y `_doc_vac` (documento de vacaciones).

**Parámetros:** solo `@viddocumento`.

**Paso a paso:**
1. Limpia `nom_AsientosTmp` del documento (reintento seguro). Si es un ajuste (tipo 2),
   llama a `nom_eliminar_asientos_aporte` para revertir asientos de aporte previos.
2. Lee los flags de la unidad: `oblignom` (generar obligación de nómina por pagar),
   `ObligAporte` (obligaciones de aporte por impuestos empresariales).
3. Recorre con cursor los **conceptos de pago distintos** del documento (la configuración
   del concepto define la contabilización) y por cada uno genera débitos en `#Asientos_Primarios`:
   - **Dos operativas de débito:** (a) "pago por otra cuenta" (concepto sin subelemento de gasto:
     caso especial vacaciones, operación 2; y tipos 7/10 de operaciones entre dependencias, que
     usan `nom_concepto_otracuentadeb` + `nom_cta_anal_unidad`); (b) "Cuenta de Gasto − Centro
     de Costo" (débito a cuenta/centro/subelemento del pago).
   - Bonificaciones y condiciones anormales: débito por cuenta/centro/subelemento.
   - Impuestos empresariales: débito por el centro del trabajador (o por cuenta de débito propia).
   - Acumulación de vacaciones: débito del `n_ImporteAcumulado`; crédito a la cuenta de
     vacaciones (o a la del crédito del pago) y débito de la liquidación (`n_Liquidado`).
4. **Créditos comunes** (independientes del concepto):
   - El neto a pagar (`Pagado` de la vista) se acredita a la cuenta de crédito del concepto;
     si `oblignom=1`, va a la cuenta transitoria `IDCtaTransNom` (genera obligación en Finanzas).
   - **Retenciones:** cursor sobre `nom_documento_Retenciones`; por cada una resuelve la
     cuenta analizada por trabajador (`nom_cta_analtrab`, la crea si no existe) y acredita.
   - **Impuestos salariales:** crédito a cuenta de crédito o transitoria.
   - **Impuestos empresariales:** crédito a cuenta o transitoria según `ObligAporte`.
5. Invierte pases con signo negativo, convierte a moneda contable (`nom_update_moneda_contable`),
   resume debe/haber por cuenta-centro-subelemento-criterio en `nom_AsientosTmp` y consolida
   con `nom_build_asientos_structure` → `nom_asiento` (con pases de gasto por centro de costo).

**Por qué importa:** es la única vía por la que la nómina llega a la contabilidad. Los flags
`oblignom`/`ObligAporte` deciden si el pago y los aportes generan obligaciones en Finanzas
(cuentas transitorias) o van directo a las cuentas definitivas. `nom_vw_asientos` y
`nom_get_resumen_asientos` son la lectura de este resultado.

---

## 3. Motor de retenciones programadas: `nom_get_trabajadorretencion` + `nom_pago_addretencion` + `nom_applyprogram`

Las retenciones (descuentos por nómina: préstamos, pensiones, etc.) funcionan por **programas**
(`nom_prgretenciones`, p. ej. quincenal/mensual) y **cargas** por trabajador
(`nom_trabajador_retencion` → `nom_trabajadorretencion_imp` guarda el importe programado por programa).

**`nom_get_trabajadorretencion`** (cálculo, con cursor por cada retención activa del trabajador):
1. Importe programado en el programa activo (`prg_imp`), total programado en todos los programas.
2. Lo ya descontado en el **mes** de la fecha de procesamiento, en el **período de pago activo**
   y en la **fecha** de procesamiento (solo documentos tipos 1 y 2).
3. Si la unidad usa comportamiento automático (`ret_behaviour=1`): propone
   `prg_imp − descontado_en_período`, o el remanente del total si el mes no lo cubre; si no es
   automático, propone el programado tal cual.
4. **Tope:** la suma propuesta de todas las retenciones nunca supera el salario devengado
   (`@vsaldevengado`); recorta la última para no excederlo.
5. Devuelve solo las filas con `n_valor > 0`.

**`nom_pago_addretencion`** (y su variante `_mx`): ejecuta el cálculo anterior e inserta el
resultado en `nom_documento_detalle_retencion` con `idtipoentrada=5`, fecha de procesamiento,
moneda/tasa del documento e importe en moneda contable (`n_valormc`).

**`nom_applyprogram`** (modo interactivo): mismo cálculo vía `nom_getretencionestoapply`; si la
retención ya existe en la línea la **acumula** (`n_valor = n_valor + propuesto`), si no la inserta.
Luego actualiza `n_totalretenciones` de la línea.

**Por qué importa:** es el descuento automático por nómina con control de no sobregiro del
salario y con memoria de lo ya descontado en mes/período. Los submayores
(`nom_get_SubMRet*`, `nom_get_submayor_retenciones`) y la descarga (`nom_wzd_descarga_ret`)
operan sobre este detalle.

---

## 4. `dbo.nom_ajuste_sueldista` — ajuste de un pago ya calculado

Replica el cálculo de `nom_wzd_sueldista` pero dentro de un **documento de ajuste** (tipo 2):
crea una **nueva línea** copiando la original (`idlineaajustada` = línea origen) con los valores
corregidos (tiempo, salario, días, a cobrar) y recalcula bonificaciones, penalizaciones,
retenciones e impuestos empresariales. Usa el criterio contable de ajuste
(`nom_concepto_criteriocontabilizacion` con `idtipodocumento=2`).

Variantes: `nom_ajuste_jornalero` y `nom_ajuste_pago_libre` (idéntica lógica; el sueldista
además elige `nom_pago_addretencion_mx` vs `nom_pago_addretencion` según `@tasanomina`).
`nom_ajuste_retencion` ajusta una retención puntual; `nom_add_pagoindebido` genera el
**reintegro** (línea espejo con todos los importes en negativo).

**Por qué importa:** la nómina confirmada no se edita: se corrige con ajustes vinculados por
`idlineaajustada`. El trigger `nom_deleteHistoriaDoc` revierte el estado del documento ajustado
cuando se eliminan todos sus ajustes.

---

## 5. `dbo.nom_calculo_vacaciones` — fórmula de acumulación/liquidación de vacaciones

Procedimiento puramente aritmético (sin tablas), invocado durante el cálculo:

- `tiempo_vac = ROUND(días × porciento_acumulación / 100, 2)`; si el concepto no acumula
  tiempo → 0; tope en `vacumuldiastope` salvo que se permita acumular más tiempo.
- Según `vacumulimpkind`: **2** = no acumula (importe y liquidado en 0); **1** = acumula
  (`importe = ROUND(devengado × porciento / 100, 2)`, liquidado 0); **3** = acumula y liquida
  (importe = liquidado).

El acumulado vive en `nom_documento_detalle_subvacaciones` (`n_AcumulTiempo`, `n_AcumulImp`,
`idtipoentrada`: 1 = acumulación en nómina, 2 = ?, 3 = ajuste manual, 4 = carga inicial);
los reportes `nom_get_RepSubMVac` / `nom_get_SubMVac` son su submayor.

**Por qué importa:** las vacaciones en Cuba se acumulan como provisión (9.09% mensual típico)
y se liquidan al disfrutarlas; esta es la fórmula que alimenta esa provisión.

---

## 6. Ciclo de vida del período: `nom_iniciar_procesamiento`, `nom_act_periodospago`, `nom_cerrar_periodo`

- **`nom_iniciar_procesamiento`**: valida que la unidad tenga configuración general y períodos
  de pago definidos para el año; fija `inicio_proc=1`, `fechaprocesamiento` (fecha contable) y
  el período activo (el del mes); crea la fila en `con_subsistema` (procesado=0) y refresca
  cuentas controladas.
- **`nom_act_periodospago`**: avanza al período siguiente (encadena `periodo_fin + 1 =
  periodo_ini`); **bloquea** si quedan documentos sin confirmar (estado 1, excepto pre-nómina)
  o si no hay período posterior definido.
- **`nom_return_periodopago`**: retrocede un período con la misma guarda.
- **`nom_cerrar_periodo`**: marca `procesado=1` en `con_subsistema` para el subsistema Nómina
  (GUID `{1C603DAB-0348-4688-BE8C-50F5F79D458E}`), cerrando el período contable para nómina.

**Por qué importa:** el período de pago activo gobierna qué documentos se pueden crear,
qué retenciones aplican y qué fecha llevan los movimientos. Es el "reloj" del módulo.

---

## 7. Control presupuestario: `nom_check_ejec_gastos` / `nom_checksobrejecucion`

`nom_check_ejec_gastos` simula la contabilización del documento (genera asientos temporales
sin consolidar) y, por cada combinación cuenta–centro–subelemento, llama a
`pln_CHKGastosEjec` (del módulo Presupuesto) para comparar plan acumulado vs ejecutado +
importe de la nómina. Si `real + importe > plan` (y plan ≠ 0), registra la diferencia en la
tabla global `##GastoTmpLog`. `nom_checksobrejecucion` bloquea la confirmación si esa tabla
tiene filas; `nom_get_sobre_ejecucion_gastos` muestra el detalle.

**Por qué importa:** impide confirmar nóminas que excedan el presupuesto de gastos por
centro de costo — control previo, no posterior.

---

## 8. Flujo documental: pre-nómina → nómina (`nom_generar_prenominadoc`, `nom_generar_nominadoc`, `nom_dup_nominadoc`)

- `nom_generar_prenominadoc`: crea un documento tipo 4 copiando líneas de un origen
  (excluye pagos de vacaciones, operación 2).
- `nom_generar_nominadoc`: convierte la pre-nómina en nómina definitiva (tipo 1) copiando
  línea por línea con todos sus detalles (bonificaciones, CA, penalizaciones, descuentos,
  impuestos salariales, subvaca
...[truncated 7433 chars]