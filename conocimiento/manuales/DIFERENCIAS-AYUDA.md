# Diferencias: manuales 2.10 frente a la ayuda integrada vieja (.chm 2.0.0)

Comparación de los 17 manuales oficiales Versat 2.10 (noviembre 2023) con la
ayuda integrada extraída del ejecutable 2.0.0 (`../rea/ayuda/*.md`, 11
archivos). Método: cada afirmación de ausencia se comprobó buscando el
término en la ayuda; solo se afirma "no está" cuando la búsqueda no dio
resultado. Detalle con términos buscados y recuentos en `_partes/DIF-A.md`
a `_partes/DIF-F.md`.

Resumen de todo, redactado con palabras propias; los nombres de opciones y
secciones se citan tal cual para poder localizarlos.

## Panorama general

- **La ayuda no se está actualizando, pero tampoco está vacía.** En varios
  módulos (Finanzas, Planificación, gran parte de Contabilidad/Costos,
  Facturación e Inventarios) el núcleo ya estaba en la ayuda 2.0.0. El
  valor de los manuales 2.10 está en: módulos enteros sin ayuda, opciones
  puntuales nuevas, reglas explicitadas y correcciones de vigencia (CUC).
- **Módulos sin archivo .chm propio (todo su contenido es nuevo respecto a
  la ayuda):** Complementos, Diseñador de Reportes, Logística, Precios,
  Producción y Punto de Ventas. Gestión de la Información no tiene archivo
  propio pero equivale a la antigua Mensajería/Correo.
- **Dirección inversa (la ayuda trae cosas que el manual condensa u omite):**
  Planificación (restricciones por normas, copias de versiones entre
  ejercicios), Finanzas (instalación/desinstalación y protección como temas
  propios), Configuración (cambiar la conexión de BD como tema dedicado),
  Auditoría (detalle vista por vista, más completo que el manual de 7
  páginas). Manual y ayuda deben usarse juntos, no uno en lugar del otro.
- **Cautela de método:** la extracción de la ayuda a Markdown tiene temas
  truncados y letras con espacios intercalados; una ausencia por búsqueda
  es "no localizado en el texto extraído", no prueba absoluta de ausencia
  en el .chm original. Donde la duda era razonable, los analistas lo
  marcaron.

## 1. Ejemplo verificado: el Editor de SQL (Configuración §3.5)

El caso que inició este estudio. En la ayuda vieja de Configuración,
"Editor" da 0 coincidencias, "script" 0 y "svs" 0. El manual 2.10 trae la
herramienta completa dentro de la actividad Seguridad: vista de tres
paneles, ejecución de scripts certificados por el productor (nunca con el
usuario `sa`), validados antes de ejecutar, con traza de ejecución, y
creación de consultas propias pidiendo título y subsistema (el mecanismo
de los Reportes personalizados), más 3.5.2 "Ver Scripts Ejecutados" con
trazabilidad e impresión. Matiz: el manual no nombra la tabla de guardado;
esa correspondencia pertenece al conocimiento del proyecto, no al texto
del manual.

## 2. Por módulo: qué trae 2.10 que la ayuda NO trae

### Configuración
- **Seguridad avanzada completa (§3.4):** parámetros de claves (longitud,
  intentos fallidos que deshabilitan, aviso de caducidad, vigencia,
  composición), sesiones abiertas (ver y cerrar), usuarios deshabilitados,
  corrección de usuarios huérfanos, estadísticas de conectividad y
  actualización de compatibilidad de BD. Todo con 0 coincidencias en la
  ayuda vieja. Incluye la política de contraseña de al menos 8 caracteres
  y el límite de inactividad de 15 minutos del LEEME.
- **Registro de salvas y restauras (§5.7)** y **usuario simplificado**
  (tipo de usuario con configuración personalizada).
- **Niveles de acceso** de Producción, Punto de Venta, Logística,
  Mensajería, Precios, Recepciones, Complementos y Diseñador de Reportes.
- **Novedades LEEME:** instalación única, gestión de licencias y registro
  anual, optimización para SQL Server 2019, incorporación de Punto de
  Venta a las ediciones MIPYMES/TCP y de Precios, Producción y Diseñador
  a esas ediciones.
- Lo que la ayuda SÍ trae (no reclamarlo): usuarios y permisos,
  codificadores, ejercicios, formatos, monedas, idiomas, salvas directas y
  programadas, registro de accesos y cambiar la conexión de BD.

### Contabilidad General
- **Importar Saldos** (menú Agregación: genera un comprobante que revierte
  todos los saldos de la unidad; exige que no haya comprobantes sin
  asentar), **Histórico de Incidencias** de la agregación e **Imprimir
  Registro de Comprobantes**.
