# Módulos — Versat Sarasola 2.0.0

Cada módulo = un `.exe` lanzador + controles `.ocx` (UI ActiveX Delphi) + `.dll` de interfaz COM (`*Intf.dll`) + ayuda `.chm` oficial + config cifrada `.vst`.

## Activos Fijos

**Qué es:** Activos fijos tangibles: altas, movimientos, depreciación.

- Ejecutables: `Activos.exe`
- Controles ActiveX (2): `ActivosCtrl.ocx`, `ActivosFijosVistas.ocx`
- Ayuda: `Activos.chm`
- Config cifrada: `ACTIVOVRST.vst`
- Licenciamiento: `ACTIVOVRST.security`

## Auditoria

**Qué es:** Pistas de auditoría de las operaciones de los módulos.

**De la ayuda oficial:** 1.1 Introducción 1.1 Introducción  El Subsistema o Módulo de Auditoria y Control es   una Herramienta Informática desarrollada con el objetivo de facilitar   y acortar los tiempos en la ejecución de las Auditorias que se realizan   por la Contraloría General de la Republica u otras Entidades especializadas   en esta actividad, en aquellas empresas o unidades presupuestadas que   utilicen el Software de Gestión Contable – Financiero VERSAT Sarasola.  Otro objetivo, no menos importante de esta herramienta,   es la de facilitar a los directivos o especialistas de las Entidades que   utilizan el referido Software, la posibilidad de analizar la casi   totalidad de la información disponible en sus bases de datos, sin que   para ello se requiera de conocimientos especializados de cada subsistema   o modulo que posee el mismo.  El diseño e implementación de este Módulo, se ha   desarrollado de f...

- Ejecutables: `Auditoria.exe`
- Controles ActiveX (7): `ActivosAuditoria.ocx`, `ConfiguracionAuditoria.ocx`, `Contabilidadauditoria.ocx`, `CostosAuditoria.ocx`, `FinanzasAuditoria.ocx`, `FinanzasObligacionesAuditoria.ocx`, `InventarioAuditoria.ocx`
- Ayuda: `Auditoria.chm`

## Configuracion

**Qué es:** Núcleo: datos de la organización, conexión BD, seguridad/usuarios, codificadores, parámetros.

**De la ayuda oficial:** 1.1 Introducción 1.1       Introducción  Este Subsistema controla varias  funciones de imprescindible realización para el trabajo integral del resto de los Subsistemas y que por las características  y el diseño general del Sistema Económico Integrado es necesario tenerlas agrupadas.  Tiene como objetivo principal al concebir su diseño, que se  cumplan al instalar el Sistema en su conjunto, los principios de control interno establecidos en las Normas y Principios  Generales de Contabilidad, así como lograr la seguridad de los datos procesados y la información obtenida, a partir de la definición de los posibles usuarios y los accesos de éstos a los  diferentes Subsistemas en cada una de las unidades contables de la entidad.  VERSAT-Sarasola es un Sistema concebido para su instalación  en red, por las posibilidades que esta tecnología facilita para el trabajo en un entorno  de multiusuarios...

- Ejecutables: `Configuracion.exe`, `procesar_obligacion.exe`
- Controles ActiveX (2): `VersatCtrl.ocx`, `VersatVistas.ocx`
- DLLs (4): `CierreIntf.dll`, `ReportIntf.dll`, `VersatIntf.dll`, `VersatSeguridad.dll`
- Ayuda: `Configuracion.chm`

## Contabilidad

**Qué es:** Contabilidad general: comprobantes, clasificadores, balances, cierre.

**De la ayuda oficial:** 1.1 Introducción 1.1 Introducción  En el Sistema Económico Integrado VERSAT - Sarasola, la concepción del registro de los hechos económicos está   en el procesamiento de los documentos primarios que les dan origen, para   ello se han elaborado un grupo de subsistemas, donde se procesan estos   documentos.  En cada subsistema se procesan, registran y   contabilizan todos los hechos económicos afines a las características   y contenido para lo cual fue concebido, transfiriéndose sus resultados   a la Contabilidad General para asentarlos en los registros contables y   con ello obtener los Estados Financieros y otras informaciones necesarias   para la administración empresarial.  Lo anterior origina que las operaciones a realizar   en todos los subsistemas estén concebidas bajo los principios   definidos para el registro contable y regidas por la concepción hecha en los subsistemas de Config...

