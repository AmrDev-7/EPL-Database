
/* ==========================================================
   EPL_DB  |  Data File : 04_data_players.sql
   Part    : Players
   Tables  : Player
   Rules   : IDs from IDs.md | text as '...' (no N, no accents)
             Premier League stats only | NULL for unknown values
   ========================================================== */

USE EPL_DB;
GO


-- ===== Part A: Data =====
-- Insert all 50 Premier League players.

INSERT INTO Player
(
    Player_ID,
    First_Name,
    Last_Name,
    Nationality,
    Position,
    Birth_Date,
    Market_Value,
    Total_Matches_Played,
    Total_Career_Goals,
    Total_Career_Assists,
    Image_URL,
    Current_Team_ID
)
VALUES
(1, 'Alan', 'Shearer', 'England', 'Forward',
 '1970-08-13', NULL, 441, 260, 64, NULL, NULL),

(2, 'Harry', 'Kane', 'England', 'Forward',
 '1993-07-28', 60.00, 320, 213, 46, NULL, NULL), -- VERIFY Market_Value

(3, 'Wayne', 'Rooney', 'England', 'Forward',
 '1985-10-24', NULL, 491, 208, 103, NULL, NULL),

(4, 'Andrew', 'Cole', 'England', 'Forward',
 '1971-10-15', NULL, 414, 187, 73, NULL, NULL),

(5, 'Sergio', 'Aguero', 'Argentina', 'Forward',
 '1988-06-02', NULL, 275, 184, 47, NULL, NULL),

(6, 'Frank', 'Lampard', 'England', 'Midfielder',
 '1978-06-20', NULL, 609, 177, 102, NULL, NULL),

(7, 'Thierry', 'Henry', 'France', 'Forward',
 '1977-08-17', NULL, 258, 175, 74, NULL, NULL),

(8, 'Robbie', 'Fowler', 'England', 'Forward',
 '1975-04-09', NULL, 379, 163, 39, NULL, NULL),

(9, 'Jermain', 'Defoe', 'England', 'Forward',
 '1982-10-07', NULL, 496, 162, 33, NULL, NULL),

(10, 'Michael', 'Owen', 'England', 'Forward',
 '1979-12-14', NULL, 326, 150, 31, NULL, NULL),

(11, 'Les', 'Ferdinand', 'England', 'Forward',
 '1966-12-08', NULL, 351, 149, 49, NULL, NULL),

(12, 'Mohamed', 'Salah', 'Egypt', 'Forward',
 '1992-06-15', 22.00, 328, 193, 94, NULL, NULL), -- VERIFY Market_Value

(13, 'Teddy', 'Sheringham', 'England', 'Forward',
 '1966-04-02', NULL, 418, 146, 76, NULL, NULL),

(14, 'Robin', 'van Persie', 'Netherlands', 'Forward',
 '1983-08-06', NULL, 280, 144, 53, NULL, NULL),

(15, 'Jamie', 'Vardy', 'England', 'Forward',
 '1987-01-11', 1.00, 342, 145, 48, NULL, NULL), -- VERIFY Market_Value

(16, 'Son', 'Heung-min', 'South Korea', 'Forward',
 '1992-07-08', 15.00, 333, 127, 71, NULL, NULL), -- VERIFY Market_Value

(17, 'Erling', 'Haaland', 'Norway', 'Forward',
 '2000-07-21', 220.00, 148, 127, 24, NULL, 13),

(18, 'Raheem', 'Sterling', 'England', 'Forward',
 '1994-12-08', 3.00, 396, 123, 65, NULL, NULL), -- VERIFY Market_Value

(19, 'Didier', 'Drogba', 'Ivory Coast', 'Forward',
 '1978-03-11', NULL, 254, 104, 55, NULL, NULL),

(20, 'Steven', 'Gerrard', 'England', 'Midfielder',
 '1980-05-30', NULL, 504, 120, 92, NULL, NULL),

(21, 'Ryan', 'Giggs', 'Wales', 'Midfielder',
 '1973-11-29', NULL, 632, 109, 162, NULL, NULL),

