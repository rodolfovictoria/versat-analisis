# Esquema cosechado — Versat-Sarasola 2.0.0 (v1)

**Fecha:** 2026-10-24 · **Método:** análisis estático (`strings`) sobre los 124 binarios
(.exe/.dll/.ocx) de `~/workspace/goals/versat/ejecutable/Versat Sarasola 2.0.0/`,
extrayendo sentencias SQL (`SELECT/INSERT/UPDATE/JOIN`) que referencian tablas.

> ⚠️ **Alcance honesto:** esto NO es el esquema real de la BD (columnas, tipos, claves
> y constraints solo se conocen con la BD en vivo). Es lo **observado** en el código:
> nombres de tablas y columnas que el programa menciona, y relaciones `JOIN ... ON`
> escritas en el código. Lo **inferido** (por convención de nombres `idX`) va marcado.
> El backup con datos reales NO fue tocado en ningún momento.

## Cobertura

- Tablas conocidas por REA previo: **1155**
- Tablas referenciadas en sentencias SQL: **1096** (95%)
- Tablas con ≥1 columna observada: **285** (25%)
- Relaciones `JOIN..ON` observadas (alias resueltos): **810**

| Módulo | Tablas ref. | Con columnas | % con cols | Columnas totales |
|---|---|---|---|---|
| `con_` Contabilidad General | 68 | 27 | 39% | 71 |
| `cos_` Costos y Procesos | 59 | 8 | 13% | 21 |
| `fac_` Facturación | 165 | 37 | 22% | 76 |
| `fin_` Finanzas y Caja | 218 | 78 | 35% | 358 |
| `gct_` Gestión Comercial (?) | 12 | 2 | 16% | 3 |
| `gen_` Generales (núcleo/configuración) | 91 | 23 | 25% | 67 |
| `inv_` Inventarios/Almacenes | 71 | 22 | 30% | 60 |
| `mb_` Activos Fijos (Medios Básicos) | 57 | 25 | 43% | 102 |
| `nom_` Nómina | 98 | 24 | 24% | 56 |
| `pdv_` Punto de Venta | 72 | 6 | 8% | 10 |
| `pln_` Planificación | 103 | 19 | 18% | 30 |
| `prc_` Precios | 9 | 2 | 22% | 6 |
| `prd_` Producción | 55 | 6 | 10% | 17 |
| `rep_` Diseñador de Reportes | 14 | 6 | 42% | 26 |
| `smc_` (auxiliar) | 4 | 0 | 0% | 0 |

## Tablas con columnas observadas (por módulo)

Formato: **tabla** — columnas (nº de sentencias donde aparece; binarios fuente).
Las columnas salen de listas `SELECT`, `INSERT INTO (cols)` y `SET` de `UPDATE`.

### `con_` — Contabilidad General

