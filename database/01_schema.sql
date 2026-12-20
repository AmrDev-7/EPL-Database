/* ==========================================================
   EPL_DB  |  01_schema.sql
   Owner   : Team Lead
   Purpose : All tables, keys and constraints (Relational Schema)
   Order   : Parent tables first, then child tables
   ========================================================== */
USE EPL_DB;
GO

/* ----------------------------------------------------------
   1) Stadium
   ---------------------------------------------------------- */
CREATE TABLE Stadium (
    Stadium_ID      INT            NOT NULL,
    Stadium_Name    VARCHAR(100)  NOT NULL,
    City            VARCHAR(50)   NOT NULL,
    Capacity        INT            NOT NULL,
    CONSTRAINT PK_Stadium          PRIMARY KEY (Stadium_ID),
    CONSTRAINT UQ_Stadium_Name     UNIQUE (Stadium_Name),
    CONSTRAINT CK_Stadium_Capacity CHECK (Capacity > 0)
);
GO

/* ----------------------------------------------------------
   2) Manager
   Derived (not stored): Age, Number_Of_Teams_Managed
   ---------------------------------------------------------- */
CREATE TABLE Manager (
    Manager_ID             INT            NOT NULL,
    First_Name             VARCHAR(50)   NOT NULL,
    Last_Name              VARCHAR(50)   NOT NULL,
    Nationality            VARCHAR(50)   NOT NULL,
    Birth_Date             DATE           NOT NULL,
    Total_Matches_Managed  INT            NOT NULL CONSTRAINT DF_Manager_Matches DEFAULT 0,
    Total_Wins             INT            NOT NULL CONSTRAINT DF_Manager_Wins    DEFAULT 0,
    Image_URL              VARCHAR(300)  NULL,
    CONSTRAINT PK_Manager         PRIMARY KEY (Manager_ID),
    CONSTRAINT CK_Manager_Stats   CHECK (Total_Matches_Managed >= 0 AND Total_Wins >= 0),
    CONSTRAINT CK_Manager_Wins    CHECK (Total_Wins <= Total_Matches_Managed)
);
GO

/* ----------------------------------------------------------
   3) Team
   Has_Home (1:1)  -> Stadium_ID         FK + UNIQUE
   Manages  (1:1)  -> Current_Manager_ID FK (NULL allowed)
   Derived (not stored): Total_Titles
   ---------------------------------------------------------- */
CREATE TABLE Team (
    Team_ID             INT            NOT NULL,
    Team_Name           VARCHAR(100)  NOT NULL,
    City                VARCHAR(50)   NOT NULL,
    Founded_Year        INT            NULL,
    Club_Logo_URL       VARCHAR(300)  NULL,
    Stadium_ID          INT            NOT NULL,
    Current_Manager_ID  INT            NULL,
    CONSTRAINT PK_Team            PRIMARY KEY (Team_ID),
    CONSTRAINT UQ_Team_Name       UNIQUE (Team_Name),
    CONSTRAINT UQ_Team_Stadium    UNIQUE (Stadium_ID),
    CONSTRAINT CK_Team_Founded    CHECK (Founded_Year BETWEEN 1850 AND 2026),
    CONSTRAINT FK_Team_Stadium    FOREIGN KEY (Stadium_ID)         REFERENCES Stadium (Stadium_ID),
    CONSTRAINT FK_Team_Manager    FOREIGN KEY (Current_Manager_ID) REFERENCES Manager (Manager_ID)
);
GO


/* ----------------------------------------------------------
   4) Users   (named Users because USER is a reserved word)
   Follows (1:M) -> Favorite_Team_ID FK
   ---------------------------------------------------------- */
CREATE TABLE Users (
    User_ID            INT            IDENTITY(1,1) NOT NULL,
    Username           VARCHAR(50)   NOT NULL,
    Email              VARCHAR(100)  NOT NULL,
    Password           VARCHAR(255)  NOT NULL,
    Role               VARCHAR(10)   NOT NULL CONSTRAINT DF_Users_Role    DEFAULT 'Fan',
    Registration_Date  DATE           NOT NULL CONSTRAINT DF_Users_RegDate DEFAULT GETDATE(),
    Favorite_Team_ID   INT            NOT NULL,
    CONSTRAINT PK_Users           PRIMARY KEY (User_ID),
    CONSTRAINT UQ_Users_Username  UNIQUE (Username),
    CONSTRAINT UQ_Users_Email     UNIQUE (Email),
    CONSTRAINT CK_Users_Email     CHECK (Email LIKE '%_@_%._%'),
    CONSTRAINT CK_Users_Role      CHECK (Role IN ('Admin', 'Fan')),
    CONSTRAINT FK_Users_Team      FOREIGN KEY (Favorite_Team_ID) REFERENCES Team (Team_ID)
);
GO

/* ----------------------------------------------------------
   5) Player
   Plays_For (1:M) -> Current_Team_ID FK (NULL = retired / outside our 20 teams)
   Derived (not stored): Age, Number_Of_Teams_Played_For, Total_Career_Awards
   ---------------------------------------------------------- */
