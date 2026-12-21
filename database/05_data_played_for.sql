/* ==========================================================
   EPL_DB  |  Data File : 05_data_played_for.sql
   Part    : Player Career
   Tables  : Played_For
   Rules   : IDs from IDs.md  |  text as '...' (no N, no accents)  |  dates 'YYYY-MM-DD'
             Premier League stats only  |  NULL for unknown values
   Notes   : - Only spells at our 20 clubs are stored, so the sum of a player's rows
               can be less than Player.Total_Career_* (other clubs are not in the DB).
             - End_Date = NULL means the player is still at that club
               (must match Player.Current_Team_ID).
             - A player who returned to the same club has 2 rows with different Start_Date.
             - Rows marked VERIFY: numbers to double-check on Wikipedia / premierleague.com.
   ========================================================== */
USE EPL_DB;
GO

-- ===================== Part A: Data =====================
-- Players 1-50 (110 rows)
INSERT INTO Played_For (Player_ID, Team_ID, Start_Date, End_Date,
                        Matches_Played_With_Team, Goals_With_Team, Assists_With_Team) VALUES
(1, 3, '1992-07-27', '1996-07-30', 138, 112, 30),   -- Shearer - Blackburn | VERIFY assists split
(1, 15, '1996-07-30', '2006-05-31', 303, 148, 34),  -- Shearer - Newcastle
(2, 18, '2009-07-01', '2023-08-12', 317, 213, 46),  -- Kane - Tottenham
(3, 8, '2002-07-01', '2004-08-31', 67, 15, 6),      -- Rooney - Everton (1st spell) | VERIFY assists
(3, 14, '2004-08-31', '2017-07-09', 393, 183, 93),  -- Rooney - Man Utd
(3, 8, '2017-07-09', '2018-06-28', 31, 10, 4),      -- Rooney - Everton (2nd spell)
(4, 15, '1993-03-12', '1995-01-10', 58, 43, 12),    -- Cole - Newcastle | VERIFY assists split
(4, 14, '1995-01-10', '2001-12-29', 195, 93, 41),   -- Cole - Man Utd
(4, 3, '2001-12-29', '2004-07-01', 83, 27, 10),     -- Cole - Blackburn
(4, 9, '2004-07-01', '2005-07-01', 31, 12, 5),      -- Cole - Fulham
(4, 13, '2005-07-01', '2006-08-31', 22, 9, 2),      -- Cole - Man City
(5, 13, '2011-07-28', '2021-06-30', 275, 184, 47),  -- Aguero - Man City
(6, 19, '1994-07-01', '2001-06-14', 148, 24, 9),    -- Lampard - West Ham | VERIFY assists split
(6, 6, '2001-06-14', '2014-06-30', 429, 147, 88),   -- Lampard - Chelsea
(6, 13, '2014-08-01', '2015-06-30', 32, 6, 5),      -- Lampard - Man City
(7, 1, '1999-08-03', '2007-06-25', 254, 174, 74),   -- Henry - Arsenal (1st spell)
(7, 1, '2012-01-06', '2012-02-17', 4, 1, 0),        -- Henry - Arsenal (loan return)
(8, 12, '1992-07-01', '2001-11-27', 236, 121, 30),  -- Fowler - Liverpool (1st spell) | VERIFY
(8, 10, '2001-11-27', '2003-01-30', 30, 14, 3),     -- Fowler - Leeds
(8, 13, '2003-01-30', '2006-01-27', 80, 21, 5),     -- Fowler - Man City
(8, 12, '2006-01-27', '2007-06-30', 30, 7, 1),      -- Fowler - Liverpool (2nd spell)
(8, 3, '2008-10-01', '2008-12-31', 3, 0, 0),        -- Fowler - Blackburn
(9, 19, '1999-10-15', '2004-02-07', 62, 18, 5),     -- Defoe - West Ham | VERIFY all Defoe rows
(9, 18, '2004-02-07', '2008-01-31', 139, 43, 12),   -- Defoe - Tottenham (1st spell)
(9, 18, '2009-01-09', '2014-02-28', 137, 48, 9),    -- Defoe - Tottenham (2nd spell)
(9, 4, '2017-07-01', '2019-06-30', 30, 4, 1),       -- Defoe - Bournemouth
(10, 12, '1996-12-18', '2004-08-14', 216, 118, 24), -- Owen - Liverpool | VERIFY assists
(10, 15, '2005-08-31', '2009-07-02', 71, 26, 4),    -- Owen - Newcastle
(10, 14, '2009-07-03', '2012-06-30', 31, 5, 2),     -- Owen - Man Utd
(11, 15, '1995-06-07', '1997-08-05', 68, 41, 10),   -- Ferdinand - Newcastle | VERIFY all Ferdinand rows
(11, 18, '1997-08-05', '2003-01-31', 118, 33, 13),  -- Ferdinand - Tottenham
(11, 19, '2003-01-31', '2003-06-30', 14, 2, 1),     -- Ferdinand - West Ham
(11, 11, '2003-07-01', '2004-06-30', 29, 12, 3),    -- Ferdinand - Leicester
(12, 6, '2014-01-26', '2016-08-03', 13, 2, 1),      -- Salah - Chelsea
(12, 12, '2017-06-22', NULL, 315, 191, 93),         -- Salah - Liverpool (current) | VERIFY + Player.Current_Team_ID must be 12
(13, 16, '1991-07-01', '1992-08-28', 3, 1, 0),      -- Sheringham - Nottingham Forest | VERIFY all Sheringham rows
(13, 18, '1992-08-28', '1997-06-27', 166, 75, 30),  -- Sheringham - Tottenham (1st spell)
(13, 14, '1997-06-27', '2001-05-25', 104, 31, 20),  -- Sheringham - Man Utd
(13, 18, '2001-05-25', '2003-06-30', 70, 22, 13),   -- Sheringham - Tottenham (2nd spell)
(13, 19, '2004-07-01', '2007-06-30', 33, 8, 3),     -- Sheringham - West Ham
(14, 1, '2004-05-17', '2012-08-17', 194, 96, 40),   -- van Persie - Arsenal | VERIFY assists split
(14, 14, '2012-08-17', '2015-07-14', 86, 48, 13),   -- van Persie - Man Utd
(15, 11, '2012-05-18', '2025-06-30', 342, 145, 48), -- Vardy - Leicester
(16, 18, '2015-08-28', '2025-08-06', 333, 127, 71), -- Son - Tottenham
(17, 13, '2022-06-13', NULL, 148, 127, 24),         -- Haaland - Man City (current)
(18, 12, '2010-02-27', '2015-07-14', 95, 18, 15),   -- Sterling - Liverpool | VERIFY assists split
(18, 13, '2015-07-14', '2022-07-13', 225, 91, 43),  -- Sterling - Man City
(18, 6, '2022-07-13', '2024-08-30', 59, 14, 6),     -- Sterling - Chelsea
(18, 1, '2024-08-30', '2025-06-30', 17, 0, 1),      -- Sterling - Arsenal (loan)
(19, 6, '2004-07-20', '2012-06-30', 226, 100, 50),  -- Drogba - Chelsea (1st spell)
(19, 6, '2014-07-25', '2015-06-30', 28, 4, 5),      -- Drogba - Chelsea (2nd spell)
(20, 12, '1997-11-05', '2015-07-01', 504, 120, 92), -- Gerrard - Liverpool
(21, 14, '1990-12-01', '2014-06-30', 632, 109, 162),-- Giggs - Man Utd
(22, 14, '1993-07-29', '2011-05-31', 466, 102, 52), -- Scholes - Man Utd (1st spell)
(22, 14, '2012-01-08', '2013-06-30', 33, 5, 3),     -- Scholes - Man Utd (2nd spell)
(23, 6, '2012-01-31', '2014-01-18', 3, 0, 1),       -- De Bruyne - Chelsea
(23, 13, '2015-08-30', '2025-06-30', 285, 72, 118), -- De Bruyne - Man City
(24, 1, '2003-07-01', '2011-08-15', 212, 35, 70),   -- Fabregas - Arsenal | VERIFY assists split
(24, 6, '2014-06-12', '2019-01-11', 138, 15, 41),   -- Fabregas - Chelsea
(25, 14, '1992-01-23', '2003-07-01', 265, 62, 80),  -- Beckham - Man Utd
(26, 14, '2003-08-12', '2009-07-01', 196, 84, 32),  -- Ronaldo - Man Utd (1st spell)
(26, 14, '2021-08-31', '2022-11-22', 40, 19, 5),    -- Ronaldo - Man Utd (2nd spell)
(27, 1, '1995-06-20', '2006-06-30', 315, 87, 94),   -- Bergkamp - Arsenal
(28, 10, '1992-02-06', '1992-11-26', 13, 6, 6),     -- Cantona - Leeds
(28, 14, '1992-11-26', '1997-05-18', 143, 64, 50),  -- Cantona - Man Utd
(29, 1, '1996-08-14', '2005-07-14', 279, 29, 32),   -- Vieira - Arsenal
(29, 13, '2010-01-08', '2011-07-04', 28, 2, 2),     -- Vieira - Man City
(30, 6, '1998-07-01', '2017-06-30', 492, 41, 12),   -- Terry - Chelsea
(31, 19, '1995-07-01', '2000-11-26', 127, 2, 3),    -- Rio Ferdinand - West Ham
(31, 10, '2000-11-26', '2002-07-22', 54, 2, 1),     -- Rio Ferdinand - Leeds
(31, 14, '2002-07-22', '2014-06-30', 312, 7, 4),    -- Rio Ferdinand - Man Utd
(32, 17, '2015-09-01', '2018-01-01', 67, 4, 2),     -- van Dijk - Southampton
(32, 12, '2018-01-01', NULL, 286, 27, 6),           -- van Dijk - Liverpool (current)
(33, 1, '1999-07-01', '2006-08-31', 156, 8, 15),    -- Ashley Cole - Arsenal
(33, 6, '2006-08-31', '2014-06-30', 229, 7, 16),    -- Ashley Cole - Chelsea
(34, 6, '2004-07-01', '2015-06-29', 333, 0, 1),     -- Cech - Chelsea
(34, 1, '2015-06-29', '2019-06-30', 110, 0, 1),     -- Cech - Arsenal
(35, 14, '1991-08-06', '1999-06-30', 252, 0, 2),    -- Schmeichel - Man Utd
(35, 2, '2001-07-01', '2002-06-30', 29, 1, 1),      -- Schmeichel - Aston Villa
(35, 13, '2002-07-01', '2003-06-30', 29, 0, 0),     -- Schmeichel - Man City
(36, 14, '2011-07-01', '2023-06-30', 415, 0, 0),    -- de Gea - Man Utd
(37, 18, '2007-07-01', '2013-09-01', 146, 42, 20),  -- Bale - Tottenham
(37, 18, '2020-09-19', '2021-06-30', 20, 11, 2),    -- Bale - Tottenham (loan) | not counted in Player totals
(38, 12, '2011-01-31', '2014-07-11', 110, 69, 22),  -- Suarez - Liverpool
(39, 12, '2007-07-04', '2011-01-31', 102, 65, 17),  -- Torres - Liverpool | VERIFY assists split
(39, 6, '2011-01-31', '2015-01-01', 110, 20, 12),   -- Torres - Chelsea
(40, 1, '2018-07-01', NULL, 233, 63, 50),           -- Saka - Arsenal (current)
(41, 14, '2020-01-30', NULL, 244, 76, 76),          -- Bruno Fernandes - Man Utd (current)
(42, 11, '2014-01-11', '2018-07-10', 139, 39, 32),  -- Mahrez - Leicester
(42, 13, '2018-07-10', '2023-07-24', 145, 43, 29),  -- Mahrez - Man City
(43, 11, '2015-08-03', '2016-07-16', 37, 1, 3),     -- Kante - Leicester
(43, 6, '2016-07-16', '2023-06-30', 172, 11, 14),   -- Kante - Chelsea
(44, 6, '2012-06-04', '2019-06-07', 245, 85, 54),   -- Hazard - Chelsea
(45, 13, '2010-07-02', '2018-06-30', 230, 62, 32),  -- Yaya Toure - Man City
(46, 18, '2006-07-01', '2008-09-01', 70, 27, 15),   -- Berbatov - Tottenham | VERIFY assists split
(46, 14, '2008-09-01', '2012-08-31', 108, 48, 17),  -- Berbatov - Man Utd
(46, 9, '2012-08-31', '2014-01-31', 51, 19, 8),     -- Berbatov - Fulham
(47, 1, '1997-02-01', '1999-08-02', 65, 23, 9),     -- Anelka - Arsenal | VERIFY assists split
(47, 12, '2001-12-24', '2002-06-30', 20, 4, 3),     -- Anelka - Liverpool (loan)
(47, 13, '2002-07-01', '2005-01-31', 89, 37, 10),   -- Anelka - Man City
(47, 6, '2008-01-11', '2012-01-31', 125, 38, 20),   -- Anelka - Chelsea
(48, 6, '2011-08-18', '2013-09-02', 10, 0, 1),      -- Lukaku - Chelsea (1st spell) | VERIFY assists split
(48, 8, '2013-09-02', '2017-07-10', 141, 68, 21),   -- Lukaku - Everton (loan then permanent)
(48, 14, '2017-07-10', '2019-08-08', 66, 28, 9),    -- Lukaku - Man Utd
(48, 6, '2021-08-12', '2022-06-30', 26, 8, 0),      -- Lukaku - Chelsea (2nd spell)
(49, 18, '2007-06-29', '2009-08-12', 60, 18, 3),    -- Darren Bent - Tottenham | VERIFY all Bent rows
(49, 2, '2011-01-18', '2015-06-30', 61, 21, 3),     -- Darren Bent - Aston Villa
(49, 9, '2013-08-01', '2014-06-30', 24, 3, 0),      -- Darren Bent - Fulham (loan)
(50, 1, '1991-09-24', '1998-07-15', 191, 104, 20),  -- Ian Wright - Arsenal
(50, 19, '1998-07-15', '1999-06-30', 22, 9, 2);     -- Ian Wright - West Ham
GO

