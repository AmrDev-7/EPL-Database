/* ==========================================================
   EPL_DB  |  Data File : 07_data_trophies.sql
   Part    : Club Trophies
   Tables  : Trophy, Wins_Trophy, Wins_Trophy_Years
   Rules   : IDs from IDs.md  |  text as '...' (no N, no accents)  |  dates 'YYYY-MM-DD'
             Premier League stats only  |  NULL for unknown values
   ========================================================== */
USE EPL_DB;
GO

-- ===================== Part A: Data =====================
-- Trophy: fixed 5 rows (copy as is)
-- INSERT INTO Trophy (Trophy_ID, Trophy_Name, Category) VALUES
-- (1, 'Premier League',        'League'),
-- (2, 'FA Cup',                'Domestic Cup'),
-- (3, 'EFL Cup',               'Domestic Cup'),
-- (4, 'Community Shield',      'Super Cup'),
-- (5, 'UEFA Champions League', 'European');
-- GO

-- Wins_Trophy (Team_ID, Trophy_ID, Number_Of_Titles)
-- Wins_Trophy_Years (Team_ID, Trophy_ID, Year_Won)             -- 70+ rows
-- Scope: Premier League + Champions League from 1993; FA Cup, EFL Cup, Community Shield from 2015.
-- Number_Of_Titles MUST equal the number of years.
-- INSERT INTO Wins_Trophy (Team_ID, Trophy_ID, Number_Of_Titles) VALUES (11, 1, 1), ...;
-- INSERT INTO Wins_Trophy_Years (Team_ID, Trophy_ID, Year_Won) VALUES (11, 1, 2016), ...;
-- GO

-- ===================== Part B: View =====================
-- Write your view below. Keep GO before and after it.
--
-- CREATE VIEW vw_Team_Total_Titles AS
-- SELECT ...
-- GO

PRINT '07_data_trophies.sql : done';
GO
