create database football_equipment;

use football_equipment;

## TABLE CREATION ##

create table team (
team_id varchar(4),
location varchar(50),
mascot varchar(50),
division varchar(50),
constraint team_team_id_pk primary key (team_id)
);

create table player (
player_id varchar(4),
last_name varchar(50),
first_name varchar(50),
jersey_num decimal(2,0),
position varchar(2),
email varchar(50),
team_id varchar(4),
constraint player_player_id_pk primary key (player_id),
constraint player_team_id_fk foreign key (team_id) references team(team_id)
);

create table helmet_type (
helmet_id varchar(4),
brand varchar(50),
model varchar(50),
constraint helmet_type_helmet_id_pk primary key (helmet_id)
);

create table shoulder_pads_type (
shoulder_pads_id varchar(4),
brand varchar(50),
model varchar(50),
constraint shoulder_pads_type_shoulder_pads_id_pk primary key (shoulder_pads_id)
);

create table game (
game_id varchar(4),
location varchar(50),
time char(8),
date date,
constraint game_game_id_pk primary key (game_id)
);

create table football (
football_id varchar(4),
brand varchar(50),
constraint football_football_id_pk primary key (football_id)
);

create table game_roster (
game_roster_id varchar(4),
player_id varchar(4),
game_id varchar(4),
helmet_id varchar(4),
shoulder_pads_id varchar(4),
constraint game_roster_game_roster_id_pk primary key (game_roster_id),
constraint game_roster_player_id_fk foreign key (player_id) references player(player_id),
constraint game_roster_game_id_fk foreign key (game_id) references game(game_id),
constraint game_roster_helmet_id_fk foreign key (helmet_id) references helmet_type(helmet_id),
constraint game_roster_shoulder_pads_id_fk foreign key (shoulder_pads_id) references shoulder_pads_type(shoulder_pads_id)
);

create table game_ball (
game_ball_id varchar(4),
football_id varchar(4),
game_id varchar(4),
constraint game_ball_game_ball_id_pk primary key (game_ball_id),
constraint game_ball_football_id_fk foreign key (football_id) references football(football_id),
constraint game_ball_game_id_fk foreign key (game_id) references game(game_id)
);

create table game_matchup (
game_matchup_id varchar(4),
team_id varchar(4),
game_id varchar(4),
result char(1),
constraint game_matchup_game_matchup_id_pk primary key (game_matchup_id),
constraint game_matchup_team_id_fk foreign key (team_id) references team(team_id),
constraint game_matchup_game_id_fk foreign key (game_id) references game(game_id)
);

## DATA INSERT ##

insert into team values ('1', 'Cincinnati', 'Bengals', 'AFC North'); 
insert into team values ('2', 'Baltimore', 'Ravens', 'AFC North');  
insert into team values ('3', 'Indianapolis', 'Colts', 'AFC South');
insert into team values ('4', 'Houston', 'Texans', 'AFC South');
insert into team values ('5', 'Buffalo', 'Bills', 'AFC East');
insert into team values ('6', 'Miami', 'Dolphins', 'AFC East');
insert into team values ('7', 'Kansas City', 'Chiefs', 'AFC West');
insert into team values ('8', 'Los Angeles', 'Chargers', 'AFC West');

