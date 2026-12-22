/* ==========================================================
   EPL_DB  |  Data File : 07_data_trophies.sql
   Member  : 6 (Club Trophies)
   Part    : Club Trophies
   Tables  : Trophy, Wins_Trophy, Wins_Trophy_Years
   Rules   : IDs from IDs.md  |  text as '...' (no N, no accents)  |  dates 'YYYY-MM-DD'
             Premier League stats only  |  NULL for unknown values
   Scope   : Premier League + all UEFA trophies (English winners) from 1993;
             FA Cup, EFL Cup, Community Shield, EFL Championship from 2015.
             Only our 20 clubs. Number_Of_Titles = number of rows in Wins_Trophy_Years.
   Sources : Wikipedia / premierleague.com / uefa.com / thefa.com (checked Dec 2026)
   ========================================================== */
USE EPL_DB;
GO

-- ===================== Part A: Data =====================
-- Trophy: fixed 10 rows (grading needs 10+ rows in every table)
INSERT INTO Trophy (Trophy_ID, Trophy_Name, Category) VALUES
(1, 'Premier League', 'League'),
(2, 'FA Cup', 'Domestic Cup'),
(3, 'EFL Cup', 'Domestic Cup'),
(4, 'Community Shield', 'Super Cup'),
(5, 'UEFA Champions League', 'European'),
(6, 'UEFA Europa League', 'European'),
(7, 'UEFA Super Cup', 'Super Cup'),
(8, 'UEFA Conference League', 'European'),
(9, 'UEFA Cup Winners'' Cup', 'European'),
(10, 'EFL Championship', 'League');
GO

-- Wins_Trophy (Team_ID, Trophy_ID, Number_Of_Titles): 48 rows
-- Number_Of_Titles = number of years in Wins_Trophy_Years for the same (Team_ID, Trophy_ID)
INSERT INTO Wins_Trophy (Team_ID, Trophy_ID, Number_Of_Titles) VALUES
(1, 1, 4),
(3, 1, 1),
(6, 1, 5),
(11, 1, 1),
(12, 1, 2),
(13, 1, 8),
(14, 1, 13),
(1, 2, 3),
(6, 2, 1),
(7, 2, 1),
(11, 2, 1),
(12, 2, 1),
(13, 2, 3),
(14, 2, 2),
(6, 3, 1),
(12, 3, 2),
(13, 3, 6),
(14, 3, 2),
(15, 3, 1),
(1, 4, 5),
(7, 4, 1),
(11, 4, 1),
(12, 4, 1),
(13, 4, 3),
(14, 4, 1),
(6, 5, 2),
(12, 5, 2),
(13, 5, 1),
(14, 5, 2),
(2, 6, 1),
(6, 6, 2),
(12, 6, 1),
(14, 6, 1),
(18, 6, 1),
(6, 7, 2),
(12, 7, 3),
(13, 7, 1),
(6, 8, 1),
(7, 8, 1),
(19, 8, 1),
(1, 9, 1),
(6, 9, 1),
(4, 10, 1),
(9, 10, 1),
(10, 10, 2),
(11, 10, 1),
(15, 10, 1),
(20, 10, 1);
GO

-- Wins_Trophy_Years (Team_ID, Trophy_ID, Year_Won): 101 rows
-- Year_Won = year the season ended (2015/16 -> 2016)
INSERT INTO Wins_Trophy_Years (Team_ID, Trophy_ID, Year_Won) VALUES
-- Premier League 1993-2026 (Year_Won = year the season ended)
(1, 1, 1998),
(1, 1, 2002),
(1, 1, 2004),
(1, 1, 2026),
(3, 1, 1995),
(6, 1, 2005),
(6, 1, 2006),
(6, 1, 2010),
(6, 1, 2015),
(6, 1, 2017),
(11, 1, 2016),
(12, 1, 2020),
(12, 1, 2025),
(13, 1, 2012),
(13, 1, 2014),
(13, 1, 2018),
(13, 1, 2019),
(13, 1, 2021),
(13, 1, 2022),
(13, 1, 2023),
(13, 1, 2024),
(14, 1, 1993),
(14, 1, 1994),
(14, 1, 1996),
(14, 1, 1997),
(14, 1, 1999),
(14, 1, 2000),
(14, 1, 2001),
(14, 1, 2003),
(14, 1, 2007),
(14, 1, 2008),
(14, 1, 2009),
(14, 1, 2011),
(14, 1, 2013);
GO

