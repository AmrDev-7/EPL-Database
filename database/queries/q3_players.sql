
/* ==========================================================
   EPL_DB  |  Queries File : q3_players.sql
   Part    : Players
   Run each query alone: select it, then press F5.
   UPDATE / DELETE are written normally. Run run_all.sql to restore the data.
   Use only SQL features taught in the lectures and labs.
   ========================================================== */

USE EPL_DB;
GO


-- Q1 (JOIN): Display players of a selected team with their positions and age.

SELECT
    V.Player_ID,
    V.First_Name,
    V.Last_Name,
    V.Position,
    V.Detailed_Position,
    V.Overall_Rating,
    V.Age,
    T.Team_Name
FROM dbo.vw_Player_Details AS V
INNER JOIN dbo.Team AS T
    ON V.Current_Team_ID = T.Team_ID
WHERE T.Team_Name = 'Arsenal'
ORDER BY V.Player_ID;
GO



-- Q2 (GROUP BY): Count current players and calculate average and maximum market value per position.

SELECT
    Position,
    COUNT(*) AS Player_Count,
    AVG(Market_Value) AS Average_Market_Value,
    MAX(Market_Value) AS Max_Market_Value
FROM dbo.Player
WHERE Current_Team_ID IS NOT NULL
GROUP BY Position
ORDER BY Average_Market_Value DESC;
GO


-- Q3 (Subquery): Display players whose goals are above the average goals.

SELECT
    Player_ID,
    First_Name,
    Last_Name,
    Total_Career_Goals
FROM dbo.Player
WHERE Total_Career_Goals >
(
    SELECT AVG(Total_Career_Goals)
    FROM dbo.Player
)
ORDER BY Total_Career_Goals DESC;
GO


-- Q3 (UPDATE): Update the market value of player 17.

UPDATE dbo.Player
SET Market_Value = 150.00
WHERE Player_ID = 17;
GO


-- Verify the updated market value of player 17.

SELECT
    Player_ID,
    First_Name,
    Last_Name,
    Market_Value
FROM dbo.Player
WHERE Player_ID = 17;
GO