insert into player values ('1', 'Burrow', 'Joe', 9, 'QB', 'jburrow@bengals.com', '1');
insert into player values ('2', 'Chase', 'Ja''marr', 1, 'WR', 'jchase@bengals.com', '1');
insert into player values ('3', 'Hubbard', 'Sam', 94, 'DE', 'shubbard@bengals.com', '1');
insert into player values ('4', 'Taylor-Britt', 'Cam', 29, 'CB', 'ctaylorbritt@bengals.com', '1');
insert into player values ('5', 'Jackson', 'Lamar', 8, 'QB', 'ljackson@ravens.com', '2');
insert into player values ('6', 'Andrews', 'Mark', 89, 'TE', 'mandrews@ravens.com', '2');
insert into player values ('7', 'Flowers', 'Zay', 4, 'WR', 'zflowers@ravens.com', '2');
insert into player values ('8', 'Henry', 'Derrick', 22, 'RB', 'dhenry@ravens.com', '2');
insert into player values ('9', 'Richardson', 'Anthony', 5, 'QB', 'arichardson@colts.com', '3');
insert into player values ('10', 'Buckner', 'DeForest', 99, 'DT', 'dbuckner@colts.com', '3');
insert into player values ('11', 'Taylor', 'Johnathan', 28, 'RB', 'jtaylor@colts.com', '3');
insert into player values ('12', 'Nelson', 'Quenton', 56, 'G', 'qnelson@colts.com', '3');
insert into player values ('13', 'Stroud', 'CJ', 7, 'QB', 'cjstroud@texans.com', '4');
insert into player values ('14', 'Diggs', 'Stefon', 1, 'WR', 'sdiggs@texans.com', '4');
insert into player values ('15', 'Anderson Jr.', 'Will', 51, 'DE', 'wanderson@texans.com', '4');
insert into player values ('16', 'Tunsil', 'Laremy', 78, 'T', 'ltunsil@texans.com', '4');
insert into player values ('17', 'Allen', 'Josh', 17, 'QB', 'jallen@bills.com', '5');
insert into player values ('18', 'Miller', 'Von', 40, 'LB', 'vmiller@bills.com', '5');
insert into player values ('19', 'Cook', 'James', 4, 'RB', 'jcook@bills.com', '5');
insert into player values ('20', 'Milano', 'Matt', 58, 'LB', 'mmilano@bills.com', '5');
insert into player values ('21', 'Tagovailoa', 'Tua', 1, 'QB', 'ttagovailoa@dolphins.com', '6');
insert into player values ('22', 'Ramsey', 'Jalen', 5, 'CB', 'jramsey@dolphins.com', '6');
insert into player values ('23', 'Hill', 'Tyreek', 10, 'WR', 'thill@dolphins.com', '6');
insert into player values ('24', 'Waddle', 'Jaylen', 17, 'WR', 'jwaddle@dolphins.com', '6');
insert into player values ('25', 'Mahomes', 'Patrick', 15, 'QB', 'pmahomes@chiefs.com', '7');
insert into player values ('26', 'Kelce', 'Travis', 87, 'TE', 'tkelce@chiefs.com', '7');
insert into player values ('27', 'Jones', 'Chris', 95, 'DT', 'cjones@chiefs.com', '7');
insert into player values ('28', 'Humphrey', 'Creed', 52, 'C', 'chumphrey@chiefs.com', '7');
insert into player values ('29', 'Herbert', 'Justin', 10, 'QB', 'jherbert@chargers.com', '8');
insert into player values ('30', 'Mack', 'Khalil', 52, 'LB', 'kmack@chargers.com', '8');
insert into player values ('31', 'Slater', 'Rashawn', 70, 'T', 'rslater@chargers.com', '8');
insert into player values ('32', 'Bosa', 'Joey', 97, 'LB', 'jbosa@chargers.com', '8');

insert into helmet_type values ('1', 'Riddell', 'Speedflex');
insert into helmet_type values ('2', 'Riddell', 'Axiom');
insert into helmet_type values ('3', 'Schutt', 'F7');
insert into helmet_type values ('4', 'Vicis', 'Zero2');
insert into helmet_type values ('5', 'Xenith', 'Shadow XR');

insert into shoulder_pads_type values ('1', 'Riddell', 'Power SPX');
insert into shoulder_pads_type values ('2', 'Schutt', 'XV');
insert into shoulder_pads_type values ('3', 'Douglas', 'SP');
insert into shoulder_pads_type values ('4', 'Douglas', 'Destroyer');
insert into shoulder_pads_type values ('5', 'Xenith', 'Velocity');

insert into game values ('1', 'Cincinnati', '13:00:00', '2024-09-01');
insert into game values ('2', 'Indianapolis', '16:05:00', '2024-09-01');
insert into game values ('3', 'Buffalo', '16:25:00', '2024-09-01');
insert into game values ('4', 'Kansas City', '20:15:00', '2024-09-01');

insert into game values ('5', 'Indianapolis', '13:00:00', '2024-09-08'); 
insert into game values ('6', 'Miami', '16:05:00', '2024-09-08');
insert into game values ('7', 'Baltimore', '16:25:00', '2024-09-08');
insert into game values ('8', 'Cincinnati', '20:15:00', '2024-09-08');

