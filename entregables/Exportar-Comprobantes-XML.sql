/* ============================================================================
   Exportar comprobantes ASENTADOS a XML (formato "Importar operaciones ERP")
   ----------------------------------------------------------------------------
   Genera, para cada comprobante asentado del periodo elegido, el XML con el
   mismo esquema que lee Agregación -> Importar desde ERP ->
   Importar operaciones ERP (verificado por REA en
   conocimiento/rea/IMPORTAR-ERP-XML.md):
     <agregacion><tipo>Operaciones</tipo></agregacion>
     <comprobantes> unidad, fecha ISO, cierre, subsistema, moneda,
       descripcion, pases (cuenta formato ERP con guiones, importe,
       gastos: centro_costo, importe, elemento_gasto partida-elemento-
       subelemento) </comprobantes>

   UN comprobante por fichero: el resultado devuelve UNA FILA POR
   COMPROBANTE con su XML completo en la columna XML. Copiar cada XML a
   un fichero .xml (guardar como UTF-8) y se importa con la opción
   Importar operaciones ERP, o se entrega al otro sistema.

   Requisitos: SQL Server 2017 o superior (STRING_AGG). Solo lectura:
   no modifica nada en la BD. Solo comprobantes con estado 5 (Asentado).

   Advertencias (2do resultado): casos que el XML NO puede llevar tal cual:
   - comprobante con moneda origen (con_comprobanteMO): se exporta con
     moneda CUP por defecto; revisar la moneda antes de importar.
   - pase con centro pero sin subelemento (o con más de uno): el pase
     sale SIN <gasto> (el importador exige elemento_gasto); completar
     el subelemento en Versat o en el XML antes de importar.
   - pase con subelemento pero sin centro: el gasto no se exporta.
   Al reimportar en Versat aplican las reglas del importador: la fecha
   debe caer en un período existente Y actual, y la descripción
   resultante no puede repetirse en el período (duplicado bloqueado).
   ========================================================================== */

-- Parámetros: editar antes de correr. Fechas estilo 103 (dd/mm/aaaa).
-- NUNCA NULL: por defecto el periodo actual.
DECLARE @FechaInicio smalldatetime = convert(smalldatetime, getdate(), 103);
DECLARE @FechaFin    smalldatetime = convert(smalldatetime, getdate(), 103);
DECLARE @Unidad      varchar(10)   = NULL;  -- NULL = todas las unidades; p. ej. '001'
DECLARE @NumeroDesde int           = NULL;  -- NULL = sin límite inferior
DECLARE @NumeroHasta int           = NULL;  -- NULL = sin límite superior

/* --- Comprobantes del periodo (solo Asentados, estado 5) --- */
SELECT
    co.idcomprobante,
    co.numero,
    co.fecha,
    cb.descripcion,
    s.nombre AS subsistema,
    u.codigo AS unidad,
    CASE WHEN co.idperiodo = (SELECT idperiodocierre
                               FROM gen_ejercicio
                               WHERE idejercicio = co.idejercicio)
         THEN 'SI' ELSE 'NO' END AS cierre,
    CASE WHEN EXISTS (SELECT 1 FROM con_comprobanteMO mo
                      WHERE mo.idcomprobante = co.idcomprobante)
         THEN 'CUP' ELSE 'CUP' END AS moneda
INTO #V
FROM con_comprobanteoperacion co
JOIN con_comprobante cb ON cb.idcomprobante = co.idcomprobante
JOIN gen_subsistema s  ON s.idsubsistema = co.idsubsistema
JOIN gen_unidadcontable u ON u.idunidad = co.idunidad
WHERE co.idestado = 5
  AND co.fecha >= CAST(@FechaInicio AS date)
  AND co.fecha < DATEADD(day, 1, CAST(@FechaFin AS date))
  AND (@Unidad IS NULL OR u.codigo = @Unidad)
  AND (@NumeroDesde IS NULL OR co.numero >= @NumeroDesde)
  AND (@NumeroHasta IS NULL OR co.numero <= @NumeroHasta);

/* --- Un XML por pase, con sus gastos --- */
SELECT
    p.idcomprobante,
    p.idpase,
    '    <pase>' + CHAR(13) + CHAR(10)
    + '      <cuenta>' + dbo.FormateaCtaERP(c.clave) + '</cuenta>' + CHAR(13) + CHAR(10)
    + '      <importe>' + REPLACE(CONVERT(varchar(30), CAST(p.importe AS decimal(19,2))), '.', ',') + '</importe>' + CHAR(13) + CHAR(10)
    + '      <gastos>'
    + ISNULL((
        SELECT STRING_AGG(
            '<gasto><centro_costo>' + dbo.FormateaCtroERP(cc.clave) + '</centro_costo>'
            + '<importe>' + REPLACE(CONVERT(varchar(30), CAST(pc.importe AS decimal(19,2))), '.', ',') + '</importe>'
            + '<elemento_gasto>' + dbo.SubelementoERP(pse.idsubelemento) + '</elemento_gasto></gasto>', '')
        FROM con_registroanexo ra
        JOIN cos_pasecentro pc ON pc.idregistro = ra.idregistro
        JOIN cos_centro cc ON cc.idcentro = pc.idcentro
        JOIN cos_pasesubelemento pse ON pse.idpase = p.idpase
        WHERE ra.idpase = p.idpase
          AND (SELECT COUNT(*) FROM cos_pasesubelemento psx
               WHERE psx.idpase = p.idpase) = 1
      ), '')
    + '</gastos>' + CHAR(13) + CHAR(10)
    + '    </pase>' + CHAR(13) + CHAR(10) AS pase_xml
