# Configuración por módulo — R y V Instalaciones Eléctricas

Configuración única vez, antes del piloto. Versat 2.10, BD RYV, empresa
"5000443206 R y V Instalaciones Electricas S.R.L". Centro de costo único:
**002 SERVICIOS**. Llave de traza: el **número de orden de producción**.

Leyenda: ✅ verificado en el sistema · 🔍 a confirmar en el piloto.

## Configuración (módulo Configuración)

- **Empresa y período:** BD RYV, ejercicio y período activos en curso.
- **Áreas de Responsabilidad:** crear/revisar el área de Servicios y
  asociarla al centro 002 (la consulta de saldos en proceso filtra por
  área; sin la asociación, el saldo no sale). 🔍 Verificar en el piloto
  que el área de Servicios está asociada al centro 002.
- **Editor SQL:** aquí se crean los reportes personalizados (ver
  documento de Control). Encabezado con `/* Titulo: ... */` y
  `/* Subsistema: ... */`.
- **Usuarios y seguridad:** roles por módulo según quién opera cada
  parte (Producción, Inventario, Facturación, Finanzas, Contabilidad).
  El parámetro de inactividad de sesión lo fija el administrador (hasta
  15 minutos en 2.10).

## Producción

- **Tipos de órdenes:** servicio. Cada trabajo (cada casa, cada
  instalación) es una orden tipo servicio.
- **Áreas y clasificación:** las que usen para clasificar los trabajos.
- **Fichas/plantillas de costo:** opcionales al arrancar. Se puede
  empezar sin ficha y agregarla después.
- **Orden por cliente:** cada orden lleva su cliente (entidad) con la
  marca **Facturar** ✅ (`prd_OrdenCliente`: IdOrden, IdCliente,
  Facturar). Esa marca es la que permite a Facturación tomar la orden
  para facturarla.
- **Ajuste al Costo** (Producción → Sistema → Configuración → Ajuste al
  Costo) ✅:
  - *Pestaña General:* moneda del ajuste, concepto de Inventarios con el
    que entra la producción terminada, si se generan documentos de
    ajuste en Inventarios, y las **cuentas de proceso** que intervienen,
    cada una con su subcuenta de saldo de inicio y su subcuenta de gasto.
  - *Pestaña Destinos:* cada destino agrupa conceptos de Inventarios del
    mismo tipo; al configurar un destino se le asocian sus cuentas de
    proceso y, de cada una, la **subcuenta que registra el costo**.
  - **Cuenta de pérdida:** la liquidación de una orden cancelada sin
    pago se dirige aquí: al configurar la orden para ajustar se elige la
    cuenta de procesos y la subcuenta del ajuste. 🔍 Definir la cuenta
    de pérdida con Contabilidad antes del piloto.
- **Al crear la orden** se fija su centro de costo (002); después solo se
  muestra, no se cambia.

## Costos y Procesos

- **Centro 002 SERVICIOS** activo. El 003 PROYECTOS queda solo con el
  histórico ya registrado: no recibe movimientos nuevos ni se borra.
- **Subelementos de gasto:** 110100 Materiales, 110113 Material
  Eléctrico, y los que usen. Revisar que cada uno tenga su cuenta de
  gasto.
- **Cuentas de proceso:** 700 Producción en Proceso, 810 Costo de Ventas
  de la Producción, y las cuentas de proceso de la configuración del
  ajuste.
- **Relación Área–Centro:** el área de Servicios asociada al centro 002
  (ver módulo Configuración). Sin esto, la consulta "Saldo de las
  producciones en Proceso" no devuelve el saldo.

## Inventario

- **Conceptos separados, que no se mezclan:**
  - *Salida a producción/orden:* vale de materiales que van a un trabajo.
    No es una venta.
  - *2100 Ventas a Clientes:* solo para venta directa de mercancía (si la
    hay), no para materiales de una instalación.
- **Almacenes:** 002 MERCANCÍA VENTA (y los que usen). El consecutivo del
  Nro Ctrl se genera por almacén.
- **Conceptos de ajuste de inventario:** de aumento (sobra) y de
  disminución (falta), cada uno con su cuenta de diferencia configurada.
- **Devoluciones:** el Vale de Entrada por devolución pide el vale de
  origen y el número de orden: así queda amarrada a la orden.

## Facturación

- **Tipos de factura** y sus contrapartidas: cuenta por cobrar, ingreso
  e impuestos que aplican.
- **Facturar por orden:** la factura cita el número de orden
  (`prd_OrdenesFactura`: idfactura, id) ✅. Solo se toman órdenes con la
  marca Facturar y sin factura asociada.
- **Anulación y notas de crédito:** habilitadas para corregir facturas
  con error (nunca tocando el comprobante contable).

## Finanzas

- **Cuentas de banco y caja** y formas de cobro.
- **Cobros contra factura:** el cobro se aplica contra la factura que
  cita la orden, no contra el cliente en general.
- **Anticipos:** se registran como anticipo (pasivo a favor del cliente),
  no como ingreso; se aplican a la factura final.

## Contabilidad

- **Cuentas que usa el flujo:** 699 Transitoria del Sistema Automatizado
  (puente Inventario → Costos, por diseño: no se toca), 700 Producción
  en Proceso, 810 Costo de Ventas de la Producción, cuentas de proceso y
  cuenta de pérdida (definida en el ajuste, ver Producción).
- **Sin asientos manuales:** el procedimiento no prevé configuración de
  asientos manuales. Solo asentar los comprobantes automáticos y cerrar
  el período.
- **Período:** el cierre de mes se hace con los comprobantes automáticos
  asentados (estado 5) y los controles del documento de Control
  revisados.

---

*Documento de trabajo, 2026-11-01. Base: manuales Versat 2.10, base de
conocimiento yhd.cu y análisis del código del sistema (procedimientos
descifrados). Lo marcado 🔍 se confirma en el piloto.*