insert into game values ('9', 'Kansas City', '13:00:00', '2024-09-15');
insert into game values ('10', 'Houston', '16:05:00', '2024-09-15');
insert into game values ('11', 'Miami', '16:25:00', '2024-09-15');
insert into game values ('12', 'Buffalo', '20:15:00', '2024-09-15');

insert into game values ('13', 'Cincinnati', '13:00:00', '2024-09-22');
insert into game values ('14', 'Los Angeles', '16:05:00', '2024-09-22');
insert into game values ('15', 'Indianapolis', '16:25:00', '2024-09-22');
insert into game values ('16', 'Baltimore', '20:15:00', '2024-09-22');

insert into game values ('17', 'Los Angeles', '13:00:00', '2024-09-29');
insert into game values ('18', 'Houston', '16:05:00', '2024-09-29');
insert into game values ('19', 'Baltimore', '16:25:00', '2024-09-29');
insert into game values ('20', 'Kansas City', '20:15:00', '2024-09-29');

insert into game values ('21', 'Cincinnati', '13:00:00', '2024-10-06');
insert into game values ('22', 'Buffalo', '16:05:00', '2024-10-06');
insert into game values ('23', 'Houston', '16:25:00', '2024-10-06');
insert into game values ('24', 'Miami', '20:15:00', '2024-10-06');

insert into game values ('25', 'Baltimore', '13:00:00', '2024-10-13');
insert into game values ('26', 'Los Angeles', '16:05:00', '2024-10-13');
insert into game values ('27', 'Indianapolis', '16:25:00', '2024-10-13');
insert into game values ('28', 'Houston', '16:25:00', '2024-10-13');

insert into game values ('29', 'Los Angeles', '13:00:00', '2024-10-20');
insert into game values ('30', 'Buffalo', '16:05:00', '2024-10-20');
insert into game values ('31', 'Kansas City', '16:25:00', '2024-10-20');
insert into game values ('32', 'Miami', '20:15:00', '2024-10-20');

insert into football values ('1', 'Wilson');
insert into football values ('2', 'Nike');
insert into football values ('3', 'Adidas');
insert into football values ('4', 'Wilson');
insert into football values ('5', 'Nike');
insert into football values ('6', 'Adidas');
insert into football values ('7', 'Wilson');
insert into football values ('8', 'Nike');
insert into football values ('9', 'Adidas');
insert into football values ('10', 'Wilson');
insert into football values ('11', 'Nike');
insert into football values ('12', 'Adidas');
insert into football values ('13', 'Wilson');
insert into football values ('14', 'Nike');
insert into football values ('15', 'Adidas');


insert into game_roster values ('1', '1', '1', '4', '5');
insert into game_roster values ('2', '2', '1', '3', '3');
insert into game_roster values ('3', '3', '1', '2', '1');
insert into game_roster values ('4', '4', '1', '1', '2');
insert into game_roster values ('5', '5', '1', '1', '3');
insert into game_roster values ('6', '6', '1', '3', '4');
insert into game_roster values ('7', '7', '1', '5', '5');
insert into game_roster values ('8', '8', '1', '2', '3');
insert into game_roster values ('9', '9', '2', '5', '4');
insert into game_roster values ('10', '10', '2', '1', '5');
insert into game_roster values ('11', '11', '2', '3', '1');
insert into game_roster values ('12', '12', '2', '2', '2');
insert into game_roster values ('13', '13', '2', '4', '2');
insert into game_roster values ('14', '14', '2', '3', '5');
insert into game_roster values ('15', '15', '2', '2', '4');
insert into game_roster values ('16', '16', '2', '5', '2');
insert into game_roster values ('17', '17', '3', '3', '4');
insert into game_roster values ('18', '18', '3', '1', '2');
insert into game_roster values ('19', '19', '3', '2', '1');
insert into game_roster values ('20', '20', '3', '5', '4');
insert into game_roster values ('21', '21', '3', '3', '1');
insert into game_roster values ('22', '22', '3', '3', '4');
insert into game_roster values ('23', '23', '3', '4', '1');
insert into game_roster values ('24', '24', '3', '1', '2');
insert into game_roster values ('25', '25', '4', '5', '4');
insert into game_roster values ('26', '26', '4', '5', '5');
insert into game_roster values ('27', '27', '4', '3', '2');
insert into game_roster values ('28', '28', '4', '2', '1');
insert into game_roster values ('29', '29', '4', '2', '1');
insert into game_roster values ('30', '30', '4', '2', '5');
insert into game_roster values ('31', '31', '4', '4', '3');
insert into game_roster values ('32', '32', '4', '4', '3');

