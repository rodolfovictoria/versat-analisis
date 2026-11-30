/* =====================================================================
   Descifrador de objetos WITH ENCRYPTION — SQL Server
   Proyecto VERSAT · 2026-10-23
   ---------------------------------------------------------------------
   Para qué sirve:
     Recupera el código fuente (texto plano) de procedimientos,
     vistas, funciones y triggers creados con WITH ENCRYPTION,
     como los del ERP Versat-Sarasola.

   Cómo funciona (mecanismo documentado):
     SQL Server "cifra" con RC4 usando una clave derivada de valores
     públicos del propio servidor:
         clave = SHA1(family_guid + object_id + subobjid)
     Con la clave se revierte el RC4 sobre el binario guardado en
     sys.sysobjvalues. No se modifica ningún objeto de la BD.

   REQUISITOS (léeme primero):
     1. Conexión DAC (Dedicated Admin Connection) como sysadmin.
        En SSMS: en "Nombre del servidor" escribe  ADMIN:TU_SERVIDOR
        (con el prefijo ADMIN:). También vale:  sqlcmd -A -S TU_SERVIDOR
        La DAC normalmente solo funciona DESDE el propio servidor.
     2. Ventana de consulta con contexto en la base de datos (USE [RYV]).
     3. No cifra/descifra nada en el servidor: solo LEE. Aun así,
        trabaja primero sobre una COPIA de la BD si puedes.
     4. Este script NO se probó contra tu servidor: pruébalo primero
        con UN procedimiento y verifica que el texto salga legible.

   USO:
     -- Descifrar un objeto:
     EXEC dbo.sp_versat_decrypt @ObjectName = 'dbo.con_comprobante_asentar';
     -- Descifrar TODOS los objetos cifrados de la BD (ver Parte 3 abajo).
   ===================================================================== */

USE [RYV];
GO

/* ==================== Parte 1: RC4 en T-SQL puro ==================== */
CREATE OR ALTER FUNCTION dbo.fn_versat_rc4
(
    @key  VARBINARY(256),
    @data VARBINARY(MAX)
)
RETURNS VARBINARY(MAX)
AS
BEGIN
    DECLARE @S TABLE (idx INT PRIMARY KEY, val INT);
    DECLARE @i INT = 0;
    WHILE @i < 256
    BEGIN
        INSERT INTO @S (idx, val) VALUES (@i, @i);
        SET @i += 1;
    END;

    /* KSA */
    DECLARE @j INT = 0, @si INT, @sj INT, @kb INT;
    SET @i = 0;
    WHILE @i < 256
    BEGIN
        SELECT @si = val FROM @S WHERE idx = @i;
        SET @kb = CAST(SUBSTRING(@key, (@i % DATALENGTH(@key)) + 1, 1) AS INT);
        SET @j = (@j + @si + @kb) % 256;
        SELECT @sj = val FROM @S WHERE idx = @j;
        UPDATE @S SET val = @sj WHERE idx = @i;
        UPDATE @S SET val = @si WHERE idx = @j;
        SET @i += 1;
    END;

    /* PRGA */
    DECLARE @out VARBINARY(MAX) = 0x;
    DECLARE @n INT = DATALENGTH(@data), @p INT = 1, @k INT, @cb INT;
    SET @i = 0; SET @j = 0;
    WHILE @p <= @n
    BEGIN
        SET @i = (@i + 1) % 256;
        SELECT @si = val FROM @S WHERE idx = @i;
        SET @j = (@j + @si) % 256;
        SELECT @sj = val FROM @S WHERE idx = @j;
        UPDATE @S SET val = @sj WHERE idx = @i;
        UPDATE @S SET val = @si WHERE idx = @j;
        SELECT @k = val FROM @S WHERE idx = (@si + @sj) % 256;
        SET @cb = CAST(SUBSTRING(@data, @p, 1) AS INT);
        SET @out += CAST(@cb ^ @k AS BINARY(1));
        SET @p += 1;
    END;
    RETURN @out;
END;
GO