- **con_agr_comprobimport** (3 stmts; Contabilidad/ContabVistas.ocx): `contador, idcomp, idestado`
- **con_aperturaelemanalisis** (2 stmts; Contabilidad/ContabIntf.dll, Contabilidad/Contabilidad.exe): `nombreclase`
- **con_aperturasubordinada** (4 stmts; Activos Fijos/Activos.exe, Auditoria/Contabilidadauditoria.ocx, Auditoria/CostosAuditoria.ocx, Contabilidad/ContabIntf.dll): `idapertura, idcuenta`
- **con_asientoautom** (6 stmts; Contabilidad/ContabCtrl.ocx, Contabilidad/ContabIntf.dll, Finanzas y Caja/CPCaja.dll, Finanzas y Caja/CPCuentas.dll): `cuandodc, entoncesdc1, entoncesdc2, idcuenta, idcuenta1, idcuenta2`
- **con_comprobante** (19 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Auditoria/ActivosAuditoria.ocx, Auditoria/Auditoria.exe): `codigo, credito, debito, descripcion, idcomp, idcomprobante, idunidad, sumaclave`
- **con_comprobanteoperacion** (39 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Auditoria/ActivosAuditoria.ocx, Auditoria/Auditoria.exe): `comentario, fecha, idcomprobante, idejercicio, idestado, idperiodo, idsubsistema, idunidad, idusuario, inicio, nombre, numero`
- **con_contabilizacion** (4 stmts; Configuracion/VersatVistas.ocx, Contabilidad/ContabCtrl.ocx, Contabilidad/ContabIntf.dll, Inventarios/Inventarios.exe): `cantcomp, idcontabilizacion`
- **con_criterio** (3 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `idcriterio`
- **con_cuenta** (39 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `activa, clave, idcuenta, idcuentapatrim, idcuentapresup, saldo`
- **con_cuentaanal** (2 stmts; Activos Fijos/Activos.exe, Auditoria/Contabilidadauditoria.ocx, Contabilidad/ContabIntf.dll, Contabilidad/ContabVistas.ocx): `activo, idcuenta`
- **con_cuentamoneda** (1 stmts; Auditoria/Contabilidadauditoria.ocx, Auditoria/CostosAuditoria.ocx, Complementos/wzFunctionContabCostoPrj.dll, Configuracion/VersatVistas.ocx): `idmoneda`
- **con_cuentanat** (1 stmts; Activos Fijos/Activos.exe, Auditoria/Contabilidadauditoria.ocx, Auditoria/CostosAuditoria.ocx, Auditoria/FinanzasAuditoria.ocx): `descripcion`
- **con_elementoalmacen** (2 stmts; Auditoria/Contabilidadauditoria.ocx, Contabilidad/ContabIntf.dll, Contabilidad/ContabVistas.ocx, Contabilidad/Contabilidad.exe): `idalmacen`
- **con_elementoanalisis** (15 stmts; Contabilidad/ContabIntf.dll, Contabilidad/ContabVistas.ocx, Contabilidad/Contabilidad.exe, Nomina/NominaVistas.ocx): `activo, idanalisis, idelemento`
- **con_elementocustodio** (2 stmts; Auditoria/Contabilidadauditoria.ocx, Contabilidad/ContabIntf.dll, Contabilidad/ContabVistas.ocx, Contabilidad/Contabilidad.exe): `idcustodio`
- **con_elementodescon** (4 stmts; Contabilidad/ContabIntf.dll, Contabilidad/ContabVistas.ocx, Contabilidad/Contabilidad.exe): `clave, descripcion`
- **con_elementotrabajador** (1 stmts; Auditoria/Contabilidadauditoria.ocx, Contabilidad/ContabIntf.dll, Contabilidad/ContabVistas.ocx, Contabilidad/Contabilidad.exe): `idtrabajador`
- **con_grupo** (11 stmts; Configuracion/VersatVistas.ocx, Contabilidad/ContabCtrl.ocx, Contabilidad/ContabIntf.dll, Inventarios/Inventarios.exe): `descripcion, idgrupo`
- **con_grupoaut** (1 stmts; Contabilidad/ContabIntf.dll, Contabilidad/Contabilidad.exe): `descripcion`
- **con_grupocriterios** (4 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `descripcion, idcriterio`
- **con_monedaejerciciotasaconstante** (1 stmts; Configuracion/VersatIntf.dll, Contabilidad/Contabilidad.exe, Planificacion/Planificacion.exe): `tasacambio`
- **con_operacioncierre** (4 stmts; Contabilidad/ContabCtrl.ocx, Contabilidad/ContabIntf.dll, Contabilidad/Contabilidad.exe): `cuando, idcuentadestino, idcuentaorigen, orden`
- **con_operador** (1 stmts; Contabilidad/ContabIntf.dll): `idoperador`
- **con_pase** (3 stmts; Auditoria/Auditoria.exe, Auditoria/CostosAuditoria.ocx, Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx): `idcomprobante, idcuenta`
- **con_periodo** (3 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `idperiodo`
- **con_periodoprocesado** (6 stmts; Auditoria/Contabilidadauditoria.ocx, Contabilidad/ContabVistas.ocx, Costos y Procesos/Costos.exe, Planificacion/Indicadores.ocx): `fin, idejercicio, nombre`
- **con_subsistemacta** (2 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `idcuenta`

### `cos_` — Costos y Procesos

- **cos_ac_productodependencia** (1 stmts; Costos y Procesos/CostoConfig.ocx): `idproductodepende`
- **cos_ac_productounidad** (1 stmts; Auditoria/CostosAuditoria.ocx, Costos y Procesos/VistaCostoIII.ocx): `idproducto`
- **cos_aperturasub** (2 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `idcentro`
- **cos_centro** (72 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `clave, clavenivel, descripcion, fin, idcentro, idcentro_patrim, idcentro_presup, idperiodo, idunidad`
- **cos_centro_srg** (2 stmts; Auditoria/Contabilidadauditoria.ocx, Costos y Procesos/CostoConfig.ocx, Planificacion/PlanVistas.ocx): `idcentro, idgrupo`
- **cos_cuentasasociadas** (20 stmts; Auditoria/Contabilidadauditoria.ocx, Auditoria/CostosAuditoria.ocx, Costos y Procesos/CostosVista.ocx, Costos y Procesos/Ctrl_RegistroGasto.ocx): `clave, clavenivel`
- **cos_elementogasto** (15 stmts; Auditoria/Contabilidadauditoria.ocx, Auditoria/CostosAuditoria.ocx, Complementos/wzFunctionContabCostoPrj.dll, Costos y Procesos/CostoConfig.ocx): `codigo`
- **cos_subelementogasto** (23 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `codigo, idsubelemento, idsubelemento_patrim, idsubelemento_presup`

### `fac_` — Facturación

- **fac_arancel** (24 stmts; Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx): `importe, porciento`
- **fac_claimpuesto** (4 stmts; Facturacion/FacCodifig.ocx, Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx): `idimpuesto`
- **fac_codctabanco** (28 stmts; Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx, Precios/ConfigClienteIntf.dll, Precios/VistaConfEntidades.ocx): `cuenta, idctabanco, nombre`
- **fac_codproduccion** (10 stmts; Facturacion/FactCtrl.ocx, Facturacion/FactVistaPrecios.ocx, Facturacion/Factvistas.ocx, Precios/ConfigClienteIntf.dll): `expresion, idcategoria, idproduccion, idproducto, modificacantidad, numdecimal`
- **fac_codservicios** (80 stmts; Auditoria/Contabilidadauditoria.ocx, Complementos/wzFunctionContabCostoPrj.dll, Configuracion/Configuracion.exe, Configuracion/VersatVistas.ocx): `clave, codigo, descripcion, idmedida, idservicio`
- **fac_conceptoventa** (4 stmts; Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx, Precios/ConfigClienteIntf.dll, Precios/VistaConfEntidades.ocx): `idconcepto`
- **fac_contrato** (4 stmts; Configuracion/VersatVistas.ocx, Facturacion/FactCtrl.ocx, Facturacion/FactVistaContrato.ocx, Facturacion/Factvistas.ocx): `fecha, numero`
- **fac_contratodetalle** (9 stmts; Facturacion/FactCtrl.ocx, Facturacion/FactVistaContrato.ocx, Facturacion/Factvistas.ocx): `cantidad, iddetalle, importe`
- **fac_ctoaft** (4 stmts; Facturacion/FacCtoContrapartida.ocx, Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx): `idctoaft`
- **fac_ctoalmacen** (4 stmts; Facturacion/FacCtoContrapartida.ocx, Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx, Precios/ConfigClienteIntf.dll): `idctocontrap`
- **fac_ctocontrap** (32 stmts; Configuracion/Configuracion.exe, Configuracion/VersatVistas.ocx, Facturacion/FacCtoContrapartida.ocx, Facturacion/FactCtrl.ocx): `codigo, descripcion, idctocontrap, obligcobrar`
- **fac_detallebs** (36 stmts; Configuracion/Configuracion.exe, Configuracion/VersatVistas.ocx, Facturacion/FacCodifig.ocx, Facturacion/FacCtoContrapartida.ocx): `cantidad, idctocontrap, iddetalle, idmedida`
- **fac_detallebsa** (4 stmts; Configuracion/Configuracion.exe, Configuracion/VersatVistas.ocx, Facturacion/FactCtrl.ocx, Facturacion/FactVistaReporte.ocx): `idactivo`
- **fac_detallebsi** (8 stmts; Configuracion/Configuracion.exe, Configuracion/VersatVistas.ocx, Facturacion/FactCtrl.ocx, Facturacion/FactTalonVistas.ocx): `idproducto`
- **fac_detalleimpuesto** (2 stmts; Facturacion/FacCodifig.ocx, Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx): `idimpuesto`
- **fac_documentoinv** (8 stmts; Facturacion/FactCtrl.ocx, Facturacion/FactTalonVistas.ocx, Facturacion/Factvistas.ocx): `idctocontrap, iddocumento`
- **fac_documentosaf** (2 stmts; Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx): `iddocumento`
- **fac_factura** (31 stmts; Configuracion/Configuracion.exe, Configuracion/VersatVistas.ocx, Contenedores/VistaContenedores.ocx, Facturacion/FacCodifig.ocx): `codigo, idconceptooblig, identidad, idfactura, idunidad`
- **fac_impuestoservicio** (2 stmts; Facturacion/FacCodifig.ocx, Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx, Punto de Venta/Venta.exe): `idimpuesto`
- **fac_impuestosurtido** (2 stmts; Facturacion/FacCodifig.ocx, Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx): `idimpuesto`
- **fac_indicadorvalor** (4 stmts; Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx): `idindicador, valor`
- **fac_monedactaarancel** (2 stmts; Facturacion/FacCtoContrapartida.ocx, Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx): `idcuenta`
- **fac_monedactaingreso** (2 stmts; Facturacion/FacCtoContrapartida.ocx, Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx): `idcuenta`
- **fac_monedactainv** (2 stmts; Facturacion/FacCtoContrapartida.ocx, Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx): `idcuenta`
- **fac_monedactainvdev** (2 stmts; Facturacion/FacCtoContrapartida.ocx, Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx): `idcuenta`
- **fac_monedafac** (2 stmts; Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx): `factorconv, fecha`
- **fac_obligacion** (1 stmts; Contenedores/VistaContenedores.ocx, Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx): `idobligacion`
- **fac_pfdetallebsa** (2 stmts; Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx): `idactivo`
- **fac_precioproduccion** (17 stmts; Facturacion/FactCtrl.ocx, Facturacion/FactVistaPrecios.ocx, Facturacion/Factvistas.ocx): `idmoneda, idproduccion, porcrecdesc, precio, volrecdesc`
- **fac_precioservicio** (13 stmts; Contenedores/VistaContenedores.ocx, Facturacion/FactCtrl.ocx, Facturacion/FactVistaPrecios.ocx, Facturacion/Factvistas.ocx): `idmoneda, idservicio, porcrecdesc, precio, volrecdesc`
- **fac_retencion_factura** (4 stmts; Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx): `idretencion`
- **fac_retencionunidadmoneda** (4 stmts; Facturacion/FacCodifig.ocx, Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx): `idmoneda`
- **fac_talonregistro** (2 stmts; Configuracion/Configuracion.exe, Configuracion/VersatVistas.ocx, Facturacion/FactCtrl.ocx, Facturacion/FactTalonVistas.ocx): `codigo, descripcion`
- **fac_tipofactura** (4 stmts; Facturacion/FacConfig.ocx, Facturacion/FactCtrl.ocx, Facturacion/FactTalonVistas.ocx, Facturacion/FactVistaReporte.ocx): `descripcion, idtipo`
- **fac_tipoforma** (4 stmts; Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx): `idformapago`
- **fac_ventaprodcadena** (8 stmts; Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx): `claveprod, idgrupo`
- **fac_ventaprodcadenamoneda** (2 stmts; Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx): `precio`

### `fin_` — Finanzas y Caja

- **fin_actividaddocum** (4 stmts; Auditoria/FinanzasObligacionesAuditoria.ocx, Finanzas y Caja/Config.ocx, Finanzas y Caja/DocumIntf.dll, Finanzas y Caja/FinVistasBanco.ocx): `guid, idregdocum`
- **fin_arqueodeposito** (4 stmts; Auditoria/FinanzasAuditoria.ocx, Finanzas y Caja/FinCtrl.ocx, Finanzas y Caja/FinVistasEfectCaja.ocx, Finanzas y Caja/Finanzas.exe): `fecha, sireembolso`
- **fin_asiento** (8 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/Configuracion.exe, Configuracion/ReportIntf.dll): `idcuenta, iddocumento, idoperacion, idpase`
- **fin_asientodeposito** (25 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/Configuracion.exe, Configuracion/ReportIntf.dll): `idfondo`
- **fin_chequecertif** (1 stmts; Finanzas y Caja/CPDocumRecibidos.dll, Finanzas y Caja/InstrumPago.dll): `idcuentatransitoria`
- **fin_concepto** (28 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `activo, codigo, idconcepto, nombre`
- **fin_conceptocontrap** (61 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Complementos/wzFunctionContabCostoPrj.dll, Configuracion/Configuracion.exe): `activo, codigo, guid, guidcfg, idconcepto, idtcontrapartida, ingresoegreso, nombre, tipo, visible`
- **fin_conceptodocum** (2 stmts; Auditoria/FinanzasObligacionesAuditoria.ocx, Complementos/wzFunctionContabCostoPrj.dll, Configuracion/VersatVistas.ocx, Facturacion/FacConfig.ocx): `idconcepto`
- **fin_configcambiomon** (6 stmts; Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe): `idsubtipo, idunidad, tipo`
- **fin_configcuentasdiffinanc** (5 stmts; Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe, Finanzas y Caja/CPFinanciamiento.dll, Finanzas y Caja/Config.ocx): `idconfig, idcuentagasto, idcuentaingreso, idmoneda`
- **fin_configcuentasfluctuacion** (5 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe): `clave, idcuentagasto, idcuentaingreso, idmoneda`
- **fin_configgeneral** (17 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `codigo, idconcepto, idunidad`
- **fin_configmultimoneda** (4 stmts; Configuracion/VersatVistas.ocx, Finanzas y Caja/CPCaja.dll, Finanzas y Caja/CPCuentas.dll, Finanzas y Caja/Config.ocx): `siemprefirme, valuardiario`
- **fin_configoblig** (8 stmts; Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe, Facturacion/FacConfig.ocx, Finanzas y Caja/Config.ocx): `idconfigoblig, idcuenta, idunidad`
- **fin_configobligcuenta** (5 stmts; Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe, Contenedores/VistaContenedores.ocx, Facturacion/FacConfig.ocx): `idcuenta, idmoneda`
- **fin_contrapartida** (142 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe): `comentario, descripcion, fechaprocesam, idconcepto, idconceptofaltante, idconceptosobrante, iddcdoc, iddocumento, idunidad, importe, nrodoc`
- **fin_contrapfondo** (8 stmts; Auditoria/FinanzasAuditoria.ocx, Finanzas y Caja/CPCaja.dll, Finanzas y Caja/CPCobrosPagos.dll, Finanzas y Caja/CPCreditos.dll): `idfondo`
- **fin_contraptasa** (4 stmts; Auditoria/FinanzasAuditoria.ocx, Configuracion/VersatVistas.ocx, Finanzas y Caja/CPCaja.dll, Finanzas y Caja/CPCreditos.dll): `iddcdoc, idtasa`
- **fin_correccionbanco** (2 stmts; Auditoria/FinanzasAuditoria.ocx, Finanzas y Caja/FinIntf.dll, Finanzas y Caja/FinVistasBanco.ocx): `importe`
- **fin_credito** (21 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe): `codigo, idcredito, idmoneda, importe, nombre, numero`
- **fin_creditoentidad** (8 stmts; Finanzas y Caja/CPCreditos.dll, Finanzas y Caja/CPIntereses.dll, Finanzas y Caja/FinCtrl.ocx, Finanzas y Caja/FinVistasCreditos.ocx): `codigo, nombre`
- **fin_dcanticipo** (5 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe): `idctacont, iddetalleanticipo, importe`
- **fin_dccheqcont** (2 stmts; Finanzas y Caja/CPDocumRecibidos.dll, Finanzas y Caja/InstrumPago.dll): `idcuentatransitoria, iddoccheqcont`
- **fin_dccheqrec** (2 stmts; Auditoria/FinanzasAuditoria.ocx, Finanzas y Caja/CPDocumRecibidos.dll, Finanzas y Caja/CompVentMonIntf.dll, Finanzas y Caja/DocumCaja.dll): `iddoccheqrec`
- **fin_dccobropago** (2 stmts; Auditoria/FinanzasAuditoria.ocx, Finanzas y Caja/CPCobrosPagos.dll, Finanzas y Caja/FinVistasEfectCaja.ocx): `iddoccobropago`
- **fin_dccreaobligacion** (1 stmts; Finanzas y Caja/CPObligaciones.dll, Finanzas y Caja/ObligIntf.dll): `idobligacion`
- **fin_dcctabanco** (1 stmts; Finanzas y Caja/CPEfectivos.dll): `idfondo`
- **fin_dcctacont** (6 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Finanzas y Caja/CPCaja.dll, Finanzas y Caja/CPCuentas.dll): `idctacont, iddetallecta, idmoneda, importe`
- **fin_dcfinanciamientoplan** (1 stmts; Finanzas y Caja/CPFinanciamiento.dll): `idperiodo`
- **fin_dcfondocaja** (1 stmts; Finanzas y Caja/CPEfectivos.dll): `importe`
- **fin_dcletra** (10 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe): `idcuenta, iddetallecp, iddocumento, importe, importemc, pagado`
- **fin_dcliquidoperant** (104 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe): `iddetallecp, iddetalleoperant, idliquid, importemc`
- **fin_dcoblig_penddocum** (207 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe): `iddetallecp, iddocumento`
- **fin_dcoblig_penddocummlc** (102 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe): `importe, importemc`
- **fin_dcobligacion** (71 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe): `idcuenta, iddetallecp, iddocumento, importe, importemc, nrodoc, pagado`
- **fin_dcoperant** (627 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/Configuracion.exe, Configuracion/VersatVistas.ocx): `doc_referencia, idctacont, iddcdoc, iddetalleoa, iddetalleoperant, iddocumento, importe, importemc, liquidado`
- **fin_dcrembolso** (1 stmts; Auditoria/FinanzasAuditoria.ocx, Finanzas y Caja/CPCaja.dll, Finanzas y Caja/FinVistasEfectCaja.ocx): `iddcdoc`
- **fin_dcrembolsodetalle** (2 stmts; Auditoria/FinanzasAuditoria.ocx, Finanzas y Caja/CPCaja.dll, Finanzas y Caja/DocumCaja.dll, Finanzas y Caja/DocumPago.dll): `iddocumento`
- **fin_deposito** (37 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/Configuracion.exe, Configuracion/ReportIntf.dll): `iddeposito, idmoneda, nombre, sigla, sireembolso`
- **fin_depositobanco** (37 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Complementos/wzFunctionContabCostoPrj.dll, Configuracion/Configuracion.exe): `iddeposito, idsucursal, nrocuenta`
- **fin_depositocaja** (39 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/Configuracion.exe, Configuracion/ReportIntf.dll): `codigo, iddeposito, paradepositar, sireembolso`
- **fin_depositofondo** (9 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/Configuracion.exe, Configuracion/ReportIntf.dll): `idcuenta, iddeposito, idfondo, saldo, saldomc`
- **fin_docanticipo** (8 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe): `descripcion, fechaemision, iddocumento, nrodoc`
- **fin_doccompventmon** (44 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe): `descripcion, estado, fechaemision, fechaprocesam, idactividad, idconceptogastofin, idcuentagastofin, iddeposito, iddocumento, identidad, idfondogastofin, idmonedasolicitada, idtasasolicitada, idtrabajador, idunidad, importe, importegastofin, importesolicitado, importesolicitadomc, nrodoc, titular, validado`
- **fin_docemitidotalon** (1 stmts; Auditoria/FinanzasAuditoria.ocx, Finanzas y Caja/CompVentMonIntf.dll, Finanzas y Caja/DocumCaja.dll, Finanzas y Caja/DocumPago.dll): `idtalonario`
- **fin_docentidad** (2 stmts; Auditoria/FinanzasObligacionesAuditoria.ocx, Contenedores/VistaContenedores.ocx, Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx): `identidad`
- **fin_docletra** (111 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe): `descripcion, estado, fechaaceptacion, fechaemision, fechaprocesam, fecharecepcion, fechavencimiento, idactividad, idcuenta, iddocumento, identidad, idestado, idmoneda, idtrabajador, idunidad, importe, importemc, nrodoc, pagado, pagadomc, validado`
- **fin_docpago** (294 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe): `area, descripcion, entregadoa, esanticipo, estado, fechaemision, fechaprocesam, fecharecepcion, fechavencimiento, idactividad, idcuentatransitoria, iddeposito, iddocumento, identidad, idreceptor, idregdoc, idtalonario, idtrabajador, importe, nombre, nrocuenta, nrodoc, otro, recibidopor, tipoegresocaja, validado`
- **fin_documento** (1008 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `codigo, codigoreu, descripcion, destino, estado, fechaemision, fechaprocesam, fecharecepcion, guid, idactividad, idcuenta, iddeposito, iddoccheqcont, iddoccheqrec, iddoccobropago, iddocrecing, iddocumento, identidad, idmoneda, idnuevodoc, idregdoc, idsubsistema, idtalonario, idtrabajador, idunidad, importe, nombrelargo, nrodoc, pagado, subsistema, unidad, validado`
- **fin_documliquid** (14 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe): `descripcion, estado, fechaemision, fechaprocesam, idactividad, idcuenta, identidad, idmoneda, idtrabajador, idunidad, importe, nrodoc, validado`
- **fin_estado_egresocaja_documento** (3 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe): `iddocumento`
- **fin_estadocta** (11 stmts; Auditoria/FinanzasAuditoria.ocx, Configuracion/VersatVistas.ocx, Finanzas y Caja/CompVentMonIntf.dll, Finanzas y Caja/DocumCaja.dll): `fecha, idestadocta, nroestadocta, sigla`
- **fin_estadoctaoper** (1 stmts; Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe, Finanzas y Caja/CompVentMonIntf.dll, Finanzas y Caja/DocumCaja.dll): `idoperacion`
- **fin_estadooperacion** (13 stmts; Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/Configuracion.exe, Configuracion/VersatVistas.ocx, Contenedores/VistaContenedores.ocx): `descripcion`
- **fin_fcplan** (1 stmts; Finanzas y Caja/FinVistasBanco.ocx): `idtalon`
- **fin_liquidoperant** (252 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe): `idliquid, idobligacion, importe, importemc`
- **fin_liquidoperantletra** (104 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe): `iddocumento, idliquid, importe`
- **fin_obligacion** (5 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `idconcepto`
- **fin_obligmlc** (167 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `idcuenta, iddocumento, idmoneda, idtasa, idunidad, importe, importemc, pagado, pagadomc`
- **fin_obligmn** (190 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `idcuenta, iddocumento, idmoneda, idtasa, importe, importemc, null, pagado, pagadomc`
- **fin_obligpenddocum** (5 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `idconcepto, iddocumento`
- **fin_obligpenddocummlc** (27 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `idcuenta, iddocumento, idmoneda, idtasa, importe, importemc, pagado, pagadomc`
- **fin_obligpenddocummn** (24 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `idcuenta, iddocumento, idmoneda, importe, pagado`
- **fin_operacion** (33 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/Configuracion.exe, Configuracion/VersatVistas.ocx): `descripcion, fecha, idoperacion`
- **fin_operaciondoc** (27 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/Configuracion.exe, Configuracion/VersatVistas.ocx): `iddocumento, idoperacion`
- **fin_regdocum** (35 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `guid, idregdocum, ingresoegreso, nombrecorto, nombrelargo, nrodoc`
- **fin_remesa** (70 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe): `amortizado, amortizadomc, fecha_amortizacion, fecha_aprobado, idcredito, idctacredito, idctaprorroga, idctavencido, iddocumento, identidad, idestado, idremesa, importe, ingresoegreso, interesamortizado, interesamortizadomc, interescontabilizado, interescontabilizadomc, numero, utilizado, utilizadomc`
- **fin_remesaprorroga** (8 stmts; Finanzas y Caja/CPCreditos.dll, Finanzas y Caja/FinVistasCreditos.ocx, Finanzas y Caja/RemesaIntf.dll): `tasa`
- **fin_sccontrap** (6 stmts; Auditoria/FinanzasAuditoria.ocx, Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe, Finanzas y Caja/CPCaja.dll): `desglose, idcentro, idunidad`
- **fin_sccreaobligacion** (5 stmts; Finanzas y Caja/CPObligaciones.dll, Finanzas y Caja/DocumCaja.dll, Finanzas y Caja/DocumPago.dll, Finanzas y Caja/InstrumPago.dll): `idconceptocontrap, idconceptooblig`
- **fin_sccuenta** (25 stmts; Auditoria/FinanzasAuditoria.ocx, Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe, Finanzas y Caja/CPCaja.dll): `idcuenta, idsubsubconcepto`
- **fin_sccuentaconfig** (1 stmts; Auditoria/FinanzasAuditoria.ocx, Finanzas y Caja/CPCaja.dll, Finanzas y Caja/CPCuentas.dll, Finanzas y Caja/DocumIntf.dll): `desglose`
- **fin_sccuentaconfigoperant** (1 stmts; Finanzas y Caja/CPCaja.dll, Finanzas y Caja/CPCuentas.dll, Finanzas y Caja/FinIntf.dll): `sinentidad`
- **fin_scgasto** (7 stmts; Auditoria/FinanzasAuditoria.ocx, Finanzas y Caja/CPCaja.dll, Finanzas y Caja/CPCuentas.dll, Finanzas y Caja/CompVentMonIntf.dll): `idcentro, idsubelemento`
- **fin_talonario** (1 stmts; Auditoria/FinanzasAuditoria.ocx, Configuracion/VersatVistas.ocx, Configuracion/procesar_obligacion.exe, Finanzas y Caja/CompVentMonIntf.dll): `tipo`
- **fin_tipocredito** (12 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Finanzas y Caja/CPCreditos.dll, Finanzas y Caja/CPIntereses.dll): `codigo, idtipocredito, nombre`
- **fin_tipoperacion** (12 stmts; Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/Configuracion.exe, Configuracion/VersatVistas.ocx): `descripcion, idtipoperacion`
- **fin_vistafinanciamiento** (20 stmts; Finanzas y Caja/Config.ocx, Finanzas y Caja/FinIntf.dll, Finanzas y Caja/FinVistasFinanciamiento.ocx): `idcolumna, ingresoegreso, nombre, null, orden, tipo`

### `gct_` — Gestión Comercial (?)

- **gct_facturas** (1 stmts; Contenedores/VistaContenedores.ocx): `idfactura`
- **gct_obligacion** (2 stmts; Contenedores/VistaContenedores.ocx): `estado, idobligacion`

### `gen_` — Generales (núcleo/configuración)

- **gen_almacen** (18 stmts; Auditoria/Contabilidadauditoria.ocx, Auditoria/InventarioAuditoria.ocx, Complementos/wzFunctionContabCostoPrj.dll, Configuracion/Configuracion.exe): `codigo, direccion, idalmacen, idunidad, jefe, nombre`
- **gen_area** (10 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `clave, idarea`
- **gen_clasifbanco** (20 stmts; Auditoria/Auditoria.exe, Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/VersatVistas.ocx): `codigo, nombre`
- **gen_clasificadorprod** (2 stmts; Auditoria/InventarioAuditoria.ocx, Facturacion/FacCodifig.ocx, Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx): `clave, conteo`
- **gen_custodio** (11 stmts; Auditoria/Contabilidadauditoria.ocx, Auditoria/InventarioAuditoria.ocx, Complementos/wzFunctionContabCostoPrj.dll, Configuracion/VersatIntf.dll): `codigo, idcustodio, idunidad, nombre`
- **gen_ejercicio** (21 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `idejercicio, idperiodocierre, nombre`
- **gen_entidad** (5 stmts; Auditoria/Contabilidadauditoria.ocx, Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Auditoria/InventarioAuditoria.ocx): `identidad`
- **gen_entidadgrupo** (10 stmts; Configuracion/VersatVistas.ocx, Facturacion/FactCtrl.ocx, Facturacion/FactVistaPrecios.ocx, Facturacion/Factvistas.ocx): `idgrupoentidad`
- **gen_formato** (8 stmts; Auditoria/InventarioAuditoria.ocx, Configuracion/VersatVistas.ocx, Inventarios/inventvistas.ocx, Punto de Venta/Precios.ocx): `idformato`
- **gen_grupounidad** (24 stmts; Auditoria/Auditoria.exe, Auditoria/Contabilidadauditoria.ocx, Auditoria/CostosAuditoria.ocx, Complementos/wzFunctionContabCostoPrj.dll): `codigo, descripcion, desglosado, idgrupo`
- **gen_medida** (7 stmts; Auditoria/Contabilidadauditoria.ocx, Auditoria/InventarioAuditoria.ocx, Complementos/wzFunctionContabCostoPrj.dll, Configuracion/Configuracion.exe): `clave`
- **gen_moneda** (25 stmts; Auditoria/Auditoria.exe, Auditoria/Contabilidadauditoria.ocx, Auditoria/CostosAuditoria.ocx, Auditoria/FinanzasAuditoria.ocx): `idejercicio, idmoneda, nombre, sigla`
- **gen_monedas** (6 stmts; Auditoria/Auditoria.exe, Configuracion/VersatIntf.dll, Configuracion/VersatVistas.ocx, Nomina/NomConfigActividad.ocx): `idmoneda, n_valor, nombre, sigla, str_abrv, str_descripcion`
- **gen_periodo** (49 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `fin, idperiodo, inicio, nombre`
- **gen_producto** (66 stmts; Auditoria/InventarioAuditoria.ocx, Complementos/wzFunctionContabCostoPrj.dll, Configuracion/Configuracion.exe, Configuracion/VersatVistas.ocx): `activo, codigo, descripcion, idproducto`
- **gen_subsistema** (8 stmts; Activos Fijos/Activos.exe, Auditoria/ActivosAuditoria.ocx, Auditoria/Auditoria.exe, Auditoria/ConfiguracionAuditoria.ocx): `codigo, nombre`
- **gen_sucursalbanco** (16 stmts; Auditoria/Auditoria.exe, Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/VersatVistas.ocx): `direccion, idsucursal, numero`
- **gen_tasausada** (1 stmts; Configuracion/VersatIntf.dll): `idsubsistema`
- **gen_trabajador** (9 stmts; Auditoria/Contabilidadauditoria.ocx, Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx, Auditoria/InventarioAuditoria.ocx): `codigo, direccion, idtrabajador, nombre, numident`
- **gen_unidadagrupada** (8 stmts; Activos Fijos/ActivosFijosVistas.ocx, Auditoria/CostosAuditoria.ocx, Configuracion/VersatVistas.ocx, Contabilidad/ContabIntf.dll): `idunidad`
- **gen_unidadcontable** (43 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx, Auditoria/Auditoria.exe): `codigo, dircorreo, direccion, idejercicio, idunidad, nombre`
- **gen_usuario** (13 stmts; Auditoria/ConfiguracionAuditoria.ocx, Auditoria/Contabilidadauditoria.ocx, Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx): `nombre`
- **gen_usuariopermiso** (3 stmts; Configuracion/VersatIntf.dll, Configuracion/VersatVistas.ocx, Correo/Correo.ocx, Inventarios/Inventarios.exe): `activo, codigo, dircorreo`

### `inv_` — Inventarios/Almacenes

- **inv_categoria** (3 stmts; Auditoria/InventarioAuditoria.ocx, Complementos/wzFunctionContabCostoPrj.dll, Configuracion/Configuracion.exe, Configuracion/VersatVistas.ocx): `idcategoria, nombre`
- **inv_concepto** (25 stmts; Auditoria/InventarioAuditoria.ocx, Complementos/wzFunctionContabCostoPrj.dll, Configuracion/VersatVistas.ocx, Contabilidad/ExportarConso.exe): `activo, claveconfig, codigo, descripcion, guid, idconcepto`
- **inv_cuentadesgaste** (12 stmts; Inventarios/inventvistas.ocx): `clave, descripcion, idcuenta`
- **inv_cuentasalm** (26 stmts; Configuracion/VersatVistas.ocx, Inventarios/inventctrl.ocx, Inventarios/inventvistas.ocx, Punto de Venta/Venta.exe): `clave, descripcion, idcuenta`
- **inv_cuentascust** (12 stmts; Configuracion/VersatVistas.ocx, Inventarios/inventvistas.ocx): `clave, descripcion, idcuenta`
- **inv_documento** (22 stmts; Auditoria/InventarioAuditoria.ocx, Configuracion/VersatVistas.ocx, Costos y Procesos/VistaCostoIII.ocx, Facturacion/FactCtrl.ocx): `fecha, guid, iddocumento, numero`
- **inv_documentoalm** (12 stmts; Auditoria/InventarioAuditoria.ocx, Configuracion/VersatVistas.ocx, Contabilidad/ExportarConso.exe, Facturacion/FactCtrl.ocx): `idalmacen`
- **inv_documentocomp** (1 stmts; Auditoria/InventarioAuditoria.ocx, Inventarios/inventctrl.ocx, Inventarios/inventvistas.ocx): `distribucion`
- **inv_existencia** (55 stmts; Auditoria/InventarioAuditoria.ocx, Complementos/wzFunctionContabCostoPrj.dll, Configuracion/VersatVistas.ocx, Contabilidad/ExportarConso.exe): `cantidad, clave, idcategoria, idcuentamn, idexistencia, idmedida, idproducto, idsubcategoria, importemn, ubicacion`
- **inv_existenciaalm** (1 stmts; Auditoria/InventarioAuditoria.ocx, Complementos/wzFunctionContabCostoPrj.dll, Configuracion/VersatIntf.dll, Configuracion/VersatVistas.ocx): `idalmacen`
- **inv_existenciacust** (1 stmts; Auditoria/InventarioAuditoria.ocx, Configuracion/VersatIntf.dll, Configuracion/VersatVistas.ocx, Inventarios/inventvistas.ocx): `idcustodio`
- **inv_existenciareserva** (2 stmts; Inventarios/Inventarios.exe, Inventarios/inventvistas.ocx, Punto de Venta/Ventas.ocx): `cantidad, fecha`
- **inv_inventario** (6 stmts; Inventarios/inventvistas.ocx): `idestado, idinventario`
- **inv_inventarioajuste** (3 stmts; Auditoria/InventarioAuditoria.ocx): `iddocumento`
- **inv_inventarioconteo** (26 stmts; Auditoria/InventarioAuditoria.ocx, Inventarios/inventvistas.ocx): `clave, conteo, fecha, idconteo, ubicacion`
- **inv_inventariodifer** (5 stmts; Auditoria/InventarioAuditoria.ocx): `difer`
- **inv_lote** (4 stmts; Auditoria/InventarioAuditoria.ocx, Configuracion/Configuracion.exe, Configuracion/VersatVistas.ocx, Facturacion/FactCtrl.ocx): `codigo, idlote`
- **inv_movimiento** (33 stmts; Auditoria/InventarioAuditoria.ocx, Contabilidad/ExportarConso.exe, Costos y Procesos/VistaCostoIII.ocx, Facturacion/FactCtrl.ocx): `cantidad, iddocumento, idmedida, idmovimiento, idproducto, importe`
- **inv_obligacion** (1 stmts; Inventarios/inventctrl.ocx, Inventarios/inventvistas.ocx): `idobligacion`
- **inv_productosubelementomn** (1 stmts; Inventarios/inventctrl.ocx, Inventarios/inventvistas.ocx): `idsubelemento`
- **inv_recodifcuenta** (2 stmts; Inventarios/inventvistas.ocx): `clave, idcuenta`
- **inv_regdocum** (8 stmts; Auditoria/InventarioAuditoria.ocx, Configuracion/VersatVistas.ocx, Contabilidad/ExportarConso.exe, Costos y Procesos/CostoConfig.ocx): `guid, tipo`

### `mb_` — Activos Fijos (Medios Básicos)

- **mb_activo** (183 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `clave, descripcion, id_cnmb, id_estado, id_grupo, id_metodo, nro_inventario, observacion, reparacion_acum, reparacion_acummlc, reposicion_acum, reposicion_acummlc, revalorizado, tasa_reparacion, tasa_reposicion, unidadesprod, unidadesprodacu, valor, valormlc`
- **mb_ciclos** (3 stmts; Activos Fijos/Activos.exe): `id_ccosto, id_periodo, porciento`
- **mb_concepto** (13 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `classname_doc, descripcion, id_concepto, id_documento, tipo`
- **mb_configuracion** (5 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `obligventas`
- **mb_ctas_add** (10 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `idcuentapresup`
- **mb_doc_compra** (40 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `factura, factura_mlc, factura_mn, id_entidad, id_tasa, iva, nrocontrato, tasa`
- **mb_doc_cont** (130 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `id_comprobante, id_cuentacontra, id_cuentacontramlc`
- **mb_doc_grupo** (20 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `idgpodestino, idgpoorigen`
- **mb_doc_trasladoccosto** (30 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `id_ccostodestino, id_ccostoorigen, id_ctadestino, id_ctadestinomlc, id_ctaorigen, id_ctaorigenmlc`
- **mb_doc_trasladoccyarea** (40 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `id_ccostodestino, id_ccostoorigen, id_ctadestino, id_ctadestinomlc, id_ctaorigen, id_ctaorigenmlc, id_destino, id_origen`
- **mb_doc_venta** (25 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `factura, id_entidad, id_tasa, nrocontrato, tasa`
- **mb_documento** (100 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `codigo, consecutivo, descripcion, estado, fecha, id_concepto, id_documento, id_unidad, iddocinv, nro_documento, tasa_reposicion`
- **mb_grupo** (40 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `id_cuentainv, id_cuentarep`
- **mb_mov_amortizacion** (65 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `categoria, id_ccosto, id_ctagasto, id_documento`
- **mb_mov_cambiogrupo** (50 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `id_activo, id_grupo_actual, id_grupo_anterior, prop_antes, prop_despues`
- **mb_mov_cambiorepos** (10 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `nro_inventario`
- **mb_mov_cambiovalor** (10 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `nro_inventario`
- **mb_mov_cgrupo** (10 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `nro_inventario`
- **mb_mov_entrada** (10 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `id_movimiento, nroinventario`
- **mb_mov_salida** (35 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `cantidad, categoria, id_grupo, reposicion, reposicionmlc, valor, valormlc`
- **mb_mov_venta** (30 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `valor_venta, valor_ventamlc, valor_ventaotramoned`
- **mb_obligacion** (1 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `idobligacion`
- **mb_periodo** (1 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `id_ejercicio`
- **mb_propiedad_valor** (5 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `valor`
- **mb_propiedades** (5 stmts; Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx, Activos Fijos/ActivosFijosVistas.ocx, Auditoria/ActivosAuditoria.ocx): `descripcion`

### `nom_` — Nómina

- **nom_base_tiempo** (10 stmts; Auditoria/Auditoria.exe, Nomina/NomConfigActividad.ocx, Nomina/NomCtrl.ocx, Nomina/NomDocumIntf.dll): `str_descripcion`
- **nom_bonificaciones** (42 stmts; Nomina/NomConfigActividad.ocx, Nomina/NominaVistas.ocx): `idaplica, idbasevalor, idbonificacion, idunidad, n_valor, str_codigo, str_descripcion`
- **nom_cod_tipid** (10 stmts; Auditoria/Auditoria.exe, Nomina/NomConfigActividad.ocx, Nomina/NomCtrl.ocx, Nomina/NomDocumIntf.dll): `codigo`
- **nom_conceptos_pago** (14 stmts; Auditoria/Auditoria.exe, Configuracion/Configuracion.exe, Configuracion/VersatVistas.ocx, Nomina/NomConfigActividad.ocx): `idconcepto, str_codigo, str_descripcion`
- **nom_config_conceptos_impuestos** (1 stmts; Nomina/NominaConfig.ocx): `idconcepto`
- **nom_config_cuentasfluctuacion** (5 stmts; Nomina/NominaConfig.ocx): `clave, idcuentagasto, idcuentaingreso, idmoneda`
- **nom_config_recepcion** (3 stmts; Auditoria/Auditoria.exe, Nomina/NomConfigActividad.ocx, Nomina/NomCtrl.ocx, Nomina/NomDocumIntf.dll): `idconcepto, idmoneda, tasacambio`
- **nom_configuracion_unidad** (20 stmts; Auditoria/Auditoria.exe, Nomina/NomConfigActividad.ocx, Nomina/NomCtrl.ocx, Nomina/NomDocumIntf.dll): `idtipobanco, idunidad`
- **nom_documento** (12 stmts; Auditoria/Auditoria.exe, Contabilidad/ContabVistas.ocx, Nomina/NomConfigActividad.ocx, Nomina/NomCtrl.ocx): `fecha, idtipodocumento, idunidad`
- **nom_documento_detalle_impempresarial** (10 stmts; Nomina/NominaCodif.ocx, Nomina/NominaConfig.ocx, Nomina/NominaSimplif.ocx, Nomina/NominaVistas.ocx): `idaplica, idimpuesto, idlinea, n_valor`
- **nom_documento_detalle_impsalarial** (3 stmts; Nomina/NomDocumIntf.dll, Nomina/NominaCodif.ocx, Nomina/NominaSimplif.ocx, Nomina/NominaVistas.ocx): `idimpuesto, idlinea`
- **nom_documento_detalle_pago** (5 stmts; Auditoria/Auditoria.exe, Nomina/NomConfigActividad.ocx, Nomina/NomCtrl.ocx, Nomina/NomDocumIntf.dll): `iddocumento, idlinea`
- **nom_documento_detalle_retencion** (2 stmts; Nomina/NominaSimplif.ocx, Nomina/NominaVistas.ocx): `idretencion`
- **nom_documento_detalle_subvacaciones** (4 stmts; Nomina/NomDocumIntf.dll, Nomina/NominaCodif.ocx, Nomina/NominaSimplif.ocx, Nomina/NominaVistas.ocx): `identrada`
- **nom_documento_fin_documentos** (6 stmts; Nomina/NomDocumIntf.dll, Nomina/NominaCodif.ocx, Nomina/NominaSimplif.ocx, Nomina/NominaVistas.ocx): `idobligacion, tipo`
- **nom_documento_subdetalle_impsalarial** (1 stmts; Nomina/NomDocumIntf.dll, Nomina/NominaCodif.ocx, Nomina/NominaSimplif.ocx, Nomina/NominaVistas.ocx): `idlinearef`
- **nom_impuestos_empresariales** (4 stmts; Nomina/NomConfigActividad.ocx, Planificacion/Planificacion.exe): `idimpuesto, str_descripcion`
- **nom_impuestos_empresariales_unidad** (1 stmts; Nomina/NomConfigActividad.ocx): `idunidad`
- **nom_impuestos_salariales** (4 stmts; Nomina/NomConfigActividad.ocx, Nomina/NomDocumIntf.dll, Nomina/NominaConfig.ocx, Nomina/NominaVistas.ocx): `idimpuesto, str_descripcion`
- **nom_operaciones** (12 stmts; Auditoria/Auditoria.exe, Nomina/NomConfigActividad.ocx, Nomina/NomCtrl.ocx, Nomina/NomDocumIntf.dll): `idbasetiempo, idoperacion`
- **nom_retenciones** (6 stmts; Nomina/NomConfigActividad.ocx, Nomina/NominaVistas.ocx): `idretencion, str_descripcion`
- **nom_tipo_actividad** (24 stmts; Auditoria/Auditoria.exe, Configuracion/Configuracion.exe, Configuracion/VersatVistas.ocx, Nomina/NomConfigActividad.ocx): `codigo, idactividad, str_descripcion`
- **nom_trabajador_bonificacion** (14 stmts; Nomina/NominaVistas.ocx): `b_activa, idbonificacion, idtrabajador, n_valor, str_descripcion`
- **nom_trabajador_tarjeta** (10 stmts; Auditoria/Auditoria.exe, Configuracion/VersatVistas.ocx, Nomina/NomConfigActividad.ocx, Nomina/NomCtrl.ocx): `nrocuenta`

### `pdv_` — Punto de Venta

- **pdv_configuracioncuentaingresogrupo** (2 stmts; Punto de Venta/Venta.exe, Punto de Venta/Ventas.ocx): `idgrupo`
- **pdv_configuracioncuentaingresosgrupo** (2 stmts; Punto de Venta/Venta.exe, Punto de Venta/Ventas.ocx): `idgrupo`
- **pdv_gruposproductos** (20 stmts; Punto de Venta/Venta.exe, Punto de Venta/Ventas.ocx): `idgrupo, idgrupohijo, idgrupopadre`
- **pdv_impuestogrupoproducto** (12 stmts; Punto de Venta/Precios.ocx, Punto de Venta/Venta.exe, Punto de Venta/Ventas.ocx): `idimpuesto`
- **pdv_registradoradepartamentos** (9 stmts; Punto de Venta/Precios.ocx, Punto de Venta/Venta.exe, Punto de Venta/Ventas.ocx): `iddepartamento`
- **pdv_ventas** (3 stmts; Punto de Venta/Precios.ocx, Punto de Venta/Venta.exe, Punto de Venta/Ventas.ocx): `fecha, id, numero`

### `pln_` — Planificación

- **pln_actividad** (5 stmts; Auditoria/Contabilidadauditoria.ocx, Planificacion/Empresarial.ocx, Planificacion/Indicadores.ocx, Planificacion/PlanVistas.ocx): `idactividad`
- **pln_asoctalonprod** (5 stmts; Auditoria/Contabilidadauditoria.ocx, Planificacion/Empresarial.ocx, Planificacion/Indicadores.ocx, Planificacion/PlanVistas.ocx): `idtalon`
- **pln_balance** (6 stmts; Auditoria/Contabilidadauditoria.ocx, Planificacion/Empresarial.ocx, Planificacion/Indicadores.ocx, Planificacion/PlanVistas.ocx): `idbalance`
- **pln_balanceactividad** (4 stmts; Auditoria/Contabilidadauditoria.ocx, Planificacion/Empresarial.ocx, Planificacion/Indicadores.ocx, Planificacion/PlanVistas.ocx): `idbalance`
- **pln_balancearea** (4 stmts; Auditoria/Contabilidadauditoria.ocx, Planificacion/Empresarial.ocx, Planificacion/Indicadores.ocx, Planificacion/PlanVistas.ocx): `idbalance`
- **pln_balanceproduccion** (5 stmts; Auditoria/Contabilidadauditoria.ocx, Planificacion/Empresarial.ocx, Planificacion/Indicadores.ocx, Planificacion/PlanVistas.ocx): `idbalance`
- **pln_conceptorest** (3 stmts; Planificacion/Indicadores.ocx, Planificacion/PlanVistas.ocx, Planificacion/Planificacion.exe): `codigo, descripcion, idconceptorest`
- **pln_configareacons** (1 stmts; Planificacion/Empresarial.ocx, Planificacion/Indicadores.ocx, Planificacion/PlanVistas.ocx): `idunidad`
- **pln_configtasacambio** (1 stmts; Auditoria/Contabilidadauditoria.ocx, Planificacion/Empresarial.ocx, Planificacion/Indicadores.ocx, Planificacion/PlanVistas.ocx): `tasa`
- **pln_confservicios** (10 stmts; Auditoria/Contabilidadauditoria.ocx, Complementos/wzFunctionContabCostoPrj.dll, Planificacion/Empresarial.ocx, Planificacion/Indicadores.ocx): `idindicador, tarifa`
- **pln_cuentas** (3 stmts; Auditoria/Contabilidadauditoria.ocx, Configuracion/VersatVistas.ocx, Planificacion/Empresarial.ocx, Planificacion/Indicadores.ocx): `idcuenta`
- **pln_indicador** (2 stmts; Auditoria/Contabilidadauditoria.ocx, Complementos/wzFunctionContabCostoPrj.dll, DReportes/RepTalones.ocx, Finanzas y Caja/Config.ocx): `codigo`
- **pln_modificacion** (6 stmts; Planificacion/PlanVistas.ocx): `estado, idmodificacion`
- **pln_modificaciongrupo** (2 stmts; Planificacion/PlanVistas.ocx): `estado`
- **pln_modocalculado** (2 stmts; Auditoria/Contabilidadauditoria.ocx, Planificacion/Empresarial.ocx, Planificacion/IndicadorIntf.dll, Planificacion/Indicadores.ocx): `idmodo`
- **pln_notificacion** (6 stmts; Planificacion/PlanVistas.ocx): `estado, idnotificacion`
- **pln_notificaciongrupo** (2 stmts; Planificacion/PlanVistas.ocx): `estado`
- **pln_produccion** (26 stmts; Auditoria/Contabilidadauditoria.ocx, Planificacion/Empresarial.ocx, Planificacion/Indicadores.ocx, Planificacion/PlanVistas.ocx): `codigo, descripcion, idproduccion`
- **pln_version** (9 stmts; Auditoria/Contabilidadauditoria.ocx, Complementos/wzFunctionContabCostoPrj.dll, Configuracion/CierreIntf.dll, Configuracion/VersatVistas.ocx): `idejercicio, idetapa, idversion, inicio, nombre`

### `prc_` — Precios

- **prc_listaprecioproducto** (3 stmts; Precios/ConfigClienteIntf.dll, Precios/VistaCatalogo.ocx, Precios/VistaListaPrecio.ocx): `porcrecdesc, precio, volrecdesc`
- **prc_listaprecioservicio** (3 stmts; Precios/VistaCatalogo.ocx, Precios/VistaListaPrecio.ocx, Punto de Venta/Venta.exe): `porcrecdesc, precio, volrecdesc`

### `prd_` — Producción

- **prd_ac_configcuentaproceso** (6 stmts; Produccion/AjustesCosto.ocx, Produccion/FichasCosto.ocx, Produccion/OrdenesProduccion.ocx, Produccion/Produccion.exe): `idconfigcuentaproceso, idctaproceso, idctaregistragastoma, idctaregistragastomc`
- **prd_ac_destinoconceptinvtemp** (2 stmts; Produccion/Produccion.exe): `idconceptoinv`
- **prd_ac_destinocuentaproceso** (9 stmts; Produccion/AjustesCosto.ocx, Produccion/Produccion.exe): `idctaproceso, idctaregistracostoma, idctaregistracostomc, iddestinocuentaproceso, iddestinounidad`
- **prd_ac_ordendestinoconcepto** (1 stmts; Produccion/AjustesCosto.ocx, Produccion/Produccion.exe): `iddestinoconceptinv`
- **prd_fichacostoconceptosgasto** (8 stmts; Produccion/AjustesCosto.ocx, Produccion/FichasCosto.ocx, Produccion/OrdenesProduccion.ocx, Produccion/Produccion.exe): `costoma, costomc, idficha, idplantillaconcepto`
- **prd_plantillaconceptosgasto** (10 stmts; Produccion/AjustesCosto.ocx, Produccion/FichasCosto.ocx, Produccion/OrdenesProduccion.ocx, Produccion/Produccion.exe): `descripcion, id`

### `rep_` — Diseñador de Reportes

- **rep_plnfilataloncalculado** (1 stmts; DReportes/RepTalones.ocx): `idfilapln`
- **rep_plntaloncalculado** (6 stmts; DReportes/RepTalones.ocx): `idejercicio, idtalon, idtaloncalculado, idunidad`
- **rep_talon** (29 stmts; DReportes/RepTalones.ocx): `activo, descripcion, ejercicioplan, grupo, guid, idtalon, numero`
- **rep_taloncalculado** (12 stmts; DReportes/RepTalones.ocx): `columnas, descripcion, fecha, idestado, idperiodo, idtalon, idtaloncalculado, idunidad, nombre, numero, tipotalon`
- **rep_tblcategories** (10 stmts; Complementos/wzFunctionContabCostoPrj.dll, Planificacion/Indicadores.ocx, Planificacion/PlanVistas.ocx, Planificacion/Planificacion.exe): `idcategory, name`
- **rep_tipotalon** (3 stmts; DReportes/RepTalones.ocx): `idtipotalon`

### `smc_` — (auxiliar)


## Relaciones observadas en JOINs (top 60 por frecuencia)

`A.c1 = B.c2` significa que el código une ambas tablas por esas columnas
(evidencia fuerte de FK lógica; n = nº de apariciones).

- `fin_dcoperant.iddcdoc` = `fin_contrapartida.iddcdoc` — n=610 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_contrapartida.iddocumento` = `fin_documento.iddocumento` — n=513 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_documento.iddocumento` = `fin_contrapartida.iddocumento` — n=338 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_contrapartida.iddcdoc` = `fin_dcoperant.iddcdoc` — n=207 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_liquidoperant.iddetalleoa` = `fin_dcoperant.iddetalleoperant` — n=200 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_dcoblig_penddocum.iddcdoc` = `fin_contrapartida.iddcdoc` — n=200 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_contrapartida.iddcdoc` = `fin_dcliquidoperant.iddcdoc` — n=126 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_dcoblig_penddocum.iddetallecp` = `fin_dcoblig_penddocummn.iddetallecp` — n=102 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_dcoblig_penddocum.iddetallecp` = `fin_dcoblig_penddocummlc.iddetallecp` — n=102 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_liquidoperantletra.iddetalleoa` = `fin_dcoperant.iddetalleoperant` — n=100 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_docpago.iddocumento` = `fin_documento.iddocumento` — n=75 (Auditoria/FinanzasAuditoria.ocx, Finanzas y Caja/CPCaja.dll)
- `fin_regdocum.idregdocum` = `fin_documento.idregdoc` — n=75 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_obligmn.iddocumento` = `fin_documento.iddocumento` — n=68 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_obligmlc.iddocumento` = `fin_documento.iddocumento` — n=68 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_obligpenddocummn.iddocumento` = `fin_documento.iddocumento` — n=57 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_obligpenddocummlc.iddocumento` = `fin_documento.iddocumento` — n=57 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_docletra.iddocumento` = `fin_documento.iddocumento` — n=54 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `mb_documento.id_documento` = `mb_doc_cont.id_documento` — n=50 (Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx)
- `fin_dcoperant.iddetallecp` = `fin_dcoblig_penddocummlc.iddetallecp` — n=50 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `pln_balance.idplan` = `pln_planes.idplan` — n=45 (Auditoria/Contabilidadauditoria.ocx, Planificacion/Empresarial.ocx)
- `gen_periodo.idejercicio` = `gen_ejercicio.idejercicio` — n=44 (Auditoria/Contabilidadauditoria.ocx, Configuracion/VersatIntf.dll)
- `inv_existencia.idexistencia` = `inv_existenciaalm.idexistencia` — n=43 (Auditoria/InventarioAuditoria.ocx, Configuracion/VersatVistas.ocx)
- `fac_factura.idfactura` = `fac_detallebs.idfactura` — n=43 (Facturacion/FacCodifig.ocx, Facturacion/FacCtoContrapartida.ocx)
- `fin_operacion.idoperacion` = `fin_operaciondoc.idoperacion` — n=40 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_contrapartida.iddcdoc` = `fin_dcobligacion.iddcdoc` — n=39 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fac_detallebs.iddetalle` = `fac_detallebsi.iddetalle` — n=38 (Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx)
- `fin_credito.idcredito` = `fin_remesa.idcredito` — n=37 (Finanzas y Caja/CPCreditos.dll, Finanzas y Caja/CPIntereses.dll)
- `mb_activo.id_grupo` = `mb_grupo.id_grupo` — n=35 (Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx)
- `fin_operacion.idoperacion` = `fin_asiento.idoperacion` — n=33 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_operacioncargainicial.idoperacion` = `fin_operacion.idoperacion` — n=33 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_contrapartida.iddcdoc` = `fin_dcoblig_penddocum.iddcdoc` — n=32 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_deposito.iddeposito` = `fin_depositofondo.iddeposito` — n=31 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_contrapfondo.iddcdoc` = `fin_contrapartida.iddcdoc` — n=31 (Finanzas y Caja/CPCaja.dll, Finanzas y Caja/CPCobrosPagos.dll)
- `fin_conceptocontrap.idconcepto` = `fin_concepto.idconcepto` — n=29 (Complementos/wzFunctionContabCostoPrj.dll, Configuracion/VersatVistas.ocx)
- `fin_contrapartida.iddcdoc` = `fin_dcletra.iddcdoc` — n=28 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_asiento.idasiento` = `fin_asientodeposito.idasiento` — n=28 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_operaciondoc.idoperacion` = `fin_operacion.idoperacion` — n=28 (Configuracion/VersatVistas.ocx, Finanzas y Caja/CPCaja.dll)
- `fin_deposito.iddeposito` = `fin_docpago.iddeposito` — n=28 (Finanzas y Caja/CPCaja.dll, Finanzas y Caja/CPCobrosPagos.dll)
- `fin_sccontrap.idsubconcepto` = `fin_sccuenta.idsubconcepto` — n=27 (Auditoria/FinanzasAuditoria.ocx, Finanzas y Caja/CPCaja.dll)
- `fin_documento.idregdoc` = `fin_regdocum.idregdocum` — n=27 (Auditoria/FinanzasAuditoria.ocx, Configuracion/VersatVistas.ocx)
- `gen_producto.idproducto` = `inv_existencia.idproducto` — n=27 (Facturacion/FactCtrl.ocx, Facturacion/FactVistaPrecios.ocx)
- `gen_tasacambio.idtasa` = `fin_deposito.idtasa` — n=25 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_docanticipo.iddocumento` = `fin_estado_egresocaja_documento.iddocumento` — n=25 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_dcoperant.iddetalleoperant` = `fin_liquidoperant.iddetalleoa` — n=25 (Auditoria/FinanzasAuditoria.ocx, Auditoria/FinanzasObligacionesAuditoria.ocx)
- `fin_tipocredito.idtipocredito` = `fin_credito.idtipocredito` — n=25 (Finanzas y Caja/CPCreditos.dll, Finanzas y Caja/CPIntereses.dll)
- `nom_conceptos_pago.idconcepto` = `nom_config_actividad_conceptopago.idconceptopago` — n=23 (Auditoria/Auditoria.exe, Nomina/NomConfigActividad.ocx)
- `nom_conceptos_pago.idoperacion` = `nom_operaciones.idoperacion` — n=22 (Auditoria/Auditoria.exe, Nomina/NomConfigActividad.ocx)
- `fac_contratofactura.idfactura` = `fac_factura.idfactura` — n=22 (Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx)
- `pln_version.idetapa` = `pln_etapa.idetapaplan` — n=21 (Auditoria/Contabilidadauditoria.ocx, Planificacion/Indicadores.ocx)
- `fin_documento.iddocumento` = `fin_docanticipo.iddocumento` — n=21 (Auditoria/FinanzasAuditoria.ocx, Finanzas y Caja/FinCtrl.ocx)
- `mb_mov_salida.id_activo` = `mb_activo.id_activo` — n=20 (Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx)
- `mb_activo.id_activo` = `mb_mov_amortizacion.id_activo` — n=20 (Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx)
- `mb_mov_amortizacion.id_ccosto` = `mb_centros_add.idcentro_patrim` — n=20 (Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx)
- `mb_mov_amortizacion.id_ctagasto` = `mb_ctas_add.idcuentapatrim` — n=20 (Activos Fijos/Activos.exe, Activos Fijos/ActivosCtrl.ocx)
- `pln_planes.idversion` = `pln_version.idversion` — n=20 (Auditoria/Contabilidadauditoria.ocx, Planificacion/Empresarial.ocx)
- `gen_unidadcontable.idunidad` = `pln_vistaunidadpresupuesto.idunidad` — n=20 (Auditoria/Contabilidadauditoria.ocx, Planificacion/Empresarial.ocx)
- `fin_documento.iddocumento` = `fin_docpago.iddocumento` — n=20 (Auditoria/FinanzasAuditoria.ocx, Configuracion/VersatVistas.ocx)
- `fin_documento.iddocumento` = `fin_operaciondoc.iddocumento` — n=20 (Auditoria/FinanzasObligacionesAuditoria.ocx, Configuracion/VersatVistas.ocx)
- `fin_deposito.iddeposito` = `fin_depositocaja.iddeposito` — n=20 (Configuracion/VersatVistas.ocx, Finanzas y Caja/CPEfectivos.dll)
- `fac_detallebs.iddetalle` = `fac_detallebss.iddetalle` — n=20 (Facturacion/FactCtrl.ocx, Facturacion/Factvistas.ocx)

## Limitaciones

- El SQL se construye en parte dinámicamente (concatenación en runtime); lo estático
  es una muestra, no el universo.
- `SELECT *` no revela columnas (marcado como `star` en los datos crudos).
- Tablas solo tocadas vía stored procedures cifrados no aparecen con columnas.
- Los tipos de datos, PKs reales, índices y constraints NO se observan por este método.
- Datos crudos: `/tmp/versat_harvest2.json` (temporal) — regenerable con `/tmp/versat_harvest2.py`.
