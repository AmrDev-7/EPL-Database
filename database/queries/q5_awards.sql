USE EPL_DB;
GO

-- Q1 (JOIN): Show all Golden Boot winners by year.
SELECT
    p.First_Name,
    p.Last_Name,
    pa.Award_Name,
    way.Year_Won
FROM Player p
INNER JOIN Wins_Award wa ON p.Player_ID = wa.Player_ID
INNER JOIN Player_Award pa ON wa.Award_ID = pa.Award_ID
INNER JOIN Wins_Award_Years way ON wa.Player_ID = way.Player_ID AND wa.Award_ID = way.Award_ID
WHERE pa.Award_Name = 'Golden Boot'
ORDER BY way.Year_Won ASC;
GO

-- Q2 (GROUP BY + Subquery): Find the player(s) with the most total career awards.
SELECT
    p.First_Name,
    p.Last_Name,
    SUM(wa.Times_Won) AS Total_Awards
FROM Player p
INNER JOIN Wins_Award wa ON p.Player_ID = wa.Player_ID
GROUP BY p.Player_ID, p.First_Name, p.Last_Name
HAVING SUM(wa.Times_Won) = (
    SELECT MAX(TotalCount)
    FROM (
        SELECT SUM(Times_Won) AS TotalCount
        FROM Wins_Award
        GROUP BY Player_ID
    ) AS SubTotals
);
GO

-- Q3 (DELETE - ON DELETE CASCADE): Delete an award win and verify its years are deleted automatically.
-- Before DELETE, let's check Eden Hazard (Player_ID = 44) Goal of the Season (Award_ID = 6):
SELECT * FROM Wins_Award_Years WHERE Player_ID = 44 AND Award_ID = 6;

DELETE FROM Wins_Award
WHERE Player_ID = 44 AND Award_ID = 6;

-- After DELETE, the row in Wins_Award_Years is automatically removed by ON DELETE CASCADE:
SELECT * FROM Wins_Award_Years WHERE Player_ID = 44 AND Award_ID = 6;
GO
-- CHECK (Data Consistency): Find any row where Times_Won does not equal the count of years (must return empty).
SELECT
    wa.Player_ID,
    wa.Award_ID,
    wa.Times_Won,
    COUNT(way.Year_Won) AS Actual_Years_Count
FROM Wins_Award wa
LEFT JOIN Wins_Award_Years way ON wa.Player_ID = way.Player_ID AND wa.Award_ID = way.Award_ID
GROUP BY wa.Player_ID, wa.Award_ID, wa.Times_Won
HAVING wa.Times_Won <> COUNT(way.Year_Won);
GO