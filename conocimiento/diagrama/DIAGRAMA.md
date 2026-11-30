# Diagrama v1 de la BD — Versat-Sarasola 2.0.0

> **Leyenda:** flecha sólida `──▶` = relación **observada** en `JOIN..ON` del código.
> Flecha punteada `┄▶` = **inferida** por convención de nombres (`idX` ↔ tabla con PK `idX`).
> Las columnas listadas son solo las **observadas**; tipos desconocidos.
> Fuente primaria: binarios; entidades de negocio: ayuda oficial (.chm).

## 1. Alto nivel — módulos

```mermaid
flowchart LR
    subgraph NUCLEO["Núcleo / Configuración (gen_)"]
        GEN["gen_* — 93 tablas<br/>empresa, unidad contable, ejercicio,<br/>período, moneda, usuario, trabajador"]
    end
    subgraph OPER["Módulos operativos"]
        FIN["fin_* — Finanzas y Caja<br/>documento, contrapartida, asiento,<br/>obligación, depósito, remesa"]
        INV["inv_* — Inventarios<br/>documento, existencia, movimiento"]
        NOM["nom_* — Nómina<br/>trabajadores, conceptos de pago"]
        COS["cos_* — Costos<br/>centro, elemento de gasto, traspaso"]
        FAC["fac_* — Facturación<br/>factura, detalle, contrato"]
        MB["mb_* — Activos Fijos<br/>activo, documento, depreciación"]
        PRD["prd_* — Producción<br/>órdenes, fichas de costo"]
        PLN["pln_* — Planificación<br/>planes, indicadores"]
    end
    CON["con_* — Contabilidad General<br/>comprobante, pase, cuenta, saldo"]
    GEN -.-> FIN & INV & NOM & COS & FAC & MB & PRD & PLN
    FIN & INV & NOM & COS & FAC & MB & PRD & PLN ==>|"tributan<br/>comprobantes"| CON
```

*Principio del sistema (ayuda oficial): cada subsistema procesa sus documentos primarios
y **tributa** comprobantes a la Contabilidad General. `gen_*` provee los codificadores
comunes (empresa, unidad contable, moneda, ejercicio).*

## 2. Núcleo — gen_ (configuración y codificadores comunes)

*Empresa, unidades contables, ejercicios/períodos, monedas y tasas, usuarios y trabajadores.*

```mermaid
flowchart TB
    T0["gen_unidadcontable<br/>codigo<br/>dircorreo<br/>direccion<br/>idejercicio<br/>idunidad 🔑<br/>nombre"]
    T1["gen_moneda<br/>idejercicio<br/>idmoneda 🔑<br/>nombre<br/>sigla"]
    T2["gen_periodo<br/>fin<br/>idperiodo 🔑<br/>inicio<br/>nombre"]
    T3["gen_almacen<br/>codigo<br/>direccion<br/>idalmacen 🔑<br/>idunidad<br/>jefe<br/>nombre"]
    T4["gen_producto<br/>activo<br/>codigo<br/>descripcion<br/>idproducto 🔑"]
    T5["gen_medida<br/>clave"]
    T6["gen_ejercicio<br/>idejercicio 🔑<br/>idperiodocierre<br/>nombre"]
    T7["gen_area<br/>clave<br/>idarea 🔑"]
    T8["gen_custodio<br/>codigo<br/>idcustodio 🔑<br/>idunidad<br/>nombre"]
    T9["gen_subsistema<br/>codigo<br/>nombre"]
    T10["gen_trabajador<br/>codigo<br/>direccion<br/>idtrabajador 🔑<br/>nombre<br/>numident"]
    T11["gen_usuariopermiso<br/>activo<br/>codigo<br/>dircorreo"]
    T2 -->|"idejercicio = idejercicio (n=44)"| T6
    T5 -->|"idmedida = idmedida (n=5)"| T4
    T0 -->|"idunidad = idunidad (n=4)"| T3
    T0 -->|"idunidad = idunidad (n=3)"| T11
    T8 -->|"idunidad = idunidad (n=2)"| T0
    T0 -.->|"idejercicio (inferido)"| T6
    T1 -.->|"idejercicio (inferido)"| T6
```

## 3. Contabilidad General — con_

*Comprobante (cabecera de asientos), pases (líneas), plan de cuentas, saldos y análisis.*

