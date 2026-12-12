create database faers_project;

use faers_project;

show variables like 'secure_file_priv';

create table faers_project.ibuprofen_faers_clean(
  safetyreportid VARCHAR(20),
  drugcharacterization VARCHAR(20),
  reactions VARCHAR(255),
  receivedate DATE,
  serious VARCHAR(20)
  );
  
  LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/ibuprofen_faers_clean.csv'
INTO TABLE faers_project.ibuprofen_faers_clean
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;
  
select count(*) from faers_project.ibuprofen_faers_clean;



  
 