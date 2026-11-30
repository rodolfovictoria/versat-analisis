# SKILL-A — Propuesta para el skill de experto (a partir de los 5 manuales del lote A)

Propuesta concreta, NO aplicada: no se tocó
`~/workspace/custom-skills/local-versat-expert/SKILL.md`. El redactor del
skill decidirá qué incorpora y con qué redacción. Referencias: los 5
resúmenes en `RESUMENES/A-*.md` y el análisis comparativo en `DIF-A.md`.

## 0. Corrección previa: la laguna de manuales ya no es tal

La sección 7 del skill dice que los manuales de usuario oficiales "no
públicos (se venden con la app)" son una laguna conocida. Eso cambió: los
17 manuales 2.10 están descargados en
`~/workspace/goals/versat/conocimiento/manuales/`. Propuesta: actualizar
esa laguna a "manuales 2.10 disponibles localmente; la ayuda .chm
integrada es de la 2.0.0 y puede diferir en detalle y en fórmulas".
Consecuencia práctica: ante una pregunta funcional, el orden de fuentes
pasa a ser: manual 2.10 del módulo → ayuda .chm 2.0.0 → REA → inferencia
marcada.

## 1. Nueva sección: "Versiones y diferencias 2.0.0 → 2.10.0 (lo verificado)"

Motivo: el lote A demuestra que la ayuda vieja y el manual 2.10 no siempre
coinciden, y el caso más peligroso es una fórmula. Contenido propuesto:

- **Depreciación en línea recta: fórmula distinta según versión.** En la
  ayuda 2.0.0 el cálculo es por días (Am = (Va × Tr / 100 × TDe) × De, con
  De = días desde la última amortización). En el manual 2.10 es mensual
  ((valor × tasa) / (100 × períodos del ejercicio)) con el último período
  por diferencia. Regla: preguntar la versión del usuario antes de dar la
  fórmula; no mezclarlas.
- **Método nuevo en 2.10: Línea Recta Decreciente** (suma de dígitos; años
  por depreciar = 100 / tasa inicial; ejemplo: tasa 20 → 5 años, suma 15,
  33,33 % el primer año). En 2.0.0 solo existían Línea recta y Unidades de
  producción.
- **Gestión de la Información = la antigua Mensajería/Correo.** Mismo
  servicio (`ServiceMailVersat`), mismos estados, misma tabla de tipos de
  información. Solo cambió el nombre y la redacción. El skill la lista hoy
  como "Correo | Mensajería interna": añadir el nombre 2.10 para que el
  usuario la encuentre.
- **Diseñador de Reportes y Complementos no tienen ayuda .chm**: su
  documentación es solo el manual 2.10 (y, para Complementos, la REA de
  las DLL). No decir "no está documentado" de estos módulos.

## 2. Ampliar la fila de Activos Fijos en la tabla de módulos

Hoy dice solo "AFT: altas, movimientos, depreciación". Añadir, resumido:

- Documentos en 3 estados (Proceso / Confirmado / Cancelado; revertir para
  cancelar; confirmados y cancelados no se eliminan).
- Familias: altas (compras, sobrantes, otras), bajas (bajas, ventas,
  faltantes, otras), modificaciones (grupo, valor, reposición, traslados de
  área y/o centro de costo — sin contabilización, destino de último nivel
  —, revaluación del valor y de la depreciación con índice y porciento,
  otras), proceso (carga inicial sin contabilización, depreciación,
  inventario físico).
- Ventas en 3 casos (precio mayor, menor o igual al valor residual:
  ingreso, pérdida o nada) con aporte al presupuesto por el por ciento del
  residual y provisión por el resto.
- Inventario físico: hoja → conteo → chequeo (OK / Faltante / Sobrante) →
  documentos automáticos por diferencias si está configurado; sin opción
  de "10 % mensual" (se arma con área, grupo o centro de costo).
- Consultas con dos advertencias operativas: la conciliación de saldos con
  Contabilidad NO admite cálculo retroactivo (hay que generarla y
  conservarla periódicamente) y existe pronóstico de la depreciación.