- Ejecutables: `Contabilidad.exe`, `ExportarConso.exe`, `exportarAgregacionJSON.exe`
- Controles ActiveX (2): `ContabCtrl.ocx`, `ContabVistas.ocx`
- DLLs (1): `ContabIntf.dll`
- Ayuda: `Contabilidad.chm`
- Config cifrada: `CONTABVRST.vst`
- Licenciamiento: `CONTABVRST.security`

## Contenedores

**Qué es:** Vista de contenedores (1 ocx).

- Controles ActiveX (1): `VistaContenedores.ocx`

## Correo

**Qué es:** Mensajería interna del sistema.

- Ejecutables: `Correo.exe`
- Controles ActiveX (1): `Correo.ocx`
- Ayuda: `Mensajeria.chm`

## Costos y Procesos

**Qué es:** Contabilidad de costos: centros de costo, traspasos, ajustes.

**De la ayuda oficial:** 1.1- Introducción 1.1-     Introducción  La Contabilidad de Costos es un elemento importante en todo el proceso de registro de los hechos económicos, ya que permite determinar los gastos incurridos en la producción de bienes materiales, la prestación de servicios, y en el resto de las actividades que se desarrollen en una entidad.  Nos permite además calcular los costos de producción, para la valoración de inventarios de producción terminada y de procesos y una determinación correcta del costo de venta y  para poder evaluar el funcionamiento económico de la entidad en su conjunto o de una estructura de producción interna de la misma, sirviendo por tanto como un instrumento esencial para la toma de decisiones, siendo ésta su utilidad mayor  Una de las características de la Contabilidad de Costos es la de ser una base imprescindible para la planeación  a corto o a largo plazo, ya que propo...

- Ejecutables: `Costos.exe`
- Controles ActiveX (6): `CostoConfig.ocx`, `CostosCtrl.ocx`, `CostosVista.ocx`, `Ctrl_RegistroGasto.ocx`, `VistaCostoIII.ocx`, `VistaCostosII.ocx`
- DLLs (2): `CostosIntf.dll`, `Traspasos.dll`
- Ayuda: `Costos.chm`
- Config cifrada: `COSTOVRST.vst`
- Licenciamiento: `COSTOVRST.security`

## DReportes

**Qué es:** Diseñador/visor de reportes + .vsq guardados.

- Ejecutables: `Reportes.exe`
- Controles ActiveX (1): `RepTalones.ocx`
- Config cifrada: `REPORTVRST.vst`

## Facturacion

**Qué es:** Facturación: tipos de factura, aranceles, contratos.

**De la ayuda oficial:** 1. Introducción 1. Introducción  El VERSAT Sarasola está integrado por  12 Subsistemas y uno de ellos, de gran relevancia por las prestaciones que posee, es el de “ Facturación” . El mismo posibilita la facturación de todo tipo de bienes y servicios, que cualquier Empresa o Entidad mercantilice. Dentro de los mismos se encuentran los siguientes tipos de Facturas:  Servicios de todo tipo.  Productos de Insumo.  Mercancías para Venta.  Producción Terminada.  Activos Fijos.  Este Subsistema puede operarse de forma independiente, pero lo racional es que este integrado con los Subsistemas siguientes, con lo que se logra una total automaticidad y transparencia de las operaciones asociadas a cada una de las “facturas” que se emitan. Estos Subsistemas son:  Control de Inventario.  Control de Activos Fijos.  Finanzas, Caja y banco.  El vínculo entre Facturación y Contabilidad es mínimo, ya que so...

- Ejecutables: `Facturacion.exe`
- Controles ActiveX (9): `FacCodifig.ocx`, `FacConfig.ocx`, `FacCtoContrapartida.ocx`, `FactCtrl.ocx`, `FactTalonVistas.ocx`, `FactVistaContrato.ocx`, `FactVistaPrecios.ocx`, `FactVistaReporte.ocx`, `Factvistas.ocx`
- Ayuda: `Facturacion.chm`
- Config cifrada: `FACTVRST.vst`
- Licenciamiento: `FACTVRST.security`

## Finanzas y Caja

**Qué es:** Banco, caja, cobros/pagos, obligaciones, letras, financiamiento.

**De la ayuda oficial:** 1. Introducción 1. Introducción  Finanzas constituye uno de los módulos básicos del   paquete económico-financiero VERSAT. El trabajo de este módulo se basa   fundamentalmente en el procesamiento de los documentos primarios, teniendo   en cuenta los diferentes conceptos de cobros y pagos definidos por el   usuario, de forma tal que permiten modelar la actividad económico-financiera   de su entidad.  Para garantizar una mejor distribución de las funciones   financieras y una mejor aplicación de los principios del Control Interno   de la contabilidad, se decidió agrupar dichas funciones en cinco actividades   bien definidas: Banco , Caja , Cobros y Pagos , Créditos   Bancarios y Otras operaciones financieras .  Este subsistema se interrelaciona además con otros   del VERSAT. Para el de Contabilidad tributa sus operaciones contables   en forma de comprobantes y del de Inventarios, Activos F...

