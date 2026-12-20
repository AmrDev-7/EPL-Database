USE EPL_DB;
GO

-- Q1 (LEFT JOIN): each team with its current manager (NULL if none in our list).
SELECT t.Team_ID,
       t.Team_Name,
       m.First_Name + ' ' + m.Last_Name AS Current_Manager
FROM Team AS t
LEFT JOIN Manager AS m ON t.Current_Manager_ID = m.Manager_ID
ORDER BY t.Team_ID;
GO

-- Q2 (GROUP BY + HAVING): managers who managed more than one team.
SELECT m.Manager_ID,
       m.First_Name,
       m.Last_Name,
       COUNT(DISTINCT md.Team_ID) AS Teams_Managed
FROM Manager AS m
INNER JOIN Managed AS md ON m.Manager_ID = md.Manager_ID
GROUP BY m.Manager_ID, m.First_Name, m.Last_Name
HAVING COUNT(DISTINCT md.Team_ID) > 1
ORDER BY Teams_Managed DESC;
GO

-- Q3 (Subquery): manager with the highest win % among those with 100+ matches.
SELECT First_Name,
       Last_Name,
       Total_Matches_Managed,
       Total_Wins,
       Total_Wins * 100.0 / Total_Matches_Managed AS Win_Percentage
FROM Manager
WHERE Total_Matches_Managed >= 100
  AND Total_Wins * 100.0 / Total_Matches_Managed =
      (SELECT MAX(Total_Wins * 100.0 / Total_Matches_Managed)
       FROM Manager
       WHERE Total_Matches_Managed >= 100);
GO