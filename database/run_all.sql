/* ==========================================================
   EPL_DB  |  run_all.sql   --  builds the whole database
   HOW TO RUN (SSMS):
     1) Query menu  ->  SQLCMD Mode   (must be ON)
     2) Press F5
   The path below must match where you cloned the repository.
   ========================================================== */
:setvar path "C:\EPL\EPL-Database\database"
:on error exit

:r $(path)\00_create_database.sql
:r $(path)\01_schema.sql
:r $(path)\02_data_teams.sql
:r $(path)\03_data_managers.sql
:r $(path)\04_data_players.sql
:r $(path)\05_data_played_for.sql
:r $(path)\06_data_awards.sql
:r $(path)\07_data_trophies.sql

PRINT '==========================================';
PRINT ' EPL_DB built successfully';
PRINT '==========================================';
GO
