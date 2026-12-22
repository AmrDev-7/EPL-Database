/* ==========================================================
   EPL_DB  |  Queries File : q6_trophies.sql
   Member  : 6 (Club Trophies)
   Tables  : Trophy, Wins_Trophy, Wins_Trophy_Years (+ Team, vw_Team_Total_Titles)
   Note    : Run run_all.sql first, then run each query on its own
             (select it and press F5).
   ========================================================== */
USE EPL_DB;
GO

-- Q1 (JOIN): all trophies won by Chelsea with the year of each win, ordered by year.
SELECT
    T.Team_Name,
    TR.Trophy_Name,
    TR.Category,
    WTY.Year_Won
FROM Team AS T
INNER JOIN Wins_Trophy_Years AS WTY
    ON T.Team_ID = WTY.Team_ID
INNER JOIN Trophy AS TR
    ON WTY.Trophy_ID = TR.Trophy_ID
WHERE T.Team_Name = 'Chelsea'
ORDER BY WTY.Year_Won, TR.Trophy_Name;
GO

-- Q2 (GROUP BY + HAVING): clubs that won the Premier League more than 3 times,
-- ordered by the number of titles (highest first).
SELECT
    T.Team_Name,
    COUNT(WTY.Year_Won) AS Premier_League_Titles
FROM Team AS T
INNER JOIN Wins_Trophy_Years AS WTY
    ON T.Team_ID = WTY.Team_ID
INNER JOIN Trophy AS TR
    ON WTY.Trophy_ID = TR.Trophy_ID
WHERE TR.Trophy_Name = 'Premier League'
GROUP BY T.Team_Name
HAVING COUNT(WTY.Year_Won) > 3
ORDER BY Premier_League_Titles DESC;
GO

-- Q3 (Subquery, NOT IN): clubs that did not win any recorded trophy,
-- with their Total_Titles taken from the view (it is 0 for all of them).
SELECT
    V.Team_ID,
    V.Team_Name,
    V.Total_Titles
FROM vw_Team_Total_Titles AS V
WHERE V.Team_ID NOT IN (SELECT WT.Team_ID FROM Wins_Trophy AS WT)
ORDER BY V.Total_Titles, V.Team_Name;
GO

-- Q3b (Subquery, NOT EXISTS): the same result written with NOT EXISTS (for the discussion).
SELECT
    V.Team_ID,
    V.Team_Name,
    V.Total_Titles
FROM vw_Team_Total_Titles AS V
WHERE NOT EXISTS (SELECT 1 FROM Wins_Trophy AS WT WHERE WT.Team_ID = V.Team_ID)
ORDER BY V.Total_Titles, V.Team_Name;
GO

-- CHECK QUERY: Wins_Trophy rows whose Number_Of_Titles differs from the number
-- of years stored in Wins_Trophy_Years. The result MUST be empty.
SELECT
    WT.Team_ID,
    WT.Trophy_ID,
    WT.Number_Of_Titles,
    COUNT(WTY.Year_Won) AS Years_Count
FROM Wins_Trophy AS WT
LEFT JOIN Wins_Trophy_Years AS WTY
    ON WT.Team_ID = WTY.Team_ID
   AND WT.Trophy_ID = WTY.Trophy_ID
GROUP BY WT.Team_ID, WT.Trophy_ID, WT.Number_Of_Titles
HAVING WT.Number_Of_Titles <> COUNT(WTY.Year_Won);
GO