insert into game_roster values ('33', '1', '8', '4', '5');
insert into game_roster values ('34', '2', '8', '3', '3');
insert into game_roster values ('35', '3', '8', '2', '1');
insert into game_roster values ('36', '4', '8', '1', '2');
insert into game_roster values ('37', '5', '7', '1', '3');
insert into game_roster values ('38', '6', '7', '3', '4');
insert into game_roster values ('39', '7', '7', '5', '5');
insert into game_roster values ('40', '8', '7', '2', '3');
insert into game_roster values ('41', '9', '5', '5', '4');
insert into game_roster values ('42', '10', '5', '1', '5');
insert into game_roster values ('43', '11', '5', '3', '1');
insert into game_roster values ('44', '12', '5', '2', '2');
insert into game_roster values ('45', '13', '6', '4', '2');
insert into game_roster values ('46', '14', '6', '3', '5');
insert into game_roster values ('47', '15', '6', '2', '4');
insert into game_roster values ('48', '16', '6', '5', '2');
insert into game_roster values ('49', '17', '5', '3', '4');
insert into game_roster values ('50', '18', '5', '1', '2');
insert into game_roster values ('51', '19', '5', '2', '1');
insert into game_roster values ('52', '20', '5', '5', '4');
insert into game_roster values ('53', '21', '6', '3', '1');
insert into game_roster values ('54', '22', '6', '3', '4');
insert into game_roster values ('55', '23', '6', '4', '1');
insert into game_roster values ('56', '24', '6', '1', '2');
insert into game_roster values ('57', '25', '7', '5', '4');
insert into game_roster values ('58', '26', '7', '5', '5');
insert into game_roster values ('59', '27', '7', '3', '2');
insert into game_roster values ('60', '28', '7', '2', '1');
insert into game_roster values ('61', '29', '8', '2', '1');
insert into game_roster values ('62', '30', '8', '2', '5');
insert into game_roster values ('63', '31', '8', '4', '3');
insert into game_roster values ('64', '32', '8', '4', '3');

insert into game_roster values ('65', '1', '11', '4', '5');
insert into game_roster values ('66', '2', '11', '3', '3');
insert into game_roster values ('67', '3', '11', '2', '1');
insert into game_roster values ('68', '4', '11', '1', '2');
insert into game_roster values ('69', '5', '9', '1', '3');
insert into game_roster values ('70', '6', '9', '3', '4');
insert into game_roster values ('71', '7', '9', '5', '5');
insert into game_roster values ('72', '8', '9', '2', '3');
insert into game_roster values ('73', '9', '10', '5', '4');
insert into game_roster values ('74', '10', '10', '1', '5');
insert into game_roster values ('75', '11', '10', '3', '1');
insert into game_roster values ('76', '12', '10', '2', '2');
insert into game_roster values ('77', '13', '10', '4', '2');
insert into game_roster values ('78', '14', '10', '3', '5');
insert into game_roster values ('79', '15', '10', '2', '4');
insert into game_roster values ('80', '16', '10', '5', '2');
insert into game_roster values ('81', '17', '12', '3', '4');
insert into game_roster values ('82', '18', '12', '1', '2');
insert into game_roster values ('83', '19', '12', '2', '1');
insert into game_roster values ('84', '20', '12', '5', '4');
insert into game_roster values ('85', '21', '11', '3', '1');
insert into game_roster values ('86', '22', '11', '3', '4');
insert into game_roster values ('87', '23', '11', '4', '1');
insert into game_roster values ('88', '24', '11', '1', '2');
insert into game_roster values ('89', '25', '9', '5', '4');
insert into game_roster values ('90', '26', '9', '5', '5');
insert into game_roster values ('91', '27', '9', '3', '2');
insert into game_roster values ('92', '28', '9', '2', '1');
insert into game_roster values ('93', '29', '12', '2', '1');
insert into game_roster values ('94', '30', '12', '2', '5');
insert into game_roster values ('95', '31', '12', '4', '3');
insert into game_roster values ('96', '32', '12', '4', '3');

