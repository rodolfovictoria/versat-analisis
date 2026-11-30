# Propuesta para el skill de experto (a partir de los 17 manuales 2.10)

PROPUESTA, NO APLICADA. No se editó
`~/workspace/custom-skills/local-versat-expert/SKILL.md`. El responsable del
skill decide la redacción final. Consolidado de `_partes/SKILL-A.md` a
`_partes/SKILL-F.md`; detalle y fuentes (manual y sección) en esos archivos
y en `DIFERENCIAS-AYUDA.md`.

## 1. Correcciones a lo que el skill dice hoy

1. **"Manuales de usuario oficiales no públicos" ya no es laguna.** Los 17
   manuales 2.10 están descargados en `conocimiento/manuales/` (noviembre
   2023, contenido hasta septiembre 2023) y resumidos en
   `conocimiento/manuales/RESUMENES/`. Actualizar la laguna a: "manuales
   2.10 disponibles localmente; la ayuda .chm integrada es de la 2.0.0 y
   puede diferir en detalle y en fórmulas". Orden de fuentes ante una
   pregunta funcional: manual 2.10 del módulo → ayuda .chm 2.0.0 → REA →
   inferencia marcada.
2. **La ayuda .chm no son "los 11 manuales oficiales" sin más.** Son 11
   ayudas de la build 2.0.0 y no cubren Logística, Precios, Producción,
   Punto de Ventas, Complementos ni Diseñador de Reportes (Gestión de la
   Información está como Correo). Añadir la tabla de módulos: Logística
   (sin carpeta en la build 2.0.0 ni .chm; manual 2.10 con cautela de
   datación 2.9) y ampliar Precios (listas, catálogo, configuración de
   clientes, precios de ventas y contratados, historia, importación /
   exportación).
3. **"Mes cerrado = datos irreversibles" admite un matiz.** Existe Retornar
   Período, pero solo si en el período actual no hay ningún comprobante
   asentado. Redactar: "mes cerrado = irreversible, salvo Retornar Período
   antes de asentar nada en el período actual; comprobante asentado = solo
   comprobante de rectificación".
4. **"Cuenta controlada" en el glosario:** añadir que el Especialista
   Principal puede confeccionar comprobantes a cuentas controladas y el
   sistema los marca "con advertencias" (mismo icono que OK): un OK "con
   advertencias" no es un error.
5. **No afirmar que la ayuda cubre Configuración por completo.** La ayuda
   vieja no trae el Editor de SQL, ni la Seguridad avanzada, ni el Registro
   de salvas y restauras, ni el usuario simplificado, ni los niveles de
   Producción y Punto de Venta. Acotar: base de Configuración 2.0.0 +
   novedades 2.10 del manual.
6. **No afirmar que Producción y Punto de Ventas tienen ayuda .chm.** No la
   tienen: toda respuesta sobre esos módulos debe apoyarse en los
   resúmenes E-Produccion.md y E-Punto-de-Ventas.md.
7. **No presentar la vista Traspasos de Producción como exclusiva de
   Producción.** Es la misma vista de Costos y Procesos; remitir a Costos
   para el detalle y reservar para Producción las órdenes, las fichas y el
   ajuste por órdenes.
8. **"Manuales no públicos" y "lo técnico de 2.10 se aplica con cautela":**
   mantener la cautela, pero ya no como "sin manuales". Cuando se cite
   2.10, citar fecha 2023 (LEEME hasta diciembre 2022, sin versiones nuevas
   en 2023), no la "Edición TCP" de diciembre 2021.
9. **Versión 2.10.0 de Rodolfo vs. manuales:** advertir que la 2.0.0 del
   cliente puede no tener las opciones listadas como nuevas en 2.10;
   verificar contra su instalación.

## 2. Sección nueva propuesta: "Versiones y diferencias 2.0.0 → 2.10.0 (lo verificado)"

- **Depreciación en línea recta, fórmula distinta según versión.** Ayuda
  2.0.0: por días. Manual 2.10: mensual con el último período por
  diferencia. Regla: preguntar la versión antes de dar la fórmula; no
  mezclarlas.
- **Método nuevo en 2.10: Línea Recta Decreciente** (suma de dígitos). En
  2.0.0 solo existían Línea recta y Unidades de producción.
- **Gestión de la Información = la antigua Mensajería/Correo.** Mismo
  servicio, mismos estados, misma tabla de tipos. Solo cambió el nombre y
  la redacción. Añadir el nombre 2.10 donde el skill dice "Correo |
  Mensajería interna".
- **Diseñador de Reportes y Complementos no tienen ayuda .chm:** su
  contenido viene solo de los manuales 2.10.
- **CUC eliminado en enero de 2021.** La ayuda vieja describe métodos con
  CUC como vigentes. No enseñar procedimientos con CUC ni dualidad
  CUC/CUP; los métodos de venta 2 y 3 de Planificación ya no son
  aplicables.
