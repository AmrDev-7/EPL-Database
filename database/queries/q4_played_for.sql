/* ==========================================================
   EPL_DB  |  Queries File : q4_played_for.sql
   Part    : Player Career
   Run each query alone: select it, then press F5.
   UPDATE / DELETE are written normally. Run run_all.sql to restore the data.
   Use only SQL features taught in the lectures and labs.
   ========================================================== */
USE EPL_DB;
GO

-- Q1 (JOIN, 3 tables): Full Premier League career of one player, ordered by date
SELECT P.First_Name, P.Last_Name, T.Team_Name,
       PF.Start_Date, PF.End_Date,
       PF.Matches_Played_With_Team, PF.Goals_With_Team, PF.Assists_With_Team
FROM Played_For AS PF
INNER JOIN Player AS P ON PF.Player_ID = P.Player_ID
INNER JOIN Team   AS T ON PF.Team_ID   = T.Team_ID
WHERE P.Last_Name = 'Rooney'
ORDER BY PF.Start_Date;


-- Q2 (GROUP BY + HAVING): Players who played for 3 or more of our clubs
SELECT P.First_Name, P.Last_Name,
       COUNT(DISTINCT PF.Team_ID) AS Clubs,
       SUM(PF.Goals_With_Team)    AS Goals
FROM Player AS P
INNER JOIN Played_For AS PF ON P.Player_ID = PF.Player_ID
GROUP BY P.Player_ID, P.First_Name, P.Last_Name
HAVING COUNT(DISTINCT PF.Team_ID) >= 3
ORDER BY Clubs DESC, Goals DESC;


-- Q3 (UPDATE + INSERT + UPDATE): Transfer - Saka (40) moves from Arsenal (1) to Liverpool (12)
-- 1) close his current spell at Arsenal
UPDATE Played_For
SET End_Date = '2026-12-31'
WHERE Player_ID = 40 AND Team_ID = 1 AND End_Date IS NULL;

-- 2) open a new spell at Liverpool
INSERT INTO Played_For (Player_ID, Team_ID, Start_Date, End_Date,
                        Matches_Played_With_Team, Goals_With_Team, Assists_With_Team)
VALUES (40, 12, '2027-01-01', NULL, 0, 0, 0);

-- 3) change his current team in Player
UPDATE Player
SET Current_Team_ID = 12
WHERE Player_ID = 40;

-- show the result
SELECT P.First_Name, P.Last_Name, T.Team_Name, PF.Start_Date, PF.End_Date
FROM Played_For AS PF
INNER JOIN Player AS P ON PF.Player_ID = P.Player_ID
INNER JOIN Team   AS T ON PF.Team_ID   = T.Team_ID
WHERE PF.Player_ID = 40
ORDER BY PF.Start_Date;
-- To restore the original data: run run_all.sql again


-- CHECK: Players whose Current_Team_ID does not match their open spell (End_Date IS NULL)
-- Result must be EMPTY.
SELECT P.Player_ID, P.First_Name, P.Last_Name,
       P.Current_Team_ID, PF.Team_ID AS Open_Spell_Team
FROM Player AS P
LEFT JOIN Played_For AS PF
    ON P.Player_ID = PF.Player_ID AND PF.End_Date IS NULL
WHERE (P.Current_Team_ID IS NULL AND PF.Team_ID IS NOT NULL)
   OR (P.Current_Team_ID IS NOT NULL AND PF.Team_ID IS NULL)
   OR P.Current_Team_ID <> PF.Team_ID;
