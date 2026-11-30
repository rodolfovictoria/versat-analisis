# SKILL-E — Propuesta para el skill de experto Versat (a partir de Configuración, Producción y Punto de Ventas 2.10)

**Nota de alcance:** esto es una PROPUESTA, no una edición. No se tocó
`~/workspace/custom-skills/local-versat-expert/SKILL.md`. El responsable del skill debe decidir la
redacción final y verificar contra el esquema real los puntos marcados con "confirmar". Los manuales
2.10 son la fuente; la ayuda .chm 2.0.0 NO debe usarse como fuente para estos tres módulos (ver DIF-E).

## 1. Correcciones a lo que el skill pueda afirmar hoy

1. **No afirmar que la ayuda integrada cubre Configuración por completo.** La ayuda .chm vieja no
   trae el Editor de SQL, ni la Seguridad avanzada (3.4), ni el Registro de salvas y restauras (5.7), ni
   el usuario simplificado, ni los niveles de Producción y Punto de Venta. Si el skill cita la ayuda como
   fuente, debe acotar: base de Configuración 2.0.0 + novedades 2.10 del manual.
2. **No afirmar que Producción y Punto de Ventas tienen ayuda .chm.** No la tienen: todo su contenido
   viene del manual 2.10. Cualquier respuesta sobre esos módulos debe apoyarse en los resúmenes
   E-Produccion.md y E-Punto-de-Ventas.md, no en la ayuda vieja.
3. **No presentar la vista Traspasos de Producción como exclusiva de Producción.** Es la misma vista
   de Costos y Procesos; el skill debe remitir a Costos para el detalle de traspasos y reservar para
   Producción las órdenes, las fichas y el ajuste por órdenes.
4. **Distinguir "terminar" de "confirmar" y "cancelar" de "anular" en Punto de Ventas.** Son cuatro
   operaciones distintas con efectos distintos sobre los documentos (terminar crea, confirmar
   contabiliza, cancelar revierte creando entrada en Inventarios, anular borra). El skill no debe
   usarlas como sinónimos.
5. **Distinguir "terminada" de "cerrada" en Producción.** Terminada ya no recibe gastos (salvo
   indirectos al final del período); solo Cerrada se ajusta. Y en fichas/plantillas, "terminada" significa
   utilizable, mientras que "activa" es una bandera independiente.
6. **Precisión sobre Reportes personalizados (confirmar antes de redactar definitivo).** El manual
   2.10 describe en el Editor de SQL la creación de consultas con título y subsistema, pero no nombra
   la tabla de guardado. La correspondencia con la tabla de reportes personalizados pertenece al
   conocimiento del proyecto: el skill puede explicarla como mecanismo, pero debe marcarla como
   verificada contra el esquema, no como texto del manual.

## 2. Secciones nuevas propuestas — Configuración

### 2.1 Seguridad avanzada (manual 3.4)
- Política de claves configurable: longitud mínima, intentos fallidos que deshabilitan, aviso previo de
  caducidad, vigencia, composición (mayúsculas, números, especiales); accesos simultáneos; inactividad
  (límite 15 minutos según LEEME); historial de contraseñas; restricción de fechas de procesamiento en
  Facturación y Finanzas.
- Procedimiento de desbloqueo: usuario deshabilitado por intentos fallidos → Seguridad → Usuarios
  deshabilitados → habilitar (SQL 2005+). Si aparece la opción de huérfanos, causa probable: restaura
  en otro servidor o en versión superior → corregir usuarios huérfanos.
- Monitoreo: sesiones abiertas (ver y cerrar sesión), estadísticas de conectividad (SQL 2012+:
  sesiones por usuario/instancia/aplicación, inactivas con transacciones abiertas, trabajos
  deshabilitados, comandos en ejecución, estado de servicios).
- Regla de contraseña: mínimo 8 caracteres con letras, números y especiales (desde 7.7); reinicio
  obligatorio cuando la crea o modifica el administrador del sistema.
- Registro de accesos: usuario, estación, subsistema, inicio y fin; filtros por usuario, subsistema,
  intervalo, día actual, conectados, abortados o terminados con normalidad.

### 2.2 Editor de SQL y Reportes personalizados (manual 3.5)
- Qué es y para qué sirve: ejecutar scripts de reparación validados y consultas para información que
  los subsistemas no brindan; vista de tres paneles (opciones, edición, resultados/mensajes).
- Procedimiento: crear consulta (título + subsistema de procedencia), abrir, guardar, ejecutar.
- Reglas duras: solo usuario con permiso de administración del sistema, nunca `sa`; solo scripts con
  extensión propia del producto, elaborados o certificados por el productor, con descripción, subsistema
  afectado, procedencia y código de verificación; traza de ejecución y códigos de verificación de filas
  afectadas.
- Ver scripts ejecutados (3.5.2): trazabilidad completa e impresión del reporte.
- Conexión con Reportes personalizados: las consultas guardadas con título y subsistema aparecen en
  el menú de Reportes personalizados de cada subsistema (ver precisión 1.6).
