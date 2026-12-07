create database CricketApp

create table Player
(
Player_ID   int primary key,
Player_Name   varchar(20)  not null,
Age       int not null,
Gender    char(5) not null,
Role      varchar(30) not null,
Country    varchar(20)  not null
)
insert into Player values(101,'Virat Kohli',35,'M','Batsman','India')
insert into Player values(102,'Dhoni',40,'M','Wicket Keeper','India')
insert into Player values(103,'Hardik Pandya',33,'M','All Rounder','India')
insert into Player values(104,'Shubman Gill',29,'M','Bowler','India')
insert into Player values(105,'Cameron Green',26,'M','All Rounder','Australia')
insert into Player values(106,'Travis Head',30,'M','Batsman','Australia')
insert into Player values(107,'Alex Carey',27,'M','Bowler','Australia')
insert into Player values(108,'David Miller',46,'M','Bowler','South Africa')
insert into Player values(109,'Harry Brook ',47,'M','All Rounder','England')
insert into Player values(110,'Tom Latham:',34,'M','Wicket Keeper','New Zealand')

select * from Player

create table Team 
(
Team_ID  int primary key,
Team_Name   varchar(30)  not null,
Country    varchar(20)  not null,
Coach        varchar(15)  not null,
Ranking    int  unique
)
insert into Team values(201,'India Warriors','India','Gautam Gambhir', 1)
insert into Team values(202,'England Lions','England','Brendon Cullum', 8)
insert into Team values(203,'New Zealand Stars','New Zealand','Gary Stead', 10)
insert into Team values(204,'South Africa Kings','South Africa','Rob Walter', 12)
insert into Team values(205,'The Baggy Greens','Australia','Andrew McDonald', 4)
insert into Team values(206, 'Pakistan Tigers', 'Pakistan', 'Jason Gillespie', 20)
insert into Team values(207,'India Hitters','India','Rahul  Dravid', 18)

select * from Team

create table Match
(
Match_ID     int primary key,
Team1_ID     int  foreign key(Team1_ID) references Team(Team_ID),
Team2_ID     int   foreign key(Team2_ID) references Team(Team_ID),
Match_Date   date,
Venue        varchar(20),
Match_Type   varchar(30),
Winner_ID     int   foreign key(Winner_ID) references Team(Team_ID)
)
insert into Match values(301,201,202,'2026-01-10','Hyderabad','T20',201)
insert into Match values(302,203,204, '2026-01-15', 'London', 'ODI',203)
insert into Match values(303,201,205, '2026-02-05', 'Mumbai', 'T20',201)
insert into Match values(304,202,206, '2026-02-12', 'Sydney', 'Test',202)
insert into Match values(305,201,203, '2026-03-01', 'Delhi', 'T20',203)
insert into Match values(306,204,205, '2026-03-10', 'Auckland', 'ODI',204)

select * from Match

create table Player_Performance
(
    Performance_ID int primary key,
    Match_ID    int   foreign key(Match_ID) references Match(Match_ID),
    Player_ID  int  foreign key(Player_ID) references Player(Player_ID),
    Runs        int not null,
    Wickets     int not null,
    Catches      int not null
    )
insert into Player_Performance values(401,301,101,85,0,2)
insert into Player_Performance values(402,301,104,10,3,1)
insert into Player_Performance values(403,302,106,75,0,2)
insert into Player_Performance values(404,302,107,20,4,2)
insert into Player_Performance values(405,303,103,55,2,2)
insert into Player_Performance values(406,303,102,120,0,3)
insert into Player_Performance values(407,304,105,95,1,3)
insert into Player_Performance values(408,304,107,4,0,1)
insert into Player_Performance values(409,305,101,110,0,3)
insert into Player_Performance values(410,305,104,12,5,2)
insert into Player_Performance values(411,306,103,40,3,1)
insert into Player_Performance values(412,306,105,80,2,2)

select * from Player_Performance

create table Match_Official
(
Official_ID  int primary key,
Official_Name  varchar(30),
Role   varchar(20),
Country  varchar(15),
Match_ID   int foreign key(Match_ID) references Match(Match_ID)
)
insert into Match_Official values(501, 'Anil Kumar', 'Umpire', 'India', 301)
insert into Match_Official values(502, 'David Brown', 'Umpire', 'Australia', 302)
insert into Match_Official values(503, 'John Smith', 'Referee', 'England', 303)
insert into Match_Official values(504, 'Michael Lee', 'Umpire', 'New Zealand', 304)
insert into Match_Official values(505, 'Ravi Kumar', 'Umpire', 'India', 305)
insert into Match_Official values(506, 'Peter Jones', 'Referee', 'South Africa', 306)

