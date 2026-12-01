CREATE DATABASE hospital;
use hospital;
CREATE TABLE patients (
    Patient_ID         INT PRIMARY KEY,
    Patient_Name       VARCHAR(50),
    Age                INT,
    Gender             VARCHAR(10),
    Department         VARCHAR(30),
    Diagnosis          VARCHAR(50),
    Doctor_Name        VARCHAR(50),
    Admission_Date     DATE,
    Treatment_Cost     DECIMAL(10,2),
    Email              VARCHAR(60),
    Phone              VARCHAR(15),
    Insurance_Provider VARCHAR(40)
);

INSERT INTO patients VALUES
(1, 'Anita Menon', 34, 'Female', 'Cardiology', 'Hypertension', 'Dr. Nair', '2025-01-10', 45000, 'anita@mail.com', '9876500001', 'Star Health'),
(2, 'Arun Kumar', 52, 'Male', 'Cardiology', 'Heart Failure', 'Dr. Nair', '2025-01-15', 120000, NULL, '9876500002', NULL),
(3, 'Rahul Das', 28, 'Male', 'Orthopedics', 'Fracture', 'Dr. Thomas', '2025-02-02', 60000, 'rahul@mail.com', NULL, 'HDFC Ergo'),
(4, 'Sneha Pillai', 41, 'Female', 'Neurology', 'Migraine', 'Dr. Iyer', '2025-02-10', 25000, NULL, NULL, NULL),
(5, 'Vijay Anand', 67, 'Male', 'Neurology', 'Stroke', 'Dr. Iyer', '2025-02-18', 150000, 'vijay@mail.com', '9876500005', 'Star Health'),
(6, 'Meera Joseph', 23, 'Female', 'Pediatrics', 'Viral Fever', 'Dr. George', '2025-03-01', 8000, 'meera@mail.com', '9876500006', NULL),
(7, 'Alan Varghese', 8, 'Male', 'Pediatrics', 'Asthma', 'Dr. George', '2025-03-05', NULL, NULL, '9876500007', 'New India Assurance'),
(8, 'Nisha Raj', 45, 'Female', 'Orthopedics', 'Knee Replacement', 'Dr. Thomas', '2025-03-12', 180000, 'nisha@mail.com', '9876500008', 'HDFC Ergo'),
(9, 'Ajay Krishnan', 59, 'Male', 'Cardiology', 'Angioplasty', 'Dr. Nair', '2025-03-20', NULL, 'ajay@mail.com', NULL, 'Star Health'),
(10, 'Fathima Beevi', 36, 'Female', 'Gynecology', 'Pregnancy Care', 'Dr. Susan', '2025-04-02', 35000, NULL, '9876500010', 'New India Assurance'),
(11, 'Kiran Nair', 31, 'Male', 'Dermatology', 'Eczema', 'Dr. Paul', '2025-04-08', 6000, 'kiran@mail.com', '9876500011', NULL),
(12, 'Anjali Suresh', 26, 'Female', 'Dermatology', 'Acne', 'Dr. Paul', '2025-04-15', 4500, 'anjali@mail.com', NULL, NULL),
(13, 'Naveen Mathew', 49, 'Male', 'Oncology', 'Lung Cancer', 'Dr. Rao', '2025-05-01', 300000, 'naveen@mail.com', '9876500013', 'HDFC Ergo'),
(14, 'Divya Menon', 38, 'Female', 'Oncology', 'Breast Cancer', 'Dr. Rao', '2025-05-10', 250000, NULL, '9876500014', 'Star Health'),
(15, 'Sam Eapen', 72, 'Male', 'Neurology', 'Parkinsons', 'Dr. Iyer', '2025-05-18', NULL, NULL, NULL, NULL);

##Q1)
select * from patients;

##Q2)
select distinct(department) from patients;

##Q3)
select Patient_name from patients 
where Patient_name like 'A%';

##Q4)
select Patient_name from patients
where Patient_name like '%n';

##Q5)
with Department_cost as(
select Department,avg(Treatment_cost)as
Average_cost from patients Group by 
Department)
select Department,Average_cost
from Department_cost where Average_cost>50000;

##Q6)
with Number_of_patient as(
select Patient_ID,Doctor_name from patients
Group by Patient_ID)
select * from Number_of_patient Where Patient_ID>1;

##Q7)
select Department,avg(Treatment_Cost) as Average_Cost
from patients Group by Department
Having avg(Treatment_Cost)>50000;

##Q8)
select Patient_name,Department,
Treatment_Cost,
  CASE WHEN 
       Treatment_cost >= 150000 THEN 'Critical care'
       WHEN Treatment_cost >= 50000 THEN 'Moderate'
       else 'Basic' END AS Cost_category
       from Patients;

##Q9)
select Patient_name , Age, 
CASE WHEN Age < 18 THEN 'CHILD'
     WHEN Age BETWEEN 18 AND 59 THEN 'ADULT'
     WHEN Age >= 60 THEN 'SENIOR'
     END AS Age_Group from Patients;

##Q10)
select Patient_Name , Treatment_Cost,
CASE WHEN Insurance_Provider is not null THEN'INSURED'
     ELSE 'SELF-PAY' END AS Insurance_status from Patients;

##Q11)
select * from patients
where Treatment_cost is null;

##Q12)
select Patient_name , IFNULL(Treatment_Cost,0) as Treatment_cost
from Patients;

##Q13)
select Patient_name, coalesce(Email,Phone,'No contact available') 
as contact_info from Patients;

##Q14)
# For replacing null values
# For checking null values
# useful for we have multiple values to replace

##Q15)
with Dept_average as(
   select Department , avg(IFNULL(Treatment_Cost,0))
   as Average_Cost from Patients Group by Department)
   
   select Department , Average_Cost ,
   CASE WHEN Average_Cost > 100000 THEN 'HIGH REVENUE'
        WHEN Average_Cost between 30000 and 100000 THEN 'MEDIUM REVENUE'
        ELSE 'LOW REVENUE' 
        END AS Revenue_category 
        from Dept_average;

##Q16)
select Department , count(*) as N0_of_Patients_without_contact
from Patients where Email is null and phone is null
 Group by Department;

##Q17)
select IFNULL(Insurance_provider,'Self-Pay') as Insurance_Provider,
	   SUM(IFNULL(Treatment_Cost , 0)) as Total_treatment_cost
from Patients
Group by IFNULL(Insurance_Provider,'Self-Pay');