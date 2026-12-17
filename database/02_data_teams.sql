/* ==========================================================
   EPL_DB  |  Data File : 02_data_teams.sql
   Part    : Teams & Users
   Tables  : Stadium, Team, Users
   Rules   : IDs from IDs.md  |  text as N'...'  |  dates 'YYYY-MM-DD'
             Premier League stats only  |  NULL for unknown values
   ========================================================== */
USE EPL_DB;
GO

-- ===================== Part A: Data =====================
-- Stadium (Stadium_ID, Stadium_Name, City, Capacity)          -- 20 rows, Stadium_ID = Team_ID
-- INSERT INTO Stadium (Stadium_ID, Stadium_Name, City, Capacity) VALUES
-- (1, N'Emirates Stadium', N'London', 60704),
-- ...;
-- GO

-- Team (Team_ID, Team_Name, City, Founded_Year, Club_Logo_URL, Stadium_ID, Current_Manager_ID)
-- 20 rows. Current_Manager_ID = NULL (filled later in 03_data_managers.sql)
-- INSERT INTO Team (Team_ID, Team_Name, City, Founded_Year, Club_Logo_URL, Stadium_ID, Current_Manager_ID) VALUES
-- (1, N'Arsenal', N'London', 1886, NULL, 1, NULL),
-- ...;
-- GO

-- Users (Username, Email, Password, Role, Registration_Date, Favorite_Team_ID)
-- 15 rows (2 Admin). Do NOT insert User_ID (IDENTITY).
-- Leave Role and Registration_Date out in 3 rows to show the DEFAULT values.
-- INSERT INTO Users (Username, Email, Password, Role, Registration_Date, Favorite_Team_ID) VALUES
-- (N'admin1', N'admin1@epl.com', N'pass123', N'Admin', '2026-10-01', 1),
-- ...;
-- INSERT INTO Users (Username, Email, Password, Favorite_Team_ID) VALUES
-- (N'newfan1', N'newfan1@mail.com', N'pass123', 12);
-- GO

-- ===================== Part B: View =====================
-- Write your view below. Keep GO before and after it.
--
-- CREATE VIEW vw_Team_Info AS
-- SELECT ...
-- GO

PRINT '02_data_teams.sql : done';
GO