insert into game_roster values ('97', '1', '13', '4', '5');
insert into game_roster values ('98', '2', '13', '3', '3');
insert into game_roster values ('99', '3', '13', '2', '1');
insert into game_roster values ('100', '4', '13', '1', '2');
insert into game_roster values ('101', '5', '16', '1', '3');
insert into game_roster values ('102', '6', '16', '3', '4');
insert into game_roster values ('103', '7', '16', '5', '5');
insert into game_roster values ('104', '8', '16', '2', '3');
insert into game_roster values ('105', '9', '15', '5', '4');
insert into game_roster values ('106', '10', '15', '1', '5');
insert into game_roster values ('107', '11', '15', '3', '1');
insert into game_roster values ('108', '12', '15', '2', '2');
insert into game_roster values ('109', '13', '14', '4', '2');
insert into game_roster values ('110', '14', '14', '3', '5');
insert into game_roster values ('111', '15', '14', '2', '4');
insert into game_roster values ('112', '16', '14', '5', '2');
insert into game_roster values ('113', '17', '16', '3', '4');
insert into game_roster values ('114', '18', '16', '1', '2');
insert into game_roster values ('115', '19', '16', '2', '1');
insert into game_roster values ('116', '20', '16', '5', '4');
insert into game_roster values ('117', '21', '13', '3', '1');
insert into game_roster values ('118', '22', '13', '3', '4');
insert into game_roster values ('119', '23', '13', '4', '1');
insert into game_roster values ('120', '24', '13', '1', '2');
insert into game_roster values ('121', '25', '15', '5', '4');
insert into game_roster values ('122', '26', '15', '5', '5');
insert into game_roster values ('123', '27', '15', '3', '2');
insert into game_roster values ('124', '28', '15', '2', '1');
insert into game_roster values ('125', '29', '14', '2', '1');
insert into game_roster values ('126', '30', '14', '2', '5');
insert into game_roster values ('127', '31', '14', '4', '3');
insert into game_roster values ('128', '32', '14', '4', '3');

insert into game_roster values ('129', '1', '18', '4', '5');
insert into game_roster values ('130', '2', '18', '3', '3');
insert into game_roster values ('131', '3', '18', '2', '1');
insert into game_roster values ('132', '4', '18', '1', '2');
insert into game_roster values ('133', '5', '19', '1', '3');
insert into game_roster values ('134', '6', '19', '3', '4');
insert into game_roster values ('135', '7', '19', '5', '5');
insert into game_roster values ('136', '8', '19', '2', '3');
insert into game_roster values ('137', '9', '17', '5', '4');
insert into game_roster values ('138', '10', '17', '1', '5');
insert into game_roster values ('139', '11', '17', '3', '1');
insert into game_roster values ('140', '12', '17', '2', '2');
insert into game_roster values ('141', '13', '18', '4', '2');
insert into game_roster values ('142', '14', '18', '3', '5');
insert into game_roster values ('143', '15', '18', '2', '4');
insert into game_roster values ('144', '16', '18', '5', '2');
insert into game_roster values ('145', '17', '19', '3', '4');
insert into game_roster values ('146', '18', '19', '1', '2');
insert into game_roster values ('147', '19', '19', '2', '1');
insert into game_roster values ('148', '20', '19', '5', '4');
insert into game_roster values ('149', '21', '20', '3', '1');
insert into game_roster values ('150', '22', '20', '3', '4');
insert into game_roster values ('151', '23', '20', '4', '1');
insert into game_roster values ('152', '24', '20', '1', '2');
insert into game_roster values ('153', '25', '20', '5', '4');
insert into game_roster values ('154', '26', '20', '5', '5');
insert into game_roster values ('155', '27', '20', '3', '2');
insert into game_roster values ('156', '28', '20', '2', '1');
insert into game_roster values ('157', '29', '17', '2', '1');
insert into game_roster values ('158', '30', '17', '2', '5');
insert into game_roster values ('159', '31', '17', '4', '3');
insert into game_roster values ('160', '32', '17', '4', '3');

