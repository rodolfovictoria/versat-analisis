# Versat-Sarasola — Resumen ejecutivo

**Proyecto VERSAT · Frente 1 — Investigación documental**
**Fecha:** 2026-10-23 · **Fuentes:** públicas (web). Nada de lo aquí escrito proviene del ejecutable ni de manuales internos: todo está referenciado en `REFERENCIAS.md`.

---

## 1. Qué es

**Versat-Sarasola** es el sistema económico integrado (ERP) cubano más desplegado del país. Automatiza la **planificación, el control y el análisis de la gestión económica** de una entidad: procesa documentos primarios y contabiliza en cada subsistema los movimientos de recursos materiales, financieros y laborales, centralizando todo en la **Contabilidad General**.

- **Nombre:** VERSAT ← *versátil*; SARASOLA ← apellido de un experimentado contador, "guía de los contadores azucareros cubanos durante casi 50 años", a quien rinde homenaje (Radio Santa Cruz / Granma, 2010).
- **Alcance:** cualquier tipo de entidad — empresarial, presupuestada, productiva o de servicios; una sola PC o red cliente-servidor; información "en tiempo real" a partir de la documentación primaria.
- **Despliegue:** > 3.700 entidades (2010) → **> 35.000 clientes activos en la versión 2.9** (Granma, 2022). Clientes: OSDE, ministerios, nuevos actores económicos (mipymes/TCP), misiones médicas y embajadas cubanas en el exterior. Usado también fuera de Cuba (servicios médicos en Venezuela, Argelia y China, según prensa de 2010).
- **Certificación:** primer sistema de contabilidad cubano certificado (Ministerio de Finanzas y Precios + consultorías internacionales + seguridad informática). La Comisión Interministerial extendió la validez de los sistemas contable-financieros: **Versat notificado con extensión hasta el 15-06-2027** (blog de Datazúcar). En 2022 hubo prórroga de la certificación de la v2.9 hasta el 30 de septiembre.
- **Sustitución de importaciones:** nació porque la licencia del ERP holandés EXACT superaba 1,5 M USD (2,5 M con implantación). Representa el caso emblemático de sustitución de importaciones de software en Cuba.

## 2. Historia (línea de tiempo verificada)

| Fecha | Hito |
|---|---|
| Años 80–90 | Primeros pasos de automatización económica en el MINAZ (Ministerio de la Industria Azucarera); se gesta el "paquete de tránsito" VERSAT; desde 1988 se interrelacionan los primeros subsistemas |
| Mediados 90 | El MINAZ en Villa Clara crea el **VL-54**, sistema previo que satisfacía muchas necesidades |
| Finales 90 | El MINAZ busca un software integrado; se descarta EXACT (holandés) por costo |
| **Julio 1999** | La filial en Villa Clara de **TEICO** (empresa del MINAZ de Informática y Comunicaciones) aglutina programas aislados (Contabilidad, Finanzas, Inventarios, Medios Básicos, Nómina, Planificación) e inicia la elaboración del VERSAT Sarasola |
| **2001** | El **central azucarero George Washington** (Villa Clara) es la primera entidad en usarlo |
| 2010 | > 3.700 entidades instaladas; 10 módulos entonces; lo instala TEICO y también DESOFT |
| 2010s | Desarrollo y comercialización pasan a **Teico-Soft** / **Datazúcar** (empresa de soluciones informáticas del sector azucarero, Azcuba); 12 módulos |
| 2021-12 | Publicada la **versión 2.10.0, "Edición TCP"** (primera versión de esa edición; ver §4) |
| 2022 | Versión 2.9 con > 35.000 clientes activos; **14 módulos**; la 2.10 incorpora factura electrónica, firma digital y módulo Punto de Venta |
| 2022–2026 | Compilaciones sucesivas de la 2.10.0 (220715, 220801, 220917…): correcciones de Inventarios, Producción, creación de BD, licencias y herramienta de cierre de ejercicio |
| Actualidad | Datazúcar desarrolla **"Versat ERP"**, la evolución: unifica en un solo ERP todas sus aplicaciones aisladas (gestión documental, RRHH, portadores energéticos, contratación, calidad, contable-financiero). En explotación: Capital Humano en todas las entidades de AZCUBA, Contratación en ZETI, módulos contables en prueba en la Tesorería del MFP, pilotos en ANTEX (GAE) y ENCOMED (Biocubafarma) |

## 3. Quién lo desarrolla y mantiene

