-- =====================================================================
-- Consultas de control Versat — caso R y V Instalaciones Eléctricas
-- Guardadas 2026-10-24. Se crean en Configuración → Editor SQL (título y
-- subsistema) y aparecen en Contabilidad → Reportes personalizados.
-- Se guardan en la tabla gen_reportsql.
-- =====================================================================


-- Nota 2026-11-04: quedan 3 consultas (3, 4 y 5); la 1 y la 2 se
-- eliminaron. La numeración se conserva para no perder la referencia
-- a 'la 5ta'.

-- ---------------------------------------------------------------------
-- 3. 700 y 800 por entidad con era, llave Nro Ctrl (versión 2026-10-24:
--    parámetros @Entidad, @FechaInicio, @FechaFin, @Era con el patrón
--    DECLARE/SET del Editor SQL; ORDER BY nro_ctrl primero, agrupa la
--    cadena de cada venta. La 810 no lleva centro: su era se hereda
--    de su hermana 700*0050 del mismo comprobante.
--    Dado un código de entidad, devuelve las líneas 700 y 81% de los
--    comprobantes cuya descripción contiene el Nro Ctrl de las ventas
--    concepto 2100 a esa entidad.
--    Puente: inv_documento.numctrl + inv_documentoentidad + gen_entidad
--    + inv_concepto. Busca el numctrl con '/' (guardado) y con '-' (tecleado).
--    Corrección 2026-11-04: el puente exige palabra completa (mismo error
--    que la 5ta: un numctrl corto como '4' casaba dentro de cualquier
--    descripción que tuviera un 4).
--    No determinista: si el Nro Ctrl falta o está mal tecleado en la
--    descripción, ese comprobante no sale.
--    Entidad: en blanco ('') = todas las entidades.
--    Fechas: NUNCA con NULL; por defecto traen getdate(). Si la fecha
--    quedó en getdate() (sin tocar), se resuelve al periodo actual tomado
--    de con_periodo (la tabla que guarda el periodo en curso) con sus
--    límites en gen_periodo. Cada fecha se resuelve por separado: puedes
--    poner solo inicio o solo fin. El fin se toma como día completo.
--    El filtro es por fecha del comprobante (co.fecha).
-- ---------------------------------------------------------------------
/* Titulo: 700 y 800 por entidad con era (llave Nro Ctrl) */
/* Subsistema: Contabilidad */
/* Parámetros: las fechas NUNCA van con NULL; por defecto traen getdate().
   Si la fecha quedó en getdate() (el usuario no la tocó), se resuelve al
   periodo actual (con_periodo + gen_periodo). Si el usuario escribe otra
   fecha, se usa esa. El fin se toma como día completo.
   @Entidad en blanco ('') = todas las entidades.
   @Era: '002-historico', 'Sin clasificar' o ''
   (todas). La 810 no lleva centro: su era se hereda de la hermana
   700*0050 del MISMO comprobante (el par fijo del comprobante de cierre).
   La 700 lleva su centro directo.
   Trampa corregida 2026-10-24: un documento de venta con numctrl VACÍO
   ('', distinto de NULL) pasaba el IS NOT NULL y su LIKE '%%' casaba con
   todos los comprobantes, pegándoles una entidad arbitraria. Por eso se
   exige LTRIM(RTRIM(d.numctrl)) <> ''.
   Solo asentados (2026-10-24): se exige co.idestado = 5, el mismo
   filtro que usan los reportes oficiales del sistema; así quedan fuera
   los comprobantes con errores, terminados sin asentar, invalidados y
   cualquier otro estado no asentado.
   Manual/Automático (2026-10-24): el comprobante guarda el subsistema
   que lo originó en con_comprobanteoperacion.idsubsistema. Manual =
   subsistema Contabilidad (tecleado a mano); Automático = cualquier
   otro subsistema (Inventario, Facturación, etc.). Límite: los
   procesos automáticos propios de Contabilidad (cierre y similares)
   también llevan subsistema Contabilidad y saldrían como Manuales. */
Declare @FechaFin smalldatetime;
Set @FechaFin = convert(smalldatetime, getdate(), 103);
Declare @FechaInicio smalldatetime;
Set @FechaInicio = convert(smalldatetime, getdate(), 103);
Declare @Entidad varchar(18);
Set @Entidad = '';
Declare @Era varchar(20);
Set @Era = '';
SELECT * FROM (
SELECT v.cod_entidad AS cod_entidad,
       v.entidad AS entidad, co.numero AS comprobante, co.fecha,
       co.idestado AS estado,
       CASE WHEN s.nombre = 'Contabilidad' THEN 'Manual'
            WHEN s.nombre IS NOT NULL THEN 'Automatico'
            ELSE '' END AS tipo_comprobante,
       s.nombre AS subsistema_origen,
       c.clave AS cuenta, ctr.clave AS centro,
       ps.idsubelemento AS subelemento,
       CASE WHEN p.importe > 0 THEN 'Debito' ELSE 'Credito' END AS lado,
       ABS(p.importe) AS importe, v.numctrl AS nro_ctrl,
       cb.descripcion AS descripcion,
       CASE
         WHEN c.clave LIKE '81%' THEN
           CASE
             WHEN EXISTS (SELECT 1 FROM con_pase p2
                          JOIN con_cuenta c2 ON c2.idcuenta = p2.idcuenta
                          JOIN con_registroanexo ra2 ON ra2.idpase = p2.idpase
                          JOIN cos_pasecentro pc2 ON pc2.idregistro = ra2.idregistro
                          JOIN cos_centro ctr2 ON ctr2.idcentro = pc2.idcentro
                          WHERE p2.idcomprobante = p.idcomprobante
                            AND c2.clave LIKE '700%0050'
                            AND ctr2.clave LIKE '002%')
             THEN '002-historico'
             ELSE 'Sin clasificar'
           END
         WHEN ctr.clave LIKE '002%' THEN '002-historico'
         ELSE 'Otro'
       END AS era
FROM con_comprobanteoperacion co
JOIN con_comprobante cb ON cb.idcomprobante = co.idcomprobante
JOIN con_pase p ON p.idcomprobante = co.idcomprobante
JOIN con_cuenta c ON c.idcuenta = p.idcuenta
LEFT JOIN gen_subsistema s ON s.idsubsistema = co.idsubsistema
JOIN (
    SELECT DISTINCT d.numctrl AS numctrl, e.codigo AS cod_entidad,
           e.nombre AS entidad
    FROM inv_documento d
    JOIN inv_documentoentidad de ON de.iddocumento = d.iddocumento
    JOIN gen_entidad e ON e.identidad = de.identidad
    JOIN inv_concepto cc ON cc.idconcepto = d.idconcepto
    WHERE (e.codigo = @Entidad OR @Entidad = '')  -- vacío = todas las entidades
      AND cc.codigo = '2100'     -- Ventas a Clientes
      AND d.numctrl IS NOT NULL
      AND LTRIM(RTRIM(d.numctrl)) <> ''  -- OJO: un numctrl vacío ('') hace LIKE '%%' y casa con TODOS los comprobantes
) v ON cb.descripcion LIKE '%[^A-Za-z0-9]' + v.numctrl + '[^A-Za-z0-9]%'
    OR cb.descripcion LIKE '%[^A-Za-z0-9]' + v.numctrl
    OR cb.descripcion LIKE v.numctrl + '[^A-Za-z0-9]%'
    OR cb.descripcion = v.numctrl
    OR cb.descripcion LIKE '%[^A-Za-z0-9]' + REPLACE(v.numctrl, '/', '-') + '[^A-Za-z0-9]%'
    OR cb.descripcion LIKE '%[^A-Za-z0-9]' + REPLACE(v.numctrl, '/', '-')
    OR cb.descripcion LIKE REPLACE(v.numctrl, '/', '-') + '[^A-Za-z0-9]%'
    OR cb.descripcion = REPLACE(v.numctrl, '/', '-')
LEFT JOIN con_registroanexo ra ON ra.idpase = p.idpase
LEFT JOIN cos_pasecentro pc ON pc.idregistro = ra.idregistro
LEFT JOIN cos_centro ctr ON ctr.idcentro = pc.idcentro
LEFT JOIN cos_pasesubelemento ps ON ps.idpase = p.idpase
WHERE (c.clave LIKE '700%' OR c.clave LIKE '81%')  -- 700 y 810-813
  AND co.idestado = 5  -- solo asentados: fuera errores, invalidados y sin asentar
  AND co.fecha >= CASE
        WHEN CAST(@FechaInicio AS date) = CAST(GETDATE() AS date)
        THEN (SELECT inicio FROM gen_periodo
              WHERE idperiodo = (SELECT idperiodo FROM con_periodo))
        ELSE @FechaInicio END
  AND co.fecha < DATEADD(day, 1, CASE
        WHEN CAST(@FechaFin AS date) = CAST(GETDATE() AS date)
        THEN (SELECT fin FROM gen_periodo
              WHERE idperiodo = (SELECT idperiodo FROM con_periodo))
        ELSE @FechaFin END)
) t
WHERE (@Era = '' OR t.era = @Era)
ORDER BY t.nro_ctrl, t.fecha, t.comprobante, t.cuenta;

-- =====================================================================
-- 4. VENTAS A CLIENTES SIN NRO CTRL O CON NRO CTRL DUPLICADO
-- =====================================================================
-- Control: lista los documentos de Ventas a Clientes (concepto 2100)
-- con dos problemas: (a) sin Nro Ctrl (NULL o vacío), que son los que
-- hay que corregir porque un numctrl vacío hace LIKE '%%' en la
-- consulta 3 y pega una entidad arbitraria a todos los comprobantes;
-- (b) con el mismo Nro Ctrl que otra venta, que vuelven ambigua la
-- llave (el comprobante casaría con las dos ventas). Los JOIN a
-- entidad y almacén van con LEFT JOIN para que ningún documento quede
-- escondido por falta de entidad o de almacén. El almacén sale en el
-- reporte aunque hoy haya uno solo, para que si mañana hay más, las
-- duplicadas se puedan juzgar por almacén.
/* Titulo: Ventas a Clientes sin Nro Ctrl o duplicadas */
/* Subsistema: Inventarios */
/* Parámetros: las fechas NUNCA van con NULL; por defecto traen getdate().
   Si la fecha quedó en getdate() (sin tocar), se resuelve al periodo
   actual (con_periodo + gen_periodo). Si se escribe otra fecha, se usa
   esa. El fin se toma como día completo. */
Declare @FechaFin smalldatetime;
Set @FechaFin = convert(smalldatetime, getdate(), 103);
Declare @FechaInicio smalldatetime;
Set @FechaInicio = convert(smalldatetime, getdate(), 103);
SELECT d.iddocumento AS id_documento, d.fecha,
       e.codigo AS cod_entidad, e.nombre AS entidad,
       al.codigo AS cod_almacen, al.nombre AS almacen,
       d.numctrl AS nro_ctrl,
       (SELECT SUM(m.importe) FROM inv_movimiento m
        WHERE m.iddocumento = d.iddocumento) AS total_venta,
       CASE WHEN d.numctrl IS NULL OR LTRIM(RTRIM(d.numctrl)) = ''
            THEN 'Sin Nro Ctrl'
            ELSE 'Nro Ctrl duplicado' END AS problema,
       CASE WHEN d.numctrl IS NULL OR LTRIM(RTRIM(d.numctrl)) = ''
            THEN NULL
            ELSE (SELECT COUNT(*) FROM inv_documento d2
                  JOIN inv_concepto cc2 ON cc2.idconcepto = d2.idconcepto
                  WHERE cc2.codigo = '2100'
                    AND d2.numctrl = d.numctrl) END AS veces_repetido
FROM inv_documento d
LEFT JOIN inv_documentoentidad de ON de.iddocumento = d.iddocumento
LEFT JOIN gen_entidad e ON e.identidad = de.identidad
LEFT JOIN inv_documentoalm da ON da.iddocumento = d.iddocumento
LEFT JOIN gen_almacen al ON al.idalmacen = da.idalmacen
JOIN inv_concepto cc ON cc.idconcepto = d.idconcepto
WHERE cc.codigo = '2100'     -- Ventas a Clientes
  AND ((d.numctrl IS NULL OR LTRIM(RTRIM(d.numctrl)) = '')
       OR d.numctrl IN (SELECT d2.numctrl FROM inv_documento d2
                        JOIN inv_concepto cc2 ON cc2.idconcepto = d2.idconcepto
                        WHERE cc2.codigo = '2100'
                          AND d2.numctrl IS NOT NULL
                          AND LTRIM(RTRIM(d2.numctrl)) <> ''
                        GROUP BY d2.numctrl
                        HAVING COUNT(*) > 1))
  AND d.fecha >= CASE
        WHEN CAST(@FechaInicio AS date) = CAST(GETDATE() AS date)
        THEN (SELECT inicio FROM gen_periodo
              WHERE idperiodo = (SELECT idperiodo FROM con_periodo))
        ELSE @FechaInicio END
  AND d.fecha < DATEADD(day, 1, CASE
        WHEN CAST(@FechaFin AS date) = CAST(GETDATE() AS date)
        THEN (SELECT fin FROM gen_periodo
              WHERE idperiodo = (SELECT idperiodo FROM con_periodo))
        ELSE @FechaFin END)
ORDER BY d.fecha DESC, d.iddocumento;

-- =====================================================================
-- 5. ESTADO DE LA 700: SALDO INICIAL + MOVIMIENTOS + SALDO FINAL
--    (VALIDADA 2026-11-04 contra enero 2026: sin duplicados, entidades
--    correctas en Finanzas, totales cuadran)
-- =====================================================================
-- Responde: el mes tiene un saldo inicial; al cierre, todo lo que pasó
-- por la 700. Es una consulta POR SALDO, no por descripción: en enero,
-- febrero y marzo la descripción no era regla, así que las columnas de
-- entidad y Nro Ctrl saldrán vacías en esos meses por diseño (no es un
-- error: es que no hay nada que casar). En meses con descripción
-- tecleada, la rama Inventario sí trae entidad y Nro Ctrl (misma
-- técnica de la consulta 3: LIKE sobre la descripción, con el arreglo
-- del numctrl vacío).
-- Solo centro 002: saldo inicial, movimientos y totales son todos del 002 (un pase 700
-- sin centro no entra; es anomalía y se caza con los controles).
-- Solo comprobantes asentados (idestado = 5): al cierre, el mayor es
-- lo asentado. Los sin asentar no entran aquí.
-- El saldo inicial es la suma de los pases 700 asentados con fecha
-- anterior al mes: así cuadra exacto con los movimientos (misma fuente).
-- Cada movimiento trae comprobante, fecha, estado, tipo
-- Manual/Automático, subsistema que lo tocó
-- (con_comprobanteoperacion.idsubsistema), descripción, centro,
-- subelemento, débito o crédito.
-- LÍMITE VERIFICADO EN CÓDIGO: los comprobantes que genera Costos
-- agregan saldos (SUM) en un solo comprobante con numero = 0, sin llave
-- al documento origen; el origen llega hasta comprobante y subsistema.
-- Rama Finanzas: entidad y número del documento de Finanzas por la
-- misma técnica LIKE (fin_documento.nrodoc citado en la descripción,
-- p. ej. 'según factura No. 2025-03947, CINESOFT...'). Es la vía
-- práctica: la tabla de 'Documentos primarios anexos' que muestra la
-- pantalla no quedó verificada en el código disponible, así que no se
-- inventa su JOIN; el LIKE trae lo mismo cuando la descripción cita
-- el número. Misma cautela que la rama Inventario: si el número se
-- repite en varios documentos, puede casar con más de uno.
-- Corrección 2026-11-04: la entidad sale por fin_DocEntidad
-- (verificado en Fin_ObligLiq: de.identidad, de.iddocumento).
-- fin_documento NO tiene columna identidad: ese era el error
-- 'El nombre de columna identidad no es válido' al correrla.
-- Corrección 2026-11-04 (salida de enero): los puentes LIKE casaban
-- por SUBCADENA y duplicaban filas con entidades falsas: nrodocs
-- cortos ('025', '039', '002', '022', '026') dentro de '2025-03947' y
-- '2026-00225', y una venta con numctrl '4' dentro de cualquier
-- descripción con un 4. Ahora el número debe aparecer como palabra
-- completa (rodeado de no-alfanuméricos o en los bordes): así el pase
-- casa solo con su documento real. Si un mismo número existe en dos
-- entidades, seguirá duplicando: eso ya es ambigüedad del dato, no
-- del LIKE. Los gastos en efectivo de Finanzas (comprobantes 71-73)
-- no citan número en la descripción y quedan sin entidad por diseño.
-- Fechas: parámetros declarados, nunca NULL; por defecto getdate() y
-- se resuelve al periodo actual (con_periodo + gen_periodo). Para
-- enero, escribir 01/01/2026 y 31/01/2026 (o el año que corresponda).
-- El fin se toma como día completo.
/* Titulo: Estado de la 700: saldo inicial, movimientos y saldo final */
/* Subsistema: Contabilidad */
Declare @FechaFin smalldatetime;
Set @FechaFin = convert(smalldatetime, getdate(), 103);
Declare @FechaInicio smalldatetime;
Set @FechaInicio = convert(smalldatetime, getdate(), 103);
Declare @Inicio smalldatetime;
Set @Inicio = CASE
  WHEN CAST(@FechaInicio AS date) = CAST(GETDATE() AS date)
  THEN (SELECT inicio FROM gen_periodo
        WHERE idperiodo = (SELECT idperiodo FROM con_periodo))
  ELSE @FechaInicio END;
Declare @Fin smalldatetime;
Set @Fin = CASE
  WHEN CAST(@FechaFin AS date) = CAST(GETDATE() AS date)
  THEN (SELECT fin FROM gen_periodo
        WHERE idperiodo = (SELECT idperiodo FROM con_periodo))
  ELSE @FechaFin END;
Declare @SaldoInicial decimal(19, 2);
Set @SaldoInicial = ISNULL((
  SELECT SUM(p0.importe)
  FROM con_comprobanteoperacion co0
  JOIN con_pase p0 ON p0.idcomprobante = co0.idcomprobante
  JOIN con_cuenta c0 ON c0.idcuenta = p0.idcuenta
  JOIN con_registroanexo ra0 ON ra0.idpase = p0.idpase
  JOIN cos_pasecentro pc0 ON pc0.idregistro = ra0.idregistro
  JOIN cos_centro ctr0 ON ctr0.idcentro = pc0.idcentro
  WHERE c0.clave LIKE '700%'
    AND ctr0.clave LIKE '002%'
    AND co0.idestado = 5
    AND co0.fecha < @Inicio), 0);
Declare @TotalDebitos decimal(19, 2);
Set @TotalDebitos = ISNULL((
  SELECT SUM(CASE WHEN p1.importe > 0 THEN p1.importe ELSE 0 END)
  FROM con_comprobanteoperacion co1
  JOIN con_pase p1 ON p1.idcomprobante = co1.idcomprobante
  JOIN con_cuenta c1 ON c1.idcuenta = p1.idcuenta
  JOIN con_registroanexo ra1 ON ra1.idpase = p1.idpase
  JOIN cos_pasecentro pc1 ON pc1.idregistro = ra1.idregistro
  JOIN cos_centro ctr1 ON ctr1.idcentro = pc1.idcentro
  WHERE c1.clave LIKE '700%'
    AND ctr1.clave LIKE '002%'
    AND co1.idestado = 5
    AND co1.fecha >= @Inicio
    AND co1.fecha < DATEADD(day, 1, @Fin)), 0);
Declare @TotalCreditos decimal(19, 2);
Set @TotalCreditos = ISNULL((
  SELECT SUM(CASE WHEN p1.importe < 0 THEN -p1.importe ELSE 0 END)
  FROM con_comprobanteoperacion co1
  JOIN con_pase p1 ON p1.idcomprobante = co1.idcomprobante
  JOIN con_cuenta c1 ON c1.idcuenta = p1.idcuenta
  JOIN con_registroanexo ra1 ON ra1.idpase = p1.idpase
  JOIN cos_pasecentro pc1 ON pc1.idregistro = ra1.idregistro
  JOIN cos_centro ctr1 ON ctr1.idcentro = pc1.idcentro
  WHERE c1.clave LIKE '700%'
    AND ctr1.clave LIKE '002%'
    AND co1.idestado = 5
    AND co1.fecha >= @Inicio
    AND co1.fecha < DATEADD(day, 1, @Fin)), 0);
SELECT 0 AS orden, 'SALDO INICIAL' AS seccion, @Inicio AS fecha,
       NULL AS comprobante, NULL AS estado, '' AS tipo_comprobante,
       '' AS subsistema_origen, '' AS descripcion,
       '700' AS cuenta, '' AS centro, '' AS subelem, '' AS desc_subelem,
       NULL AS debito, NULL AS credito, @SaldoInicial AS saldo,
       '' AS cod_entidad, '' AS entidad, '' AS nro_ctrl,
       '' AS cod_entidad_fin, '' AS entidad_fin, '' AS nro_doc_fin
UNION ALL
SELECT 1 AS orden, 'MOVIMIENTO' AS seccion, co.fecha, co.numero,
       co.idestado AS estado,
       CASE WHEN s.nombre = 'Contabilidad' THEN 'Manual'
            WHEN s.nombre IS NOT NULL THEN 'Automatico'
            ELSE '' END AS tipo_comprobante,
       s.nombre AS subsistema_origen,
       cb.descripcion AS descripcion,
       c.clave AS cuenta, ctr.clave AS centro,
       se.codigo AS subelem, se.descripcion AS desc_subelem,
       CASE WHEN p.importe > 0 THEN p.importe END AS debito,
       CASE WHEN p.importe < 0 THEN -p.importe END AS credito,
       NULL AS saldo,
       v.cod_entidad AS cod_entidad, v.entidad AS entidad,
       v.numctrl AS nro_ctrl,
       f.cod_entidad AS cod_entidad_fin, f.entidad AS entidad_fin,
       f.nrodoc AS nro_doc_fin
FROM con_comprobanteoperacion co
JOIN con_comprobante cb ON cb.idcomprobante = co.idcomprobante
JOIN con_pase p ON p.idcomprobante = co.idcomprobante
JOIN con_cuenta c ON c.idcuenta = p.idcuenta
LEFT JOIN gen_subsistema s ON s.idsubsistema = co.idsubsistema
LEFT JOIN con_registroanexo ra ON ra.idpase = p.idpase
LEFT JOIN cos_pasecentro pc ON pc.idregistro = ra.idregistro
LEFT JOIN cos_centro ctr ON ctr.idcentro = pc.idcentro
LEFT JOIN cos_pasesubelemento ps ON ps.idpase = p.idpase
LEFT JOIN cos_subelementogasto se ON se.idsubelemento = ps.idsubelemento
LEFT JOIN (
    SELECT DISTINCT d.numctrl AS numctrl, e.codigo AS cod_entidad,
           e.nombre AS entidad
    FROM inv_documento d
    JOIN inv_documentoentidad de ON de.iddocumento = d.iddocumento
    JOIN gen_entidad e ON e.identidad = de.identidad
    JOIN inv_concepto cc ON cc.idconcepto = d.idconcepto
    WHERE cc.codigo = '2100'     -- Ventas a Clientes
      AND d.numctrl IS NOT NULL
      AND LTRIM(RTRIM(d.numctrl)) <> ''  -- OJO: un numctrl vacío ('') hace LIKE '%%' y casa con TODOS los comprobantes
) v ON cb.descripcion LIKE '%[^A-Za-z0-9]' + v.numctrl + '[^A-Za-z0-9]%'
    OR cb.descripcion LIKE '%[^A-Za-z0-9]' + v.numctrl
    OR cb.descripcion LIKE v.numctrl + '[^A-Za-z0-9]%'
    OR cb.descripcion = v.numctrl
    OR cb.descripcion LIKE '%[^A-Za-z0-9]' + REPLACE(v.numctrl, '/', '-') + '[^A-Za-z0-9]%'
    OR cb.descripcion LIKE '%[^A-Za-z0-9]' + REPLACE(v.numctrl, '/', '-')
    OR cb.descripcion LIKE REPLACE(v.numctrl, '/', '-') + '[^A-Za-z0-9]%'
    OR cb.descripcion = REPLACE(v.numctrl, '/', '-')
LEFT JOIN (
    SELECT DISTINCT fd.nrodoc AS nrodoc, e.codigo AS cod_entidad,
           e.nombre AS entidad
    FROM fin_documento fd
    JOIN fin_DocEntidad de ON de.iddocumento = fd.iddocumento
    JOIN gen_entidad e ON e.identidad = de.identidad
    WHERE fd.nrodoc IS NOT NULL
      AND LTRIM(RTRIM(fd.nrodoc)) <> ''  -- mismo arreglo que el numctrl: un nrodoc vacío haría LIKE '%%'
) f ON cb.descripcion LIKE '%[^A-Za-z0-9]' + f.nrodoc + '[^A-Za-z0-9]%'
    OR cb.descripcion LIKE '%[^A-Za-z0-9]' + f.nrodoc
    OR cb.descripcion LIKE f.nrodoc + '[^A-Za-z0-9]%'
    OR cb.descripcion = f.nrodoc
WHERE c.clave LIKE '700%'
  AND ctr.clave LIKE '002%'
  AND co.idestado = 5
  AND co.fecha >= @Inicio
  AND co.fecha < DATEADD(day, 1, @Fin)
UNION ALL
SELECT 2 AS orden, 'TOTAL DEBITOS' AS seccion, NULL AS fecha,
       NULL AS comprobante, NULL AS estado, '' AS tipo_comprobante,
       '' AS subsistema_origen, '' AS descripcion,
       '700' AS cuenta, '' AS centro, '' AS subelem, '' AS desc_subelem,
       @TotalDebitos AS debito, NULL AS credito, NULL AS saldo,
       '' AS cod_entidad, '' AS entidad, '' AS nro_ctrl,
       '' AS cod_entidad_fin, '' AS entidad_fin, '' AS nro_doc_fin
UNION ALL
SELECT 3 AS orden, 'TOTAL CREDITOS' AS seccion, NULL AS fecha,
       NULL AS comprobante, NULL AS estado, '' AS tipo_comprobante,
       '' AS subsistema_origen, '' AS descripcion,
       '700' AS cuenta, '' AS centro, '' AS subelem, '' AS desc_subelem,
       NULL AS debito, @TotalCreditos AS credito, NULL AS saldo,
       '' AS cod_entidad, '' AS entidad, '' AS nro_ctrl,
       '' AS cod_entidad_fin, '' AS entidad_fin, '' AS nro_doc_fin
UNION ALL
SELECT 4 AS orden, 'SALDO FINAL' AS seccion, NULL AS fecha,
       NULL AS comprobante, NULL AS estado, '' AS tipo_comprobante,
       '' AS subsistema_origen, '' AS descripcion,
       '700' AS cuenta, '' AS centro, '' AS subelem, '' AS desc_subelem,
       NULL AS debito, NULL AS credito,
       @SaldoInicial + @TotalDebitos - @TotalCreditos AS saldo,
       '' AS cod_entidad, '' AS entidad, '' AS nro_ctrl,
       '' AS cod_entidad_fin, '' AS entidad_fin, '' AS nro_doc_fin
ORDER BY orden, fecha, comprobante, cuenta;
