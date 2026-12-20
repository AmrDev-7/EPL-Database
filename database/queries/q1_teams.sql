/* ==========================================================
   EPL_DB  |  Queries File : q1_teams.sql
   Part    : Teams & Users
   Run each query alone: select it, then press F5.
   UPDATE / DELETE must be inside BEGIN TRAN ... ROLLBACK.
   ========================================================== */
USE EPL_DB;
GO

-- Q1 (JOIN): London teams with their stadium and capacity, largest first
SELECT T.Team_Name, S.Stadium_Name, S.Capacity
FROM Team AS T
INNER JOIN Stadium AS S ON T.Stadium_ID = S.Stadium_ID
WHERE T.City = 'London'
ORDER BY S.Capacity DESC;


-- Q2 (GROUP BY + HAVING): Number of followers for each team
-- Q2a: all teams, including teams with 0 followers (LEFT JOIN)
SELECT T.Team_Name, COUNT(U.User_ID) AS Followers
FROM Team AS T
LEFT JOIN Users AS U ON T.Team_ID = U.Favorite_Team_ID
GROUP BY T.Team_Name
ORDER BY Followers DESC, T.Team_Name;

-- Q2b: only teams with more than 1 follower (HAVING)
SELECT T.Team_Name, COUNT(U.User_ID) AS Followers
FROM Team AS T
INNER JOIN Users AS U ON T.Team_ID = U.Favorite_Team_ID
GROUP BY T.Team_Name
HAVING COUNT(U.User_ID) > 1
ORDER BY Followers DESC;


-- Q3 (UPDATE + DELETE): Change a user's favorite team, then delete a Fan user

-- Q3a: UPDATE - saka_7 changes his favorite team from Arsenal (1) to Liverpool (12)
SELECT Username, Favorite_Team_ID FROM Users WHERE Username = 'saka_7';   -- before

UPDATE Users
SET Favorite_Team_ID = 12
WHERE Username = 'saka_7';

SELECT Username, Favorite_Team_ID FROM Users WHERE Username = 'saka_7';   -- after

-- Q3b: DELETE - remove the user new_fan_3
SELECT COUNT(*) AS Users_Before FROM Users;

DELETE FROM Users
WHERE Username = 'new_fan_3' AND Role = 'Fan';

SELECT COUNT(*) AS Users_After FROM Users;


