# SKILL-B — Propuesta para el skill de experto (desde los manuales 2.10 de Contabilidad y Costos)

Propuesta concreta de qué añadir o corregir en
`~/workspace/custom-skills/local-versat-expert/SKILL.md` a partir de los dos
manuales estudiados. No se edita el skill aquí: esto es la propuesta para que
el agente principal la aplique. Referencias: "Contab §x" = manual de
Contabilidad 2.10; "Costos §x" = manual de Costos y Procesos 2.10; los
resúmenes completos están en `manuales/RESUMENES/B-Contabilidad.md` y
`manuales/RESUMENES/B-Costos-y-Procesos.md`.

## 1. Correcciones (lo que el skill dice hoy y estos manuales desmienten o matizan)

### 1.1. "Manuales de usuario oficiales no públicos (se venden con la app)"
- **Hoy (§7.3 del skill):** los manuales figuran como laguna.
- **Corrección:** ya no es laguna para estos dos módulos. Existen los 17
  manuales 2.10 descargados en `conocimiento/manuales/` (actualizados nov-2023,
  contenido hasta sep-2023, wiki Datazúcar 15/09/2023), y los de Contabilidad
  y Costos están resumidos (ver arriba). Actualizar §7.3: tachar esa laguna
  para Contabilidad y Costos, mantenerla solo para módulos sin resumen.
- **Matiz de versión:** el skill dice que la documentación pública de 2.10 es
  la "Edición TCP" de dic-2021. Los manuales estudiados son posteriores
  (LEEME hasta dic-2022, sin versiones nuevas en 2023). Cuando se cite 2.10,
  citar fecha 2023, no 2021, y advertir que la 2.0.0 de Rodolfo puede no tener
  las opciones listadas en §2 de este documento.

### 1.2. "Mes cerrado = datos irreversibles"
- **Hoy (§1 del skill):** formulado en absoluto.
- **Matización desde Contab §6.4.1.3.4:** existe Retornar Período, pero solo
  si en el período actual no hay ningún comprobante asentado. Y un
  comprobante asentado nunca se edita ni borra: solo rectificación
  (Contab §6.3.2.2.4). Proponer redactar: "mes cerrado = irreversible, salvo
  Retornar Período antes de asentar nada en el período actual; comprobante
  asentado = solo comprobante de rectificación".

### 1.3. "Cuenta controlada (conciliada contra otro subsistema)" (§5, glosario)
- **Ampliación desde Contab §6.3.2.2.2:** el Especialista Principal puede
  confeccionar comprobantes a cuentas controladas y el sistema los marca
  "con advertencias" (mismo icono que OK). Añadir ese estado visible al
  glosario: un OK "con advertencias" no es un error, es un comprobante sobre
  cuenta controlada hecho por el Especialista Principal.

### 1.4. No atribuir cuentas numeradas a los manuales
- Añadir advertencia explícita: los manuales 2.10 **no nombran la 699** (0
  ocurrencias en ambos textos) y solo describen genéricamente los grupos 700
  y 800 (Costos §6.5). Toda regla sobre 699/700-0020 viene de la
  configuración de la entidad y del caso R y V, no de la documentación
  oficial. El skill no debe citar estos manuales como fuente de la 699.

## 2. Añadidos propuestos (nuevas secciones o reglas)

### 2.1. Nueva sección: "Ciclo del comprobante y sus estados" (Contab §6.3.2)
Reglas operativas, en orden, listas para diagnóstico:
- Solo se confecciona en Unidad Contable, nunca en Nivel Empresarial; la
  fecha del comprobante determina su período (el sistema avisa si no coincide
  con el período en operaciones).
- Validación obligatoria en dos fases (suma de control + Validar/F4);
  Con Errores no se puede terminar; OK y Terminado aún se pueden modificar y
  eliminar.
- Asentar exige estado Terminado **y** que el número anterior ya esté
  asentado; existe cambio de número individual y masivo (incremento/
  decremento) porque la consecutividad es de estricto cumplimiento.
- En vistas de intervalo y "todos" se puede rectificar pero nunca terminar
  ni asentar (no mezclar dos períodos en los registros).
- Comprobantes de otros subsistemas llegan en OK, pasan a Terminados al
  cerrar el subsistema de origen, y si tienen errores se devuelven al origen
  para que genere comprobantes nuevos (no se corrigen en Contabilidad).
