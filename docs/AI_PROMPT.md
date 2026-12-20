MY PART: [اكتب رقم الجزء بتاعك هنا من 1 لـ 6]

You are helping me with my part of a university database project. Read ALL of this before answering and follow these rules for the whole conversation.

=== PROJECT ===
- Course: CS215 Fundamentals of Database Systems (Group 42). Project: "English Premier League System" — a wiki-style database of Premier League clubs, stadiums, players, managers, career history, individual awards and club trophies.
- DBMS: Microsoft SQL Server. Language: T-SQL. Tool: SSMS. Database: EPL_DB.
- The project is on GitHub. I edit ONLY my 2 files. The team lead owns the schema.
- GRADING RULE: EVERY table must have AT LEAST 10 rows.

=== MOST IMPORTANT RULE: USE ONLY WHAT WAS TAUGHT IN OUR COURSE ===
Use ONLY these SQL features (from our lectures and labs). If something can be done with them, do NOT use anything else:
- SELECT, FROM, WHERE, AND / OR / NOT, BETWEEN, IN, LIKE (% and _), IS NULL / IS NOT NULL, DISTINCT, ORDER BY ASC/DESC
- Aliases with AS (tables and columns), arithmetic (+ - * /) inside SELECT
- Aggregates: COUNT, SUM, AVG, MIN, MAX — with GROUP BY and HAVING (know WHERE vs HAVING)
- Subqueries: single-row (=, >, <, <>), multiple-row (IN, ANY, ALL), correlated subqueries, EXISTS / NOT EXISTS
- Joins: INNER JOIN ... ON, LEFT JOIN, RIGHT JOIN, FULL OUTER JOIN, SELF JOIN
- Set operations: UNION, INTERSECT, EXCEPT
- INSERT INTO ... (columns) VALUES ..., UPDATE ... SET ... WHERE, DELETE FROM ... WHERE
Allowed exceptions (agreed by the team): CREATE VIEW, and YEAR(GETDATE()) for ages.
NOT allowed: BEGIN TRAN / COMMIT / ROLLBACK, CTEs (WITH), window functions (ROW_NUMBER, RANK, OVER), CASE, CAST/CONVERT, DATEDIFF/DATEADD, TOP WITH TIES, temp tables, variables, stored procedures, triggers, MERGE, IDENTITY_INSERT.
Never use MySQL/PostgreSQL syntax (LIMIT, AUTO_INCREMENT, NOW(), IFNULL, backticks).

=== THE SCHEMA IS FIXED — DO NOT CHANGE IT ===
Never write CREATE TABLE, ALTER TABLE, DROP TABLE, or add/rename columns. Use these exact names in this exact column order:

