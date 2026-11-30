# Versat-Sarasola — Instalación y configuración

**Proyecto VERSAT · Frente 1 — 2026-10-23.** Requisitos oficiales tomados del **LEEME de la versión 2.10.0 Edición TCP** (Datazúcar, dic-2021). Procedimientos operativos, de la base de conocimiento pública de **YHD Soluciones** (yhd.cu) y su canal de YouTube. Referencias en `REFERENCIAS.md`.

---

## 1. Requisitos del sistema (oficiales, v2.10.0)

### Mínimos

| Componente | Servidor | Cliente |
|---|---|---|
| Gestor de BD | Microsoft SQL Server **2017** (Enterprise) | — |
| SO | Windows Server 2016 x86/x64 | Windows 8 / 8.1 x86/x64 |
| Procesador | 2.0 GHz | 1.0 GHz |
| RAM | 4 GB | 1 GB |
| Disco | 40 GB | 10 GB |

### Recomendados

| Componente | Servidor | Cliente |
|---|---|---|
| Gestor de BD | Microsoft SQL Server **2019** (Enterprise) | — |
| SO | Windows Server 2019 x64 | Windows 10 x64 |
| Procesador | 3.0 GHz | 2.0 GHz |
| RAM | 8 GB | 4 GB |
| Disco | 100 GB | 80 GB |

> ⚠️ **Advertencia oficial:** "Se debe tratar de NO explotar el sistema sobre Microsoft SQL Server 2008 o inferior en ninguna de sus ediciones pues es un gestor que ya llegó al fin de su soporte técnico."
>
> Las versiones antiguas del sistema corrían sobre **SQL Server 2000** (documentación 2010). La edición TCP 2.10.0 ya exige 2017+.

### Arquitectura de despliegue

- **Cliente-servidor** sobre red Windows; funciona también en una sola PC.
- Cada instalación maneja **múltiples unidades contables** (multiempresa) en el mismo servidor SQL Server.
- La aplicación es de **escritorio** (la literatura clásica la describe implementada en Delphi; ver nota en `RESUMEN.md` §5 sobre la build 2.0.0 observada por el Frente REA).

## 2. Instalación (panorama)

No se encontró un manual de instalación público paso a paso de Datazúcar. Lo que sí está documentado públicamente:

1. **Instalar y configurar SQL Server** en el servidor (YHD tiene el video *"Instalación de Sql Server (pasos generales)"* en su canal de YouTube — sin transcripción disponible).
2. **Crear la instancia/base de datos.** ⚠️ Compilación 220715 (2.10.0) corrigió específicamente *"la creación de bases de datos nuevas con los subsistemas"* — indicio de que el instalador/creador de BD tuvo fallos en ese punto; si la creación de BD falla, verificar que se usa compilación ≥ 220715.
3. **Introducir la licencia en los subsistemas** (también corregido en 220715: *"se arregla la introducción de la licencia en los subsistemas"*). Cada subsistema valida licencia.
4. **Actualizar la BD "con la protección"** al migrar de compilación (220715).
5. **Configurar el sistema** (ver §3): unidades contables, codificadores, parámetros, seguridad/usuarios, conceptos contables por módulo.
6. **Capacitación**: Datazúcar y Joven Club imparten cursos (incluso por videoconferencia) para implantadores y usuarios finales.

## 3. Configuración inicial (orden lógico)

### 3.1 Configuración General (primero siempre)

1. **Unidades contables**: alta de la empresa/entidad y sus unidades.
2. **Codificadores**: áreas de responsabilidad, almacenes, trabajadores, proveedores, clientes, custodios de útiles y herramientas, grupos de entidad (ej. 0100 Unidades Presupuestadas, 0101 Empresas del Poder Popular).
3. **Parámetros**: ejercicios contables, formatos, monedas (CUP/CUC/USD en la documentación histórica).
4. **Seguridad**: usuarios, claves y **permisos por subsistema** (la dirección define quién accede a cada uno). Cada operación queda registrada a nombre del usuario.
5. **Parámetros generales de la entidad** y política de **salvas** (automáticas/manuales).

### 3.2 Contabilidad

- Clasificador de cuentas (Plan Contable Cubano); períodos contables; comprobantes patrones y recurrentes.

### 3.3 Por módulo (ejemplo: Facturación)

Documentado en el ejercicio público de Scribd:

1. Configuración → Entidades → grupos + **precios contratados de insumos** por grupo.
2. **Tipos de talones**: código, descripción, categoría, formato de consecutivo (ej. `Año*Cons`), posición del consecutivo.
3. Sistema → Configuración (nivel unidad): ficha General (permitir modificar precio de venta, decimales), ficha Conceptos de Venta, ficha Tipos de Facturas (qué tipos se facturan: inventario/servicios/AFT; si generan documento y/u obligación), ficha Impresión.
4. Sistema → Conceptos de Facturación: crear **conceptos por tipo de factura** y mapear **cuentas por moneda** (ingreso, venta, reversión).

