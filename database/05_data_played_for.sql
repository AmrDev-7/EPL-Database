/* ==========================================================
   EPL_DB  |  Data File : 05_data_played_for.sql
   Part    : Player Career
   Tables  : Played_For
   Rules   : IDs from IDs.md  |  text as '...' (no N, no accents)  |  dates 'YYYY-MM-DD'
             Premier League stats only  |  NULL for unknown values
   ========================================================== */
USE EPL_DB;
GO

-- ===================== Part A: Data =====================
-- Played_For (Player_ID, Team_ID, Start_Date, End_Date,
--             Matches_Played_With_Team, Goals_With_Team, Assists_With_Team)
-- 90+ rows. End_Date = NULL for the current club (must match Player.Current_Team_ID).
-- A player who returned to the same club = 2 rows with different Start_Date.
-- INSERT INTO Played_For (Player_ID, Team_ID, Start_Date, End_Date,
--                         Matches_Played_With_Team, Goals_With_Team, Assists_With_Team) VALUES
-- (1, 3, '1992-07-01', '1996-06-30', ..., ..., ...),   -- Shearer, Blackburn
-- ...;
-- GO

-- ===================== Part B: View =====================
-- Write your view below. Keep GO before and after it.
--
-- CREATE VIEW vw_Player_Teams_Count AS
-- SELECT ...
-- GO

PRINT '05_data_played_for.sql : done';
GO