INTO #P
FROM con_pase p
JOIN con_cuenta c ON c.idcuenta = p.idcuenta
WHERE p.idcomprobante IN (SELECT idcomprobante FROM #V);

/* --- Resultado 1: un XML por comprobante --- */
SELECT
    v.numero AS Comprobante,
    v.fecha AS Fecha,
    v.subsistema AS Subsistema,
    v.descripcion AS Descripcion,
    '<?xml version="1.0" encoding="UTF-8"?>' + CHAR(13) + CHAR(10)
    + '<agregacion>' + CHAR(13) + CHAR(10)
    + '  <tipo>Operaciones</tipo>' + CHAR(13) + CHAR(10)
    + '</agregacion>' + CHAR(13) + CHAR(10)
    + '<comprobantes>' + CHAR(13) + CHAR(10)
    + '  <unidad>' + v.unidad + '</unidad>' + CHAR(13) + CHAR(10)
    + '  <fecha>' + CONVERT(varchar(10), v.fecha, 23) + '</fecha>' + CHAR(13) + CHAR(10)
    + '  <cierre>' + v.cierre + '</cierre>' + CHAR(13) + CHAR(10)
    + '  <subsistema>' + v.subsistema + '</subsistema>' + CHAR(13) + CHAR(10)
    + '  <moneda>' + v.moneda + '</moneda>' + CHAR(13) + CHAR(10)
    + '  <descripcion>' + REPLACE(REPLACE(REPLACE(v.descripcion, '&', '&amp;'), '<', '&lt;'), '>', '&gt;') + '</descripcion>' + CHAR(13) + CHAR(10)
    + '  <pases>' + CHAR(13) + CHAR(10)
    + ISNULL((SELECT STRING_AGG(pase_xml, '') WITHIN GROUP (ORDER BY idpase)
              FROM #P WHERE idcomprobante = v.idcomprobante), '')
    + '  </pases>' + CHAR(13) + CHAR(10)
    + '</comprobantes>' AS XML
FROM #V v
ORDER BY v.fecha, v.numero;

/* --- Resultado 2: advertencias (casos que el XML no lleva tal cual) --- */
SELECT 'Moneda origen' AS Tipo, v.numero AS Comprobante,
       'Se exporta con moneda CUP por defecto; revisar la moneda antes de importar.' AS Advertencia
FROM #V v
WHERE EXISTS (SELECT 1 FROM con_comprobanteMO mo WHERE mo.idcomprobante = v.idcomprobante)
UNION ALL
SELECT 'Pase con centro sin subelemento', co.numero,
       'Pase ' + CAST(p.idpase AS varchar(10)) + ' cuenta ' + c.clave
       + ': sale SIN <gasto> en el XML (el importador exige elemento_gasto).'
FROM con_comprobanteoperacion co
JOIN con_pase p ON p.idcomprobante = co.idcomprobante
JOIN con_cuenta c ON c.idcuenta = p.idcuenta
WHERE co.idcomprobante IN (SELECT idcomprobante FROM #V)
  AND EXISTS (SELECT 1 FROM con_registroanexo ra
              JOIN cos_pasecentro pc ON pc.idregistro = ra.idregistro
              WHERE ra.idpase = p.idpase)
  AND (SELECT COUNT(*) FROM cos_pasesubelemento psx WHERE psx.idpase = p.idpase) <> 1
UNION ALL
SELECT 'Pase con subelemento sin centro', co.numero,
       'Pase ' + CAST(p.idpase AS varchar(10)) + ' cuenta ' + c.clave
       + ': el gasto no se exporta (no hay centro).'
FROM con_comprobanteoperacion co
JOIN con_pase p ON p.idcomprobante = co.idcomprobante
JOIN con_cuenta c ON c.idcuenta = p.idcuenta
WHERE co.idcomprobante IN (SELECT idcomprobante FROM #V)
  AND EXISTS (SELECT 1 FROM cos_pasesubelemento pse WHERE pse.idpase = p.idpase)
  AND NOT EXISTS (SELECT 1 FROM con_registroanexo ra
                  JOIN cos_pasecentro pc ON pc.idregistro = ra.idregistro
                  WHERE ra.idpase = p.idpase)
UNION ALL
SELECT 'Comprobante sin pases', v.numero,
       'El comprobante no tiene pases; el XML sale con <pases> vacío.'
FROM #V v
WHERE NOT EXISTS (SELECT 1 FROM con_pase p WHERE p.idcomprobante = v.idcomprobante);

DROP TABLE #V;
DROP TABLE #P;