(22, 'Paul', 'Scholes', 'England', 'Midfielder',
 '1974-11-16', NULL, 499, 107, 55, NULL, NULL),

(23, 'Kevin', 'De Bruyne', 'Belgium', 'Midfielder',
 '1991-06-28', 8.00, 288, 72, 119, NULL, NULL), -- VERIFY Market_Value

(24, 'Cesc', 'Fabregas', 'Spain', 'Midfielder',
 '1987-05-04', NULL, 350, 50, 111, NULL, NULL),

(25, 'David', 'Beckham', 'England', 'Midfielder',
 '1975-05-02', NULL, 265, 62, 80, NULL, NULL),

(26, 'Cristiano', 'Ronaldo', 'Portugal', 'Forward',
 '1985-02-05', 10.00, 236, 103, 37, NULL, NULL),

(27, 'Dennis', 'Bergkamp', 'Netherlands', 'Forward',
 '1969-05-10', NULL, 315, 87, 94, NULL, NULL),

(28, 'Eric', 'Cantona', 'France', 'Forward',
 '1966-05-24', NULL, 156, 70, 56, NULL, NULL),

(29, 'Patrick', 'Vieira', 'France', 'Midfielder',
 '1976-06-23', NULL, 307, 31, 34, NULL, NULL),

(30, 'John', 'Terry', 'England', 'Defender',
 '1980-12-07', NULL, 492, 41, 12, NULL, NULL),

(31, 'Rio', 'Ferdinand', 'England', 'Defender',
 '1978-11-07', NULL, 504, 11, 8, NULL, NULL),

(32, 'Virgil', 'van Dijk', 'Netherlands', 'Defender',
 '1991-07-08', 15.00, 353, 31, 8, NULL, 12), -- VERIFY Market_Value

(33, 'Ashley', 'Cole', 'England', 'Defender',
 '1980-12-20', NULL, 385, 15, 31, NULL, NULL),

(34, 'Petr', 'Cech', 'Czech Republic', 'Goalkeeper',
 '1982-05-20', NULL, 443, 0, 2, NULL, NULL),

(35, 'Peter', 'Schmeichel', 'Denmark', 'Goalkeeper',
 '1963-11-18', NULL, 310, 1, 3, NULL, NULL),

(36, 'David', 'de Gea', 'Spain', 'Goalkeeper',
 '1990-11-07', 3.50, 415, 0, 0, NULL, NULL), -- VERIFY Market_Value

(37, 'Gareth', 'Bale', 'Wales', 'Forward',
 '1989-07-16', NULL, 146, 42, 20, NULL, NULL),

(38, 'Luis', 'Suarez', 'Uruguay', 'Forward',
 '1987-01-24', 1.50, 110, 69, 22, NULL, NULL), -- VERIFY Market_Value

(39, 'Fernando', 'Torres', 'Spain', 'Forward',
 '1984-03-20', NULL, 212, 85, 29, NULL, NULL),

(40, 'Bukayo', 'Saka', 'England', 'Forward',
 '2001-09-05', 110.00, 233, 63, 50, NULL, 1), -- VERIFY Market_Value

(41, 'Bruno', 'Fernandes', 'Portugal', 'Midfielder',
 '1994-09-08', 35.00, 244, 76, 76, NULL, 14),

(42, 'Riyad', 'Mahrez', 'Algeria', 'Forward',
 '1991-02-21', 5.00, 284, 82, 61, NULL, NULL), -- VERIFY Market_Value

(43, 'N''Golo', 'Kante', 'France', 'Midfielder',
 '1991-03-29', 4.00, 209, 12, 17, NULL, NULL), -- VERIFY Market_Value

(44, 'Eden', 'Hazard', 'Belgium', 'Midfielder',
 '1991-01-07', NULL, 245, 85, 54, NULL, NULL),

(45, 'Yaya', 'Toure', 'Ivory Coast', 'Midfielder',
 '1983-05-13', NULL, 230, 62, 32, NULL, NULL),

(46, 'Dimitar', 'Berbatov', 'Bulgaria', 'Forward',
 '1981-01-30', NULL, 229, 94, 40, NULL, NULL),