/* ============ Parte 2: descifra UN objeto por su nombre ============ */
CREATE OR ALTER PROCEDURE dbo.sp_versat_decrypt
    @ObjectName SYSNAME      -- p.ej. 'dbo.con_comprobante_asentar'
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @objid INT = OBJECT_ID(@ObjectName);
    IF @objid IS NULL
    BEGIN
        PRINT 'Objeto no encontrado: ' + @ObjectName;
        RETURN;
    END;

    /* sys.sysobjvalues solo es visible por DAC */
    DECLARE @family_guid BINARY(16), @enc VARBINARY(MAX), @sub SMALLINT;
    SELECT @family_guid = CONVERT(BINARY(16), DRS.family_guid)
    FROM sys.database_recovery_status AS DRS
    WHERE DRS.database_id = DB_ID();

    SELECT TOP (1)
           @enc = SOV.imageval,
           @sub = SOV.subobjid
    FROM sys.sysobjvalues AS SOV
    WHERE SOV.objid = @objid
      AND SOV.valclass = 1;

    IF @enc IS NULL
    BEGIN
        PRINT 'Sin imageval para ' + @ObjectName
            + ' (¿no está cifrado? ¿la conexión no es DAC?).';
        RETURN;
    END;

    /* Clave RC4 = SHA1(family_guid + object_id LE + subobjid LE) */
    DECLARE @b_objid BINARY(4) = CONVERT(BINARY(4), REVERSE(CONVERT(BINARY(4), @objid)));
    DECLARE @b_sub   BINARY(2) = CONVERT(BINARY(2), REVERSE(CONVERT(BINARY(2), @sub)));
    DECLARE @rc4key VARBINARY(20) =
        HASHBYTES('SHA1', @family_guid + @b_objid + @b_sub);

    DECLARE @plain VARBINARY(MAX) = dbo.fn_versat_rc4(@rc4key, @enc);

    SELECT @ObjectName AS objeto,
           CONVERT(NVARCHAR(MAX), @plain) AS definicion_descifrada;
END;
GO

/* =====================================================================
   Parte 3 (opcional): descifrar TODOS los objetos cifrados de la BD
   ---------------------------------------------------------------------
   Descomenta y ejecuta por DAC. Guarda el resultado en una tabla
   temporal para revisarlo con calma. OJO: puede tardar varios minutos
   porque el RC4 en T-SQL va byte por byte.
   ===================================================================== */
/*
USE [RYV];
GO
IF OBJECT_ID('tempdb..##versat_decrypted') IS NOT NULL
    DROP TABLE ##versat_decrypted;
CREATE TABLE ##versat_decrypted
(
    objeto     SYSNAME,
    definicion NVARCHAR(MAX)
);

DECLARE @name SYSNAME;
DECLARE cur CURSOR LOCAL FAST_FORWARD FOR
    SELECT QUOTENAME(SCHEMA_NAME(o.schema_id)) + '.' + QUOTENAME(o.name)
    FROM sys.objects AS o
    JOIN sys.sql_modules AS m ON m.object_id = o.object_id
    WHERE m.definition IS NULL                 -- cifrados no muestran definición
      AND o.type IN ('P', 'V', 'FN', 'IF', 'TF', 'TR');

OPEN cur;
FETCH NEXT FROM cur INTO @name;
WHILE @@FETCH_STATUS = 0
BEGIN
    BEGIN TRY
        INSERT INTO ##versat_decrypted (objeto, definicion)
        EXEC dbo.sp_versat_decrypt @ObjectName = @name;
    END TRY
    BEGIN CATCH
        INSERT INTO ##versat_decrypted (objeto, definicion)
        VALUES (@name, N'*** ERROR: ' + ERROR_MESSAGE());
    END CATCH;
    FETCH NEXT FROM cur INTO @name;
END;
CLOSE cur;
DEALLOCATE cur;

SELECT objeto,
       LEFT(definicion, 120) AS inicio
FROM ##versat_decrypted;
-- Para ver uno completo:
-- SELECT definicion FROM ##versat_decrypted WHERE objeto = '[dbo].[mi_proc]';
*/