CREATE TABLE Player (
    Player_ID             INT            NOT NULL,
    First_Name            VARCHAR(50)   NOT NULL,
    Last_Name             VARCHAR(50)   NOT NULL,
    Nationality           VARCHAR(50)   NOT NULL,
    Position              VARCHAR(20)   NOT NULL,
    Birth_Date            DATE           NOT NULL,
    Market_Value          DECIMAL(6,2)   NULL,          -- in million EUR, NULL for retired players
    Total_Matches_Played  INT            NOT NULL CONSTRAINT DF_Player_Matches DEFAULT 0,
    Total_Career_Goals    INT            NOT NULL CONSTRAINT DF_Player_Goals   DEFAULT 0,
    Total_Career_Assists  INT            NOT NULL CONSTRAINT DF_Player_Assists DEFAULT 0,
    Image_URL             VARCHAR(300)  NULL,
    Current_Team_ID       INT            NULL,
	Overall_Rating        INT            NULL,          -- for Build Your Squad / 1v1 (website)
    Detailed_Position     VARCHAR(3)     NULL,          -- GK, LB, CB, RB, CM, CAM, LW, ST, RW
    CONSTRAINT PK_Player              PRIMARY KEY (Player_ID),
    CONSTRAINT CK_Player_Position     CHECK (Position IN ('Goalkeeper', 'Defender', 'Midfielder', 'Forward')),
    CONSTRAINT CK_Player_Market_Value CHECK (Market_Value >= 0),
    CONSTRAINT CK_Player_Stats        CHECK (Total_Matches_Played >= 0 AND Total_Career_Goals >= 0 AND Total_Career_Assists >= 0),
	CONSTRAINT CK_Player_Rating       CHECK (Overall_Rating BETWEEN 1 AND 99),
    CONSTRAINT CK_Player_DetailedPos  CHECK (Detailed_Position IN ('GK','LB','CB','RB','CM','CAM','LW','ST','RW')),
    CONSTRAINT CK_Player_PosMatch     CHECK (
           (Position = 'Goalkeeper' AND Detailed_Position = 'GK')
        OR (Position = 'Defender'   AND Detailed_Position IN ('LB','CB','RB'))
        OR (Position = 'Midfielder' AND Detailed_Position IN ('CM','CAM'))
        OR (Position = 'Forward'    AND Detailed_Position IN ('LW','ST','RW'))
    ),
    CONSTRAINT FK_Player_Team         FOREIGN KEY (Current_Team_ID) REFERENCES Team (Team_ID)
);
GO

/* ----------------------------------------------------------
   6) Played_For   (M:N Player - Team, full career history)
   Start_Date is part of the PK: a player can return to the same club.
   ---------------------------------------------------------- */
CREATE TABLE Played_For (
    Player_ID                 INT   NOT NULL,
    Team_ID                   INT   NOT NULL,
    Start_Date                DATE  NOT NULL,
    End_Date                  DATE  NULL,               -- NULL = still at the club
    Matches_Played_With_Team  INT   NOT NULL CONSTRAINT DF_PlayedFor_Matches DEFAULT 0,
    Goals_With_Team           INT   NOT NULL CONSTRAINT DF_PlayedFor_Goals   DEFAULT 0,
    Assists_With_Team         INT   NOT NULL CONSTRAINT DF_PlayedFor_Assists DEFAULT 0,
    CONSTRAINT PK_Played_For        PRIMARY KEY (Player_ID, Team_ID, Start_Date),
    CONSTRAINT FK_PlayedFor_Player  FOREIGN KEY (Player_ID) REFERENCES Player (Player_ID),
    CONSTRAINT FK_PlayedFor_Team    FOREIGN KEY (Team_ID)   REFERENCES Team (Team_ID),
    CONSTRAINT CK_PlayedFor_Dates   CHECK (End_Date IS NULL OR End_Date > Start_Date),
    CONSTRAINT CK_PlayedFor_Stats   CHECK (Matches_Played_With_Team >= 0 AND Goals_With_Team >= 0 AND Assists_With_Team >= 0)
);
GO

/* ----------------------------------------------------------
   7) Managed   (M:N Manager - Team, full managing history)
   ---------------------------------------------------------- */
CREATE TABLE Managed (
    Manager_ID       INT   NOT NULL,
    Team_ID          INT   NOT NULL,
    Start_Date       DATE  NOT NULL,
    End_Date         DATE  NULL,                        -- NULL = still managing
    Matches_Managed  INT   NOT NULL CONSTRAINT DF_Managed_Matches DEFAULT 0,
    Wins_With_Team   INT   NOT NULL CONSTRAINT DF_Managed_Wins    DEFAULT 0,
    CONSTRAINT PK_Managed          PRIMARY KEY (Manager_ID, Team_ID, Start_Date),
    CONSTRAINT FK_Managed_Manager  FOREIGN KEY (Manager_ID) REFERENCES Manager (Manager_ID),
    CONSTRAINT FK_Managed_Team     FOREIGN KEY (Team_ID)    REFERENCES Team (Team_ID),
    CONSTRAINT CK_Managed_Dates    CHECK (End_Date IS NULL OR End_Date > Start_Date),
    CONSTRAINT CK_Managed_Stats    CHECK (Matches_Managed >= 0 AND Wins_With_Team >= 0 AND Wins_With_Team <= Matches_Managed)
);
GO