(47, 'Nicolas', 'Anelka', 'France', 'Forward',
 '1979-03-14', NULL, 364, 125, 48, NULL, NULL),

(48, 'Romelu', 'Lukaku', 'Belgium', 'Forward',
 '1993-05-13', 6.00, 278, 121, 35, NULL, NULL), -- VERIFY Market_Value

(49, 'Darren', 'Bent', 'England', 'Forward',
 '1984-02-06', NULL, 276, 106, 15, NULL, NULL),

(50, 'Ian', 'Wright', 'England', 'Forward',
 '1963-11-03', NULL, 213, 113, 22, NULL, NULL);
GO

-- ===== Part A2: Update ratings, detailed positions and images =====

UPDATE Player SET Overall_Rating = 91, Detailed_Position = 'ST', Image_URL = 'images/players/shearer.png' WHERE Player_ID = 1;
UPDATE Player SET Overall_Rating = 92, Detailed_Position = 'ST', Image_URL = 'images/players/kane.png' WHERE Player_ID = 2;
UPDATE Player SET Overall_Rating = 92, Detailed_Position = 'ST', Image_URL = 'images/players/rooney.png' WHERE Player_ID = 3;
UPDATE Player SET Overall_Rating = 88, Detailed_Position = 'ST', Image_URL = 'images/players/cole.png' WHERE Player_ID = 4;
UPDATE Player SET Overall_Rating = 93, Detailed_Position = 'ST', Image_URL = 'images/players/aguero.png' WHERE Player_ID = 5;

UPDATE Player SET Overall_Rating = 91, Detailed_Position = 'CM', Image_URL = 'images/players/lampard.png' WHERE Player_ID = 6;
UPDATE Player SET Overall_Rating = 94, Detailed_Position = 'LW', Image_URL = 'images/players/henry.png' WHERE Player_ID = 7;
UPDATE Player SET Overall_Rating = 88, Detailed_Position = 'ST', Image_URL = 'images/players/fowler.png' WHERE Player_ID = 8;
UPDATE Player SET Overall_Rating = 87, Detailed_Position = 'ST', Image_URL = 'images/players/defoe.png' WHERE Player_ID = 9;
UPDATE Player SET Overall_Rating = 89, Detailed_Position = 'ST', Image_URL = 'images/players/owen.png' WHERE Player_ID = 10;

UPDATE Player SET Overall_Rating = 87, Detailed_Position = 'ST', Image_URL = 'images/players/ferdinand.png' WHERE Player_ID = 11;
UPDATE Player SET Overall_Rating = 94, Detailed_Position = 'RW', Image_URL = 'images/players/salah.png', Current_Team_ID = 12 WHERE Player_ID = 12;
UPDATE Player SET Overall_Rating = 87, Detailed_Position = 'ST', Image_URL = 'images/players/sheringham.png' WHERE Player_ID = 13;
UPDATE Player SET Overall_Rating = 91, Detailed_Position = 'ST', Image_URL = 'images/players/vanpersie.png' WHERE Player_ID = 14;
UPDATE Player SET Overall_Rating = 88, Detailed_Position = 'ST', Image_URL = 'images/players/vardy.png' WHERE Player_ID = 15;

UPDATE Player SET Overall_Rating = 90, Detailed_Position = 'LW', Image_URL = 'images/players/heung-min.png' WHERE Player_ID = 16;
UPDATE Player SET Overall_Rating = 95, Detailed_Position = 'ST', Image_URL = 'images/players/haaland.png' WHERE Player_ID = 17;
UPDATE Player SET Overall_Rating = 89, Detailed_Position = 'LW', Image_URL = 'images/players/sterling.png' WHERE Player_ID = 18;
UPDATE Player SET Overall_Rating = 90, Detailed_Position = 'ST', Image_URL = 'images/players/drogba.png' WHERE Player_ID = 19;
UPDATE Player SET Overall_Rating = 92, Detailed_Position = 'CM', Image_URL = 'images/players/gerrard.png' WHERE Player_ID = 20;