### 3.4 Finanzas

- Habilitar **tipos de documento** y **conceptos de contrapartida por actividad** (artículo YHD).
- Configurar el **grupo de Exportación** si se van a exportar reportes (error típico si falta).

### 3.5 Nómina

- Definir impuestos, bonificaciones, retenciones, descuentos, penalizaciones y **conceptos de pago** con sus parámetros; valores por trabajador/ocupación/cargo.
- La asistencia puede importarse desde **CSV con el asistente** (artículo YHD).

### 3.6 Planificación

- Tipo de entidad (empresarial/presupuestada); cuentas a planificar (ingresos, gastos por elementos, costos); servicios tarifados con indicador de actividad; grupos presupuestarios normados y sus normas; versiones del plan (anteproyecto/desagregación/ejecución; una sola oficial por ejercicio).

## 4. Operación diaria y cierres

- **Trabajo por períodos**: se opera el período actual; **al cerrar un mes, los datos son irreversibles** (solo consulta). Los ajustes posteriores van por **rectificación** (el hecho original nunca se borra).
- **Cierre encadenado Planificación → Contabilidad**: si se inició el procesamiento en Planificación, el cierre de Contabilidad espera al cierre del período en Planificación (y para volver al período anterior en Planificación, Contabilidad no debe haber cerrado).
- **Cierre de ejercicio**: la compilación 220917 (2.10.0) trajo una herramienta específica que lo optimiza y elimina el mensaje de advertencia que mostraba la aplicación.
- **Conciliación bancaria**: se lleva a diario (Finanzas).

## 5. Salvas y restauras

- **Salvas** automáticas y manuales (se programan en Configuración). Regla recomendada por YHD: **3-2-1** (3 copias, 2 medios, 1 externa) y salva previa antes de cualquier restaura en producción.
- **Restaurar vía interfaz** (artículo YHD, verificado completo):
  1. Clic derecho en el **icono de Versat en la barra de tareas → Herramientas → Restaurar Base de Datos**.
  2. Ingresar **Servidor, Usuario y Contraseña** (credenciales SQL Server con permisos **sa / superadmin**); *Autenticar*.
  3. Botón **…** para buscar el archivo de salva; *Aceptar/Abrir*.
  4. Confirmar destino, ejecutar, monitorear la barra de progreso → mensaje **Éxito** o **Error**.
  5. La herramienta deja **bitácora interna** (fecha/hora, usuario, origen del archivo, estado).
- Requisitos previos: **estaciones desconectadas** (sin sesiones activas); salva accesible (red/local).
- Tras restaurar: validar empresa, período e integridad de catálogos; correr reportes clave.
- **YHD ofrece además la herramienta yhdDbManager** para gestión de BD (detalle no accesible — ver `REFERENCIAS.md`).

## 6. Usuarios, roles y seguridad

- **Usuarios nominados con clave**; permisos por subsistema y por unidad contable.
- **Trazabilidad total**: toda operación queda a nombre del usuario que la hizo.
- **Bloqueo por intentos** de contraseña (si tras cambiarla sigue diciendo "contraseña incorrecta", es bloqueo por intentos — artículo YHD).
- Niveles de acceso propios en Planificación: **Rector / Especialista / Consultor**.
- Soporte Datazúcar en 3 niveles; el nivel 3 (**Grupo Versat**) puede modificar BD o código fuente (facturado por BD).

## 7. Problemas típicos documentados (YHD)

| Síntoma | Causa / solución (según YHD) |
|---|---|
| *"Esta operación introduce errores en el comprobante… Débitos-Créditos"* al confirmar | Asiento descuadrado; revisar débitos vs créditos |
| *"Falló la exportación de los Reportes de Finanzas. No tiene configurado el grupo de Exportación"* | Configurar el grupo de Exportación en Finanzas |
| *"Contraseña incorrecta" incluso tras cambiarla* | Bloqueo por intentos fallidos |
| *Error al generar/guardar el fichero* | Causas y soluciones en artículo YHD (no accesible al momento) |
| *Falso error al confirmar documentos* (Inventarios) | Bug corregido en comp. 220801 |
| *No se crean documentos desde Facturación/Punto de Venta* | Bug corregido en comp. 220801 |
| *La restaura no conecta al servidor* | Validar instancia/puerto, credenciales, firewall |
| *Base en uso durante la restaura* | Cerrar sesiones; modo SINGLE_USER solo por DBA |

## 8. Notas para nuestra configuración (proyecto VERSAT)

- La **Edición TCP 2.10.0** (8 subsistemas) es la variante para el sector privado; la versión completa tiene 14.
- El usuario trabaja con la **2.0.0** (archivos recibidos 2026-10-23). No hay LEEME público de la 2.0.0: los requisitos y novedades de este documento **son de la 2.10.0** y pueden no aplicar tal cual a la 2.0.0 — el Frente REA debe confirmarlos contra el ejecutable.
- Pendiente del usuario: un **instalador que crea la BD** (mejor que el esquema vacío).
