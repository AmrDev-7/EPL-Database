/* ==========================================================
   EPL_DB  |  Data File : 03_data_managers.sql
   Part    : Managers
   Tables  : Manager, Managed (+ UPDATE Team.Current_Manager_ID)
   Rules   : IDs from IDs.md  |  text as '...' (no N, no accents)  |  dates 'YYYY-MM-DD'
             Premier League stats only  |  NULL for unknown values
   ========================================================== */
USE EPL_DB;
GO

-- ===================== Part A: Data =====================
-- Manager (Manager_ID, First_Name, Last_Name, Nationality, Birth_Date,
--          Total_Matches_Managed, Total_Wins, Image_URL)               -- 20 rows (IDs 1-20)
-- INSERT INTO Manager (Manager_ID, First_Name, Last_Name, Nationality, Birth_Date,
--                      Total_Matches_Managed, Total_Wins, Image_URL) VALUES
-- (1, 'Alex', 'Ferguson', 'Scotland', '1941-12-31', ..., ..., NULL),
-- ...;
-- GO

-- Managed (Manager_ID, Team_ID, Start_Date, End_Date, Matches_Managed, Wins_With_Team)
-- 30+ rows. End_Date = NULL for the current spell. Only clubs in our 20 teams.
-- INSERT INTO Managed (Manager_ID, Team_ID, Start_Date, End_Date, Matches_Managed, Wins_With_Team) VALUES
-- (3, 6, '2004-06-02', '2007-09-20', ..., ...),   -- Mourinho, Chelsea (1st spell)
-- ...;
-- GO

-- Current manager of each team (one UPDATE per team, NULL if not sure)
-- UPDATE Team SET Current_Manager_ID = ... WHERE Team_ID = ...;
-- GO

-- ===================== Part B: View =====================
-- Write your view below. Keep GO before and after it.
--
-- CREATE VIEW vw_Manager_Details AS
-- SELECT ...
-- GO

PRINT '03_data_managers.sql : done';
GO
