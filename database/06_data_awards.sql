/* ==========================================================
   EPL_DB  |  Data File : 06_data_awards.sql
   Part    : Player Awards
   Tables  : Player_Award, Wins_Award, Wins_Award_Years
   Rules   : IDs from IDs.md  |  text as N'...'  |  dates 'YYYY-MM-DD'
             Premier League stats only  |  NULL for unknown values
   ========================================================== */
USE EPL_DB;
GO

-- ===================== Part A: Data =====================
-- Player_Award: fixed 6 rows (copy as is)
-- INSERT INTO Player_Award (Award_ID, Award_Name, Award_Type) VALUES
-- (1, N'Golden Boot',                N'Scoring'),
-- (2, N'Player of the Season',       N'Overall'),
-- (3, N'Playmaker of the Season',    N'Playmaking'),
-- (4, N'Golden Glove',               N'Goalkeeping'),
-- (5, N'Young Player of the Season', N'Young Player'),
-- (6, N'Goal of the Season',         N'Scoring');
-- GO

-- Wins_Award (Player_ID, Award_ID, Times_Won)                  -- 35+ rows
-- Wins_Award_Years (Player_ID, Award_ID, Year_Won)             -- one row per year
-- Times_Won MUST equal the number of years. Year_Won = year the season ended.
-- INSERT INTO Wins_Award (Player_ID, Award_ID, Times_Won) VALUES (12, 1, ...), ...;
-- INSERT INTO Wins_Award_Years (Player_ID, Award_ID, Year_Won) VALUES (12, 1, 2018), ...;
-- GO

-- ===================== Part B: View =====================
-- Write your view below. Keep GO before and after it.
--
-- CREATE VIEW vw_Player_Total_Awards AS
-- SELECT ...
-- GO

PRINT '06_data_awards.sql : done';
GO
