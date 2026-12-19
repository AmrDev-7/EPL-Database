/* ==========================================================
   EPL_DB  |  Data File : 02_data_teams.sql
   Part    : Teams & Users
   Tables  : Stadium, Team, Users
   Rules   : IDs from IDs.md  |  text as N'...'  |  dates 'YYYY-MM-DD'
             Premier League stats only  |  NULL for unknown values
   ========================================================== */
USE EPL_DB;
GO


INSERT INTO Stadium (Stadium_ID, Stadium_Name, City, Capacity) VALUES
(1,  N'Emirates Stadium',          N'London',        60704),
(2,  N'Villa Park',                N'Birmingham',    42785),
(3,  N'Ewood Park',                N'Blackburn',     31367),
(4,  N'Vitality Stadium',          N'Bournemouth',   11307),
(5,  N'American Express Stadium',  N'Brighton',      31876),
(6,  N'Stamford Bridge',           N'London',        40173),
(7,  N'Selhurst Park',             N'London',        25486),
(8,  N'Hill Dickinson Stadium',    N'Liverpool',     52888),
(9,  N'Craven Cottage',            N'London',        29589),
(10, N'Elland Road',               N'Leeds',         37792),
(11, N'King Power Stadium',        N'Leicester',     32261),
(12, N'Anfield',                   N'Liverpool',     61276),
(13, N'Etihad Stadium',            N'Manchester',    61470),
(14, N'Old Trafford',              N'Manchester',    74158),
(15, N'St James'' Park',           N'Newcastle',     52405),
(16, N'City Ground',               N'Nottingham',    30404),
(17, N'St Mary''s Stadium',        N'Southampton',   32384),
(18, N'Tottenham Hotspur Stadium', N'London',        62850),
(19, N'London Stadium',            N'London',        62500),
(20, N'Molineux Stadium',          N'Wolverhampton', 31750);
GO

-- ===== Team: 20 rows (Current_Manager_ID filled later by 03_data_managers.sql) =====
INSERT INTO Team (Team_ID, Team_Name, City, Founded_Year, Club_Logo_URL, Stadium_ID, Current_Manager_ID) VALUES
(1,  N'Arsenal',                 N'London',        1886, NULL, 1,  NULL),
(2,  N'Aston Villa',             N'Birmingham',    1874, NULL, 2,  NULL),
(3,  N'Blackburn Rovers',        N'Blackburn',     1875, NULL, 3,  NULL),
(4,  N'AFC Bournemouth',         N'Bournemouth',   1899, NULL, 4,  NULL),
(5,  N'Brighton & Hove Albion',  N'Brighton',      1901, NULL, 5,  NULL),
(6,  N'Chelsea',                 N'London',        1905, NULL, 6,  NULL),
(7,  N'Crystal Palace',          N'London',        1905, NULL, 7,  NULL),
(8,  N'Everton',                 N'Liverpool',     1878, NULL, 8,  NULL),
(9,  N'Fulham',                  N'London',        1879, NULL, 9,  NULL),
(10, N'Leeds United',            N'Leeds',         1919, NULL, 10, NULL),
(11, N'Leicester City',          N'Leicester',     1884, NULL, 11, NULL),
(12, N'Liverpool',               N'Liverpool',     1892, NULL, 12, NULL),
(13, N'Manchester City',         N'Manchester',    1880, NULL, 13, NULL),
(14, N'Manchester United',       N'Manchester',    1878, NULL, 14, NULL),
(15, N'Newcastle United',        N'Newcastle',     1892, NULL, 15, NULL),
(16, N'Nottingham Forest',       N'Nottingham',    1865, NULL, 16, NULL),
(17, N'Southampton',             N'Southampton',   1885, NULL, 17, NULL),
(18, N'Tottenham Hotspur',       N'London',        1882, NULL, 18, NULL),
(19, N'West Ham United',         N'London',        1895, NULL, 19, NULL),
(20, N'Wolverhampton Wanderers', N'Wolverhampton', 1877, NULL, 20, NULL);
GO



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