- Checklist ante "no me deja asentar": ¿Terminado? ¿número anterior
  asentado? ¿vista correcta (Del Período)?

### 2.2. Nueva sección: "Cierre de período: lista de chequeos" (Contab §6.4.1.3.3)
Copiar como checklist de diagnóstico, en orden: (1) comprobantes asentados,
(2) subsistemas cerrados, (3) sin saldos inversos, (4) cuadre de transitorias,
(5) valuación de medios monetarios (se revierte salvo en diciembre), (6) en
el período de cierre: operaciones de cierre + valuación de activos/pasivos
tras el cierre de nominales. Añadir: período 13 = período de cierre del
ejercicio (nominal → resultado → proceso a inicio de año); Cerrar Período en
Costos (Especialista Principal, Nivel Empresarial) es obligatorio y coordina
con el cierre en Contabilidad (Costos §6.1.3).

### 2.3. Nueva sección: "Centros, cuentas de gasto y sub-elementos: régimen por subcuenta" (Costos §6.3.2, Contab §6.3.3)
Esta es la sección más valiosa para el caso R y V. Contenido:
- Una cuenta de gasto debe: no tener saldo, ser deudora, máximo 2 niveles.
- Tres regímenes de subcuenta por color: rojo = registra gastos por
  sub-elementos; verde = saldo al inicio del año (cuenta de proceso, con
  icono propio; solo una marcada por cuenta); negro = destinos de los gastos
  acumulados.
- **Regla de obligatoriedad matizada:** el sub-elemento no es obligatorio en
  todo pase de gasto; solo en las subcuentas rojas. Una subcuenta roja
  desactivada deja de acumular y rechaza las operaciones que la usen.
  (Coherente con lo ya establecido en el proyecto: el sub-elemento vive en
  `cos_pasesubelemento` y admite 0; el control viable es la consulta previa
  al asiento, no una obligatoriedad del sistema.)
- Asociaciones por subcuenta (centros, elementos, áreas), cada una
  eliminable solo sin operaciones asentadas; un centro puede asociarse a
  varias cuentas y subcuentas, y se define una sola vez con una única
  descripción por código.
- Relación Área–Centro (Costos §6.1.4.1.2): se configura a nivel de unidad;
  un área admite varios centros, un centro pertenece a una sola área. Es la
  vía 2.10 que respalda el diseño de R y V (área 003 PROYECTOS → centros por
  entidad/proyecto); anotar que en el caso se resolvió por SQL en
  `cos_areacentro` y que conviene verificar si la vía por interfaz estaba
  disponible en la 2.0.0/2.10 del cliente.
- Cambio de clave de centro transparente para operaciones almacenadas; para
  conservar historia con la clave anterior: desactivar el viejo y abrir uno
  nuevo.
- Consultas de control: Saldo de las Producciones en Proceso (filtros: área
  o cuenta de proceso; por defecto solo asentados, con opción de incluir OK),
  gastos por sub-elementos, submayor de procesos, y las tres consultas de
  saldos inversos (cuentas, centros, elementos). Más SC-5-03 Análisis de
  Gastos como detalle por sub-elemento con Abrir Comprobante.

### 2.4. Nueva sección: "Traspasos: bases y fallos típicos" (Costos §6.4)
- Las cuatro bases (Saldos, Porcientos con un solo origen, Volumen,
  Sub-elementos) y, sobre todo, el fallo documentado de Por Saldos: si los
  destinos no tienen saldo o suman cero, no ajusta y hay que usar otra base.
- Principios de la secuencia (centros que deben quedar en cero, orden
  contable, centro–unidad de costo bien alimentado) y consejo operativo:
  numerar con intervalos (5, 10, 15…) para insertar traspasos sin rehacer la
  secuencia.
- Eliminar una ejecución solo si sus comprobantes no están asentados;
  secuencias importables/exportables en `.sec`.
- Parámetros de configuración: elemento de traspaso y sub-elemento de cierre
  en moneda contable; la moneda alternativa está eliminada (no buscarla;
  no se aplica desde 2020).

### 2.5. Nueva sección: "Ajuste al costo: flujo y fórmula" (Costos §6.5)
- Marco 700/800 en una línea cada uno (700 = costos de producción y
  servicios; al cierre, inventario en proceso; 800 = gastos que se cierran
  cada período).