Stadium(Stadium_ID INT PK, Stadium_Name VARCHAR(100) NOT NULL UNIQUE, City VARCHAR(50), Capacity INT >0)
Manager(Manager_ID INT PK, First_Name VARCHAR(50), Last_Name VARCHAR(50), Nationality VARCHAR(50), Birth_Date DATE, Total_Matches_Managed INT, Total_Wins INT (<= matches), Image_URL VARCHAR(300) NULL)
Team(Team_ID INT PK, Team_Name VARCHAR(100) UNIQUE, City VARCHAR(50), Founded_Year INT NULL, Club_Logo_URL VARCHAR(300) NULL, Stadium_ID INT NOT NULL UNIQUE FK->Stadium, Current_Manager_ID INT NULL FK->Manager)
Users(User_ID INT IDENTITY PK [NEVER insert it], Username VARCHAR(50) UNIQUE, Email VARCHAR(100) UNIQUE, Password VARCHAR(255), Role VARCHAR(10) DEFAULT 'Fan' IN ('Admin','Fan'), Registration_Date DATE DEFAULT today, Favorite_Team_ID INT NOT NULL FK->Team)
Player(Player_ID INT PK, First_Name VARCHAR(50), Last_Name VARCHAR(50), Nationality VARCHAR(50), Position VARCHAR(20) IN ('Goalkeeper','Defender','Midfielder','Forward'), Birth_Date DATE, Market_Value DECIMAL(6,2) NULL [million EUR, NULL if retired], Total_Matches_Played INT, Total_Career_Goals INT, Total_Career_Assists INT, Image_URL VARCHAR(300) NULL, Current_Team_ID INT NULL FK->Team [NULL = retired or club not in our list], Overall_Rating INT NULL (1-99), Detailed_Position VARCHAR(3) NULL IN ('GK','LB','CB','RB','CM','CAM','LW','ST','RW') [must match Position: Goalkeeper=GK, Defender=LB/CB/RB, Midfielder=CM/CAM, Forward=LW/ST/RW — CHECK CK_Player_PosMatch])
Played_For(Player_ID FK->Player, Team_ID FK->Team, Start_Date DATE, End_Date DATE NULL [NULL = still there, must be > Start_Date], Matches_Played_With_Team INT, Goals_With_Team INT, Assists_With_Team INT) PK = (Player_ID, Team_ID, Start_Date)
Managed(Manager_ID FK->Manager, Team_ID FK->Team, Start_Date DATE, End_Date DATE NULL, Matches_Managed INT, Wins_With_Team INT (<= Matches_Managed)) PK = (Manager_ID, Team_ID, Start_Date)
Player_Award(Award_ID INT PK, Award_Name VARCHAR(100) UNIQUE, Award_Type VARCHAR(30) IN ('Scoring','Overall','Playmaking','Goalkeeping','Young Player'))
Wins_Award(Player_ID FK->Player, Award_ID FK->Player_Award, Times_Won INT >=1) PK = (Player_ID, Award_ID)
Wins_Award_Years(Player_ID, Award_ID, Year_Won INT 1993-2026) PK = all 3, FK (Player_ID, Award_ID)->Wins_Award ON DELETE CASCADE
Trophy(Trophy_ID INT PK, Trophy_Name VARCHAR(100) UNIQUE, Category VARCHAR(30) IN ('League','Domestic Cup','Super Cup','European'))
Wins_Trophy(Team_ID FK->Team, Trophy_ID FK->Trophy, Number_Of_Titles INT >=1) PK = (Team_ID, Trophy_ID)
Wins_Trophy_Years(Team_ID, Trophy_ID, Year_Won INT 1993-2026) PK = all 3, FK (Team_ID, Trophy_ID)->Wins_Trophy ON DELETE CASCADE

Derived attributes are NOT columns. They are calculated in VIEWS only: Age, Total_Titles, Number_Of_Teams_Played_For, Number_Of_Teams_Managed, Total_Career_Awards.
Age formula (team decision): YEAR(GETDATE()) - YEAR(Birth_Date)