- Advertencia de seguridad general (manual, Parte I): no modificar datos directamente en el gestor; el
  sistema detecta alteraciones no validadas, invalida operaciones y deja traza para auditoría.

### 2.3 Salvas, restauras y migración de motor (manual 5.6, 5.7, 3.4.7)
- Salva directa o programada (elegir archivo y nombre; "salvar ahora"); registro histórico de salvas y
  restauras desde el menú Sistema (gestor + sistema).
- Antes de migrar a un motor SQL superior: salva obligatoria; actualizar compatibilidad actualiza
  estadísticas, corrige tipos de campo e integridad, rehace recuentos, recupera inicios de sesión y sube
  el nivel de compatibilidad; el cambio es irreversible.
- Requisitos de plataforma: SQL Server Enterprise Edition, 2017 mínimo, 2019 recomendado; no usar
  SQL 2012 o inferior; base en servidor protegido, nunca en estación de trabajo.

### 2.4 Codificadores y parámetros que conviene reforzar
- Orden de implantación: Configuración (unidades primero, porque almacenes, trabajadores y custodios
  dependen de ella) → formatos → ejercicios → monedas; sin correspondencia de formatos, Contabilidad
  y Costos no pueden abrir sus clasificadores.
- Entidades: Grupos (provincias, municipios, sectores, ministerios) para información de cobros y pagos;
  cuentas bancarias por cliente/proveedor y por moneda.
- Áreas de responsabilidad: una única unidad contable por área; al menos un centro de costo por área;
  clave según el formato definido.
- Eliminación de codificadores solo sin operaciones asentadas (irreversible, con confirmación);
  modificar actualiza todo el sistema sin alterar operaciones ya hechas.
- Ejercicios: estándar (automático) o personalizado; la fecha de fin del último período debe coincidir
  con la del ejercicio o el sistema no continúa; se puede trabajar en varios ejercicios a la vez.
- Monedas: una sola moneda contable (por defecto la primera); la alternativa ya no tiene uso tras el
  fin de la dualidad (ene-2021); última tasa = vigente; tasas de Banco (única por moneda y sucursal) y
  Contratadas (única por moneda, entidad y contrato; vigencia propuesta de un año); borrar tasa solo si
  ningún documento la usó.
- Idiomas: español nativo por defecto; unidades, entidades y almacenes traducibles por idioma (para
  Facturación y otros impresos).
- Usuario simplificado: existe como perfil con configuración personalizada (documento propio).
- Niveles de acceso de Producción y Punto de Venta (listas completas en el resumen de Configuración).

## 3. Secciones nuevas propuestas — Producción

- Concepto de orden de trabajo: bienes y servicios se manejan igual; número alfanumérico que la
  vincula con Inventarios; tres clases de gasto (materiales, mano de obra, otros).
- Ciclo de vida de la orden con la regla de oro: En edición → En ejecución (recibe gastos) → Terminada
  (ya no recibe, salvo indirectos al final) → Cerrada (lista para ajuste); Cancelada desde En ejecución o
  Terminada. Filtros por fecha, estado y columnas; historial; observaciones y notas modificables en
  cualquier estado.
- Diagnóstico "no aparecen materiales": verificar que el documento de Inventarios cite el número de
  orden (esa es la llave); "no sale una actividad en mano de obra": la ficha de la orden restringe la
  lista a sus actividades.
- Fichas de costo: crear desde plantilla terminada; estados En edición / Terminada; activa / no activa;
  copiar solo terminadas (la copia queda en edición); imprimir solo terminadas; desgloses con
  norma × costo (materiales) y norma de tiempo × costo (salarios).
- Plantillas: nueve tipos de concepto (Cabecera, Calculado, Editado, Agregado, Materiales, Salarios,
  Vacaciones, Normados, No usado); métodos de cálculo (Salarios, Materiales, Ninguno); Cabecera y
  Agregado se definen por sumandos; Calculado por factor × salarios o materiales; Vacaciones deriva
  de Salarios; orden y sangría expresan pertenencia.
- Ajuste al costo: configuración general (moneda, concepto de entrada de producción terminada,
  documentos de ajuste en Inventarios por aumento/disminución, cuentas de proceso con subcuentas de
  saldo inicial y gasto, solo nivel empresarial) y destinos (grupos de conceptos del mismo tipo de
  documento; configuración por unidad contable). Solo órdenes cerradas; incluir conceptos por destino
  con doble clic; si no hay documentos de Inventarios, pedir cuenta de producción terminada como
  contrapartida; ajustes reversibles (Ajuste / Reversión de Ajuste); comprobantes y documentos
  asociados con doble clic.
- Novedades LEEME a mencionar ante preguntas de versiones: cancelación de órdenes con fecha de
  cancelación, devoluciones en destinos, costo unitario real sugerido, destinos por defecto.

## 4. Secciones nuevas propuestas — Punto de Ventas