INSERT INTO Wins_Trophy_Years (Team_ID, Trophy_ID, Year_Won) VALUES
-- FA Cup 2015-2026 (year the final was played)
(1, 2, 2015),
(1, 2, 2017),
(1, 2, 2020),
(6, 2, 2018),
(7, 2, 2025),
(11, 2, 2021),
(12, 2, 2022),
(13, 2, 2019),
(13, 2, 2023),
(13, 2, 2026),
(14, 2, 2016),
(14, 2, 2024);
GO

INSERT INTO Wins_Trophy_Years (Team_ID, Trophy_ID, Year_Won) VALUES
-- EFL Cup 2015-2026 (year the final was played)
(6, 3, 2015),
(12, 3, 2022),
(12, 3, 2024),
(13, 3, 2016),
(13, 3, 2018),
(13, 3, 2019),
(13, 3, 2020),
(13, 3, 2021),
(13, 3, 2026),
(14, 3, 2017),
(14, 3, 2023),
(15, 3, 2025);
GO

INSERT INTO Wins_Trophy_Years (Team_ID, Trophy_ID, Year_Won) VALUES
-- Community Shield 2015-2026 (calendar year the match was played, as on Wikipedia)
(1, 4, 2015),
(1, 4, 2017),
(1, 4, 2020),
(1, 4, 2023),
(1, 4, 2026),
(7, 4, 2025),
(11, 4, 2021),
(12, 4, 2022),
(13, 4, 2018),
(13, 4, 2019),
(13, 4, 2024),
(14, 4, 2016);
GO

INSERT INTO Wins_Trophy_Years (Team_ID, Trophy_ID, Year_Won) VALUES
-- UEFA Champions League, English winners from 1993 (year the season ended)
(6, 5, 2012),
(6, 5, 2021),
(12, 5, 2005),
(12, 5, 2019),
(13, 5, 2023),
(14, 5, 1999),
(14, 5, 2008);
GO

INSERT INTO Wins_Trophy_Years (Team_ID, Trophy_ID, Year_Won) VALUES
-- UEFA Europa League (UEFA Cup before 2009), English winners from 1993
(2, 6, 2026),
(6, 6, 2013),
(6, 6, 2019),
(12, 6, 2001),
(14, 6, 2017),
(18, 6, 2025);
GO

INSERT INTO Wins_Trophy_Years (Team_ID, Trophy_ID, Year_Won) VALUES
-- UEFA Super Cup, English winners from 1993 (calendar year of the match)
(6, 7, 1998),
(6, 7, 2021),
(12, 7, 2001),
(12, 7, 2005),
(12, 7, 2019),
(13, 7, 2023);
GO

INSERT INTO Wins_Trophy_Years (Team_ID, Trophy_ID, Year_Won) VALUES
-- UEFA Conference League (since 2021/22)
(6, 8, 2025),
(7, 8, 2026),
(19, 8, 2023);
GO

INSERT INTO Wins_Trophy_Years (Team_ID, Trophy_ID, Year_Won) VALUES
-- UEFA Cup Winners' Cup (last played 1999)
(1, 9, 1994),
(6, 9, 1998);
GO

INSERT INTO Wins_Trophy_Years (Team_ID, Trophy_ID, Year_Won) VALUES
-- EFL Championship 2015-2026 (only our 20 clubs)
(4, 10, 2015),
(9, 10, 2022),
(10, 10, 2020),
(10, 10, 2025),
(11, 10, 2024),
(15, 10, 2017),
(20, 10, 2018);
GO

-- ===================== Part B: View =====================
-- Total_Titles (derived attribute of Team) = sum of Number_Of_Titles over all trophies.
-- LEFT JOIN keeps clubs with no trophies (they get 0 through ISNULL).
GO
CREATE VIEW vw_Team_Total_Titles AS
SELECT
    T.Team_ID,
    T.Team_Name,
    ISNULL(SUM(WT.Number_Of_Titles), 0) AS Total_Titles
FROM Team AS T
LEFT JOIN Wins_Trophy AS WT
    ON T.Team_ID = WT.Team_ID
GROUP BY T.Team_ID, T.Team_Name;
GO

PRINT '07_data_trophies.sql : done';
GO