- Fórmula: costo unitario real = (saldo inicial + gastos del período) /
  (existencia final + destinos + producción en proceso/equivalente).
- Premisas (producciones materiales, inventario controlado, destinos desde
  enero si se empieza a mitad de año, surtidos en Producción Terminada) y
  orden obligatorio: documentos primarios → traspasos → ajuste.
- Flujo checklist: productos de la unidad → costo unitario (producción
  equivalente) → determinar costo unitario → validar posible ajuste → cierre
  informativo (inventarios confirmados; si no, no cuenta; se puede
  recalcular) → imprimir cierre → ajustar costos → ajustes realizados →
  cancelar registro (solo período actual; invierte el comprobante y crea
  documento de Inventario contrario).
- Consultas configurables de Costos (`CostConfigReport.cfg`) como vía de
  reporte a medida dentro del módulo, distinta de los reportes personalizados
  por SQL de Configuración (Editor SQL / `gen_reportsql`), que estos dos
  manuales no documentan.

### 2.6. Nueva sección: "Agregación: opciones 2.10" (Contab §6.4.3–6.4.4)
- Importación de Saldos como opción propia (revierte todos los saldos de la
  unidad; exige cero comprobantes sin asentar), distinta de la importación
  de agregación normal (el resumen entra como comprobante Terminado).
- Centro consolidador (recoge centros huérfanos; sin apertura subordinada) y
  sub-elemento agregador por elemento, con agregaciones de sub-elementos.
- Ficha General empresarial: tipos "Todos los Comprobantes" vs "Comprobantes
  Resúmenes", validación de saldos destino ≠ origen, cierre centralizado y
  agregación de subsistemas en el cierre, edición para usuario simplificado.
- Histórico de Incidencias e Imprimir Registro de Comprobantes como opciones
  del menú Agregación; fichero `.agr` encriptado; RC4 eliminado en la
  agregación (posible incompatibilidad con ficheros antiguos).
- Cierre centralizado con cambio de fecha: valida indicadores reales,
  asienta comprobantes anteriores a la fecha deseada, exporta comprobantes e
  indicadores, y envía por correo (Gestión de la Información); en
  Contabilidad se traduce en comprobantes de moneda origen y complemento a
  moneda contable (vistas "solo moneda origen / solo presupuesto"); el
  usuario simplificado no pasa visualmente por el período de cierre.

### 2.7. Glosario: términos a añadir
- **Subcuenta de proceso / de inicio de año** (verde), **gasto por
  sub-elemento** (rojo), **destino** (negro).
- **Unidad de costo** (centro o suma de centros donde se resumen los gastos
  de un bien/servicio en un período).
- **Producción equivalente** (equivalencia en terminados de lo en proceso,
  según grado de terminación; determinación empírica).
- **Cierre informativo** (copia del submayor de Inventarios previa al ajuste).
- **Centro consolidador / sub-elemento agregador** (recogen lo huérfano en
  la consolidación).
- **Comprobante recurrente** (cargos diferidos, arrendamientos, alquileres:
  confeccionado anticipadamente para varios períodos).

## 3. Qué NO añadir (para no contaminar el skill)

- No citar estos manuales como fuente de la 699, de la 700-0020 ni de la
  reclasificación 699→700: no aparecen (ver DIF-B §B3).
- No afirmar obligatoriedad general del sub-elemento: es por subcuenta
  (rojo/verde/negro), ver §2.3.
- No presentar como "nuevo en 2.10" el ciclo de comprobantes, los traspasos,
  las bases de distribución, el ajuste al costo ni la agregación en general:
  todo eso ya está en la ayuda 2.0.0 (ver DIF-B §B1.3 y §B2.3). Lo nuevo son
  las opciones y explicitaciones listadas en DIF-B §B1.1–B1.2 y §B2.1–B2.2.
- No mezclar consultas configurables de Costos (`.cfg`) con reportes
  personalizados por SQL (`gen_reportsql`): son dos mecanismos distintos, y
  el segundo no lo documentan estos manuales.
- Todo lo anterior debe marcarse "documentado en 2.10 (2023)": la build de
  Rodolfo es 2.0.0 y la del cliente R y V es 2.10, así que hay que verificar
  en cada caso qué opciones existen realmente antes de guiar un clic.