- **Cierre centralizado con envío por correo** (Gestión de la Información)
  y vistas de comprobantes "solo moneda origen / solo moneda de
  presupuesto".
- **Comprobantes "con advertencias"** para cuentas controladas hechas por
  el Especialista Principal (mismo icono que OK).
- **Retornar Período** como opción con su condición: solo si no hay ningún
  comprobante asentado en el período actual (matiza "mes cerrado =
  irreversible").
- **Reglas explicitadas:** lista cerrada de chequeos del Cerrar Período,
  período 13 como período de cierre del ejercicio, asiento exige número
  anterior asentado (con cambio de número individual y masivo), prohibición
  de terminar/asentar en vistas de intervalo y "todos", configuración
  empresarial completa y tres consultas separadas de saldos inversos.
- **LEEME:** eliminación del cifrado RC4 en la agregación (ficheros .agr
  antiguos pueden no ser compatibles) y exportación a .xlsx.

### Costos y Procesos
- **Relación Área–Centro como pestaña de Configuración (§6.1.4.1.2):**
  árbol de áreas/centros relacionados, a nivel de unidad, regla "un área,
  varios centros; un centro, una sola área". Relevancia directa para el
  caso R y V: es la vía documentada que respalda la asociación
  área–centro por entidad (en el caso se resolvió por SQL en
  `cos_areacentro`).
- **Consultas Configurables** con fichero `CostConfigReport.cfg`,
  **SC-5-03 Análisis de Gastos**, **Usuarios Asociados** al centro,
  **Mostrar Inactivos / Mostrar Todos**, **Cancelar Registro de Ajuste**,
  **Validar posible ajuste** y **Determinar Costo Unitario**, **Grupos de
  Surtidos**, y subelemento para el cierre en moneda contable como
  parámetro de configuración.
- **Cuentas de gasto: código de colores como regla explícita:** rojo =
  registra por subelementos, verde = saldo de inicio de año, negro =
  destinos sin ese desglose. Una subcuenta roja desactivada rechaza
  operaciones; una negra no exige subelemento. Esto confirma y matiza el
  caso R y V: el subelemento NO es obligatorio en todo pase de gasto, es
  un régimen por subcuenta.
- **Reglas explicitadas:** fallo de la base Por Saldos cuando los destinos
  suman cero, numeración de traspasos con intervalos (5, 10, 15…), cambio
  de clave de centro transparente, Cierre Informativo (inventarios
  confirmados o no cuentan), flujo de ajuste paso a paso, y filtros de la
  consulta Saldo de producciones en Proceso (área o cuenta de proceso,
  incluir comprobantes OK).
- **Lo que ninguno de los dos manuales trae:** nombres de cuentas
  concretas del plan (699, 700-0020, etc.: 0 ocurrencias de "699" en ambos
  textos), obligatoriedad general del subelemento, ni procedimiento de
  reclasificación 699→700. Esas reglas vienen de la configuración de la
  entidad y del trabajo del proyecto, no de los manuales.

### Activos Fijos
- **Método Línea Recta Decreciente** (suma de dígitos) como método propio.
- **Cambio de fórmula de depreciación en línea recta:** la ayuda 2.0.0
  calcula por días; el manual 2.10 calcula mensual con el último período
  por diferencia. Regla: preguntar la versión antes de dar la fórmula.
- **Consulta de Pronóstico de la Depreciación**, **modelo SC 1-07** y
  **conciliación de saldos** como consulta propia, **documentos de
  revaluación separados** (índice y porciento), regla de que la suma de
  los ciclos del ejercicio debe ser 100, y la ficha "Contabilidad
  Adicional" ELIMINADA en 2.10.

### Auditoría
- Dirección inversa: la ayuda vieja es más detallada que el manual de 7
  páginas (vista por vista, Estados de Operaciones). Lo único nuevo del
  manual: que en 2.10 el subsistema está incluido oficialmente y no
  requiere configuración propia (solo usuarios con permisos).

### Complementos (sin ayuda .chm)
- Todo es nuevo respecto a la ayuda: menú Versat en Excel y conexión, barra
  de filtros, Asistente por categorías con árbol familia → medida → marco
  de tiempo, semántica completa de parámetros, catálogos de funciones
  (Contabilidad y Costo, Planificación, Finanzas, Inventarios, Activos,
  codificadores) y la convención del asterisco entre comillas para tomar
  el valor de la barra de filtros. Cautela: el pie del manual dice serie
  2.9.0 (2019); los nombres de función deben verificarse contra las DLL
  antes de darlos por vigentes en 2.10. El proyecto ya documentó por REA
  las 8 DLL y 315 UDFs reales; el manual aporta la documentación oficial
  de uso.

### Diseñador de Reportes (sin ayuda .chm)
- Todo lo propio de la herramienta es nuevo: menús y roles (Especialista
  Principal, Gestor de Talones), creación de talones oficial/local,
  columnas y filas con expresiones (referencia usable como F01+F02),
  expresiones generales compartidas (modificar una actualiza todos los
  talones que la usan), validaciones automáticas, proformas (una por
  talón/unidad/período, se sobrescribe dentro del período, archivadas al
  cerrar el período), importar/exportar CSV y opción Plan. Solape parcial:
  la ayuda vieja de Planificación sí documenta talones y proformas desde
  el lado del uso, pero no la herramienta que los construye.

### Gestión de la Información (sin archivo propio; es la antigua Mensajería)
- Sin funciones nuevas sustantivas: mismo servicio (`ServiceMailVersat`),
  mismos estados, misma tabla de tipos de información que `Correo.md`.
  Lo que aporta el manual 2.10: el nombre actual del módulo, la ventana de
  tres zonas, los diagramas de estados completos y explícitos, la
  explicación del riesgo POP3 vs IMAP en cuenta común, la tabla de
  denegaciones redactada por tipo, el detalle de Salvar/Recuperar Fichero
  y la vía alternativa por ficheros cuando el correo no funciona. Cambio
  práctico: donde la ayuda dice "Correo/Mensajería", la 2.10 dice "Gestión
  de la Información".

### Facturación
- **Capítulo 9 completo: Actividad de Contratación** (documento de 4
  estados, control por monto y por surtido/servicio/grupo, campo contrato
  en la factura, 3 reportes) y **rol Operador de Contrato**.
- **Capítulo 10 completo: Impuestos sobre las ventas** en 10 pasos
  (asociación obligatoria del impuesto al concepto de venta: sin ella, el
  impuesto no se aplica).
- **Pre foliado** de facturas, **Histórico de Factura** (usuario, fecha,
  estación por cambio de estado), crear la obligación en la moneda de
  cobro, y cambios LEEME (facturación de órdenes de servicios y de
  producción de servicios, corrección de numeración, validaciones de
  contratos por monedas).

### Inventarios
- **Transferencias con margen comercial** arrastrando el precio de costo
  inicial por la cadena, con importación de precios de costo inicial desde
  Excel; **recodificación completa**; **documento controlado desde
  Facturación** (el vale que genera la factura no se puede editar ni
  eliminar desde Inventarios, solo el encabezado); **reservas de
  productos**; **Pre-Entrega/Pre-Recepción**; **inconsistencias en las
  existencias** y su corrección; **cambios de cuenta, de unidad de medida
  y revaluación** desde existencias; **interoperación con SGESTMAN**; y
  **Anexo II de carga inicial** con ejemplo completo.
- Relevante para el caso R y V: el manual NO fija el concepto 2100 (sus
  ejemplos son 1108 Venta de Insumos y devoluciones 107/307); los códigos
  de concepto son configuración de cada entidad. Y el documento controlado
  explica por qué los errores de una venta facturada se corrigen en
  Facturación (anular/cancelar) o con ajustes, nunca tocando el vale.

### Logística (sin ayuda .chm)
- Todo es nuevo respecto a la ayuda: 8 roles propios, configuración propia
  (consecutivos, formato de numeración), 8 codificadores, vistas de fases,
  proyectos, departamentos y usuarios por departamentos, proveedores
  principales y actividad de solicitudes. Cautela: carátula 2.10 pero pie
  2.9.0 de 2019, índice de la Parte I roto y capítulos de OC/LC sin
  desarrollar. No afirmar que es "nuevo en 2.10" hasta verificarlo contra
  otra build; puede ser un módulo de la línea 2.9 ausente en la build
  2.0.0 analizada.

### Nóminas
- **Impuestos empresariales por el total mensual** (base "Monto total de
  las remuneraciones" frente a la individual; se ejecuta tras confirmar
  todas las nóminas del mes; los reintegros rebajan la base).
- **Impuesto sobre ingresos personales por rangos** (atributo "Tipo
  Calculo" con porciento proporcional, porciento en cero en el codificador,
  tramo exento inicial).
- **Aplicar Impuestos** a la nómina con reportes de pendientes
  (pendientes por descontar / descontados parcialmente / Registrar
  Impuestos pendientes como retenciones).
- **Validación de conceptos de pago** en la confirmación e impresión de
  asientos contables; **tipo de documento** CI/CM/DP (solo CI se valida);
  reporte **Trabajadores sin reportar en el período**; 6 decimales en
  vacaciones y 3 decimales en su tiempo.

### Planificación
- Pocas novedades reales: **Reconstruir Presupuesto**, **Agregar
  Consolidado** e **Importar Consolidado**; **advertencia explícita de
  que el CUC se eliminó en enero de 2021** (la ayuda aún describe los
  métodos de venta con CUC como vigentes, 32 menciones) y métodos de venta
  2 y 3 sin aplicación; reglas de unicidad de notificaciones y
  modificaciones y estado preliminar. Dirección inversa: la ayuda conserva
  el tratamiento de restricciones por normas y las copias de versiones
  entre ejercicios que el manual condensa.

### Precios (sin ayuda .chm)
- Todo es nuevo respecto a la ayuda: 3 roles propios, 4 vistas (Lista de
  Precios, Catálogo de Surtidos, Configuración de Clientes, Precios de
  Ventas), plantilla de precios en Excel, intercambio por
  `ListaPrecio.vsp` frente a `*.pvp`/`*.pvs`, configuración de clientes
  completa, precios contratados por grupo de entidad e historia de precios
  como herramienta de auditoría. Matiz: la idea de precio por moneda y
  precio contratado por grupo preexiste en la ayuda de Facturación, pero
  el subsistema Precios completo no tiene ayuda .chm.

### Producción (sin ayuda .chm)
- Todo es nuevo salvo la vista Traspasos (compartida con Costos y
  Procesos, sí cubierta por la ayuda vieja): actores propios, 4 vistas
  (Órdenes de Trabajo, Fichas de Costo, Traspasos, Ajuste al Costo),
  codificadores propios, órdenes con estados En edición / En ejecución /
  Terminada / Cerrada / Cancelada, fichas y plantillas con 9 tipos de
  concepto de gasto, ajuste al costo solo para órdenes cerradas (con
  reversión, no edición). Reglas: solo la orden Cerrada se ajusta;
  Terminada ya no recibe gastos salvo indirectos al final del período.

### Punto de Ventas (sin ayuda .chm)
- Todo es nuevo, sin excepción localizada en la ayuda: propósito minorista
  y cajas soportadas (Óptima QMP 2044, Casio SE-C6000), Unidades de Venta,
  codificadores propios (medios de pago, códigos de cobro, grupos,
  servicios), configuración completa (5 tipos de conexión de registradora,
  documentos de Inventarios y de Finanzas por medio de pago, consignación),
  PLUs totales frente a PLUs de mantenimiento (leer reportes antes de un
  PLU total o se pierden), y ciclo de venta con 5 estados donde terminar
  crea, confirmar contabiliza, cancelar crea entrada en Inventarios y
  cancela en Finanzas, y anular borra. No usar esos verbos como sinónimos.

### Finanzas, Caja y Banco
- Solapamiento casi total con la ayuda vieja: casi todo lo que el manual
  presenta como de su versión (transferencia entre fondos, fondos
  reembolsables, vista Anticipos, usuario simplificado, liquidación de
  obligaciones desde el menú, conciliación, flujo de caja, créditos,
  letras con protesto) ya está en la ayuda. Novedades reales verificadas:
  **tres tipos de contrapartida que generan obligaciones automáticamente**
  (por Factura, Aporte/Adeudo con el Presupuesto, a trabajador),
  **Conversor VL54** y herramienta en Excel para la carga inicial,
  resumen **LEEME 2021-2022**, y códigos **105-Faltante / 106-Sobrante**
  de medios monetarios del arqueo. Cambios de contexto: "Cheque Bancario"
  en el manual = "Cheque Nominativo" en la ayuda (mismo documento), y la
  dualidad CUC/CUP superada (la ayuda aún la presenta como vigente).

## 3. Correcciones de vigencia que afectan a todo el proyecto

1. **El CUC no existe desde enero de 2021.** La ayuda vieja describe
   métodos con CUC como vigentes (32 menciones solo en Planificación, 8
   en Finanzas). No enseñar procedimientos con CUC ni dualidad CUC/CUP.
2. **Preguntar la versión antes de dar fórmulas o funciones.** La
   depreciación en línea recta se calcula distinto en 2.0.0 (por días) y
   en 2.10 (mensual). Varias "novedades" de los manuales ya estaban en la
   ayuda vieja: no presentar como nuevo en 2.10 lo verificado como
   preexistente en `_partes/DIF-*.md`.
3. **Los manuales de Complementos y Logística llevan pie 2.9.0 (2019).**
   Verificar contra la instalación del cliente antes de dar un detalle por
   vigente en 2.10.
4. **"No está en la ayuda" no equivale a "no existía en 2.0.0".** La ayuda
   extraída puede estar incompleta; lo afirmado aquí es qué no se encontró
   en los 11 archivos, con el término buscado.
