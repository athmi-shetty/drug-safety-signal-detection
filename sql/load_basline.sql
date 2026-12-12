

create table faers_project.baseline_faers_clean(
safetyreportid VARCHAR(20),
reactions VARCHAR(255),
receivedate DATE,
serious VARCHAR(20)
);

   LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/baseline_faers_clean.csv'
   INTO TABLE faers_project.baseline_faers_clean
   FIELDS TERMINATED BY ','
   OPTIONALLY ENCLOSED BY '"'
   LINES TERMINATED BY '\r\n'
   IGNORE 1 LINES;
   
   select count(*) from faers_project.baseline_faers_clean;
  
  