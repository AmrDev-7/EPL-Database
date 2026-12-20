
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


-- ===== Part B: View =====
-- Display player details, full name, age, and current team.

GO

CREATE VIEW vw_Player_Details AS
SELECT
    P.Player_ID,
    P.First_Name,
    P.Last_Name,
    P.First_Name + ' ' + P.Last_Name AS Full_Name,
    P.Nationality,
    P.Position,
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