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
-- Trophy: fixed 10 rows (copy as is) -- grading needs 10+ rows in every table
-- INSERT INTO Trophy (Trophy_ID, Trophy_Name, Category) VALUES
-- (1, 'Premier League',        'League'),
-- (2, 'FA Cup',                'Domestic Cup'),
-- (3, 'EFL Cup',               'Domestic Cup'),
-- (4, 'Community Shield',      'Super Cup'),
-- (5, 'UEFA Champions League', 'European'),
-- (6, 'UEFA Europa League',    'European'),
-- (7, 'UEFA Super Cup',        'Super Cup'),
-- (8, 'UEFA Conference League','European'),
-- (9, 'UEFA Cup Winners'' Cup', 'European'),
-- (10, 'EFL Championship',     'League');
-- GO

-- Wins_Trophy (Team_ID, Trophy_ID, Number_Of_Titles)
-- Wins_Trophy_Years (Team_ID, Trophy_ID, Year_Won)             -- 70+ rows
-- Scope: Premier League + all UEFA trophies (English winners) from 1993;
--        FA Cup, EFL Cup, Community Shield, EFL Championship from 2015. Only our 20 clubs.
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
