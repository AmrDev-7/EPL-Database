/* ==========================================================
   EPL_DB  |  Data File : 06_data_awards.sql
   Part    : Player Awards
   Tables  : Player_Award, Wins_Award, Wins_Award_Years
   Rules   : IDs from IDs.md  |  text as '...' (no N, no accents)  |  dates 'YYYY-MM-DD'
             Premier League stats only  |  NULL for unknown values
   ========================================================== */
USE EPL_DB;
GO

-- ===================== Part A: Data =====================
-- Player_Award: fixed 10 rows (copy as is) -- grading needs 10+ rows in every table
-- INSERT INTO Player_Award (Award_ID, Award_Name, Award_Type) VALUES
-- (1, 'Golden Boot',                'Scoring'),
-- (2, 'Player of the Season',       'Overall'),
-- (3, 'Playmaker of the Season',    'Playmaking'),
-- (4, 'Golden Glove',               'Goalkeeping'),
-- (5, 'Young Player of the Season', 'Young Player'),
-- (6, 'Goal of the Season',         'Scoring'),
-- (7, 'PFA Players'' Player of the Year', 'Overall'),
-- (8, 'PFA Young Player of the Year',    'Young Player'),
-- (9, 'FWA Footballer of the Year',      'Overall'),
-- (10, 'Save of the Season',            'Goalkeeping');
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