-- Players 51-60 (14 rows)
-- !! Keep this block commented until players 51-60 exist in 04_data_players.sql,
-- !! otherwise FK_PlayedFor_Player stops run_all.sql.
-- INSERT INTO Played_For (Player_ID, Team_ID, Start_Date, End_Date,
--                         Matches_Played_With_Team, Goals_With_Team, Assists_With_Team) VALUES
-- (51, 12, '2018-07-19', NULL, 250, 1, 3),            -- Alisson - Liverpool (current) | VERIFY
-- (52, 12, '2017-07-21', NULL, 260, 11, 65),          -- Robertson - Liverpool (current) | VERIFY
-- (53, 14, '2006-01-10', '2014-07-21', 273, 7, 25),   -- Evra - Man Utd | VERIFY
-- (53, 19, '2018-02-07', '2018-06-30', 5, 0, 0),      -- Evra - West Ham
-- (54, 8, '2007-08-07', '2020-06-30', 348, 32, 53),   -- Baines - Everton | VERIFY
-- (55, 13, '2008-08-22', '2019-06-30', 265, 18, 7),   -- Kompany - Man City | VERIFY
-- (56, 14, '2006-01-05', '2014-06-30', 211, 15, 5),   -- Vidic - Man Utd | VERIFY
-- (57, 12, '2016-07-01', '2025-06-01', 254, 18, 64),  -- Alexander-Arnold - Liverpool | VERIFY
-- (58, 14, '1992-07-01', '2011-02-02', 400, 5, 32),   -- Gary Neville - Man Utd | VERIFY
-- (59, 18, '2009-07-22', '2017-07-14', 183, 4, 20),   -- Walker - Tottenham | VERIFY all Walker rows
-- (59, 2, '2011-01-31', '2011-06-30', 15, 1, 2),      -- Walker - Aston Villa (loan)
-- (59, 13, '2017-07-14', '2025-01-24', 228, 3, 14),   -- Walker - Man City
-- (60, 13, '2008-08-31', '2017-07-01', 229, 9, 21),   -- Zabaleta - Man City | VERIFY
-- (60, 19, '2017-07-01', '2020-06-30', 85, 1, 4);     -- Zabaleta - West Ham
-- GO

-- ===================== Part B: View =====================
-- Number_Of_Teams_Played_For (derived attribute of Player) = how many of our clubs
-- the player played for, plus his goals for those clubs.
-- LEFT JOIN keeps players with no rows in Played_For (they get 0 teams).
CREATE VIEW vw_Player_Teams_Count AS
SELECT
    P.Player_ID,
    P.First_Name,
    P.Last_Name,
    COUNT(DISTINCT PF.Team_ID) AS Number_Of_Teams_Played_For,
    SUM(PF.Goals_With_Team)    AS Goals_For_Our_Clubs
FROM Player AS P
LEFT JOIN Played_For AS PF
    ON P.Player_ID = PF.Player_ID
GROUP BY P.Player_ID, P.First_Name, P.Last_Name;
GO

PRINT '05_data_played_for.sql : done';
GO