UPDATE Player SET Overall_Rating = 91, Detailed_Position = 'CM', Image_URL = 'images/players/giggs.png' WHERE Player_ID = 21;
UPDATE Player SET Overall_Rating = 91, Detailed_Position = 'CM', Image_URL = 'images/players/scholes.png' WHERE Player_ID = 22;
UPDATE Player SET Overall_Rating = 94, Detailed_Position = 'CAM', Image_URL = 'images/players/debruyne.png' WHERE Player_ID = 23;
UPDATE Player SET Overall_Rating = 90, Detailed_Position = 'CAM', Image_URL = 'images/players/fabregas.png' WHERE Player_ID = 24;
UPDATE Player SET Overall_Rating = 90, Detailed_Position = 'CAM', Image_URL = 'images/players/beckham.png' WHERE Player_ID = 25;

UPDATE Player SET Overall_Rating = 95, Detailed_Position = 'RW', Image_URL = 'images/players/ronaldo.png' WHERE Player_ID = 26;
UPDATE Player SET Overall_Rating = 93, Detailed_Position = 'ST', Image_URL = 'images/players/bergkamp.png' WHERE Player_ID = 27;
UPDATE Player SET Overall_Rating = 91, Detailed_Position = 'ST', Image_URL = 'images/players/cantona.png' WHERE Player_ID = 28;
UPDATE Player SET Overall_Rating = 90, Detailed_Position = 'CM', Image_URL = 'images/players/vieira.png' WHERE Player_ID = 29;
UPDATE Player SET Overall_Rating = 91, Detailed_Position = 'CB', Image_URL = 'images/players/terry.png' WHERE Player_ID = 30;

UPDATE Player SET Overall_Rating = 90, Detailed_Position = 'CB', Image_URL = 'images/players/ferdinand.png' WHERE Player_ID = 31;
UPDATE Player SET Overall_Rating = 92, Detailed_Position = 'CB', Image_URL = 'images/players/vandijk.png' WHERE Player_ID = 32;
UPDATE Player SET Overall_Rating = 90, Detailed_Position = 'LB', Image_URL = 'images/players/cole.png' WHERE Player_ID = 33;
UPDATE Player SET Overall_Rating = 91, Detailed_Position = 'GK', Image_URL = 'images/players/cech.png' WHERE Player_ID = 34;
UPDATE Player SET Overall_Rating = 92, Detailed_Position = 'GK', Image_URL = 'images/players/schmeichel.png' WHERE Player_ID = 35;

UPDATE Player SET Overall_Rating = 88, Detailed_Position = 'GK', Image_URL = 'images/players/degea.png' WHERE Player_ID = 36;
UPDATE Player SET Overall_Rating = 88, Detailed_Position = 'LW', Image_URL = 'images/players/bale.png' WHERE Player_ID = 37;
UPDATE Player SET Overall_Rating = 93, Detailed_Position = 'ST', Image_URL = 'images/players/suarez.png' WHERE Player_ID = 38;
UPDATE Player SET Overall_Rating = 90, Detailed_Position = 'ST', Image_URL = 'images/players/torres.png' WHERE Player_ID = 39;
UPDATE Player SET Overall_Rating = 90, Detailed_Position = 'RW', Image_URL = 'images/players/saka.png' WHERE Player_ID = 40;

UPDATE Player SET Overall_Rating = 90, Detailed_Position = 'CAM', Image_URL = 'images/players/fernandes.png' WHERE Player_ID = 41;
UPDATE Player SET Overall_Rating = 89, Detailed_Position = 'RW', Image_URL = 'images/players/mahrez.png' WHERE Player_ID = 42;
UPDATE Player SET Overall_Rating = 90, Detailed_Position = 'CM', Image_URL = 'images/players/kante.png' WHERE Player_ID = 43;
UPDATE Player SET Overall_Rating = 92, Detailed_Position = 'CAM', Image_URL = 'images/players/hazard.png' WHERE Player_ID = 44;
UPDATE Player SET Overall_Rating = 91, Detailed_Position = 'CM', Image_URL = 'images/players/toure.png' WHERE Player_ID = 45;

