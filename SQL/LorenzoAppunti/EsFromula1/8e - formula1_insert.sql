-- GP sta per Gran Premio o Grand Prix
-- OUT sta per gare non finita
-- PL sta per gare iniziata dopo (Pit Lane)

create database formula1;
use formula1;

create table teams(
id int primary key auto_increment,
name varchar(45),
country varchar(45),
engine varchar(45)
);

create table drivers(
id int primary key auto_increment,
name varchar(45),
board_name varchar(3),
number varchar(2),
country varchar(45),
date_born date
);

create table circuits(
ID int primary key auto_increment, 
NAME varchar(45), 
CITY varchar(45), 
COUNTRY varchar(45), 
LAPS int, 
LENGTH int, 
WR_TIME varchar(10)
);

create table seasons(
year int primary key auto_increment
);


create table teams_stands(
ID int primary key auto_increment, 
ID_SEASON int, 
ID_TEAM int, 
POINTS int,
foreign key (ID_SEASON) references seasons(year) on update cascade on delete cascade,
foreign key (ID_TEAM) references teams(id) on update cascade on delete cascade
);

create table drivers_stands(
ID int primary key auto_increment,
ID_SEASON int, 
ID_DRIVER int, 
ID_DRIVER_TEAM int, 
POINTS int,
foreign key (ID_SEASON) references seasons(year) on update cascade on delete cascade,
foreign key (ID_DRIVER) references drivers(id) on update cascade on delete cascade,
foreign key (ID_DRIVER_TEAM) references teams(id) on update cascade 
);


create table races (
ID int primary key auto_increment, 
ID_SEASON int, 
ID_CIRCUIT int,
DATE_RACE date, 
ID_DRIVER_WIN int, 
ID_DRIVER_POLE int, 
ID_DRIVER_FASTLAP int,
foreign key (ID_SEASON) references seasons(year) on update cascade on delete cascade,
foreign key (ID_CIRCUIT) references circuits(id) on update cascade,
foreign key (ID_DRIVER_WIN) references drivers(id) on update cascade,
foreign key (ID_DRIVER_POLE) references drivers(id) on update cascade,
foreign key (ID_DRIVER_FASTLAP) references drivers(id) on update cascade
);

create table race_details(
ID int primary key auto_increment, 
ID_RACE int, 
ID_DRIVER int , 
ID_DRIVER_TEAM int, 
START_POS varchar(3), 
END_POS varchar(3),
foreign key (ID_RACE) references races(id) on update cascade on delete cascade,
foreign key (ID_DRIVER) references drivers(id) on update cascade on delete cascade,
foreign key (ID_DRIVER_TEAM) references teams(id) on update cascade
);

-- inserisco i teams
insert into teams (ID,NAME,COUNTRY,ENGINE) values (1, 'Ferrari', 'Italy', 'Ferrari En.');
insert into teams (ID,NAME,COUNTRY,ENGINE) values (2, 'Alfa Romeo', 'Switzerland', 'Ferrari En.');
insert into teams (ID,NAME,COUNTRY,ENGINE) values (3, 'Haas', 'United States', 'Ferrari En.');
insert into teams (ID,NAME,COUNTRY,ENGINE) values (4, 'Mercedes', 'United Kingdom', 'Mercedes En.');
insert into teams (ID,NAME,COUNTRY,ENGINE) values (5, 'Aston Martin', 'United Kingdom', 'Mercedes En.');
insert into teams (ID,NAME,COUNTRY,ENGINE) values (6, 'McLaren', 'United Kingdom', 'Mercedes En.');
insert into teams (ID,NAME,COUNTRY,ENGINE) values (7, 'Williams', 'United Kingdom', 'Mercedes En.');
insert into teams (ID,NAME,COUNTRY,ENGINE) values (8, 'Red Bull', 'United Kingdom', 'Honda En.');
insert into teams (ID,NAME,COUNTRY,ENGINE) values (9, 'Alpha Tauri', 'Italy', 'Honda En.');
insert into teams (ID,NAME,COUNTRY,ENGINE) values (10, 'Alpine', 'United Kingdom', 'Renault En.');