insert into game_roster values ('161', '1', '21', '4', '5');
insert into game_roster values ('162', '2', '21', '3', '3');
insert into game_roster values ('163', '3', '21', '2', '1');
insert into game_roster values ('164', '4', '21', '1', '2');
insert into game_roster values ('165', '5', '23', '1', '3');
insert into game_roster values ('166', '6', '23', '3', '4');
insert into game_roster values ('167', '7', '23', '5', '5');
insert into game_roster values ('168', '8', '23', '2', '3');
insert into game_roster values ('169', '9', '22', '5', '4');
insert into game_roster values ('170', '10', '22', '1', '5');
insert into game_roster values ('171', '11', '22', '3', '1');
insert into game_roster values ('172', '12', '22', '2', '2');
insert into game_roster values ('173', '13', '23', '4', '2');
insert into game_roster values ('174', '14', '23', '3', '5');
insert into game_roster values ('175', '15', '23', '2', '4');
insert into game_roster values ('176', '16', '23', '5', '2');
insert into game_roster values ('177', '17', '22', '3', '4');
insert into game_roster values ('178', '18', '22', '1', '2');
insert into game_roster values ('179', '19', '22', '2', '1');
insert into game_roster values ('180', '20', '22', '5', '4');
insert into game_roster values ('181', '21', '24', '3', '1');
insert into game_roster values ('182', '22', '24', '3', '4');
insert into game_roster values ('183', '23', '24', '4', '1');
insert into game_roster values ('184', '24', '24', '1', '2');
insert into game_roster values ('185', '25', '21', '5', '4');
insert into game_roster values ('186', '26', '21', '5', '5');
insert into game_roster values ('187', '27', '21', '3', '2');
insert into game_roster values ('188', '28', '21', '2', '1');
insert into game_roster values ('189', '29', '24', '2', '1');
insert into game_roster values ('190', '30', '24', '2', '5');
insert into game_roster values ('191', '31', '24', '4', '3');
insert into game_roster values ('192', '32', '24', '4', '3');

insert into game_roster values ('193', '1', '28', '4', '5');
insert into game_roster values ('194', '2', '28', '3', '3');
insert into game_roster values ('195', '3', '28', '2', '1');
insert into game_roster values ('196', '4', '28', '1', '2');
insert into game_roster values ('197', '5', '25', '1', '3');
insert into game_roster values ('198', '6', '25', '3', '4');
insert into game_roster values ('199', '7', '25', '5', '5');
insert into game_roster values ('200', '8', '25', '2', '3');
insert into game_roster values ('201', '9', '27', '5', '4');
insert into game_roster values ('202', '10', '27', '1', '5');
insert into game_roster values ('203', '11', '27', '3', '1');
insert into game_roster values ('204', '12', '27', '2', '2');
insert into game_roster values ('205', '13', '28', '4', '2');
insert into game_roster values ('206', '14', '28', '3', '5');
insert into game_roster values ('207', '15', '28', '2', '4');
insert into game_roster values ('208', '16', '28', '5', '2');
insert into game_roster values ('209', '17', '26', '3', '4');
insert into game_roster values ('210', '18', '26', '1', '2');
insert into game_roster values ('211', '19', '26', '2', '1');
insert into game_roster values ('212', '20', '26', '5', '4');
insert into game_roster values ('213', '21', '27', '3', '1');
insert into game_roster values ('214', '22', '27', '3', '4');
insert into game_roster values ('215', '23', '27', '4', '1');
insert into game_roster values ('216', '24', '27', '1', '2');
insert into game_roster values ('217', '25', '25', '5', '4');
insert into game_roster values ('218', '26', '25', '5', '5');
insert into game_roster values ('219', '27', '25', '3', '2');
insert into game_roster values ('220', '28', '25', '2', '1');
insert into game_roster values ('221', '29', '26', '2', '1');
insert into game_roster values ('222', '30', '26', '2', '5');
insert into game_roster values ('223', '31', '26', '4', '3');
insert into game_roster values ('224', '32', '26', '4', '3');