select * from Match_Official


/*1*/select Player_Name, Country from Player
where Role = 'Batsman' and age>25

/*2*/select Player_Name from Player
where Age<30

/*3*/select * from Team 
where Ranking <=10

/*4*/select Match_ID, Venue, Match_Type from Match
where Match_Type = 'T20' and Venue = 'Mumbai'

/*5*/select Player_ID, Runs, Wickets from Player_Performance
where  Runs>50 or Wickets>2

/*6*/ select distinct Country from Player 

/*7*/ select distinct Match_Type from Match

/*8*/ select Player_Name from Player
where Player_Name like 'S%' and Country = 'India'

/*9*/ select count(*) as Total_Players from Player
where Country = 'India'

/*10*/ select max(Runs) from Player_Performance

/*11*/ select avg(Runs) from Player_Performance
where Runs > 20

/*12*/ select count(*) as Total_Wickets from Player_Performance

/*13*/ select min(Catches),max(Catches),avg(catches) from Player_Performance

/*14*/ select count(*) as Total_Players from Player
where Age >25
group by Role

/*15*/ select count(*)as Total_Players from Player
where  Role = 'Bowler'
group by Country

/*16*/select p.Player_Id, p.Player_name,
sum(pp.Runs) as Total_Runs from Player p 
join Player_Performance pp on p.Player_Id = pp.Player_Id
where pp.runs>20 group by p.Player_Id, p.Player_Name

/*17*/select Match_Id, sum(wickets) as Total_Wickets from Player_Performance 
where Wickets > 0 group by Match_Id


/*18*/ select Country, count(*) Total_Player from Player
group by Country 
having count(*)>2


/*19*/select Player_ID, count(*) Total_Runs from Player_Performance
group by Player_ID
having sum(Runs)>100


/*20*/ select Match_ID, sum(Wickets) as Total_Wickets from Player_Performance
group by Match_ID
having sum(Wickets)>3

/*21*/ select  Player_ID, sum(Runs) as Total_Runs from Player_Performance
group by Player_ID
having sum(Runs)>100
order by Total_Runs Desc

/*22*/ select Player_ID, avg(Runs) as Average_Runs from Player_Performance
group by Player_ID
having avg(Runs)>30
order by Average_Runs desc

/*23*/ update Team set Ranking = 1 
where Team_ID = 201

/*24*/ update Player set Age = Age+1
where Age>30 and Role = 'Batsman'

/*25*/ update Player_Performance set Catches = Catches+1
where Wickets>2 and Catches<3

/*26*/ delete from Player
where Age>45 and Country <> 'India'

/*27*/ delete from Player_Performance
where Runs<5 and Wickets = 0

/*28*/ delete from Team
where Ranking>15 and Country = 'India'

/*29*/ select P.Player_Name, P.Role, PP.Runs from Player P
join Player_Performance PP
on P.Player_ID = PP.Player_ID

/*30*/ select T.Team_Name, M.Match_Date, M.Venue from Team T
join Match M
on T.Team_ID = M.Team1_ID

/*31*/ select P.Player_Name, M.Match_ID, M.Runs, M.Wickets from Player P
join Player_Performance M
on P.Player_ID = M.Player_ID
where M.Runs>50

/* 32 */ select P.Player_Name, M.Match_Date, M.Venue, PP.Runs from Player P
join Player_Performance PP
on P.Player_ID = PP.Player_ID
join Match M
on PP.Match_ID = M.Match_ID

/* 33 */ select P.Player_Name, M.Match_Type, M.Venue, PP.Wickets from Player P
join Player_Performance PP
on P.Player_ID = PP.Player_ID
join Match M
on PP.Match_ID = M.Match_ID
where PP.Wickets > 2

/* 34 */ select Player_Name from Player
where Player_ID in(select Player_ID from Player_Performance
    where Runs > (select avg(Runs) from Player_Performance)
)

/* 35 */select P.Player_Name from Player P
join Player_Performance PP
on P.Player_ID = PP.Player_ID
group by P.Player_ID, P.Player_Name
having sum(PP.Runs) >( select sum(Runs) from Player_Performance
                          where Player_ID = 104
                         )