-- inserisco i drivers
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (1, 'Lando Norris', 'NOR' , '4' ,'United Kingdom' , '1999-11-13');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (2, 'Sergio Perez', 'PER' , '11' ,'Mexico' , '1990-01-26');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (3, 'Fernando Alonso', 'ALO' , '14' ,'Spain' , '1981-07-29');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (4, 'Lewis Hamilton', 'HAM' , '44' ,'United Kingdom' , '1985-01-07');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (5, 'Carlos Sainz', 'SAI' , '55' ,'Spain' , '1994-09-01');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (6, 'Lance Stroll', 'STR' , '18' ,'Canada' , '1998-10-29');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (7, 'George Russell', 'RUS' , '63' ,'United Kingdom' , '1998-02-15');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (8, 'Nico Hulkenberg', 'HUL' , '27' ,'Germany' , '1987-08-19');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (9, 'Charles Leclerc', 'LEC' , '16' ,'Monaco' , '1997-10-16');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (10, 'Valtteri Bottas', 'BOT' , '77' ,'Finland' , '1989-08-28');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (11, 'Esteban Ocon', 'OCO' , '31' ,'France' , '1996-09-17');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (12, 'Oscar Piastri', 'PIA' , '81' ,'Australia' , '2001-04-06');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (13, 'Pierre Gasly ', 'GAS' , '10' ,'France' , '1996-02-07');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (14, 'Guanyu Zhou', 'ZHO' , '24' ,'China' , '1999-05-30');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (15, 'Yuki Tsunoda', 'TSU' , '22' ,'Japan' , '2000-05-11');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (16, 'Kevin Magnussen', 'MAG' , '20' ,'Denmark' , '1992-10-05');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (17, 'Alexander Albon', 'ALB' , '23' ,'Thailand' , '1996-03-23');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (18, 'Logan Sargeant', 'SAR' , '2' ,'United States' , '2000-12-31');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (19, 'Nyck de Vries', 'VRI' , '21' ,'Netherlands' , '1995-03-06');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (20, 'Max Verstappen', 'VER' , '1' ,'Netherlands' , '1997-09-30');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (21, 'Daniel Ricciardo', 'RIC' , '3' ,'Australia' , '1989-07-01');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (22, 'Sebastian Vettel', 'VET' , '5' ,'Germany' , '1987-07-03');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (23, 'Mick Schumacher', 'MSC' , '47' ,'Germany' , '1999-03-22');
insert into drivers (ID, NAME, BOARD_NAME, NUMBER, COUNTRY, DATE_BORN) values (24, 'Nicholas Latifi', 'LAT' , '6' ,'Canada' , '1995-06-29');

-- inserisco i circuiti
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (1, 'Albert Park Circuit' ,'Melbourne' ,'Australia' , 58, 5278, '1:20:235');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (2, 'Autodromo Enzo e Dino Ferrari' ,'Imola' ,'Italy' , 63, 4909, '1:15:484');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (3, 'Autodromo Hermanos Rodriguez' ,'Mexico City' ,'Mexico' , 71, 4304, '1:17:774');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (4, 'Autodromo Jose Carlos Pace Interlagos' ,'Sao Paulo' ,'Brazil' , 71, 4309, '1:10:540');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (5, 'Autodromo Nazionale di Monza' ,'Monza' ,'Italy' , 53, 5793, '1:21:046');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (6, 'Bahrain International Circuit' ,'Sakhir' ,'Bahrain' , 57, 5412, '1:31:447');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (7, 'Baku City Circuit' ,'Baku' ,'Azerbaijan' , 51, 6003, '1:43:009');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (8, 'Circuit de Barcelona-Catalunya' ,'Montmelo' ,'Spain' , 66, 4675, '1:16:741');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (9, 'Circuit de Monaco' ,'Monte Carlo' ,'Monaco' , 78, 3337, '1:12:909');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (10, 'Circuit de Spa - Francorchamps' ,'Stavelot' ,'Belgium' , 44, 7004, '1:46:286');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (11, 'Circuit Gilles-Villeneuve' ,'Montreal' ,'Canada' , 70, 4361, '1:13:078');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (12, 'Circuit of the Americas' ,'Austin' ,'United States' , 56, 5513, '1:36:169');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (13, 'Circuit Zandvoort' ,'Zandvoort' ,'Netherlands' , 72, 4259, '1:11:097');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (14, 'Hungaroring' ,'Mogyorod' ,'Hungary' , 70, 4381, '1:16:627');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (15, 'Jeddah Corniche Circuit' ,'Jeddah' ,'Saudi Arabia' , 50, 6174, '1:30:734');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (16, 'Las Vegas Street Circuit' ,'Paradise' ,'United States' , 50, 6120, 'null');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (17, 'Losail International Circuit' ,'Doha' ,'Qatar' , 57, 5418, '1:23:196');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (18, 'Marina Bay Street Circuit' ,'Marina Bay' ,'Singapore' , 61, 5063, '1:36:015');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (19, 'Miami International Autodrome' ,'Miami Gardens' ,'United States' , 57, 5412, '1:31:361');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (20, 'Red Bull Ring' ,'Spielberg' ,'Austria' , 71, 4318, '1:05:619');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (21, 'Silverstone Circuit' ,'Silverstone' ,'United Kingdom' , 52, 5891, '1:27:097');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (22, 'Suzuka International Racing Course' ,'Suzuka' ,'Japan' , 53, 5807, '1:30:983');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (23, 'Yas Marina Circuit' ,'Abu Dhabi' ,'United Arab Emirates' , 55, 5281, '1:26:103');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (24, 'Sochi Autodrom' ,'Soci' ,'Russia' , 53, 5848, '1:35:761');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (25, 'Autodromo Internazionale del Mugello' ,'Scarperia e San Piero' ,'Italy' , 59, 5245, '1:18:833');
insert into circuits (ID, NAME, CITY, COUNTRY, LAPS, LENGTH, WR_TIME) values (26, 'Circuit Paul Ricard' ,'Le Castellet' ,'France' , 53, 5842, '1:32:740');


