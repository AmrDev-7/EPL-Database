USE EPL_DB;
GO

-- ============================================================
-- PART A: INSERT STATEMENTS
-- ============================================================

-- 1) Player_Award (6 fixed awards)
INSERT INTO Player_Award (Award_ID, Award_Name, Award_Type) VALUES
(1, 'Golden Boot', 'Scoring'),
(2, 'Player of the Season', 'Overall'),
(3, 'Playmaker of the Season', 'Playmaking'),
(4, 'Golden Glove', 'Goalkeeping'),
(5, 'Young Player of the Season', 'Young Player'),
(6, 'Goal of the Season', 'Scoring');
GO

-- 2) Wins_Award (35+ rows for our 50 players ONLY)
-- Award_ID: 1=Golden Boot, 2=POTS, 3=Playmaker, 4=Golden Glove, 5=YPOTS, 6=GOTS
INSERT INTO Wins_Award (Player_ID, Award_ID, Times_Won) VALUES
-- Golden Boot (Award_ID = 1)
(1, 1, 3),   -- Alan Shearer: 1995, 1996, 1997
(2, 1, 3),   -- Harry Kane: 2016, 2017, 2021
(4, 1, 1),   -- Andy Cole: 1994
(5, 1, 1),   -- Sergio Aguero: 2015
(7, 1, 4),   -- Thierry Henry: 2002, 2004, 2005, 2006
(10, 1, 2),  -- Michael Owen: 1998, 1999
(12, 1, 3),  -- Mohamed Salah: 2018, 2019, 2022 -- VERIFY 2025
(13, 1, 1),  -- Teddy Sheringham: 1993
(14, 1, 2),  -- Robin van Persie: 2012, 2013
(15, 1, 1),  -- Jamie Vardy: 2020
(16, 1, 1),  -- Son Heung-min: 2022
(17, 1, 2),  -- Erling Haaland: 2023, 2024
(19, 1, 2),  -- Didier Drogba: 2007, 2010
(26, 1, 1),  -- Cristiano Ronaldo: 2008
(38, 1, 1),  -- Luis Suarez: 2014
(46, 1, 1),  -- Dimitar Berbatov: 2011
(47, 1, 1),  -- Nicolas Anelka: 2009

-- Player of the Season (Award_ID = 2)
(1, 2, 1),   -- Alan Shearer: 1995
(3, 2, 1),   -- Wayne Rooney: 2010
(6, 2, 1),   -- Frank Lampard: 2005
(7, 2, 2),   -- Thierry Henry: 2004, 2006
(12, 2, 1),  -- Mohamed Salah: 2018 -- VERIFY 2025
(15, 2, 1),  -- Jamie Vardy: 2016
(17, 2, 1),  -- Erling Haaland: 2023
(23, 2, 2),  -- Kevin De Bruyne: 2020, 2022
(26, 2, 2),  -- Cristiano Ronaldo: 2007, 2008
(29, 2, 1),  -- Patrick Vieira: 2001
(32, 2, 1),  -- Virgil van Dijk: 2019
(35, 2, 1),  -- Peter Schmeichel: 1996
(37, 2, 1),  -- Gareth Bale: 2013
(38, 2, 1),  -- Luis Suarez: 2014
(43, 2, 1),  -- N'Golo Kante: 2017
(44, 2, 1),  -- Eden Hazard: 2015

-- Playmaker of the Season (Award_ID = 3)
(2, 3, 1),   -- Harry Kane: 2021
(12, 3, 1),  -- Mohamed Salah: 2022
(23, 3, 3),  -- Kevin De Bruyne: 2018, 2020, 2023
(44, 3, 1),  -- Eden Hazard: 2019

-- Golden Glove (Award_ID = 4)
(34, 4, 4),  -- Petr Cech: 2005, 2010, 2014, 2016
(36, 4, 2),  -- David de Gea: 2018, 2023

-- Young Player of the Season (Award_ID = 5)
(17, 5, 1),  -- Erling Haaland: 2023

-- Goal of the Season (Award_ID = 6)
(12, 6, 1),  -- Mohamed Salah: 2022
(16, 6, 1),  -- Son Heung-min: 2020
(44, 6, 1);  -- Eden Hazard: 2017 -- VERIFY
GO

-- 3) Wins_Award_Years (exact count MUST match Times_Won in Wins_Award)
INSERT INTO Wins_Award_Years (Player_ID, Award_ID, Year_Won) VALUES
-- Golden Boot
(1, 1, 1995), (1, 1, 1996), (1, 1, 1997),
(2, 1, 2016), (2, 1, 2017), (2, 1, 2021),
(4, 1, 1994),
(5, 1, 2015),
(7, 1, 2002), (7, 1, 2004), (7, 1, 2005), (7, 1, 2006),
(10, 1, 1998), (10, 1, 1999),
(12, 1, 2018), (12, 1, 2019), (12, 1, 2022),
(13, 1, 1993),
(14, 1, 2012), (14, 1, 2013),
(15, 1, 2020),
(16, 1, 2022),
(17, 1, 2023), (17, 1, 2024),
(19, 1, 2007), (19, 1, 2010),
(26, 1, 2008),
(38, 1, 2014),
(46, 1, 2011),
(47, 1, 2009),

-- Player of the Season
(1, 2, 1995),
(3, 2, 2010),
(6, 2, 2005),
(7, 2, 2004), (7, 2, 2006),
(12, 2, 2018),
(15, 2, 2016),
(17, 2, 2023),
(23, 2, 2020), (23, 2, 2022),
(26, 2, 2007), (26, 2, 2008),
(29, 2, 2001),
(32, 2, 2019),
(35, 2, 1996),
(37, 2, 2013),
(38, 2, 2014),
(43, 2, 2017),
(44, 2, 2015),

-- Playmaker of the Season
(2, 3, 2021),
(12, 3, 2022),
(23, 3, 2018), (23, 3, 2020), (23, 3, 2023),
(44, 3, 2019),

-- Golden Glove
(34, 4, 2005), (34, 4, 2010), (34, 4, 2014), (34, 4, 2016),
(36, 4, 2018), (36, 4, 2023),

-- Young Player of the Season
(17, 5, 2023),

-- Goal of the Season
(12, 6, 2022),
(16, 6, 2020),
(44, 6, 2017);
GO

-- ============================================================
-- PART B: VIEW
-- ============================================================

CREATE VIEW vw_Player_Total_Awards AS
SELECT
    p.Player_ID,
    p.First_Name,
    p.Last_Name,
    SUM(w.Times_Won) AS Total_Career_Awards
FROM Player p
INNER JOIN Wins_Award w ON p.Player_ID = w.Player_ID
GROUP BY p.Player_ID, p.First_Name, p.Last_Name;
GO