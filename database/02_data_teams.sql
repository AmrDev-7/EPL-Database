/* ==========================================================
   EPL_DB  |  Data File : 02_data_teams.sql
   Part    : Teams & Users
   Tables  : Stadium, Team, Users
   Rules   : IDs from IDs.md  |  text as '...'  |  dates 'YYYY-MM-DD'
             Premier League stats only  |  NULL for unknown values
   ========================================================== */
USE EPL_DB;
GO


INSERT INTO Stadium (Stadium_ID, Stadium_Name, City, Capacity) VALUES
(1,  'Emirates Stadium',          'London',        60704),
(2,  'Villa Park',                'Birmingham',    42785),
(3,  'Ewood Park',                'Blackburn',     31367),
(4,  'Vitality Stadium',          'Bournemouth',   11307),
(5,  'American Express Stadium',  'Brighton',      31876),
(6,  'Stamford Bridge',           'London',        40173),
(7,  'Selhurst Park',             'London',        25486),
(8,  'Hill Dickinson Stadium',    'Liverpool',     52888),
(9,  'Craven Cottage',            'London',        29589),
(10, 'Elland Road',               'Leeds',         37792),
(11, 'King Power Stadium',        'Leicester',     32261),
(12, 'Anfield',                   'Liverpool',     61276),
(13, 'Etihad Stadium',            'Manchester',    61470),
(14, 'Old Trafford',              'Manchester',    74158),
(15, 'St James'' Park',           'Newcastle',     52405),
(16, 'City Ground',               'Nottingham',    30404),
(17, 'St Mary''s Stadium',        'Southampton',   32384),
(18, 'Tottenham Hotspur Stadium', 'London',        62850),
(19, 'London Stadium',            'London',        62500),
(20, 'Molineux Stadium',          'Wolverhampton', 31750);
GO

-- ===== Team: 20 rows (Current_Manager_ID filled later by 03_data_managers.sql) =====
INSERT INTO Team (Team_ID, Team_Name, City, Founded_Year, Club_Logo_URL, Stadium_ID, Current_Manager_ID) VALUES
(1,  'Arsenal',                 'London',        1886, NULL, 1,  NULL),
(2,  'Aston Villa',             'Birmingham',    1874, NULL, 2,  NULL),
(3,  'Blackburn Rovers',        'Blackburn',     1875, NULL, 3,  NULL),
(4,  'AFC Bournemouth',         'Bournemouth',   1899, NULL, 4,  NULL),
(5,  'Brighton & Hove Albion',  'Brighton',      1901, NULL, 5,  NULL),
(6,  'Chelsea',                 'London',        1905, NULL, 6,  NULL),
(7,  'Crystal Palace',          'London',        1905, NULL, 7,  NULL),
(8,  'Everton',                 'Liverpool',     1878, NULL, 8,  NULL),
(9,  'Fulham',                  'London',        1879, NULL, 9,  NULL),
(10, 'Leeds United',            'Leeds',         1919, NULL, 10, NULL),
(11, 'Leicester City',          'Leicester',     1884, NULL, 11, NULL),
(12, 'Liverpool',               'Liverpool',     1892, NULL, 12, NULL),
(13, 'Manchester City',         'Manchester',    1880, NULL, 13, NULL),
(14, 'Manchester United',       'Manchester',    1878, NULL, 14, NULL),
(15, 'Newcastle United',        'Newcastle',     1892, NULL, 15, NULL),
(16, 'Nottingham Forest',       'Nottingham',    1865, NULL, 16, NULL),
(17, 'Southampton',             'Southampton',   1885, NULL, 17, NULL),
(18, 'Tottenham Hotspur',       'London',        1882, NULL, 18, NULL),
(19, 'West Ham United',         'London',        1895, NULL, 19, NULL),
(20, 'Wolverhampton Wanderers', 'Wolverhampton', 1877, NULL, 20, NULL);
GO

-- ===== Users: 15 rows (User_ID is IDENTITY -> never inserted) =====
-- 12 users with all columns
INSERT INTO Users (Username, Email, Password, Role, Registration_Date, Favorite_Team_ID) VALUES
('admin_main',    'admin.main@epl.com',     'Admin@2026', 'Admin', '2026-09-01', 1),
('admin_backup',  'admin.backup@epl.com',   'Admin@2026', 'Admin', '2026-09-01', 12),
('kop_forever',   'kop.forever@mail.com',   'pass1234',   'Fan',   '2026-09-15', 12),
('gunner_ahmed',  'ahmed.gunner@mail.com',  'pass1234',   'Fan',   '2026-09-20', 1),
('red_devil_99',  'reddevil99@mail.com',    'pass1234',   'Fan',   '2026-10-02', 14),
('blue_moon',     'bluemoon@mail.com',      'pass1234',   'Fan',   '2026-10-05', 13),
('blues_fan',     'bluesfan@mail.com',      'pass1234',   'Fan',   '2026-10-11', 6),
('spurs_youssef', 'youssef.spurs@mail.com', 'pass1234',   'Fan',   '2026-10-18', 18),
('toon_army',     'toonarmy@mail.com',      'pass1234',   'Fan',   '2026-10-25', 15),
('mo_salah_fan',  'mosalah.fan@mail.com',   'pass1234',   'Fan',   '2026-11-03', 12),
('leeds_mot',     'leedsmot@mail.com',      'pass1234',   'Fan',   '2026-11-10', 10),
('saka_7',        'saka7@mail.com',         'pass1234',   'Fan',   '2026-11-22', 1);
GO

-- 3 users WITHOUT Role and Registration_Date -> DEFAULT gives 'Fan' and today's date
INSERT INTO Users (Username, Email, Password, Favorite_Team_ID) VALUES
('new_fan_1', 'newfan1@mail.com', 'pass1234', 14),
('new_fan_2', 'newfan2@mail.com', 'pass1234', 13),
('new_fan_3', 'newfan3@mail.com', 'pass1234', 9);
GO

-- Each team with its stadium details + club age (derived attribute)
CREATE VIEW vw_Team_Info AS
SELECT
    T.Team_ID,
    T.Team_Name,
    T.City                            AS Team_City,
    T.Founded_Year,
    YEAR(GETDATE()) - T.Founded_Year  AS Club_Age,
    S.Stadium_Name,
    S.City                            AS Stadium_City,
    S.Capacity
FROM Team AS T
INNER JOIN Stadium AS S
    ON T.Stadium_ID = S.Stadium_ID;
GO

PRINT '02_data_teams.sql : done';
GO