-- insert seasons
insert into seasons (YEAR) values (2023);
insert into seasons (YEAR) values (2022);

-- team_stands
insert into teams_stands (ID, ID_SEASON, ID_TEAM, POINTS) values (1, 2023, 8, 123);
insert into teams_stands (ID, ID_SEASON, ID_TEAM, POINTS) values (2, 2023, 5, 65);
insert into teams_stands (ID, ID_SEASON, ID_TEAM, POINTS) values (3, 2023, 4, 56);
insert into teams_stands (ID, ID_SEASON, ID_TEAM, POINTS) values (4, 2023, 1, 26);
insert into teams_stands (ID, ID_SEASON, ID_TEAM, POINTS) values (5, 2023, 6, 12);
insert into teams_stands (ID, ID_SEASON, ID_TEAM, POINTS) values (6, 2023, 10, 8);
insert into teams_stands (ID, ID_SEASON, ID_TEAM, POINTS) values (7, 2023, 3, 7);
insert into teams_stands (ID, ID_SEASON, ID_TEAM, POINTS) values (8, 2023, 2, 6);
insert into teams_stands (ID, ID_SEASON, ID_TEAM, POINTS) values (9, 2023, 9, 1);
insert into teams_stands (ID, ID_SEASON, ID_TEAM, POINTS) values (10, 2023, 7, 1);
insert into teams_stands (ID, ID_SEASON, ID_TEAM, POINTS) values (11, 2022, 8, 759);
insert into teams_stands (ID, ID_SEASON, ID_TEAM, POINTS) values (12, 2022, 1, 554);
insert into teams_stands (ID, ID_SEASON, ID_TEAM, POINTS) values (13, 2022, 4, 515);
insert into teams_stands (ID, ID_SEASON, ID_TEAM, POINTS) values (14, 2022, 10, 173);
insert into teams_stands (ID, ID_SEASON, ID_TEAM, POINTS) values (15, 2022, 6, 159);
insert into teams_stands (ID, ID_SEASON, ID_TEAM, POINTS) values (16, 2022, 2, 55);
insert into teams_stands (ID, ID_SEASON, ID_TEAM, POINTS) values (17, 2022, 5, 55);
insert into teams_stands (ID, ID_SEASON, ID_TEAM, POINTS) values (18, 2022, 3, 37);
insert into teams_stands (ID, ID_SEASON, ID_TEAM, POINTS) values (19, 2022, 9, 35);
insert into teams_stands (ID, ID_SEASON, ID_TEAM, POINTS) values (20, 2022, 7, 8);

-- driver stands
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (1, 2023, 20, 8, 69);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (2, 2023, 2, 8, 54);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (3, 2023, 3, 5, 45);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (4, 2023, 4, 4, 38);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (5, 2023, 5, 1, 20);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (6, 2023, 6, 5, 20);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (7, 2023, 7, 4, 18);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (8, 2023, 1, 6, 8);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (9, 2023, 8, 3, 6);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (10, 2023, 9, 1, 6);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (11, 2023, 10, 2, 4);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (12, 2023, 11, 10, 4);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (13, 2023, 12, 6, 4);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (14, 2023, 13, 10, 4);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (15, 2023, 14, 2, 2);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (16, 2023, 15, 9, 1);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (17, 2023, 16, 3, 1);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (18, 2023, 17, 7, 1);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (19, 2023, 18, 7, 0);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (20, 2023, 19, 9, 0);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (21, 2022, 20, 8, 454);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (22, 2022, 9, 1, 308);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (23, 2022, 2, 8, 305);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (24, 2022, 7, 4, 275);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (25, 2022, 5, 1, 246);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (26, 2022, 4, 4, 240);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (27, 2022, 1, 6, 122);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (28, 2022, 11, 10, 92);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (29, 2022, 3, 10, 81);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (30, 2022, 10, 2, 49);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (31, 2022, 21, 6, 37);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (32, 2022, 22, 5, 37);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (33, 2022, 16, 3, 25);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (34, 2022, 13, 9, 23);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (35, 2022, 6, 5, 18);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (36, 2022, 23, 3, 12);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (37, 2022, 15, 9, 12);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (38, 2022, 14, 2, 6);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (39, 2022, 17, 7, 4);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (40, 2022, 24, 7, 2);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (41, 2022, 19, 7, 2);
insert into drivers_stands (ID, ID_SEASON, ID_DRIVER, ID_DRIVER_TEAM, POINTS) values (42, 2022, 8, 5, 0);