/* ----------------------------------------------------------
   8) Player_Award
   ---------------------------------------------------------- */
CREATE TABLE Player_Award (
    Award_ID    INT            NOT NULL,
    Award_Name  VARCHAR(100)  NOT NULL,
    Award_Type  VARCHAR(30)   NOT NULL,
    CONSTRAINT PK_Player_Award    PRIMARY KEY (Award_ID),
    CONSTRAINT UQ_Award_Name      UNIQUE (Award_Name),
    CONSTRAINT CK_Award_Type      CHECK (Award_Type IN ('Scoring', 'Overall', 'Playmaking', 'Goalkeeping', 'Young Player'))
);
GO

/* ----------------------------------------------------------
   9) Wins_Award   (M:N Player - Player_Award)
   ---------------------------------------------------------- */
CREATE TABLE Wins_Award (
    Player_ID  INT  NOT NULL,
    Award_ID   INT  NOT NULL,
    Times_Won  INT  NOT NULL,
    CONSTRAINT PK_Wins_Award        PRIMARY KEY (Player_ID, Award_ID),
    CONSTRAINT FK_WinsAward_Player  FOREIGN KEY (Player_ID) REFERENCES Player (Player_ID),
    CONSTRAINT FK_WinsAward_Award   FOREIGN KEY (Award_ID)  REFERENCES Player_Award (Award_ID),
    CONSTRAINT CK_WinsAward_Times   CHECK (Times_Won >= 1)
);
GO

/* ----------------------------------------------------------
   10) Wins_Award_Years   (multivalued attribute Years_Won)
   Year_Won = the year the season ended (2015/16 -> 2016)
   ---------------------------------------------------------- */
CREATE TABLE Wins_Award_Years (
    Player_ID  INT  NOT NULL,
    Award_ID   INT  NOT NULL,
    Year_Won   INT  NOT NULL,
    CONSTRAINT PK_Wins_Award_Years   PRIMARY KEY (Player_ID, Award_ID, Year_Won),
    CONSTRAINT FK_AwardYears_Wins    FOREIGN KEY (Player_ID, Award_ID)
                                     REFERENCES Wins_Award (Player_ID, Award_ID) ON DELETE CASCADE,
    CONSTRAINT CK_AwardYears_Year    CHECK (Year_Won BETWEEN 1993 AND 2026)
);
GO

/* ----------------------------------------------------------
   11) Trophy
   ---------------------------------------------------------- */
CREATE TABLE Trophy (
    Trophy_ID    INT            NOT NULL,
    Trophy_Name  VARCHAR(100)  NOT NULL,
    Category     VARCHAR(30)   NOT NULL,
    CONSTRAINT PK_Trophy          PRIMARY KEY (Trophy_ID),
    CONSTRAINT UQ_Trophy_Name     UNIQUE (Trophy_Name),
    CONSTRAINT CK_Trophy_Category CHECK (Category IN ('League', 'Domestic Cup', 'Super Cup', 'European'))
);
GO

/* ----------------------------------------------------------
   12) Wins_Trophy   (M:N Team - Trophy)
   ---------------------------------------------------------- */
CREATE TABLE Wins_Trophy (
    Team_ID           INT  NOT NULL,
    Trophy_ID         INT  NOT NULL,
    Number_Of_Titles  INT  NOT NULL,
    CONSTRAINT PK_Wins_Trophy        PRIMARY KEY (Team_ID, Trophy_ID),
    CONSTRAINT FK_WinsTrophy_Team    FOREIGN KEY (Team_ID)   REFERENCES Team (Team_ID),
    CONSTRAINT FK_WinsTrophy_Trophy  FOREIGN KEY (Trophy_ID) REFERENCES Trophy (Trophy_ID),
    CONSTRAINT CK_WinsTrophy_Titles  CHECK (Number_Of_Titles >= 1)
);
GO

/* ----------------------------------------------------------
   13) Wins_Trophy_Years   (multivalued attribute Years_Won)
   ---------------------------------------------------------- */
CREATE TABLE Wins_Trophy_Years (
    Team_ID    INT  NOT NULL,
    Trophy_ID  INT  NOT NULL,
    Year_Won   INT  NOT NULL,
    CONSTRAINT PK_Wins_Trophy_Years  PRIMARY KEY (Team_ID, Trophy_ID, Year_Won),
    CONSTRAINT FK_TrophyYears_Wins   FOREIGN KEY (Team_ID, Trophy_ID)
                                     REFERENCES Wins_Trophy (Team_ID, Trophy_ID) ON DELETE CASCADE,
    CONSTRAINT CK_TrophyYears_Year   CHECK (Year_Won BETWEEN 1993 AND 2026)
);
GO

PRINT '01_schema.sql : 13 tables created';
GO
