create database hospitalsDB;
use hospitalsDB;
create table patients(
    patient_ID int,patientName varchar(50),
    age int,Disease varchar(50),
    BillAmount int,Status varchar(30),
    DischargeDate date null);
insert into patients values
(201,"Arun",25,"fever",5000,"paid","2026-12-10"),
(202,"Priya",45,"Diabetes",25000,"pending",NULL),
(203,"karthik",60,"Heart disease",85000,"pending",NULL),
(204,"divya",32,"fever",4500,"paid","2026-12-12"),
(205,"Ravi",55,"Diabetes",35000,"paid","2026-12-14"),
(206,"Meena",28,"Asthma",12000,"pending",NULL),
(207,"Suresh",65,"Heart disease",95000,"paid","2026-12-15"),
(208,"Kavya",19,"fever",3000,"pending",NULL),
(209,"Rajesh",48,"Asthma",18000,"paid","2026-12-16"),
(210,"Anitha",38,"Diabetes",28000,"pending",NULL);
SELECT * FROM PATIENTS;
select * from patients 
where age between 25 and 60
and Disease = "diabetes" OR Disease="Asthma"
and status = "pending"
and dischargedate is null;
select patientName as patient , BillAmount as outstanding_Amount
from patients 
where status = "pending"
order by BillAmount desc
limit 3;
SELECT SUM(BillAmount),AVG(BillAmount),
MAX(BillAmount),COUNT(*) 
FROM Patients
WHERE Status = 'Pending'
AND DischargeDate IS NULL;
select * from patients
where patientName like "_a%"
and disease != "fever" ;
set SQL_SAFE_UPDATES=0;
update patients
set BillAmount=BillAmount*0.85
where age >=60
and status="pending"
and DischargeDate is NULL;
insert into patients values
(211,"nandhini",42,"Disease",32000,"Pending",NULL);
select * from patients;