```mermaid
flowchart TB
    T0["con_cuenta<br/>activa<br/>clave<br/>idcuenta 🔑<br/>idcuentapatrim<br/>idcuentapresup<br/>saldo"]
    T1["con_comprobanteoperacion<br/>comentario<br/>fecha<br/>idcomprobante 🔑<br/>idejercicio<br/>idestado<br/>idperiodo<br/>idsubsistema<br/>idunidad<br/>idusuario<br/>+3 más"]
    T2["con_comprobante<br/>codigo<br/>credito<br/>debito<br/>descripcion<br/>idcomp<br/>idcomprobante 🔑<br/>idunidad<br/>sumaclave"]
    T3["con_cuentamoneda<br/>idmoneda"]
    T4["con_cuentanat<br/>descripcion"]
    T5["con_pase<br/>idcomprobante<br/>idcuenta"]
    T6["con_elementoanalisis<br/>activo<br/>idanalisis<br/>idelemento 🔑"]
    T7["con_cuentaanal<br/>activo<br/>idcuenta 🔑"]
    T8["con_periodo<br/>idperiodo 🔑"]
    T9["con_asientoautom<br/>cuandodc<br/>entoncesdc1<br/>entoncesdc2<br/>idcuenta<br/>idcuenta1<br/>idcuenta2"]
    T10["con_grupo<br/>descripcion<br/>idgrupo 🔑"]
    T11["con_registroanexo<br/>(sin columnas observadas)"]
    T2 -->|"idcomprobante = idcomprobante (n=19)"| T1
    T5 -->|"idcomprobante = idcomprobante (n=12)"| T1
    T4 -->|"idcuenta = idcuenta (n=6)"| T0
    T0 -->|"idcuenta = idcuenta (n=6)"| T9
    T7 -->|"idcuenta = idcuenta (n=5)"| T0
    T5 -->|"idpase = idpase (n=4)"| T11
    T1 -->|"idperiodo = idperiodo (n=4)"| T8
    T5 -->|"idcuenta = idcuenta (n=3)"| T0
    T3 -->|"idcuenta = idcuenta (n=3)"| T0
    T2 -->|"idcomprobante = idcomprobante (n=2)"| T5
```

## 4. Finanzas y Caja — fin_

*Documento primario financiero, contrapartidas, asientos, obligaciones MN/MLC, depósitos, remesas y letras.*

```mermaid
flowchart TB
    T0["fin_documento<br/>codigo<br/>codigoreu<br/>descripcion<br/>destino<br/>estado<br/>fechaemision<br/>fechaprocesam<br/>fecharecepcion<br/>guid<br/>+23 más"]
    T1["fin_contrapartida<br/>comentario<br/>descripcion<br/>fechaprocesam<br/>idconcepto<br/>idconceptofaltante<br/>idconceptosobrante<br/>iddcdoc<br/>iddocumento<br/>idunidad<br/>+2 más"]
    T2["fin_docpago<br/>area<br/>descripcion<br/>entregadoa<br/>esanticipo<br/>estado<br/>fechaemision<br/>fechaprocesam<br/>fecharecepcion<br/>fechavencimiento<br/>+17 más"]
    T3["fin_deposito<br/>iddeposito 🔑<br/>idmoneda<br/>nombre<br/>sigla<br/>sireembolso"]
    T4["fin_regdocum<br/>guid<br/>idregdocum 🔑<br/>ingresoegreso<br/>nombrecorto<br/>nombrelargo<br/>nrodoc"]
    T5["fin_remesa<br/>amortizado<br/>amortizadomc<br/>fecha_amortizacion<br/>fecha_aprobado<br/>idcredito<br/>idctacredito<br/>idctaprorroga<br/>idctavencido<br/>iddocumento<br/>+12 más"]
    T6["fin_conceptocontrap<br/>activo<br/>codigo<br/>guid<br/>guidcfg<br/>idconcepto 🔑<br/>idtcontrapartida<br/>ingresoegreso<br/>nombre<br/>tipo<br/>+1 más"]
    T7["fin_doccompventmon<br/>descripcion<br/>estado<br/>fechaemision<br/>fechaprocesam<br/>idactividad<br/>idconceptogastofin<br/>idcuentagastofin<br/>iddeposito<br/>iddocumento<br/>+13 más"]
    T8["fin_docletra<br/>descripcion<br/>estado<br/>fechaaceptacion<br/>fechaemision<br/>fechaprocesam<br/>fecharecepcion<br/>fechavencimiento<br/>idactividad<br/>idcuenta<br/>+12 más"]
    T9["fin_operaciondoc<br/>iddocumento<br/>idoperacion 🔑"]
    T10["fin_dcoperant<br/>doc_referencia<br/>idctacont<br/>iddcdoc<br/>iddetalleoa<br/>iddetalleoperant<br/>iddocumento<br/>importe<br/>importemc<br/>liquidado"]
    T11["fin_sccontrap<br/>desglose<br/>idcentro<br/>idunidad"]
    T10 -->|"iddcdoc = iddcdoc (n=610)"| T1
    T1 -->|"iddocumento = iddocumento (n=513)"| T0
    T2 -->|"iddocumento = iddocumento (n=75)"| T0
    T4 -->|"idregdocum = idregdoc (n=75)"| T0
    T8 -->|"iddocumento = iddocumento (n=54)"| T0
    T3 -->|"iddeposito = iddeposito (n=28)"| T2
    T0 -->|"iddocumento = iddocumento (n=20)"| T9
    T11 -->|"idconcepto = idconcepto (n=12)"| T6
    T1 -->|"iddocumento = iddocumento (n=8)"| T2
    T1 -->|"idregdocum = idregdoc (n=6)"| T0
    T0 -->|"iddocumento = iddocumento (n=3)"| T7
    T7 -->|"iddeposito = iddeposito (n=3)"| T3
    T9 -->|"iddocumento = iddocumento (n=2)"| T4
    T4 -->|"idregdoc = idregdocum (n=2)"| T4
    T0 -->|"idconcepto = idconcepto (n=2)"| T4
    T0 -.->|"iddeposito (inferido)"| T3
    T5 -.->|"iddocumento (inferido)"| T0
    T10 -.->|"iddocumento (inferido)"| T0
```