- Ejecutables: `Finanzas.exe`
- Controles ActiveX (9): `Config.ocx`, `FinCodific.ocx`, `FinCtrl.ocx`, `FinVistasBanco.ocx`, `FinVistasCobPag.ocx`, `FinVistasCreditos.ocx`, `FinVistasEfectCaja.ocx`, `FinVistasFinanciamiento.ocx`, `FinVistasPresup.ocx`
- DLLs (20): `CPCaja.dll`, `CPCobrosPagos.dll`, `CPCreditos.dll`, `CPCuentas.dll`, `CPDocumRecibidos.dll`, `CPEfectivos.dll`, `CPFinanciamiento.dll`, `CPIntereses.dll`, `CPLetras.dll`, `CPObligaciones.dll`, `CompVentMonIntf.dll`, `DocumCaja.dll` ...
- Ayuda: `Finanzas.chm`
- Config cifrada: `FINVRST.vst`
- Licenciamiento: `FINVRST.security`

## Inventarios

**Qué es:** Almacenes: documentos de movimiento, existencias.

**De la ayuda oficial:** Introducción Introduc c ión  El Subsist em a d e C o ntro l de los INVENTARIO S , como p a rte d e l VERSAT Sarasol a , tie n e co m o final i dad la de p r o c e s a r t oda l a docu m entac i ón pri m ari a inh e r e nte a la g e sti ó n d e Alm a c e nes, f o cal i z a ndo s u a c ci ó n e n el control de lo s r e curs o s materia l es a trav é s d e l o e stabl e ci do e n el Man u al de Contro l Inter n o S e cció n II Capitu l o II Subs i stema de Inventarios. Adem á s tiene inc o rp o ra d o el control d e los “Útil e s y Herr a mien t as” e n uso p or cada uno de s u s Custod i os o P a ñol e s.

- Ejecutables: `Inventarios.exe`, `MovProductos.exe`
- Controles ActiveX (2): `inventctrl.ocx`, `inventvistas.ocx`
- Ayuda: `Inventarios.chm`
- Config cifrada: `INVENTVRST.vst`
- Licenciamiento: `INVENTVRST.security`

## Nomina

**Qué es:** Nóminas y pagos, conceptos financieros, condiciones laborales.

**De la ayuda oficial:** INTRODUCCIÓN INTRODUCCIÓN  Aquí se aplican los principios básicos del VERSAT   referentes a la modelación del ambiente real de trabajo mediante la representación   de los documentos primarios, la configuración de procedimientos   y la introducción del vocabulario cotidiano. Esto permite adaptar   el subsistema a una gran variedad de circunstancias y a la creciente tendencia   de cambio en los procedimientos y la legislación de los sistemas de pagos.  Al configurar el subsistema se debe definir de antemano   todas las variantes de impuestos, bonificaciones, condiciones anormales,   retenciones, descuentos, penalizaciones, etc. con las denominaciones y   los parámetros numéricos que se requieran. Mediante los conceptos   de pago se pueden definir todas las variantes de cálculos y procedimientos   contables que se presenten y designarlas con las denominaciones   más naturales. Por ejemplo, ...

- Ejecutables: `Nomina.exe`
- Controles ActiveX (6): `NomConfigActividad.ocx`, `NomCtrl.ocx`, `NominaCodif.ocx`, `NominaConfig.ocx`, `NominaSimplif.ocx`, `NominaVistas.ocx`
- DLLs (2): `NomDocumIntf.dll`, `NomExpImp.dll`
- Ayuda: `Nomina.chm`
- Config cifrada: `NOMINAVRST.vst`
- Licenciamiento: `NOMINAVRST.security`

## Planificacion

**Qué es:** Planificación empresarial y presupuesto.

