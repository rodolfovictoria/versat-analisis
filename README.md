# VERSAT — Análisis REA y base de conocimiento del ERP Versat-Sarasola

Base de conocimiento y análisis de ingeniería inversa del ERP **Versat-Sarasola**
(Datazúcar, Villa Clara), construida para dar soporte experto a
**R y V Instalaciones Eléctricas** y depurar su proceso contable manual.

> **Repo privado.** Versat-Sarasola es software propietario de Datazúcar.
> Este repo contiene **solo trabajo propio de análisis y documentación**
> (metadatos, diagramas, resúmenes, consultas y entregables escritos por
> Rodolfo/Muse). No contiene el ejecutable, ni la base de datos, ni el código
> fuente descifrado del producto, ni sus manuales oficiales.

## Qué contiene

| Carpeta | Contenido |
|---|---|
| `conocimiento/diagrama/` | Diagrama v1 del esquema de BD (1.096/1.155 tablas) y esquema cosechado |
| `conocimiento/kb/` | Base de conocimiento por módulo (contabilidad, costos, inventarios, nóminas, facturación, finanzas, producción, planificación, precios, reportes, activos, configuración) |
| `conocimiento/manuales/` | Resúmenes propios de los 17 manuales oficiales 2.10, índice y diferencias con la ayuda integrada (los PDF oficiales NO van en el repo) |
| `conocimiento/normas-contables/` | Normas Cubanas de Contabilidad aplicables (NCIF, Res. 235/2005, plan de cuentas Res. 494/2016, NEC 12 costos, NCC 7 AFT, NCC 9 inventarios) |
| `conocimiento/procedimientos/` | Catálogo de los 5.613 procedimientos/funciones descifrados: **solo metadatos** (nombre, módulo, descripción, tablas principales) + análisis y hallazgos. **Sin el código T-SQL** |
| `conocimiento/rea/` | Análisis REA del ejecutable (build 2.0.0): módulos, inventario, configuración, importación/exportación, tablas referenciadas |
| `conocimiento/yhd/` | Investigación de la documentación pública en yhd.cu |
| `entregables/` | Consultas de cuadre 3, 4 y 5, formato `.cmp`, importación/exportación de comprobantes, diagramas y manuales de procedimiento entregados |
| `skill/local-versat-expert/` | El skill de experto consolidado (SKILL.md + skill.yaml) |
| `docs/ESTADO.md` | **Única fuente de verdad** del estado del proyecto |

## Qué queda fuera y por qué

- `ejecutable/` (177 MB): binarios propietarios VB6/ActiveX de Datazúcar. Quedan en local.
- `bd/` (179 MB): backup de la BD [RYV] (solo estructura, jamás datos). Queda en local.
- `versat_sp.zip` y el texto fuente completo de los 5.613 procedimientos descifrados: código propietario de Datazúcar. En el repo solo van sus metadatos y el análisis.
- Manuales oficiales 2.10 en PDF (32 MB) y la ayuda integrada `.chm` extraída: documentación del fabricante. En el repo solo van los resúmenes y análisis propios.
- Notas internas de trabajo (`agent_notes/`) y datos reales de la empresa: nunca van a GitHub.

## Versiones

- Build analizada por REA: **2.0.0** (Delphi, SQL Server vía SQLOLEDB).
- Manuales oficiales: **2.10** (nov-2023).
- Cliente R y V: **2.10 Compilación 251028**.
- Ante una discrepancia, verificar primero la versión instalada.

## Estado

Ver `docs/ESTADO.md` — es la única fuente de verdad. Quien complete un paso
actualiza ese archivo en el mismo commit del cambio, con fecha y qué cambió.
