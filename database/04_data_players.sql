/* ==========================================================
   EPL_DB  |  Data File : 04_data_players.sql
   Part    : Players
   Tables  : Player
   Rules   : IDs from IDs.md  |  text as '...' (no N, no accents)  |  dates 'YYYY-MM-DD'
             Premier League stats only  |  NULL for unknown values
   ========================================================== */
USE EPL_DB;
GO

-- ===================== Part A: Data =====================
-- Player (Player_ID, First_Name, Last_Name, Nationality, Position, Birth_Date, Market_Value,
--         Total_Matches_Played, Total_Career_Goals, Total_Career_Assists, Image_URL, Current_Team_ID)
-- 50 rows (IDs 1-50). Position: Goalkeeper / Defender / Midfielder / Forward
-- Market_Value in million EUR (NULL for retired). Current_Team_ID: 1-20 or NULL.
-- INSERT INTO Player (Player_ID, First_Name, Last_Name, Nationality, Position, Birth_Date, Market_Value,
--                     Total_Matches_Played, Total_Career_Goals, Total_Career_Assists, Image_URL, Current_Team_ID) VALUES
-- (1, 'Alan', 'Shearer', 'England', 'Forward', '1970-08-13', NULL, ..., ..., ..., NULL, NULL),
-- ...;
-- GO

-- ===================== Part B: View =====================
-- Write your view below. Keep GO before and after it.
--
-- CREATE VIEW vw_Player_Details AS
-- SELECT ...
-- GO

PRINT '04_data_players.sql : done';
GO