insert into game_roster values ('225', '1', '30', '4', '5');
insert into game_roster values ('226', '2', '30', '3', '3');
insert into game_roster values ('227', '3', '30', '2', '1');
insert into game_roster values ('228', '4', '30', '1', '2');
insert into game_roster values ('229', '5', '29', '1', '3');
insert into game_roster values ('230', '6', '29', '3', '4');
insert into game_roster values ('231', '7', '29', '5', '5');
insert into game_roster values ('232', '8', '29', '2', '3');
insert into game_roster values ('233', '9', '32', '5', '4');
insert into game_roster values ('234', '10', '32', '1', '5');
insert into game_roster values ('235', '11', '32', '3', '1');
insert into game_roster values ('236', '12', '32', '2', '2');
insert into game_roster values ('237', '13', '31', '4', '2');
insert into game_roster values ('238', '14', '31', '3', '5');
insert into game_roster values ('239', '15', '31', '2', '4');
insert into game_roster values ('240', '16', '31', '5', '2');
insert into game_roster values ('241', '17', '30', '3', '4');
insert into game_roster values ('242', '18', '30', '1', '2');
insert into game_roster values ('243', '19', '30', '2', '1');
insert into game_roster values ('244', '20', '30', '5', '4');
insert into game_roster values ('245', '21', '32', '3', '1');
insert into game_roster values ('246', '22', '32', '3', '4');
insert into game_roster values ('247', '23', '32', '4', '1');
insert into game_roster values ('248', '24', '32', '1', '2');
insert into game_roster values ('249', '25', '31', '5', '4');
insert into game_roster values ('250', '26', '31', '5', '5');
insert into game_roster values ('251', '27', '31', '3', '2');
insert into game_roster values ('252', '28', '31', '2', '1');
insert into game_roster values ('253', '29', '29', '2', '1');
insert into game_roster values ('254', '30', '29', '2', '5');
insert into game_roster values ('255', '31', '29', '4', '3');
insert into game_roster values ('256', '32', '29', '4', '3');

insert into game_ball values ('1','1','1');
insert into game_ball values ('2','2','2');
insert into game_ball values ('3','3','3');
insert into game_ball values ('4','4','4');
insert into game_ball values ('5','5','5');
insert into game_ball values ('6','6','6');
insert into game_ball values ('7','7','7');
insert into game_ball values ('8','8','8');
insert into game_ball values ('9','9','9');
insert into game_ball values ('10','10','10');
insert into game_ball values ('11','11','11');
insert into game_ball values ('12','12','12');
insert into game_ball values ('13','13','13');
insert into game_ball values ('14','14','14');
insert into game_ball values ('15','15','15');
insert into game_ball values ('16','1','16');
insert into game_ball values ('17','2','17');
insert into game_ball values ('18','3','18');
insert into game_ball values ('19','4','19');
insert into game_ball values ('20','5','20');
insert into game_ball values ('21','6','21');
insert into game_ball values ('22','7','22');
insert into game_ball values ('23','8','23');
insert into game_ball values ('24','9','24');
insert into game_ball values ('25','10','25');
insert into game_ball values ('26','11','26');
insert into game_ball values ('27','12','27');
insert into game_ball values ('28','13','28');
insert into game_ball values ('29','14','29');
insert into game_ball values ('30','15','30');
insert into game_ball values ('31','1','31');
insert into game_ball values ('32','2','32');
insert into game_ball values ('33','3','1');
insert into game_ball values ('34','4','2');
insert into game_ball values ('35','5','3');
insert into game_ball values ('36','6','4');
insert into game_ball values ('37','7','5');
insert into game_ball values ('38','8','6');
insert into game_ball values ('39','9','7');
insert into game_ball values ('40','10','8');
insert into game_ball values ('41','11','9');
insert into game_ball values ('42','12','10');
insert into game_ball values ('43','13','11');
insert into game_ball values ('44','14','12');
insert into game_ball values ('45','15','13');
insert into game_ball values ('46','1','14');
insert into game_ball values ('47','2','15');
insert into game_ball values ('48','3','16');
insert into game_ball values ('49','4','17');
insert into game_ball values ('50','5','18');
insert into game_ball values ('51','6','19');
insert into game_ball values ('52','7','20');
insert into game_ball values ('53','8','21');
insert into game_ball values ('54','9','22');
insert into game_ball values ('55','10','23');
insert into game_ball values ('56','11','24');
insert into game_ball values ('57','12','25');
insert into game_ball values ('58','13','26');
insert into game_ball values ('59','14','27');
insert into game_ball values ('60','15','28');
insert into game_ball values ('61','1','29');
insert into game_ball values ('62','2','30');
insert into game_ball values ('63','3','31');
insert into game_ball values ('64','4','32');