- Concepto de Unidad de Venta: pertenece a una unidad contable; almacén = anaqueles; departamentos;
  cajeros; cajas; una caja solo vende de sus departamentos asignados; activo/no activo conserva datos
  para trazabilidad (no se borra lo implicado en PLUs o ventas: se desactiva).
- Cajas soportadas: Óptima QMP 2044 y Casio SE-C6000 (más compatibles a nivel de formato); nuevo
  modelo sin actualizar el software: instalar su controlador; existe emulador para pruebas.
- Codificadores: medios de pago (efectivo, banco, pendiente, pendiente con comprobante) y su efecto
  en Finanzas; códigos de cobro por tipo de caja (imprescindibles para procesar reportes de ingresos);
  grupos con cuenta; servicios desde Facturación.
- Configuración por pestañas: General (productos / servicios / ambos; moneda de venta; solo servicios
  → no hay pestañas de Inventarios ni Consignación); Unidades de Venta (exportar/importar);
  departamentos y cajeros (contraseña, manager); registradoras y sus cinco conexiones (serie, módem,
  LAN, WAN, FTP) con parámetros; Documentos de Inventarios (salida/entrada, mismas cuentas);
  Documentos de Finanzas por medio de pago (efectivo → Otros Cobros + fondo de caja; banco → Otros
  Cobros + cuenta bancaria + fondo; pendiente → Obligación por Factura Emitida + concepto + cliente;
  todo asociado a la actividad correspondiente de Finanzas); Consignación.
- Precios: productos desde existencias del almacén de la unidad de venta; código de barras válido con
  dígito de chequeo; precio empresarial frente a precio por unidad de venta; exportar/importar; servicios
  solo a nivel empresarial.
- PLUs: total (listado nuevo; exige haber leído antes los reportes de ventas e ingresos o se pierden) y
  de mantenimiento (solo cambios; más rápido pero con riesgo de inconsistencias); solo productos con
  existencia mayor que cero y de departamentos asignados; generar sin enviar para revisar; estados de
  detalle (adicionado, modificado, borrado, sin cambios; adicionando, modificando, borrando).
- Ventas: orígenes (registradora, archivos, manual); estados y transiciones con efectos (ver corrección
  1.4); limpiar reportes solo en confirmadas (contadores a cero); copiar canceladas o anuladas para
  reinterpretar tras cambiar la configuración; ver operaciones.
- Guía de diagnóstico del Anexo III como checklist de respuestas rápidas (las 10 notas operativas del
  resumen E-Punto-de-Ventas.md: pestañas ausentes, servicios fuera del nivel empresarial, elementos
  desactivados, medios de pago no dados de alta, eliminaciones bloqueadas, precio ausente en PLU,
  código de barras no encontrado, código de cobro no encontrado, configuración incompleta de
  documentos de Inventarios o Finanzas).

## 5. Glosario a incorporar al skill

Unidad de Venta (y activa, incluida la opción "TODAS"); PLU (total y de mantenimiento); departamento;
cajero y manager; código de cobro; medio de pago; almacén de área de venta; reporte de ventas y
reporte de ingresos; orden de trabajo y sus cinco estados; ficha de costo y plantilla (con sus nueve
tipos de concepto); destino (de ajuste); usuario huérfano; usuario deshabilitado; compatibilidad de base
de datos; script ejecutado; usuario simplificado; venta manual; limpiar reportes; copiar venta.

## 6. Preguntas tipo que el skill debe poder responder tras esta entrega

- "¿Cómo creo un reporte personalizado?" → Editor de SQL en Configuración: crear consulta con
  título y subsistema, guardarla y ejecutarla; aparece en Reportes personalizados de ese subsistema
  (con la precisión de 1.6).
- "¿Por qué un usuario quedó deshabilitado y cómo lo rehabilito?" → intentos fallidos → Usuarios
  deshabilitados → habilitar; si es huérfano tras una restaura, corregir huérfanos.
- "¿Puedo cambiar de versión de SQL Server?" → sí, con salva previa y Actualizar compatibilidad;
  irreversible.
- "¿Por qué no le llegan gastos a mi orden?" → estado: solo En ejecución recibe; Terminada no (salvo
  indirectos); materiales solo si Inventarios cita el número de orden.
- "¿Cuándo ajusto una orden y cómo deshago un ajuste?" → solo Cerrada; el ajuste se revierte, no se
  edita.
- "¿Por qué un precio no sale en la caja?" → existencia cero, departamento no asignado a esa caja, o
  precio desactivado.
- "¿PLU total o de mantenimiento?" → total antes de perder reportes (leerlos primero) y con la mayor
  frecuencia posible; mantenimiento para cambios pequeños, aceptando riesgo de inconsistencias.
- "¿Qué pasa si cancelo una venta confirmada?" → se crean entradas en Inventarios con los mismos
  productos y se cancelan los documentos de Finanzas; distinto de anular (que borra los documentos y
  solo aplica a terminadas).