- Configuración clave: periodicidad de la depreciación (diaria o último
  día, obligatoria en este caso), consecutivos por período o ejercicio,
  entidad sin fondos para inversión estatal, obligaciones vía Finanzas
  (compras, ventas, aportes por bajas y por depreciación), reparaciones
  capitales, documentos automáticos por diferencias de inventario, IVA en
  compras/ventas, regla % Acumular = 100 − % Aportar.
- Codificadores propios: grupos (con cuentas de inventario y reposición),
  estados, CNMB, conceptos (uno por contabilización distinta; en bajas,
  marca de residual a gasto solo para deterioro), consecutivos, conceptos–
  grupos, conceptos–usuario y actividades (Activos / Útiles).
- Terminología: "reposición" = depreciación acumulada; "amortización" =
  depreciación. El modelo de control es el SC 1-07.

## 3. Nueva entrada para Auditoría (hoy solo "Pistas de auditoría")

Añadir: módulo de solo consulta con 15 vistas (Contabilidad, Costos,
Activos, Caja, Banco, Inventarios, Nóminas, Obligaciones de cobro y pago,
Operaciones anticipadas, Presupuestos, Usuarios, más Estados de
Operaciones con conciliaciones contra Contabilidad). Procedimiento:
elegir período → examinar la operación → descender hasta el documento
primario. En 2.10 no requiere configuración propia: basta crear usuarios
con permisos (auditores internos, de entidades especializadas o de la
Contraloría). Advertir que el manual 2.10 es más breve que la ayuda vieja:
el detalle por vista está en la ayuda, no en el manual.

## 4. Nueva entrada para Diseñador de Reportes (hoy "Diseñador/visor de reportes (.vsq)")

Corregir y ampliar: el Diseñador construye **talones** (plantillas de filas
y columnas con expresiones), no consultas SQL — eso es "Reportes
personalizados" de Contabilidad, módulo distinto. Añadir:

- Roles: Especialista Principal y Gestor de Talones; gestión a nivel
  empresarial.
- Talón oficial (formato definido en Configuración) vs local; columnas
  (tipo, exportable, agregación, desglose, visible) y filas (referencia
  tipo F01, usable en expresiones como F01+F02).
- Codificador de expresiones generales compartidas: modificar una afecta
  a todos los talones que la usan.
- Validaciones con forma de talón, automáticas al calcular (mismo talón u
  otro talón).
- Proforma = talón calculado de un período: una sola por talón, unidad y
  período (el cálculo sobrescribe dentro del período); se archiva al
  cerrar el período. No se puede eliminar un talón con proformas asociadas.
- Importar/exportar talones en CSV (con validaciones); exportar proformas
  en texto y XML para tributar a nivel superior.
- Distinción talón (plantilla, se define una vez) vs proforma (resultado,
  se genera por período): es la confusión más frecuente y conviene
  explicarla siempre que se pregunte por estos términos.

## 5. Ampliar la entrada de Complementos (hoy "8 DLLs de funciones Excel (315 UDFs, proyecto anterior)")

Añadir la documentación oficial de uso (manual 2.10, serie 2.9, 2019 —
verificar nombres contra las DLL antes de afirmarlos en 2.10):

- Conexión desde Excel: servidor SQL, BD, usuario y clave; barra de filtros
  (Ejercicio, Período, Unidad) que permite reutilizar un mismo reporte; y
  reconexión sin salir de Excel.
- Asistente por categorías (Contabilidad y Costos, Planificación, Finanzas,
  Inventario, Activo, Codificadores) con árbol familia → medida
  (saldo/débito/crédito/variación) → marco (ejercicio/período/fecha/rango).
- Parámetros con semántica propia: ejercicio/período anterior, naturaleza
  de la cuenta, comprobantes OK, moneda, rangos de cuentas/centros/
  elementos/sub-elementos/partidas; asterisco entre comillas para tomar el
  valor de la barra de filtros al escribir la función a mano.
