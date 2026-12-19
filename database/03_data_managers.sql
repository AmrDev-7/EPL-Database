USE EPL_DB;
GO

-- =====================================================
-- PART A: DATA
-- =====================================================

-- Table: Manager (20 rows)
INSERT INTO Manager (Manager_ID, First_Name, Last_Name, Nationality, Birth_Date, Total_Matches_Managed, Total_Wins, Image_URL)
VALUES
(1,  'Alex',      'Ferguson',    'Scottish',   '1941-12-31', 810, 528, NULL),
(2,  'Arsene',    'Wenger',      'French',     '1949-10-22', 828, 476, NULL),
(3,  'Jose',      'Mourinho',    'Portuguese', '1963-01-26', 359, 217, NULL),
(4,  'Pep',       'Guardiola',   'Spanish',    '1971-01-18', 380, 268, NULL),
(5,  'Jurgen',    'Klopp',       'German',     '1967-06-16', 317, 175, NULL),
(6,  'Carlo',     'Ancelotti',   'Italian',    '1959-06-10', 135,  72, NULL),
(7,  'Claudio',   'Ranieri',     'Italian',    '1951-10-20', 242, 114, NULL),
(8,  'Kenny',     'Dalglish',    'Scottish',   '1951-03-04', 200,  95, NULL),
(9,  'Rafael',    'Benitez',     'Spanish',    '1960-04-16', 360, 177, NULL),
(10, 'Mikel',     'Arteta',      'Spanish',    '1982-03-26', 248, 148, NULL),
(11, 'Antonio',   'Conte',       'Italian',    '1969-07-31', 131,  80, NULL),
(12, 'Mauricio',  'Pochettino',  'Argentine',  '1972-03-02', 295, 153, NULL),
(13, 'David',     'Moyes',       'Scottish',   '1963-04-25', 754, 296, NULL),
(14, 'Roberto',   'Mancini',     'Italian',    '1964-11-27', 135,  77, NULL),
(15, 'Harry',     'Redknapp',    'English',    '1947-03-02', 631, 223, NULL),
(16, 'Sam',       'Allardyce',   'English',    '1954-10-19', 550, 160, NULL),
(17, 'Unai',      'Emery',       'Spanish',    '1971-11-03', 192,  96, NULL),
(18, 'Eddie',     'Howe',        'English',    '1977-11-29', 368, 132, NULL),
(19, 'Arne',      'Slot',        'Dutch',      '1978-09-17',  76,  43, NULL),
(20, 'Ange',      'Postecoglou', 'Australian', '1965-08-27',  84,  31, NULL);
GO