UPDATE Player SET Overall_Rating = 88, Detailed_Position = 'ST', Image_URL = 'images/players/berbatov.png' WHERE Player_ID = 46;
UPDATE Player SET Overall_Rating = 88, Detailed_Position = 'ST', Image_URL = 'images/players/anelka.png' WHERE Player_ID = 47;
UPDATE Player SET Overall_Rating = 88, Detailed_Position = 'ST', Image_URL = 'images/players/lukaku.png' WHERE Player_ID = 48;
UPDATE Player SET Overall_Rating = 85, Detailed_Position = 'ST', Image_URL = 'images/players/bent.png' WHERE Player_ID = 49;
UPDATE Player SET Overall_Rating = 91, Detailed_Position = 'ST', Image_URL = 'images/players/wright.png' WHERE Player_ID = 50;

GO

-- ===== Part A3: Insert 10 Additional Players =====

INSERT INTO Player
(
    Player_ID,
    First_Name,
    Last_Name,
    Nationality,
    Position,
    Birth_Date,
    Market_Value,
    Total_Matches_Played,
    Total_Career_Goals,
    Total_Career_Assists,
    Image_URL,
    Current_Team_ID,
    Overall_Rating,
    Detailed_Position
)
VALUES
(51, 'Alisson', 'Becker', 'Brazil', 'Goalkeeper',
 '1992-10-02', 15.00, 250, 1, 3,
 'images/players/becker.png', 12, 92, 'GK'), -- VERIFY

(52, 'Andrew', 'Robertson', 'Scotland', 'Defender',
 '1994-03-11', 7.00, 260, 11, 65,
 'images/players/robertson.png', 12, 88, 'LB'), -- VERIFY

(53, 'Patrice', 'Evra', 'France', 'Defender',
 '1981-05-15', NULL, 278, 7, 25,
 'images/players/evra.png', NULL, 87, 'LB'), -- VERIFY

(54, 'Leighton', 'Baines', 'England', 'Defender',
 '1984-12-11', NULL, 348, 32, 53,
 'images/players/baines.png', NULL, 85, 'LB'), -- VERIFY

(55, 'Vincent', 'Kompany', 'Belgium', 'Defender',
 '1986-04-10', NULL, 265, 18, 7,
 'images/players/kompany.png', NULL, 92, 'CB'), -- VERIFY

(56, 'Nemanja', 'Vidic', 'Serbia', 'Defender',
 '1981-10-21', NULL, 211, 15, 5,
 'images/players/vidic.png', NULL, 92, 'CB'), -- VERIFY

(57, 'Trent', 'Alexander-Arnold', 'England', 'Defender',
 '1998-10-07', 60.00, 254, 18, 64,
 'images/players/alexander-arnold.png', NULL, 90, 'RB'), -- VERIFY

(58, 'Gary', 'Neville', 'England', 'Defender',
 '1975-02-18', NULL, 400, 5, 32,
 'images/players/neville.png', NULL, 88, 'RB'), -- VERIFY

(59, 'Kyle', 'Walker', 'England', 'Defender',
 '1990-05-28', 1.50, 426, 8, 36,
 'images/players/walker.png', NULL, 87, 'RB'), -- VERIFY

(60, 'Pablo', 'Zabaleta', 'Argentina', 'Defender',
 '1985-01-16', NULL, 314, 10, 25,
 'images/players/zabaleta.png', NULL, 86, 'RB'); -- VERIFY

GO

-- ===== Part B: View =====
-- Display player details, rating, detailed position, age and current team.

CREATE VIEW vw_Player_Details AS
SELECT
    P.Player_ID,
    P.First_Name,
    P.Last_Name,
    P.Nationality,
    P.Position,
    P.Detailed_Position,
    P.Overall_Rating,
    P.Birth_Date,
    YEAR(GETDATE()) - YEAR(P.Birth_Date) AS Age,
    P.Market_Value,
    P.Total_Matches_Played,
    P.Total_Career_Goals,
    P.Total_Career_Assists,
    P.Image_URL,
    P.Current_Team_ID,
    T.Team_Name AS Current_Team_Name
FROM Player AS P
LEFT JOIN Team AS T
    ON P.Current_Team_ID = T.Team_ID;

GO