## 5. Inventarios — inv_

*Documentos de almacén, existencias por producto/almacén/lote, movimientos y conceptos.*

```mermaid
flowchart TB
    T0["inv_existencia<br/>cantidad<br/>clave<br/>idcategoria<br/>idcuentamn<br/>idexistencia 🔑<br/>idmedida<br/>idproducto<br/>idsubcategoria<br/>importemn<br/>+1 más"]
    T1["inv_documento<br/>fecha<br/>guid<br/>iddocumento 🔑<br/>numero"]
    T2["inv_concepto<br/>activo<br/>claveconfig<br/>codigo<br/>descripcion<br/>guid<br/>idconcepto 🔑"]
    T3["inv_movimiento<br/>cantidad<br/>iddocumento<br/>idmedida<br/>idmovimiento 🔑<br/>idproducto<br/>importe"]
    T4["inv_inventario<br/>idestado<br/>idinventario 🔑"]
    T5["inv_cuentasalm<br/>clave<br/>descripcion<br/>idcuenta 🔑"]
    T6["inv_inventarioconteo<br/>clave<br/>conteo<br/>fecha<br/>idconteo<br/>ubicacion"]
    T7["inv_cuentascust<br/>clave<br/>descripcion<br/>idcuenta 🔑"]
    T8["inv_lote<br/>codigo<br/>idlote 🔑"]
    T9["inv_cuentadesgaste<br/>clave<br/>descripcion<br/>idcuenta 🔑"]
    T10["inv_documentoalm<br/>idalmacen"]
    T11["inv_existenciaalm<br/>idalmacen"]
    T0 -->|"idexistencia = idexistencia (n=43)"| T11
    T1 -->|"iddocumento = iddocumento (n=16)"| T10
    T1 -->|"idconcepto = idconcepto (n=12)"| T2
    T3 -->|"iddocumento = iddocumento (n=9)"| T1
    T4 -->|"idinventario = idinventario (n=5)"| T6
    T3 -->|"iddocumento = iddocumento (n=4)"| T10
```

## 6. Nómina — nom_

*Trabajadores, conceptos de pago, documentos de nómina con sus detalles, impuestos y retenciones.*

```mermaid
flowchart TB
    T0["nom_documento_detalle_pago<br/>iddocumento 🔑<br/>idlinea"]
    T1["nom_bonificaciones<br/>idaplica<br/>idbasevalor<br/>idbonificacion 🔑<br/>idunidad<br/>n_valor<br/>str_codigo<br/>str_descripcion"]
    T2["nom_conceptos_pago<br/>idconcepto 🔑<br/>str_codigo<br/>str_descripcion"]
    T3["nom_documento<br/>fecha<br/>idtipodocumento<br/>idunidad"]
    T4["nom_trabajadores<br/>(sin columnas observadas)"]
    T5["nom_configuracion_unidad<br/>idtipobanco<br/>idunidad"]
    T6["nom_documento_detalle_impempresarial<br/>idaplica<br/>idimpuesto<br/>idlinea<br/>n_valor"]
    T7["nom_retenciones<br/>idretencion 🔑<br/>str_descripcion"]
    T8["nom_documento_detalle_retencion<br/>idretencion"]
    T9["nom_trabajador_bonificacion<br/>b_activa<br/>idbonificacion<br/>idtrabajador 🔑<br/>n_valor<br/>str_descripcion"]
    T10["nom_asiento<br/>(sin columnas observadas)"]
    T11["nom_impuestos_empresariales<br/>idimpuesto 🔑<br/>str_descripcion"]
    T0 -->|"idconcepto = idconcepto (n=9)"| T2
    T0 -->|"iddocumento = iddocumento (n=7)"| T3
    T9 -->|"idbonificacion = idbonificacion (n=7)"| T1
    T3 -->|"iddocumento = iddocumento (n=2)"| T10
    T6 -->|"idlinea = idlinea (n=2)"| T0
```

