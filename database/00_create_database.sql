/* ==========================================================
   EPL_DB  |  00_create_database.sql
   Owner   : Team Lead
   Purpose : Drop EPL_DB if it exists, then create it from scratch
   ========================================================== */
USE master;
GO

IF DB_ID('EPL_DB') IS NOT NULL
BEGIN
    ALTER DATABASE EPL_DB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE EPL_DB;
END
GO

CREATE DATABASE EPL_DB;
GO

PRINT '00_create_database.sql : EPL_DB created';
GO