**De la ayuda oficial:** Introducción. Introducción .  En el  Sistema Económico Integrado VERSAT Sarasola, la concepción de la Planificación está relacionada con los Principios Contables – Financieros en que se fundamenta el Sistema, por tanto su procesamiento siempre tendrá un carácter totalmente vinculado a la plataforma del VERSAT en sus de mas módulos.  Por tanto el objetivo básico del presente Manual de Usuario, en este momento, es detallar las operaciones básicas del referido a la planificación tanto para el sector presupuestado, como el empresarial  y como lograrlas en el Subsistema.  Dentro de los OBJETIVOS básicos que se persiguen el subsistema de planificación, se encuentran los siguientes:  1. Disponer de un Software que sea capaz de cumplir con todos los requerimientos informativos de cada una de las etapas en que se elaboran los planes tanto del sector presupuestado y el sector empresarial.  2. Que ...

- Ejecutables: `Planificacion.exe`
- Controles ActiveX (3): `Empresarial.ocx`, `Indicadores.ocx`, `PlanVistas.ocx`
- DLLs (1): `IndicadorIntf.dll`
- Ayuda: `Planificacion.chm`
- Config cifrada: `PLANVRST.vst`
- Licenciamiento: `PLANVRST.security`

## Precios

**Qué es:** Listas de precios, catálogos.

- Ejecutables: `Precios.exe`
- Controles ActiveX (3): `VistaCatalogo.ocx`, `VistaConfEntidades.ocx`, `VistaListaPrecio.ocx`
- DLLs (1): `ConfigClienteIntf.dll`
- Config cifrada: `PRECIOVRST.vst`

## Produccion

**Qué es:** Órdenes de producción, fichas de costo.

- Ejecutables: `Produccion.exe`
- Controles ActiveX (3): `AjustesCosto.ocx`, `FichasCosto.ocx`, `OrdenesProduccion.ocx`
- Config cifrada: `PRODVRST.vst`

## Punto de Venta

**Qué es:** Ventas minoristas + drivers fiscales (qdriver/optidriver, curl).

- Ejecutables: `Venta.exe`, `curl.exe`, `optidriver.exe`, `qdriver.exe`
- Controles ActiveX (2): `Precios.ocx`, `Ventas.ocx`
- Config cifrada: `PVTAVRST.vst`
- Licenciamiento: `PUNTOVENTAVRST.security`

## Reportes Personalizados

**Qué es:** Consultas .vsq de ejemplo.


## Complementos

**Qué es:** Las 8 DLLs de funciones Excel (315 UDFs) — ya analizadas en el proyecto 'Complementos de Excel Versat' (2026-10-19); no se re-analizan aquí.

- DLLs (8): `FuncionesActivos.dll`, `FuncionesContab.dll`, `FuncionesInv.dll`, `FuncionesNomina.dll`, `FuncionesPlanificacion.dll`, `FuncionesPlanificacion1.dll`, `Funcionesfin.dll`, `wzFunctionContabCostoPrj.dll`

## Stack tecnológico verificado (evidencia, no literatura)

La literatura clásica dice 'Delphi' y **esta build 2.0.0 lo confirma al 100%** — no es VB6:

- 0 de 124 binarios (.exe/.dll/.ocx) tienen Rich header (el linker de MS/VB6 siempre lo emite).
- 0 binarios importan `MSVBVM60.DLL` (todo programa VB6 la importa; verificado con `grep -r MSVBVM60`).
- 122 de 124 binarios contienen marcadores Delphi/Borland.
- `Versat.exe`: clases `TFormEstReg`, `TFormRestpsw`, `TFormRepErrores`; name-mangling Delphi (`@System@@IntfAddRef$qqrx35System@%DelphiInterface$t8IUnknown%`); cadena literal "Consulte la ayuda de Delphi."; secciones PE `CODE/DATA/BSS/.idata/.edata/.reloc/.rsrc` (layout del linker Borland, no MS).
- Los `.ocx` son controles ActiveX compilados con Delphi (Delphi también genera ActiveX/COM; de ahí la 'pinta de VB6').
- Las 8 DLLs de `Complementos/` son Delphi (coincide con el análisis del proyecto anterior: 315 UDFs).
- `DCPcrypt2` (librería criptográfica open-source de Delphi: `TDCP_hash`, `TDCP_cipher`) aparece en `Versat.exe`, `BarraVrst.exe`, `IconoVrst.exe`, `Configuracion/VersatIntf.dll` y `Configuracion/VersatVistas.ocx`.
- Los 2 binarios sin marcadores Delphi son utilidades de terceros: `Inventarios/MovProductos.exe` y `Punto de Venta/optidriver.exe` (driver de impresora fiscal), más `Punto de Venta/curl.exe`.
- Registro: claves `Software\Borland\Database Engine` y `Software\Borland\Delphi\Locales` en los strings.