- **Origen:** filial Villa Clara de TEICO (MINAZ) → Teico-Soft.
- **Hoy:** **Datazúcar** — empresa cubana de soluciones informáticas del sector azucarero (Azcuba). Sede: Calle 23 No. 171 e/ N y O, Vedado, La Habana. Web: datazucar.cu · comercial@datazucar.cu · 7830-5060 ext. 7912 / 7836-3669 / 7838-3248.
- El **"Grupo Versat"** (dentro de Datazúcar) es quien modifica BD o código fuente cuando el soporte de nivel 1–2 no resuelve (servicio facturado por base de datos). Servicios: implantación, mantenimiento y optimización de BD, capacitación post-implantación, soporte no presencial (teléfono, e-mail, WhatsApp).
- Comercializadores/implantadores históricos: TEICO, **DESOFT**, Joven Club (capacitación e implantación en entidades).

## 4. Versiones conocidas

| Versión / compilación | Notas verificadas |
|---|---|
| 2.6 | Introduce talones de ajuste en Planificación; copias de versión con cambio de ejercicio |
| 2.9 | > 35.000 clientes activos (2022); certificación prorrogada al 30-sep (año no precisado en la fuente, contexto 2022) |
| **2.10.0 "Edición TCP"** (dic 2021) | Primera versión de la edición TCP: 8 subsistemas (Configuración General, Contabilidad General, Finanzas, Inventarios, Activos Fijos, Precios, Puntos de Ventas, Diseñador de Reportes). Incorpora **factura electrónica y firma digital** y el módulo **Punto de Venta**. Requisitos: SQL Server 2017 (mín.) / 2019 (recom.), Windows Server 2016/2019, clientes Win 8/8.1/10. **NO usar SQL Server 2008 o inferior** (fin de soporte). |
| 2.10.0 comp. 220715 | Corrige creación de BD nueva con subsistemas, actualización de BD "con la protección", introducción de licencia, generación de… |
| 2.10.0 comp. 220801 | Inventarios: corrige falso error al confirmar documentos; creación de documentos desde Facturación y Punto de Venta. Producción: actualizador |
| 2.10.0 comp. 220917 | Herramienta que optimiza el **cierre del ejercicio contable** (agiliza estaciones de bajo rendimiento, elimina mensaje de advertencia) |
| **2.0.0** | Versión que posee el usuario (archivos `Versat_Sarasola_2.0.0.part*.rar` recibidos 2026-10-23). No se encontró documentación pública específica de la 2.0.0 |

**Nota "Edición TCP":** en Cuba TCP = *trabajador por cuenta propia*. La edición TCP de la 2.10.0 es la variante orientada al sector privado / nuevos actores económicos (8 subsistemas en lugar de 14). ⚠️ Esto es inferencia a partir del nombre y del contexto (mipymes/TCP como clientes), no una definición publicada por Datazúcar.

## 5. Arquitectura técnica (verificada)

- **Tipo:** aplicación de **escritorio**, multiusuario, plataforma **cliente-servidor** sobre **Windows**.
- **Lenguaje:** implementado en **Delphi** (tecnologías propietarias).
- **Base de datos:** **Microsoft SQL Server**. Históricamente SQL Server 2000; la 2.10.0 exige **2017 (mínimo) / 2019 (recomendado), edición Enterprise**. Se desaconseja expresamente SQL Server 2008 o inferior.
- **Integración:** limitada. Permite exportar comprobantes contables (interoperabilidad a nivel de ficheros). Participó en el piloto de la Plataforma de Interoperabilidad del proyecto ERP-Cuba (UCI) exportando comprobantes del subsistema Contabilidad.
- **Seguridad (principios):** usuarios con clave; cada operación queda registrada a nombre del usuario; la dirección define quién accede a cada subsistema; **mes cerrado = datos irreversibles** (solo consulta); existen **rectificaciones** pero el hecho original nunca desaparece (diseño anti-fraude); **bloqueo por intentos** de contraseña (artículo YHD: "Contraseña incorrecta incluso tras cambiarla").
- **Respaldo:** "salvas" automáticas y manuales (desde Configuración); restauración vía herramienta integrada (clic derecho en el icono de Versat en la bandeja → Herramientas → Restaurar Base de Datos), con credenciales sa/superadmin; la base de BD del sistema también se respalda con la herramienta **yhdDbManager** (YHD).

## 6. Principios de diseño contable

- **Documento primario → comprobante automático:** cada subsistema procesa sus documentos primarios y genera comprobantes contables que tributan a Contabilidad General (previa revisión).
- **Clasificador de cuentas común** a todos los subsistemas (Plan Contable Cubano).
- **Comprobantes patrones y recurrentes**, períodos contables con cierre, conciliación de saldos de cuentas controladas por otros subsistemas, control de cuentas transitorias.
- **Cuadre sistemático:** al procesar una entrada/salida, el sistema lleva el conteo de lo que debe quedar (ej. almacén); conciliación bancaria diaria.
- **Informáticamente auditable.**

## 7. Estado de esta investigación

Ver `MODULOS.md` (detalle por subsistema), `INSTALACION-CONFIGURACION.md` (requisitos, instalación, restauración, roles) y `REFERENCIAS.md` (fuentes y lagunas). Glosario de términos propios al final de `MODULOS.md`.
