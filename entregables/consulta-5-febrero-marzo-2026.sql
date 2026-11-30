-- Consulta 5 lista para pegar: febrero y marzo 2026
-- Generado 2026-11-05 a partir de la 5ta validada contra enero 2026
-- (~/workspace/goals/versat/files/consultas-control-versat.sql, lineas 261-414).
-- Unico cambio en cada version: las dos lineas Set @FechaInicio / @FechaFin
-- con las fechas del mes en formato dd/mm/aaaa (estilo 103).
-- Pegar UNA SOLA version cada vez en una ventana vacia del Editor
-- (el error "@Fin ya se ha declarado" de ayer fue doble pegado, no un bug).
-- Comprobacion de encadenado: el SALDO INICIAL de febrero debe ser
-- 2.423.876,69 (el saldo final de enero validado); el de marzo debe ser
-- el saldo final que de febrero. Si no coincide, parar y revisar antes
-- de seguir. En febrero y marzo las columnas de entidad y Nro Ctrl de
-- Inventario salen vacias por diseno (la descripcion no era regla esos
-- meses); la rama Finanzas si puede traer entidad y numero cuando la
-- descripcion cita la factura.
--
-- ==================== FEBRERO 2026 (01/02/2026 - 28/02/2026) ====================
/* Titulo: Estado de la 700: saldo inicial, movimientos y saldo final */
/* Subsistema: Contabilidad */
Declare @FechaFin smalldatetime;
Set @FechaFin = convert(smalldatetime, '28/02/2026', 103);  -- febrero 2026
Declare @FechaInicio smalldatetime;
Set @FechaInicio = convert(smalldatetime, '01/02/2026', 103);  -- febrero 2026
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

-- ==================== MARZO 2026 (01/03/2026 - 31/03/2026) ====================
/* Titulo: Estado de la 700: saldo inicial, movimientos y saldo final */
/* Subsistema: Contabilidad */
Declare @FechaFin smalldatetime;
Set @FechaFin = convert(smalldatetime, '31/03/2026', 103);  -- marzo 2026
Declare @FechaInicio smalldatetime;
Set @FechaInicio = convert(smalldatetime, '01/03/2026', 103);  -- marzo 2026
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