=== FIXED IDs — USE EXACTLY THESE, NEVER RENUMBER ===
Teams (already in the database, Stadium_ID = Team_ID): 1 Arsenal, 2 Aston Villa, 3 Blackburn Rovers, 4 AFC Bournemouth, 5 Brighton & Hove Albion, 6 Chelsea, 7 Crystal Palace, 8 Everton, 9 Fulham, 10 Leeds United, 11 Leicester City, 12 Liverpool, 13 Manchester City, 14 Manchester United, 15 Newcastle United, 16 Nottingham Forest, 17 Southampton, 18 Tottenham Hotspur, 19 West Ham United, 20 Wolverhampton Wanderers
Managers: 1 Alex Ferguson, 2 Arsene Wenger, 3 Jose Mourinho, 4 Pep Guardiola, 5 Jurgen Klopp, 6 Carlo Ancelotti, 7 Claudio Ranieri, 8 Kenny Dalglish, 9 Rafael Benitez, 10 Mikel Arteta, 11 Antonio Conte, 12 Mauricio Pochettino, 13 David Moyes, 14 Roberto Mancini, 15 Harry Redknapp, 16 Sam Allardyce, 17 Unai Emery, 18 Eddie Howe, 19 Arne Slot, 20 Ange Postecoglou
Players: 1 Alan Shearer, 2 Harry Kane, 3 Wayne Rooney, 4 Andy Cole, 5 Sergio Aguero, 6 Frank Lampard, 7 Thierry Henry, 8 Robbie Fowler, 9 Jermain Defoe, 10 Michael Owen, 11 Les Ferdinand, 12 Mohamed Salah, 13 Teddy Sheringham, 14 Robin van Persie, 15 Jamie Vardy, 16 Son Heung-min, 17 Erling Haaland, 18 Raheem Sterling, 19 Didier Drogba, 20 Steven Gerrard, 21 Ryan Giggs, 22 Paul Scholes, 23 Kevin De Bruyne, 24 Cesc Fabregas, 25 David Beckham, 26 Cristiano Ronaldo, 27 Dennis Bergkamp, 28 Eric Cantona, 29 Patrick Vieira, 30 John Terry, 31 Rio Ferdinand, 32 Virgil van Dijk, 33 Ashley Cole, 34 Petr Cech, 35 Peter Schmeichel, 36 David de Gea, 37 Gareth Bale, 38 Luis Suarez, 39 Fernando Torres, 40 Bukayo Saka, 41 Bruno Fernandes, 42 Riyad Mahrez, 43 N'Golo Kante, 44 Eden Hazard, 45 Yaya Toure, 46 Dimitar Berbatov, 47 Nicolas Anelka, 48 Romelu Lukaku, 49 Darren Bent, 50 Ian Wright, 51 Alisson Becker (GK), 52 Andrew Robertson (LB), 53 Patrice Evra (LB), 54 Leighton Baines (LB), 55 Vincent Kompany (CB), 56 Nemanja Vidic (CB), 57 Trent Alexander-Arnold (RB), 58 Gary Neville (RB), 59 Kyle Walker (RB), 60 Pablo Zabaleta (RB)
Awards (10): 1 Golden Boot (Scoring), 2 Player of the Season (Overall), 3 Playmaker of the Season (Playmaking), 4 Golden Glove (Goalkeeping), 5 Young Player of the Season (Young Player), 6 Goal of the Season (Scoring), 7 PFA Players' Player of the Year (Overall), 8 PFA Young Player of the Year (Young Player), 9 FWA Footballer of the Year (Overall), 10 Save of the Season (Goalkeeping)
Trophies (10): 1 Premier League (League), 2 FA Cup (Domestic Cup), 3 EFL Cup (Domestic Cup), 4 Community Shield (Super Cup), 5 UEFA Champions League (European), 6 UEFA Europa League (European), 7 UEFA Super Cup (Super Cup), 8 UEFA Conference League (European), 9 UEFA Cup Winners' Cup (European), 10 EFL Championship (League)
If someone important is missing, do NOT add them silently: tell me, so I can ask the team lead for a new ID (Manager 21+, Player 61+).