insert into game_matchup values ('1','1','1','W');
insert into game_matchup values ('2','1','8','L');
insert into game_matchup values ('3','1','11','L');
insert into game_matchup values ('4','1','13','L');
insert into game_matchup values ('5','1','18','W');
insert into game_matchup values ('6','1','21','W');
insert into game_matchup values ('7','1','28','L');
insert into game_matchup values ('8','1','30','W');
insert into game_matchup values ('9','2','1','L');
insert into game_matchup values ('10','2','7','W');
insert into game_matchup values ('11','2','9','W');
insert into game_matchup values ('12','2','16','L');
insert into game_matchup values ('13','2','19','W');
insert into game_matchup values ('14','2','23','W');
insert into game_matchup values ('15','2','25','L');
insert into game_matchup values ('16','2','29','L');
insert into game_matchup values ('17','3','2','L');
insert into game_matchup values ('18','3','5','W');
insert into game_matchup values ('19','3','10','L');
insert into game_matchup values ('20','3','15','W');
insert into game_matchup values ('21','3','17','L');
insert into game_matchup values ('22','3','22','L');
insert into game_matchup values ('23','3','27','L');
insert into game_matchup values ('24','3','32','W');
insert into game_matchup values ('25','4','2','W');
insert into game_matchup values ('26','4','6','L');
insert into game_matchup values ('27','4','10','W');
insert into game_matchup values ('28','4','14','W');
insert into game_matchup values ('29','4','18','L');
insert into game_matchup values ('30','4','23','L');
insert into game_matchup values ('31','4','28','W');
insert into game_matchup values ('32','4','31','L');
insert into game_matchup values ('33','5','3','L');
insert into game_matchup values ('34','5','5','L');
insert into game_matchup values ('35','5','12','L');
insert into game_matchup values ('36','5','16','W');
insert into game_matchup values ('37','5','19','L');
insert into game_matchup values ('38','5','22','W');
insert into game_matchup values ('39','5','26','W');
insert into game_matchup values ('40','5','30','L');
insert into game_matchup values ('41','6','3','W');
insert into game_matchup values ('42','6','6','W');
insert into game_matchup values ('43','6','11','W');
insert into game_matchup values ('44','6','13','W');
insert into game_matchup values ('45','6','20','L');
insert into game_matchup values ('46','6','24','W');
insert into game_matchup values ('47','6','27','W');
insert into game_matchup values ('48','6','32','L');
insert into game_matchup values ('49','7','4','L');
insert into game_matchup values ('50','7','7','L');
insert into game_matchup values ('51','7','9','L');
insert into game_matchup values ('52','7','15','L');
insert into game_matchup values ('53','7','20','W');
insert into game_matchup values ('54','7','21','L');
insert into game_matchup values ('55','7','25','W');
insert into game_matchup values ('56','7','31','W');
insert into game_matchup values ('57','8','4','W');
insert into game_matchup values ('58','8','8','W');
insert into game_matchup values ('59','8','12','W');
insert into game_matchup values ('60','8','14','L');
insert into game_matchup values ('61','8','17','W');
insert into game_matchup values ('62','8','24','L');
insert into game_matchup values ('63','8','26','L');
insert into game_matchup values ('64','8','29','W');

## QUERIES ##

# (Q1, Q2) What are the names and emails of the players who play quarterback?
select first_name, last_name, position, email from player where position = 'QB';

# (Q3) List all players that play WR and have a jersey number of 1
select first_name, last_name, position, jersey_num from player where position = 'WR' and jersey_num = 1;

# (Q5, Q6) How many times did a team win a game at home?
select t.location, t.mascot, count(*) from game_matchup gm, game g, team t where g.game_id = gm.game_id and gm.team_id = t.team_id and gm.result = 'W' and g.location = t.location group by t.team_id;

# (Q4, Q8, Q9, Q11) What players wore a Riddell or Vicis helmet in a game?
select player_id, first_name, last_name from player where player_id = any (select player_id from game_roster where helmet_id in (select helmet_id from helmet_type where brand in ('Riddell', 'Vicis')));

# (Q7) List all teams and what players play for them
select t.location, t.mascot, p.first_name, p.last_name from team t left join player p on t.team_id = p.team_id order by t.location;

# (Q10) List all games and the footballs that are used in those games
select gb.game_id, f.football_id, f.brand from game_ball gb inner join football f on gb.football_id = f.football_id order by game_id;