## 7. Costos y Procesos — cos_

*Centros de costo, elementos/subelementos de gasto, traspasos entre centros.*

```mermaid
flowchart TB
    T0["cos_centro<br/>clave<br/>clavenivel<br/>descripcion<br/>fin<br/>idcentro 🔑<br/>idcentro_patrim<br/>idcentro_presup<br/>idperiodo<br/>idunidad"]
    T1["cos_subelementogasto<br/>codigo<br/>idsubelemento<br/>idsubelemento_patrim 🔑<br/>idsubelemento_presup"]
    T2["cos_etapa<br/>(sin columnas observadas)"]
    T3["cos_pasecentro<br/>(sin columnas observadas)"]
    T4["cos_elementogasto<br/>codigo"]
    T5["cos_apertura<br/>(sin columnas observadas)"]
    T6["cos_cuentaelemento<br/>(sin columnas observadas)"]
    T7["cos_cuentasasociadas<br/>clave<br/>clavenivel"]
    T8["cos_pasesubelemento<br/>(sin columnas observadas)"]
    T9["cos_aperturasub<br/>idcentro"]
    T10["cos_areacentro<br/>(sin columnas observadas)"]
    T11["cos_centro_srg<br/>idcentro 🔑<br/>idgrupo"]
    T7 -->|"idcentro = idcentro (n=16)"| T0
    T1 -->|"idelementogasto = idelementogasto (n=16)"| T4
    T0 -->|"idapertura = idapertura (n=11)"| T5
    T10 -->|"idcentro = idcentro (n=11)"| T0
    T6 -->|"idelementogasto = idelementogasto (n=9)"| T4
    T0 -->|"idcentro = idcentro (n=6)"| T9
    T5 -->|"idapertura = idapertura (n=5)"| T9
    T8 -->|"idpase = idpase (n=2)"| T3
    T11 -.->|"idcentro (inferido)"| T0
```

## 8. Facturación — fac_

*Factura y sus detalles (bienes/servicios/inventario/AF), contratos y prefacturas.*

```mermaid
flowchart TB
    T0["fac_codproduccion<br/>expresion<br/>idcategoria<br/>idproduccion<br/>idproducto<br/>modificacantidad<br/>numdecimal"]
    T1["fac_detallebs<br/>cantidad<br/>idctocontrap<br/>iddetalle 🔑<br/>idmedida"]
    T2["fac_factura<br/>codigo<br/>idconceptooblig<br/>identidad<br/>idfactura 🔑<br/>idunidad"]
    T3["fac_ctocontrap<br/>codigo<br/>descripcion<br/>idctocontrap 🔑<br/>obligcobrar"]
    T4["fac_detallebsi<br/>idproducto"]
    T5["fac_codservicios<br/>clave<br/>codigo<br/>descripcion<br/>idmedida<br/>idservicio"]
    T6["fac_contratodetalle<br/>cantidad<br/>iddetalle<br/>importe"]
    T7["fac_documentoinv<br/>idctocontrap<br/>iddocumento 🔑"]
    T8["fac_precioproduccion<br/>idmoneda<br/>idproduccion<br/>porcrecdesc<br/>precio<br/>volrecdesc"]
    T9["fac_ctoinventario<br/>(sin columnas observadas)"]
    T10["fac_claimpuesto<br/>idimpuesto"]
    T11["fac_codctabanco<br/>cuenta<br/>idctabanco<br/>nombre"]
    T2 -->|"idfactura = idfactura (n=43)"| T1
    T1 -->|"iddetalle = iddetalle (n=38)"| T4
    T0 -->|"idproduccion = idproduccion (n=9)"| T8
    T3 -->|"idctocontrap = idctocontrap (n=8)"| T9
    T2 -->|"idcontratovta = idctocontrap (n=4)"| T3
    T1 -->|"idfactura = idfactura (n=2)"| T7
    T1 -->|"idctocontrap = idctocontrap (n=2)"| T3
    T7 -.->|"idctocontrap (inferido)"| T3
```

## 9. Notas de honestidad

- **Observado** = aparece literal en `JOIN..ON` / listas de columnas del código (con binario fuente en `ESQUEMA-COSECHADO.md`).
- **Inferido** = convención `idX`; puede fallar si la columna no es FK real.
- Cobertura de columnas: 285/1155 tablas (25%). Módulos mejor mapeados: `mb_` (44%), `con_` (40%), `fin_` (36%). Peor: `pdv_` (8%), `prd_` (11%), `cos_` (14%).
- El esquema real (tipos, PKs, índices, constraints, triggers, SPs) requiere la BD en vivo o romper el cifrado de los recursos SQLE del instalador.