- **Cheque Bancario (manual 2.10) = Cheque Nominativo (ayuda vieja).**
  Responder con ambos nombres para no confundir.
- **"No está en la ayuda" ≠ "no existía en 2.0.0".** La ayuda extraída
  puede estar incompleta; lo verificado es qué no se encontró en los 11
  archivos, con el término buscado.

## 3. Secciones nuevas propuestas por módulo

### Configuración
- **Seguridad avanzada (§3.4):** política de claves, sesiones abiertas
  (ver y cerrar), usuarios deshabilitados y su desbloqueo, usuarios
  huérfanos, estadísticas de conectividad, actualización de compatibilidad
  de BD (previa salva obligatoria, cambio irreversible), límite de
  inactividad de 15 minutos, reinicio obligatorio de la contraseña creada
  o modificada por el administrador.
- **Editor de SQL (§3.5) y Reportes personalizados:** scripts certificados
  por el productor, nunca con usuario `sa`, validados antes de ejecutar,
  con traza; consultas propias con título y subsistema que aparecen en el
  menú de Reportes personalizados de cada subsistema; Ver Scripts
  Ejecutados. Marcar como verificada contra el esquema (no como texto del
  manual) la correspondencia con la tabla de guardado.
- **Registro de salvas y restauras (§5.7)**, **usuario simplificado** y
  **niveles de acceso** de Producción, Punto de Venta, Logística,
  Mensajería, Precios, Recepciones, Complementos y Diseñador.

### Contabilidad y Costos (caso R y V)
- **Subelemento: régimen por subcuenta, no obligatoriedad general.**
  Rojo = registra por subelementos, verde = saldo de inicio de año, negro
  = destinos sin ese desglose. Una subcuenta roja desactivada rechaza
  operaciones; una negra no exige subelemento.
- **Relación Área–Centro (§6.1.4.1.2 de Costos):** pestaña de
  configuración a nivel de unidad, regla "un área, varios centros; un
  centro, una sola área". Es la vía documentada que respalda la asociación
  área–centro por entidad (en el caso se resolvió por SQL en
  `cos_areacentro`; verificar si la vía por interfaz estaba disponible en
  la versión del cliente).
- **Consultas Configurables** (`CostConfigReport.cfg`), **SC-5-03 Análisis
  de Gastos**, **Cancelar Registro de Ajuste**, **Validar posible ajuste**,
  **Determinar Costo Unitario**, **Mostrar Inactivos**, **Usuarios
  Asociados** al centro.
- **Cierre de período:** lista cerrada de chequeos, período 13, asiento
  exige número anterior asentado, prohibición de terminar/asentar en
  vistas de intervalo y "todos".
- **Importar Saldos** (Agregación), **Histórico de Incidencias**,
  **comprobantes "con advertencias"**, **Retornar Período** (ver §1.3).
- **Lo que NO añaden estos manuales:** nombres de cuentas concretas
  (699, 700-0020), obligatoriedad general del subelemento, ni
  procedimiento de reclasificación 699→700. No atribuirles esas reglas.

### Activos Fijos
- Fórmula de depreciación por versión (ver §2), método decreciente,
  pronóstico de la depreciación, modelo SC 1-07, conciliación de saldos,
  documentos de revaluación con índice/porciento, regla de ciclos que
  suman 100, ficha "Contabilidad Adicional" eliminada.

### Complementos y Diseñador de Reportes
- **Complementos:** menú Versat en Excel, barra de filtros, Asistente por
  categorías, semántica de parámetros, catálogos de funciones y convención
  del asterisco entre comillas. Cautela: pie 2.9.0 (2019); verificar
  nombres de función contra las DLL.
- **Diseñador:** talones oficial/local, columnas y filas con expresiones,
  expresiones compartidas, validaciones automáticas, proformas (una por
  talón/unidad/período, se sobrescribe dentro del período), importar /
  exportar CSV.

### Facturación e Inventarios
- **Facturación:** Actividad de Contratación (4 estados, control por
  monto y surtido/servicio/grupo, 3 reportes), rol Operador de Contrato,
  impuestos sobre las ventas en 10 pasos (asociación obligatoria al
  concepto de venta), pre foliado, histórico de factura, obligación en la
  moneda de cobro.
- **Inventarios:** transferencias con margen comercial y precio de costo
  inicial (importación desde Excel), recodificación, **documento
  controlado desde Facturación** (el vale no se edita ni elimina desde
  Inventarios; los errores de una venta facturada se corrigen en
  Facturación o con ajustes), reservas, Pre-Entrega/Pre-Recepción,
  inconsistencias de existencias, cambios de cuenta/unidad/revaluación,
  SGESTMAN, Anexo II de carga inicial.
- **Corrección:** el concepto 2100 del caso R y V no está en el manual
  (ejemplos 1108 y 107/307); los códigos de concepto son configuración de
  cada entidad y se leen en la ficha del concepto de esa implantación.