-- races

insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (1, 2023, 6, '2023-03-05', 20, 20, 14);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (2, 2023, 15, '2023-03-19', 2, 2, 20);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (3, 2023, 1, '2023-04-02', 20, 20, 2);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (4, 2023, 7, '2023-04-30', null, null, null);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (5, 2023, 19, '2023-05-07', null, null, null);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (6, 2023, 2, '2023-05-21', null, null, null);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (7, 2023, 9, '2023-05-28', null, null, null);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (8, 2023, 8, '2023-06-04', null, null, null);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (9, 2023, 11, '2023-06-18', null, null, null);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (10, 2023, 20, '2023-07-02', null, null, null);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (11, 2023, 21, '2023-07-09', null, null, null);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (12, 2023, 14, '2023-07-23', null, null, null);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (13, 2023, 10, '2023-07-30', null, null, null);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (14, 2023, 13, '2023-08-27', null, null, null);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (15, 2023, 5, '2023-09-03', null, null, null);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (16, 2023, 18, '2023-09-17', null, null, null);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (17, 2023, 22, '2023-09-24', null, null, null);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (18, 2023, 17, '2023-10-08', null, null, null);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (19, 2023, 12, '2023-10-22', null, null, null);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (20, 2023, 3, '2023-10-29', null, null, null);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (21, 2023, 4, '2023-11-05', null, null, null);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (22, 2023, 16, '2023-11-19', null, null, null);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (23, 2023, 23, '2023-11-26', null, null, null);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (24, 2022, 6, '2022-03-20', 9, 9, 9);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (25, 2022, 15, '2022-03-27', 20, 2, 9);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (26, 2022, 1, '2022-04-10', 9, 9, 9);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (27, 2022, 2, '2022-04-24', 20, 20, 20);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (28, 2022, 19, '2022-05-08', 20, 9, 20);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (29, 2022, 8, '2022-05-22', 20, 9, 2);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (30, 2022, 9, '2022-05-29', 2, 9, 1);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (31, 2022, 7, '2022-06-12', 20, 9, 2);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (32, 2022, 11, '2022-06-19', 20, 20, 5);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (33, 2022, 21, '2022-07-03', 5, 5, 4);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (34, 2022, 20, '2022-07-10', 9, 20, 20);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (35, 2022, 26, '2022-07-24', 20, 9, 5);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (36, 2022, 14, '2022-07-31', 20, 7, 4);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (37, 2022, 10, '2022-08-28', 20, 5, 20);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (38, 2022, 13, '2022-09-04', 20, 20, 20);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (39, 2022, 5, '2022-09-11', 20, 9, 2);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (40, 2022, 18, '2022-10-02', 2, 9, 7);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (41, 2022, 22, '2022-10-09', 20, 20, 14);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (42, 2022, 12, '2022-10-23', 20, 5, 7);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (43, 2022, 3, '2022-10-30', 20, 20, 7);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (44, 2022, 4, '2022-11-13', 7, 16, 7);
insert into races (ID, ID_SEASON, ID_CIRCUIT, DATE_RACE, ID_DRIVER_WIN, ID_DRIVER_POLE, ID_DRIVER_FASTLAP) values (45, 2022, 23, '2022-11-20', 20, 20, 1);