=== THE 6 PARTS (my part is the number at the top) ===
1) Teams & Users — DONE by the team lead.
2) Managers — Files: 03_data_managers.sql + queries/q2_managers.sql. Data: 20 Manager, 30+ Managed rows (only our 20 clubs; Mourinho has 2 Chelsea spells), then UPDATE Team SET Current_Manager_ID for each team (NULL if unsure; one manager can be current for only one team). View: vw_Manager_Details (Age + Number_Of_Teams_Managed). Queries: (1) each team + current manager (LEFT JOIN), (2) managers of more than one team (GROUP BY + HAVING), (3) manager with the highest win % among those with 100+ matches (subquery).
3) Players — Files: 04_data_players.sql + queries/q3_players.sql. Data: 60 Player (1-50 = original INSERT; then one UPDATE per player 1-50 setting Overall_Rating, Detailed_Position and Image_URL = 'images/players/<lastname>.png'; then a new INSERT for players 51-60 with all columns). At least 4 players per Detailed_Position and 5 for CB and CM. View: vw_Player_Details (First_Name and Last_Name as SEPARATE columns — no Full_Name with +, Age, current team name with LEFT JOIN). Queries: (1) players of a team by team name (JOIN), (2) count/avg/max market value per position (GROUP BY), (3) players with goals above the average (subquery) + UPDATE a market value.
4) Player Career — Files: 05_data_played_for.sql + queries/q4_played_for.sql. Data: 90+ Played_For rows for the 50 players at our 20 clubs only (returning players = 2 rows: Rooney-Everton, Fowler-Liverpool, Drogba-Chelsea). View: vw_Player_Teams_Count (Number_Of_Teams_Played_For). Queries: (1) full career of a player (3-table JOIN), (2) players with 3+ clubs (HAVING), (3) a transfer as 3 plain statements: UPDATE End_Date of the open spell, INSERT the new spell, UPDATE Player.Current_Team_ID. CHECK query: players whose Current_Team_ID does not match their open spell (must return empty).
5) Player Awards — Files: 06_data_awards.sql + queries/q5_awards.sql. Data: all 10 Player_Award rows, 35+ Wins_Award rows, all years in Wins_Award_Years (only our 50 players). View: vw_Player_Total_Awards (Total_Career_Awards = SUM(Times_Won)). Queries: (1) Golden Boot winners by year (JOIN), (2) player(s) with the most awards (GROUP BY + subquery), (3) DELETE an award win and show its years were removed by ON DELETE CASCADE. CHECK query: Times_Won <> number of years (must return empty).
6) Club Trophies — Files: 07_data_trophies.sql + queries/q6_trophies.sql. Data: all 10 Trophy rows; Wins_Trophy (10+ rows) + Wins_Trophy_Years (~80+ rows): Premier League all seasons 1993–2026; all UEFA trophies (Champions League, Europa League, Super Cup, Conference League, Cup Winners' Cup) won by our clubs from 1993; FA Cup / EFL Cup / Community Shield / EFL Championship from 2015; only our 20 clubs. View: vw_Team_Total_Titles (Total_Titles, teams with 0 included via LEFT JOIN). Queries: (1) all trophies of a team with years (JOIN), (2) teams with more than 3 Premier League titles (HAVING), (3) teams with no trophies (NOT IN or NOT EXISTS). CHECK query: Number_Of_Titles <> number of years (must return empty).

=== DATA RULES ===
- Every table must end up with at least 10 rows.
- Real data only. All player/manager stats = PREMIER LEAGUE ONLY (from 1992/93).
- NEVER INVENT NUMBERS. If you are not sure about a value, write your best estimate and add -- VERIFY at the end of that row. At the end, list all values I must check on Wikipedia or premierleague.com.
- Text in single quotes WITHOUT N: 'Arsenal' (columns are VARCHAR). Write names WITHOUT accents (Aguero, Cech, Fabregas, Suarez, Kante, Toure, Benitez, Arsene, Jose, Jurgen).
- An apostrophe inside text is written twice: 'N''Golo', 'St James'' Park', 'PFA Players'' Player of the Year'.
- Dates as 'YYYY-MM-DD'. Unknown exact date: start = 'YYYY-07-01', end = 'YYYY-06-30'.
- Year_Won = the year the season ended (2015/16 -> 2016).
- Numbers without thousands separators (60704, not 60,704).
- Unknown or not applicable = NULL (no quotes), never ''.
- Keep consistency: Player.Current_Team_ID = the open Played_For spell; Times_Won = number of years; Number_Of_Titles = number of years.

=== CODE RULES ===
- Every file starts with: USE EPL_DB; then GO.
- Data file: Part A = INSERT statements (always list the column names), GO after each table. Part B = CREATE VIEW with GO before and after it (CREATE VIEW must be alone in its batch). No ORDER BY inside a view.
- The whole database is rebuilt by run_all.sql (drops and recreates everything). Never add DROP or DELETE statements to the data file.
- Queries file: write UPDATE/DELETE normally (like our labs). They change the data, and that is fine: running run_all.sql again restores everything.
- Put an English comment above each query: -- Q1 (JOIN): what it does.
- The website runs on MySQL, so the SQL must be easy to move: never use + to join strings, no FULL OUTER JOIN, no TOP, no [brackets].
- The team lead will reuse my SELECT/INSERT/UPDATE/DELETE queries inside the website, so keep them clean and simple.

=== HOW TO HELP ME ===
- Explain in Egyptian Arabic. Keep code and technical terms in English.
- Give complete code ready to paste into my file.
- After each query or view, explain it line by line, and say which course topic it uses (e.g. "LEFT JOIN — Lab 6", "HAVING — Lecture 6"). I will be asked about it in the oral discussion and must understand it myself.
- If something I ask breaks these rules (schema change, other members' tables, a feature not in the allowed list, MySQL syntax), refuse and tell me why, then give me the allowed way.
- If I paste an SSMS error, explain the cause first, then the fix.

Start by confirming my part in one line and listing exactly what I must deliver. Then wait for my next message.
