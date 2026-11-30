# ESTADO — VERSAT (análisis REA y base de conocimiento)

**Última actualización: 30-nov-2026. Este documento es la única fuente de verdad sobre el estado del proyecto. Todo agente (Muse de Rodolfo y cualquier colaborador) debe leerlo ANTES de responder sobre cómo va el proyecto o cuál es el siguiente paso. No inventar estados, avances ni decisiones: si algo no está aquí, preguntar o decir que no se sabe.**

## Qué es el proyecto

Base de conocimiento y análisis de ingeniería inversa (REA) del ERP Versat-Sarasola
(Datazúcar, Villa Clara) para dar soporte experto al sistema que usa
**R y V Instalaciones Eléctricas** y depurar su proceso contable manual.
El diseño integrado quedó expresamente aparcado el 4-nov-2026; la empresa sigue
con el proceso manual y el trabajo vigente es depurar y ampliar las consultas
de cuadre del proceso manual.

Reglas duras: la BD [RYV] se usa solo para estructura/esquema, jamás los datos.
Solo existe el centro **002** (olvidar el 003). Solo quedan las consultas 3, 4 y 5,
sin renumerar. Este repo contiene solo trabajo propio de análisis y documentación;
nunca el ejecutable, la BD, el código descifrado ni los manuales oficiales.

## Dónde vive cada cosa

- Repo previsto: `rodolfovictoria/versat-analisis` (privado, cuenta personal de Rodolfo). **Aún no creado en GitHub (30-nov-2026)** — ver `REPO-GITHUB-PENDIENTE.md`.
- Trabajo local original: `~/workspace/goals/versat/` (no se sube: ejecutable, BD, manuales PDF, ayuda extraída, notas internas).
- Skill de experto: `skill/local-versat-expert/` (en este repo) y `~/workspace/custom-skills/local-versat-expert/` (instalado).
- Fuentes públicas: documentación y videos en https://www.yhd.cu/.

## Estado al 30-nov-2026 (verificado)

- **REA del ejecutable (build 2.0.0) COMPLETADO 23-oct-2026:** 100% Delphi, SQL Server vía SQLOLEDB, 1.155 tablas por prefijo de módulo, licenciamiento por certificados SQL, 11 manuales oficiales extraídos (721 temas).
- **Diagrama v1 de la BD:** 1.096/1.155 tablas; columnas mapeadas en 285/1.155 (25%). Módulos mejor mapeados: `mb_` (44%), `con_` (40%), `fin_` (36%).
- **Procedimientos descifrados al 100% (24-oct-2026):** 5.613 objetos en `versat_sp.zip` (queda en local). En este repo solo su catálogo, análisis e índice JSON (nombre, módulo, descripción, tablas principales) — verificado: ningún fichero contiene código T-SQL.
- **Base de conocimiento cerrada:** yhd.cu (historia 1999→Datazúcar, 14 subsistemas, glosario, requisitos v2.10.0), normas contables (marco NCIF, Res. 235/2005, plan de cuentas Res. 494/2016, NEC 12 costos, NCC 7 AFT, NCC 9 inventarios, certificación obligatoria del software), resúmenes propios de los 17 manuales 2.10.
- **Skill `local-versat-expert` consolidado 23-oct-2026** — listo para responder como experto.
- **Consultas de cuadre (trabajo vigente):**
  - Solo quedan la 3, la 4 y la 5; la 1 y la 2 ELIMINADAS (4-nov-2026), numeración conservada.
  - **Consulta 5 «Estado de la 700» POR SALDO, solo centro 002. VALIDADA 4-nov-2026 contra enero (cero duplicados):** inicial 2.213.426,58 + déb 3.210.146,92 − créd 2.999.696,81 = final 2.423.876,69. **Confirmado: el ajuste del costo de enero fue manual** (comprobantes 33, 74 y 75).
  - Versiones de febrero y marzo entregadas el 5-nov-2026, listas para pegar (saldo inicial feb = 2.423.876,69), con chequeo de encadenado de saldos.
- **Formato `.cmp` resuelto y probado:** importar operaciones ERP desde XML es factible; exportar operación NO exporta comprobantes, exporta la configuración de operaciones de cierre; la exportación nativa es el `.cmp` en texto plano, un fichero por comprobante, solo comprobantes asentados en estado 5; el bloque de análisis son exactamente 3 campos (centro, subelemento, importe); el `.cmp` es Versat-a-Versat y para otro sistema la vía es el XML.
- **Cliente R y V corre 2.10 Compilación 251028.** Discrepancia conocida: la literatura dice Delphi y la build 2.0.0 parecía VB6/ActiveX — el REA confirmó Delphi.
- **Falta la parte 3** del RAR del instalador recibido el 23-oct-2026 (llegaron part1 y part2, 20 MB cada una). Sin ella el archivo puede estar incompleto.

## Pendiente (en orden)

1. **Decisión de Rodolfo: correr la consulta 5 de febrero y marzo** (versiones entregadas el 5-nov-2026, listas para pegar). Esperar su decisión; no volver a pegar la consulta: una sola versión cada vez en una ventana vacía del Editor.
2. Pedir la parte 3 del RAR del instalador si la extracción falla; con el instalador que crea la BD, mapear el esquema real (columnas, claves, tipos).
3. Seguir depurando el proceso manual con el cuadre de la 700 y la importación/exportación de comprobantes, según pida Rodolfo.

## Decisiones abiertas (no decidir por cuenta propia)

- Correr o no la consulta 5 de febrero y marzo (lo decide Rodolfo).
- Alcance de futuros cuadre: solo lo que él pida; el diseño integrado sigue aparcado.

## Cómo actualizar este documento

Quien complete un paso (cualquiera de los dos agentes) actualiza este archivo en el mismo commit del cambio, con fecha y qué cambió. Si algo aquí contradice otro documento, manda este archivo y se avisa a Rodolfo.