-- race details
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(1, 1, 20, 8, '1', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(2, 1, 2, 8, '2', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(3, 1, 3, 5, '5', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(4, 1, 5, 1, '4', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(5, 1, 4, 4, '7', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(6, 1, 6, 5, '8', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(7, 1, 7, 4, '6', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(8, 1, 10, 2, '12', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(9, 1, 12, 10, '21', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(10, 1, 17, 7, '15', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(11, 1, 15, 9, '14', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(12, 1, 18, 7, '16', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(13, 1, 16, 3, '17', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(14, 1, 19, 9, '19', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(15, 1, 8, 3, '10', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(16, 1, 14, 2, '13', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(17, 1, 1, 6, '11', '17');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(18, 1, 11, 10, '9', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(19, 1, 9, 1, '3', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(20, 1, 12, 6, '18', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(21, 2, 2, 8, '1', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(22, 2, 20, 8, '15', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(23, 2, 3, 5, '2', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(24, 2, 7, 4, '3', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(25, 2, 4, 4, '7', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(26, 2, 5, 1, '4', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(27, 2, 9, 1, '12', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(28, 2, 11, 10, '6', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(29, 2, 13, 10, '9', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(30, 2, 16, 3, '13', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(31, 2, 15, 9, '16', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(32, 2, 8, 3, '10', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(33, 2, 14, 2, '11', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(34, 2, 19, 9, '18', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(35, 2, 12, 6, '8', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(36, 2, 18, 7, '20', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(37, 2, 1, 6, '19', '17');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(38, 2, 10, 2, '14', '18');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(39, 2, 17, 7, '17', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(40, 2, 6, 5, '5', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(41, 3, 20, 8, '1', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(42, 3, 4, 4, '3', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(43, 3, 3, 5, '4', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(44, 3, 6, 5, '6', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(45, 3, 2, 8, 'PL', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(46, 3, 1, 6, '13', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(47, 3, 8, 3, '10', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(48, 3, 12, 6, '16', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(49, 3, 14, 2, '17', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(50, 3, 15, 9, '12', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(51, 3, 10, 2, 'PL', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(52, 3, 5, 1, '5', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(53, 3, 13, 10, '9', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(54, 3, 11, 10, '11', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(55, 3, 19, 9, '15', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(56, 3, 18, 7, '18', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(57, 3, 16, 3, '14', '17');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(58, 3, 6, 4, '2', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(59, 3, 17, 7, '8', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(60, 3, 9, 1, '7', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(61, 24, 9, 1, '1', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(62, 24, 5, 1, '3', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(63, 24, 4, 4, '5', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(64, 24, 7, 4, '9', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(65, 24, 16, 3, '7', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(66, 24, 10, 2, '6', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(67, 24, 11, 10, '11', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(68, 24, 15, 9, '16', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(69, 24, 3, 10, '8', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(70, 24, 14, 2, '15', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(71, 24, 23, 3, '12', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(72, 24, 6, 5, '19', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(73, 24, 17, 7, '14', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(74, 24, 21, 6, '18', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(75, 24, 1, 6, '13', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(76, 24, 24, 7, '20', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(77, 24, 8, 5, '17', '17');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(78, 24, 2, 8, '4', '18');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(79, 24, 20, 8, '2', '19');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(80, 24, 13, 9, '10', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(81, 25, 20, 8, '4', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(82, 25, 9, 1, '2', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(83, 25, 5, 1, '3', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(84, 25, 2, 8, '1', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(85, 25, 7, 4, '6', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(86, 25, 11, 10, '5', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(87, 25, 1, 6, '11', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(88, 25, 13, 9, '9', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(89, 25, 16, 3, '10', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(90, 25, 4, 4, '15', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(91, 25, 14, 2, '12', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(92, 25, 8, 5, '17', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(93, 25, 6, 5, '13', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(94, 25, 17, 7, '16', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(95, 25, 10, 2, '8', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(96, 25, 3, 10, '7', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(97, 25, 21, 6, '14', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(98, 25, 24, 7, '18', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(99, 25, 23, 3, null, null);
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(100, 25, 15, 9, null, null);
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(101, 26, 9, 1, '1', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(102, 26, 2, 8, '3', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(103, 26, 7, 4, '6', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(104, 26, 4, 4, '5', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(105, 26, 1, 6, '4', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(106, 26, 21, 6, '7', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(107, 26, 11, 10, '8', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(108, 26, 10, 2, '12', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(109, 26, 13, 9, '11', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(110, 26, 17, 7, '20', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(111, 26, 14, 2, '14', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(112, 26, 6, 5, '19', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(113, 26, 23, 3, '15', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(114, 26, 16, 3, '16', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(115, 26, 15, 9, '13', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(116, 26, 24, 7, '18', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(117, 26, 3, 10, '10', '17');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(118, 26, 20, 8, '2', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(119, 26, 22, 5, '17', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(120, 26, 5, 1, '9', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(121, 27, 20, 8, '1', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(122, 27, 2, 8, '3', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(123, 27, 1, 6, '5', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(124, 27, 7, 4, '11', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(125, 27, 10, 2, '7', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(126, 27, 9, 1, '2', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(127, 27, 15, 9, '12', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(128, 27, 22, 5, '13', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(129, 27, 16, 3, '8', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(130, 27, 6, 5, '15', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(131, 27, 17, 7, '18', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(132, 27, 13, 9, '17', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(133, 27, 4, 4, '14', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(134, 27, 11, 10, '16', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(135, 27, 14, 2, 'PL', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(136, 27, 24, 7, '19', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(137, 27, 23, 3, '10', '17');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(138, 27, 21, 6, '6', '18');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(139, 27, 3, 10, '9', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(140, 27, 5, 1, '4', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(141, 28, 20, 8, '3', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(142, 28, 9, 1, '1', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(143, 28, 5, 1, '2', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(144, 28, 2, 8, '4', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(145, 28, 7, 4, '12', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(146, 28, 4, 4, '6', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(147, 28, 10, 2, '5', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(148, 28, 11, 10, '20', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(149, 28, 17, 7, '18', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(150, 28, 6, 5, 'PL', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(151, 28, 3, 10, '11', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(152, 28, 15, 9, '9', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(153, 28, 21, 6, '14', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(154, 28, 24, 7, '19', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(155, 28, 23, 3, '15', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(156, 28, 16, 3, '16', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(157, 28, 22, 5, 'PL', '17');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(158, 28, 13, 9, '7', '18');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(159, 28, 1, 6, '8', '19');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(160, 28, 14, 2, '17', '20');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(161, 29, 20, 8, '2', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(162, 29, 2, 8, '5', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(163, 29, 7, 4, '4', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(164, 29, 5, 1, '3', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(165, 29, 4, 4, '6', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(166, 29, 10, 2, '7', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(167, 29, 11, 10, '12', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(168, 29, 1, 6, '11', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(169, 29, 3, 10, '20', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(170, 29, 15, 9, '13', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(171, 29, 22, 5, '16', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(172, 29, 21, 6, '9', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(173, 29, 13, 9, '14', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(174, 29, 23, 3, '10', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(175, 29, 6, 5, '17', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(176, 29, 24, 7, '19', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(177, 29, 16, 3, '8', '17');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(178, 29, 17, 7, '18', '18');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(179, 29, 14, 2, '15', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(180, 29, 9, 1, '1', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(181, 30, 2, 8, '3', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(182, 30, 5, 1, '2', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(183, 30, 20, 8, '4', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(184, 30, 9, 1, '1', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(185, 30, 7, 4, '6', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(186, 30, 1, 6, '5', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(187, 30, 3, 10, '7', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(188, 30, 4, 4, '8', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(189, 30, 10, 2, '12', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(190, 30, 22, 5, '9', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(191, 30, 13, 9, '17', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(192, 30, 11, 10, '10', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(193, 30, 21, 6, '14', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(194, 30, 6, 5, '18', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(195, 30, 24, 7, '19', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(196, 30, 14, 2, '20', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(197, 30, 15, 9, '11', '17');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(198, 30, 17, 7, '16', '18');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(199, 30, 23, 3, '15', '19');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(200, 30, 16, 3, '13', '20');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(201, 31, 20, 8, '3', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(202, 31, 2, 8, '2', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(203, 31, 7, 4, '5', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(204, 31, 4, 4, '7', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(205, 31, 13, 9, '6', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(206, 31, 22, 5, '9', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(207, 31, 3, 10, '10', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(208, 31, 21, 6, '12', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(209, 31, 1, 6, '11', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(210, 31, 11, 10, '13', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(211, 31, 10, 2, '15', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(212, 31, 17, 7, '17', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(213, 31, 15, 9, '8', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(214, 31, 23, 3, '20', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(215, 31, 24, 7, '18', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(216, 31, 6, 5, '19', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(217, 31, 16, 3, '16', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(218, 31, 14, 2, '14', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(219, 31, 9, 1, '1', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(220, 31, 5, 1, '4', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(221, 32, 20, 8, '1', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(222, 32, 5, 1, '3', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(223, 32, 4, 4, '4', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(224, 32, 7, 4, '8', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(225, 32, 9, 1, '19', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(226, 32, 11, 10, '7', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(227, 32, 10, 2, '11', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(228, 32, 14, 2, '10', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(229, 32, 3, 10, '2', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(230, 32, 6, 5, '17', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(231, 32, 21, 6, '9', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(232, 32, 22, 5, '16', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(233, 32, 17, 7, '12', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(234, 32, 13, 9, '15', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(235, 32, 1, 6, '14', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(236, 32, 24, 7, '18', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(237, 32, 16, 3, '5', '17');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(238, 32, 15, 9, '20', '18');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(239, 32, 23, 3, '6', '19');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(240, 32, 2, 8, '13', '20');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(241, 33, 5, 1, '1', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(242, 33, 2, 8, '4', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(243, 33, 4, 4, '5', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(244, 33, 9, 1, '3', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(245, 33, 3, 10, '7', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(246, 33, 1, 6, '6', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(247, 33, 20, 8, '2', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(248, 33, 23, 3, '19', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(249, 33, 22, 5, '18', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(250, 33, 16, 3, '17', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(251, 33, 6, 5, '20', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(252, 33, 24, 7, '10', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(253, 33, 21, 6, '14', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(254, 33, 15, 9, '13', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(255, 33, 11, 10, '15', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(256, 33, 13, 9, '11', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(257, 33, 10, 2, '12', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(258, 33, 7, 4, '8', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(259, 33, 14, 2, '9', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(260, 33, 17, 7, '16', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(261, 34, 9, 1, '2', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(262, 34, 20, 8, '1', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(263, 34, 4, 4, '8', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(264, 34, 7, 4, '4', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(265, 34, 11, 10, '6', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(266, 34, 23, 3, '9', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(267, 34, 1, 6, '10', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(268, 34, 16, 3, '7', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(269, 34, 21, 6, '11', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(270, 34, 3, 10, '19', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(271, 34, 10, 2, 'PL', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(272, 34, 17, 7, '15', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(273, 34, 6, 5, '12', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(274, 34, 14, 2, '13', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(275, 34, 13, 9, '14', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(276, 34, 15, 9, '16', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(277, 34, 22, 5, '18', '17');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(278, 34, 5, 1, '3', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(279, 34, 24, 7, '17', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(280, 34, 2, 8, '5', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(281, 35, 20, 8, '2', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(282, 35, 4, 4, '4', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(283, 35, 7, 4, '6', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(284, 35, 2, 8, '3', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(285, 35, 5, 1, '19', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(286, 35, 3, 10, '7', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(287, 35, 1, 6, '5', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(288, 35, 11, 10, '10', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(289, 35, 21, 6, '9', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(290, 35, 6, 5, '15', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(291, 35, 22, 5, '12', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(292, 35, 13, 9, '14', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(293, 35, 17, 7, '13', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(294, 35, 10, 2, '11', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(295, 35, 23, 3, '17', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(296, 35, 14, 2, '16', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(297, 35, 24, 7, '18', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(298, 35, 16, 3, '20', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(299, 35, 9, 1, '1', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(300, 35, 15, 9, '8', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(301, 36, 20, 8, '10', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(302, 36, 4, 4, '7', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(303, 36, 7, 4, '1', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(304, 36, 5, 1, '2', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(305, 36, 2, 8, '11', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(306, 36, 9, 1, '3', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(307, 36, 1, 6, '4', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(308, 36, 3, 10, '6', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(309, 36, 11, 10, '5', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(310, 36, 22, 5, '18', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(311, 36, 6, 5, '14', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(312, 36, 13, 9, 'PL', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(313, 36, 14, 2, '12', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(314, 36, 23, 3, '15', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(315, 36, 21, 6, '9', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(316, 36, 16, 3, '13', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(317, 36, 17, 7, '17', '17');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(318, 36, 24, 7, '19', '18');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(319, 36, 15, 9, '16', '19');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(320, 36, 10, 2, '8', '20');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(321, 37, 20, 8, '14', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(322, 37, 2, 8, '2', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(323, 37, 5, 1, '1', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(324, 37, 7, 4, '5', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(325, 37, 3, 10, '3', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(326, 37, 9, 1, '15', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(327, 37, 11, 10, '16', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(328, 37, 22, 5, '10', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(329, 37, 13, 9, 'PL', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(330, 37, 17, 7, '6', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(331, 37, 6, 5, '9', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(332, 37, 1, 6, '17', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(333, 37, 15, 9, 'PL', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(334, 37, 14, 2, '18', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(335, 37, 21, 6, '7', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(336, 37, 16, 3, '12', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(337, 37, 23, 3, '19', '17');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(338, 37, 24, 7, '11', '18');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(339, 37, 10, 2, '13', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(340, 37, 4, 4, '4', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(341, 38, 20, 8, '1', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(342, 38, 7, 4, '6', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(343, 38, 9, 1, '2', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(344, 38, 4, 4, '4', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(345, 38, 2, 8, '5', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(346, 38, 3, 10, '13', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(347, 38, 1, 6, '7', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(348, 38, 5, 1, '3', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(349, 38, 11, 10, '12', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(350, 38, 6, 5, '10', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(351, 38, 13, 9, '11', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(352, 38, 17, 7, '15', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(353, 38, 23, 3, '8', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(354, 38, 22, 5, '19', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(355, 38, 16, 3, '18', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(356, 38, 14, 2, '14', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(357, 38, 21, 6, '17', '17');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(358, 38, 24, 7, '20', '18');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(359, 38, 10, 2, '16', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(360, 38, 15, 9, '9', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(361, 39, 20, 8, '7', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(362, 39, 9, 1, '1', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(363, 39, 7, 4, '2', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(364, 39, 5, 1, '18', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(365, 39, 4, 4, '19', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(366, 39, 2, 8, '13', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(367, 39, 1, 6, '3', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(368, 39, 13, 9, '5', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(369, 39, 19, 7, '8', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(370, 39, 14, 2, '9', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(371, 39, 11, 10, '14', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(372, 39, 23, 3, '17', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(373, 39, 10, 2, '15', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(374, 39, 15, 9, '20', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(375, 39, 24, 7, '10', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(376, 39, 16, 3, '16', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(377, 39, 21, 6, '4', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(378, 39, 6, 5, '12', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(379, 39, 3, 10, '6', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(380, 39, 22, 5, '11', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(381, 40, 2, 8, '2', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(382, 40, 9, 1, '1', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(383, 40, 5, 1, '4', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(384, 40, 1, 6, '6', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(385, 40, 21, 6, '16', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(386, 40, 6, 5, '11', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(387, 40, 20, 8, '8', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(388, 40, 22, 5, '13', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(389, 40, 4, 4, '3', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(390, 40, 13, 9, '7', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(391, 40, 10, 2, '15', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(392, 40, 16, 3, '9', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(393, 40, 23, 3, '12', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(394, 40, 7, 4, 'PL', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(395, 40, 15, 9, '10', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(396, 40, 11, 10, '17', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(397, 40, 17, 7, '18', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(398, 40, 3, 10, '5', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(399, 40, 24, 7, '19', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(400, 40, 14, 2, '14', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(401, 41, 20, 8, '1', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(402, 41, 2, 8, '4', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(403, 41, 9, 1, '2', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(404, 41, 11, 10, '5', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(405, 41, 4, 4, '6', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(406, 41, 22, 5, '9', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(407, 41, 3, 10, '7', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(408, 41, 7, 4, '8', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(409, 41, 24, 7, '19', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(410, 41, 1, 6, '10', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(411, 41, 21, 6, '11', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(412, 41, 6, 5, '18', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(413, 41, 15, 9, '13', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(414, 41, 16, 3, '17', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(415, 41, 10, 2, '12', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(416, 41, 14, 2, '14', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(417, 41, 23, 3, '15', '17');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(418, 41, 13, 9, 'PL', '18');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(419, 41, 17, 7, '', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(420, 41, 5, 1, '', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(421, 42, 20, 8, '2', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(422, 42, 4, 4, '3', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(423, 42, 9, 1, '12', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(424, 42, 2, 8, '9', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(425, 42, 7, 4, '4', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(426, 42, 1, 6, '6', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(427, 42, 22, 5, '10', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(428, 42, 16, 3, '13', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(429, 42, 15, 9, '19', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(430, 42, 11, 10, 'PL', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(431, 42, 14, 2, '18', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(432, 42, 17, 7, '8', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(433, 42, 13, 9, '11', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(434, 42, 23, 3, '16', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(435, 42, 3, 10, '14', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(436, 42, 21, 6, '15', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(437, 42, 24, 7, '17', '17');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(438, 42, 6, 5, '5', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(439, 42, 10, 2, '7', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(440, 42, 5, 1, '1', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(441, 43, 20, 8, '1', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(442, 43, 4, 4, '3', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(443, 43, 2, 8, '4', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(444, 43, 7, 4, '2', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(445, 43, 5, 1, '5', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(446, 43, 9, 1, '7', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(447, 43, 21, 6, '11', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(448, 43, 11, 10, '10', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(449, 43, 1, 6, '8', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(450, 43, 10, 2, '6', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(451, 43, 13, 9, '14', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(452, 43, 17, 7, '17', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(453, 43, 14, 2, '12', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(454, 43, 22, 5, '16', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(455, 43, 6, 5, '20', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(456, 43, 23, 3, '15', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(457, 43, 16, 3, '19', '17');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(458, 43, 24, 7, '18', '18');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(459, 43, 3, 10, '9', '19');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(460, 43, 15, 9, '13', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(461, 44, 7, 4, '1', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(462, 44, 4, 4, '2', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(463, 44, 5, 1, '7', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(464, 44, 9, 1, '5', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(465, 44, 3, 10, '17', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(466, 44, 20, 8, '3', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(467, 44, 2, 8, '4', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(468, 44, 11, 10, '16', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(469, 44, 10, 2, '14', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(470, 44, 6, 5, '15', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(471, 44, 22, 5, '9', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(472, 44, 14, 2, '13', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(473, 44, 23, 3, '12', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(474, 44, 13, 9, '10', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(475, 44, 17, 7, '19', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(476, 44, 24, 7, '18', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(477, 44, 15, 9, 'PL', '17');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(478, 44, 1, 6, '6', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(479, 44, 16, 3, '8', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(480, 44, 21, 6, '11', 'OUT');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(481, 45, 20, 8, '1', '1');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(482, 45, 9, 1, '3', '2');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(483, 45, 2, 8, '2', '3');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(484, 45, 5, 1, '4', '4');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(485, 45, 7, 4, '6', '5');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(486, 45, 1, 6, '7', '6');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(487, 45, 11, 10, '8', '7');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(488, 45, 6, 5, '14', '8');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(489, 45, 21, 6, '13', '9');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(490, 45, 22, 5, '9', '10');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(491, 45, 15, 9, '11', '11');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(492, 45, 14, 2, '15', '12');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(493, 45, 17, 7, '19', '13');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(494, 45, 13, 9, '17', '14');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(495, 45, 10, 2, '18', '15');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(496, 45, 23, 3, '12', '16');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(497, 45, 16, 3, '16', '17');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(498, 45, 4, 4, '5', '18');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(499, 45, 24, 7, '20', '19');
insert into race_details (ID, ID_RACE, ID_DRIVER, ID_DRIVER_TEAM, START_POS, END_POS) values(500, 45, 3, 10, '10', 'OUT');