- Familias: Contabilidad y Costo (cruces de dimensiones), Planificación
  (planes, acumulados, rangos, indicadores, normas unitarias, servicios),
  Finanzas (saldos bancarios, cobros/pagos por edad de deuda y operaciones
  anticipadas, obligaciones pendientes por concepto), Inventarios
  (existencias e importes por almacén/custodio/concepto) y Activos (solo
  compras: período, ejercicio y acumulado).
- Hueco a señalar al usuario: no hay funciones de Activos para valor,
  reposición o depreciación en el manual; eso se obtiene vía cuentas
  contables.

## 6. Ampliar la entrada de Correo → Gestión de la Información

Añadir la máquina de estados completa, que es lo que más preguntas de
soporte genera:

- Enviada: En espera → Enviada → Confirmada / Denegada (alerta en rojo al
  entrar a los subsistemas).
- Recibida: Sin Procesar → (prelación) → Sin Procesar en Espera /
  Denegada / Denegada a Procesar / Confirmada. "Denegada a Procesar" =
  corregir en el subsistema en la misma unidad y procesar manualmente.
- Causa común de atasco: falta de paquete anterior (prelación); reenvío
  automático salvo envío por Importar.
- Configuración de correo: predeterminada (usuario de Windows) con POP3
  para recibir (Versat lee y borra solo lo no leído); cuenta común con
  IMAP (los mensajes quedan en el servidor). Riesgo: una cuenta común
  configurada por error como POP en una estación puede borrar paquetes
  (pérdida de información).
- Vía alternativa por ficheros (Exportar/Importar a carpeta) cuando el
  correo falla, con el mismo tratamiento de estados; Salvar/Recuperar
  Fichero con desencriptar–arreglar–reencriptar respetando el nombre
  (excepto Listado de Activos, que es Excel).
- Tipos de información y destinos (Contabilidad, Listado de Activos,
  AgregacionPlan, Notificación, Modificación, Finanzas, Nómina_Misión,
  Salario categoría, Tasa nomina) y denegaciones típicas por tipo
  (homogeneidad de clasificadores, saldos, moneda, ejercicio/etapa,
  unidad, talones, carné de identidad en nómina, anteproyecto sin versión).
- Servicio `ServiceMailVersat` (instalar/desinstalar/iniciar/detener;
  detener antes de actualizar Versat; reconfigurar si cambia la
  aplicación del servicio).

## 7. Glosario: añadir o precisar

- **Talón / Proforma**: precisar las definiciones actuales (hoy el glosario
  dice "documento/plantilla de captura" y "modelo de estado financiero"):
  talón = plantilla de filas y columnas con expresiones, definida una vez;
  proforma = talón calculado para un período, una por talón/unidad/período.
- **Gestión de la Información**: nuevo nombre 2.10 de la Mensajería/Correo
  (intercambio de paquetes entre bases Versat).
- **Diseñador de Reportes**: herramienta de talones, distinta de Reportes
  personalizados (SQL).
- **Prelación**: orden de numeración que deben respetar los paquetes
  recibidos; sin el paquete anterior, la información queda Sin Procesar en
  Espera.
- **Denegada a Procesar**: estado que exige corrección local y procesamiento
  manual posterior.
- **Reposición (en Activos)**: depreciación acumulada. **CNMB**: Codificador
  Nacional de Medios Básicos (propone tasas; el cálculo usa el % del
  activo).

## 8. Qué NO cambiar

- No modificar la arquitectura técnica verificada por REA (Delphi, SQL
  Server, tablas) con datos de los manuales: los manuales no aportan
  evidencia de binarios ni de esquema.
- No dar por vigentes en 2.10 los nombres de función `vst*` del manual de
  Complementos sin verificarlos contra las DLL: el pie del manual dice
  2.9.0/2019.
- No presentar el manual de Auditoría 2.10 como fuente de detalle por
  vista: para eso sigue mandando la ayuda vieja.