-- Table: Managed (48 rows, only our 20 clubs, Premier League only)
INSERT INTO Managed (Manager_ID, Team_ID, Start_Date, End_Date, Matches_Managed, Wins_With_Team)
VALUES
-- 1 Ferguson
(1,  14, '1986-11-06', '2013-05-19', 810, 528),
-- 2 Wenger
(2,  1,  '1996-10-01', '2018-05-13', 828, 476),
-- 3 Mourinho (Chelsea twice)
(3,  6,  '2004-06-02', '2007-09-20', 117,  83),
(3,  6,  '2013-06-03', '2015-12-17',  92,  55),
(3,  14, '2016-05-27', '2018-12-18',  93,  49),
(3,  18, '2019-11-20', '2021-04-19',  57,  30),
-- 4 Guardiola
(4,  13, '2016-07-01', '2026-06-30', 380, 268),
-- 5 Klopp
(5,  12, '2015-10-08', '2024-05-19', 317, 175),
-- 6 Ancelotti
(6,  6,  '2009-06-01', '2011-05-22',  76,  48),
(6,  8,  '2019-12-21', '2021-06-01',  59,  24),
-- 7 Ranieri
(7,  6,  '2000-09-18', '2004-05-31', 147,  73),
(7,  11, '2015-07-13', '2017-02-23',  63,  31),
(7,  9,  '2018-11-12', '2019-02-14',  14,   3),
-- 8 Dalglish
(8,  3,  '1991-10-12', '1995-06-01', 126,  68),
(8,  15, '1997-01-14', '1998-08-27',  18,   6),
(8,  12, '2011-01-08', '2012-05-16',  56,  21),
-- 9 Benitez
(9,  12, '2004-06-16', '2010-06-03', 228, 126),
(9,  6,  '2012-11-21', '2013-05-24',  27,  15),
(9,  15, '2016-03-11', '2019-06-30',  86,  27),
(9,  8,  '2021-06-30', '2022-01-16',  19,   5),
-- 10 Arteta (still there)
(10, 1,  '2019-12-22', NULL,         248, 148),
-- 11 Conte
(11, 6,  '2016-07-01', '2018-07-13',  76,  51),
(11, 18, '2021-11-02', '2023-03-26',  55,  29),
-- 12 Pochettino
(12, 17, '2013-01-18', '2014-05-25',  55,  20),
(12, 18, '2014-05-27', '2019-11-19', 202, 115),
(12, 6,  '2023-07-01', '2024-05-21',  38,  18),
-- 13 Moyes
(13, 8,  '2002-03-14', '2013-05-19', 430, 172),
(13, 14, '2013-07-01', '2014-04-22',  34,  19),
(13, 19, '2017-11-07', '2018-05-13',  26,   8),
(13, 19, '2019-12-29', '2024-05-19', 170,  65),
(13, 8,  '2025-01-11', NULL,          56,  22),
-- 14 Mancini
(14, 13, '2009-12-19', '2013-05-13', 135,  77),
-- 15 Redknapp
(15, 19, '1994-08-01', '2001-05-09', 270,  94),
(15, 17, '2004-12-07', '2005-05-15',  22,   5),
(15, 18, '2008-10-26', '2012-06-13', 144,  69),
-- 16 Allardyce
(16, 15, '2007-05-16', '2008-01-09',  20,   7),
(16, 3,  '2008-12-16', '2010-12-13',  76,  23),
(16, 19, '2011-06-01', '2015-05-24', 114,  35),
(16, 7,  '2016-12-23', '2017-05-21',  18,   8),
(16, 8,  '2017-11-30', '2018-05-13',  25,   9),
(16, 10, '2023-05-09', '2023-05-29',   4,   1),
-- 17 Emery
(17, 1,  '2018-05-23', '2019-11-29',  51,  25),
(17, 2,  '2022-11-05', NULL,         141,  71),
-- 18 Howe
(18, 4,  '2012-10-12', '2020-08-01', 190,  56),
(18, 15, '2021-11-08', '2026-06-30', 178,  76),
-- 19 Slot
(19, 12, '2024-06-01', '2026-06-30',  76,  43),
-- 20 Postecoglou
(20, 18, '2023-06-06', '2025-06-06',  76,  31),
(20, 16, '2025-09-09', '2025-10-18',   8,   0);
GO

-- Current managers (only the ones still in charge from our 20)
UPDATE Team SET Current_Manager_ID = 10 WHERE Team_ID = 1;  -- Arsenal: Arteta
UPDATE Team SET Current_Manager_ID = 17 WHERE Team_ID = 2;  -- Aston Villa: Emery
UPDATE Team SET Current_Manager_ID = 13 WHERE Team_ID = 8;  -- Everton: Moyes
GO

PRINT '03_data_managers.sql : done';
GO

-- =====================================================
-- PART B: VIEW
-- =====================================================
GO
CREATE VIEW vw_Manager_Details AS
SELECT
    m.Manager_ID,
    m.First_Name + ' ' + m.Last_Name         AS Full_Name,
    m.Nationality,
    m.Birth_Date,
    YEAR(GETDATE()) - YEAR(m.Birth_Date)     AS Age,
    m.Total_Matches_Managed,
    m.Total_Wins,
    COUNT(DISTINCT md.Team_ID)               AS Number_Of_Teams_Managed
FROM Manager AS m
LEFT JOIN Managed AS md ON m.Manager_ID = md.Manager_ID
GROUP BY m.Manager_ID, m.First_Name, m.Last_Name, m.Nationality,
         m.Birth_Date, m.Total_Matches_Managed, m.Total_Wins;
GO