### Finanzas
- **Mapa del módulo** (6 actividades y qué vista usar para cada
  necesidad), regla de nivel (operar solo como Unidad Contable; el nivel
  empresarial solo consulta e imprime), secuencia de puesta en marcha.
- **Conceptos de contrapartida como concepto central:** reglas de oro
  (cuentas solo a nivel de unidad, cuentas transitorias en carga inicial
  salvo anticipados 146/147 y 430, concepto de tipo Cobros y Pagos exige
  tipo de fondo asociado, un solo criterio por tipo de comprobante) y
  catálogo de tipos con documento típico y efecto al confirmar.
- **Novedades puntuales:** tres tipos que generan obligaciones
  automáticamente (por Factura, Aporte/Adeudo con el Presupuesto, a
  trabajador; confirmar en el ejecutable 2.10), Conversor VL54 y
  herramienta Excel de carga inicial, códigos 105/106 del arqueo,
  terminología Cheque Bancario y contexto post-CUC.
- **Detalle para precisar respuestas:** fórmula de conciliación y sus tres
  causas de descuadre, matriz de transferencia entre fondos, 20
  referencias del financiamiento, valuación multimoneda (4 combinaciones),
  letras de cambio (4 variantes, protesto).

### Logística y Precios
- **Logística:** 8 roles, configuración propia, 8 codificadores, vistas de
  fases/proyectos/departamentos/usuarios, proveedores principales,
  solicitudes en dos etapas. Cautela: pie 2.9.0, incompleto; no afirmar
  que es "nuevo en 2.10" hasta verificarlo contra otra build.
- **Precios:** 3 roles, 4 vistas, plantilla Excel, intercambio
  `ListaPrecio.vsp` frente a `*.pvp`/`*.pvs`, configuración de clientes
  completa, precios contratados por grupo de entidad, historia de precios.

### Producción y Punto de Ventas
- **Producción:** actores y límites, 4 vistas, codificadores propios,
  órdenes (estados y transiciones; solo Cerrada se ajusta; Terminada ya no
  recibe gastos salvo indirectos), fichas y plantillas (9 tipos de
  concepto, métodos de cálculo), ajuste por órdenes con reversión.
- **Punto de Ventas:** Unidades de Venta, cajas (Óptima QMP 2044, Casio
  SE-C6000, emulador), codificadores propios, configuración completa (5
  tipos de conexión, documentos de Inventarios y Finanzas por medio de
  pago, consignación), PLUs totales vs. mantenimiento (leer reportes antes
  de un PLU total), ciclo de venta con 5 estados y sus efectos distintos
  (terminar crea, confirmar contabiliza, cancelar crea entrada en
  Inventarios y cancela en Finanzas, anular borra). No usar esos verbos
  como sinónimos.

### Nóminas y Planificación
- **Nóminas:** impuestos empresariales con dos bases imponibles
  (individual vs. total mensual; la mensual exige todas las nóminas del
  mes confirmadas y los reintegros rebajan la base), impuesto personal por
  rangos con tramo exento, flujo Aplicar Impuestos y pendientes, validación
  de conceptos en la confirmación, asientos imprimibles, tipo de documento
  CI/CM/DP, trabajadores sin reportar, decimales (6 en vacaciones, 3 en su
  tiempo).
- **Planificación:** Reconstruir Presupuesto, Agregar Consolidado,
  Importar Consolidado, advertencia CUC, reglas de unicidad de
  notificaciones/modificaciones y estado preliminar. Conservar de la ayuda
  vieja: tratamiento de restricciones por normas y copias de versiones
  entre ejercicios (el manual los condensa).

### Auditoría y Gestión de la Información
- **Auditoría:** sin cambios funcionales; el manual confirma que en 2.10
  está incluido y no requiere configuración propia. El detalle por vista
  sigue estando en la ayuda vieja.
- **Gestión de la Información:** cambio de nomenclatura (antes
  Correo/Mensajería), diagramas de estados explícitos, riesgo POP3 vs
  IMAP, tabla de denegaciones, Salvar/Recuperar Fichero y vía por
  ficheros.

## 4. Glosario y reglas transversales a añadir

- **Regla "¿de qué versión es esto?"** para diagnósticos: ante una
  discrepancia entre ayuda y manual, o entre el sistema del cliente y la
  documentación, verificar primero la versión instalada.
- **"No está en la ayuda" ≠ "no existía en 2.0.0".** Comunicarlo así
  siempre.
- **Nombres 2.10 a usar junto a los viejos:** Gestión de la Información
  (= Correo/Mensajería), Cheque Bancario (= Cheque Nominativo).
- **Verbos que no son sinónimos:** en Punto de Ventas (terminar /
  confirmar / cancelar / anular) y en Producción (terminada / cerrada,
  activa como bandera independiente de terminada).
- **Verificaciones pendientes contra el ejecutable 2.10** (no contra la
  documentación): tipos de contrapartida que generan obligaciones
  automáticamente (Finanzas), nombres de función `vst*` vigentes
  (Complementos), y qué partes de Logística existen en la instalación del
  cliente.
