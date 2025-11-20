Create Database bank_db;
use bank_db;
CREATE TABLE Bank1(
  State_Abbr text,
  Account_ID text,
  Age text,
  BH_Name text,
  Bank_Name text,
  Branch_Name text,
  Caste text,
  Center_Id int,
  City text,
  Client_id int,
  Client_Name text,
  Close_Client text,
  Closed_Date text,
  Credif_Officer_Name text,
  Dateof_Birth text,
  Disb_By text,
  Disbursement_Date text,
  Disbursement_Date_Years text,
  Gender_ID text,
  Home_Ownership text,
  Loan_Status text,
  Loan_Transferdate text,
  NextMeetingDate text,
  Product_Code text,
  Grrade text,
  Sub_Grade text,
  Product_Id text,
  Purpose_Category text,
  Region_Name text,
  Religion text,
  Verification_Status text,
  State_Abbr1 text,
  State_Name text,
  Tranfer_Logic text,
  Is_Delinquent_Loan text,
  Is_Default_Loan text,
  Age_T int,
  Delinq_2_Yrs int,
  Application_Type text,
  Loan_Amount int,
  Funded_Amount int,
  Funded_Amount_Inv int,
  Term text,
  Int_Rate double,
  Total_Pymnt double,
  Total_Pymnt_inv double,
  Total_Rec_Prncp double,
  Total_Fees double,
  Total_Rrec_int double,
  Total_Rec_Late_fee double,
  Recoveries double,
  Collection_Recovery_fee double,
  Ln_Int_Rate double,
  Tfees_TRI double
);
SHOW VARIABLES LIKE 'secure_file_priv';
SET GLOBAL LOCAL_INFILE=ON;
SET GLOBAL local_infile = 1;
LOAD DATA LOCAL INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Bank_data.csv'
INTO TABLE Bank1
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

select count(*) from bank1;
select Dateof_Birth from bank1;
select * from bank1;

-- 1 answer --

SELECT SUM(Funded_Amount) AS Total_Loan_Amount_Funded FROM Bank1;

-- 2 answer --
select sum(Loan_Amount) as Total_Loans from bank1;

-- 3 answer --
 SELECT 
    SUM(Total_Rec_Prncp + Total_Rrec_int) AS Total_Collection FROM bank1;

-- 4 answer --
SELECT SUM(Total_Rrec_int) AS Total_Interest FROM Bank1;

-- 5 answer --
select Branch_name,count(branch_name) as Branch_wise_loan from bank1 group by branch_name;

-- 6 answer --
SELECT State_Name,COUNT(*) AS State_wise_loan FROM Bank1 GROUP BY State_Name;



-- 7 answer --
SELECT Religion,COUNT(*) AS Religion_wise_loan FROM Bank1 GROUP BY Religion;

-- 8 answer --
SELECT Purpose_Category,COUNT(*) AS Product_group_wise_loan FROM Bank1 GROUP BY Purpose_Category;

-- 9 answer --
SELECT Disbursement_Date_Years,count(*) AS Disbursement_Trend FROM Bank1 GROUP BY Disbursement_Date_Years;

-- 10 answer --
SELECT Grrade, COUNT(*) AS Grade_Wise_Loan FROM Bank1 GROUP BY Grrade ORDER BY Grrade;

-- 11 answer --
select count(Is_Default_Loan) as Count_of_default_loan from bank1 where Is_Default_Loan='Y';

-- 12 answer --
SELECT COUNT(Is_Delinquent_Loan) AS Count_of_Delinquent_Client FROM Bank1 WHERE Is_Delinquent_Loan='Y';

-- 13 answer --

SELECT (delinquent_count * 100.0) / total_count  AS delinquent_loan_rate_percentage
FROM (
SELECT 
    COUNT(*) AS total_count,
    SUM(CASE WHEN Is_Delinquent_Loan = "Y" THEN 1 ELSE 0 END) AS delinquent_count
  FROM bank1) AS loan_data;
  
-- 14 answer --

SELECT (default_count * 100.0) / total_count  AS default_loan_rate_percentage
FROM (
  SELECT 
    COUNT(*) AS total_count,
    SUM(CASE WHEN Is_Default_Loan = "Y" THEN 1 ELSE 0 END) AS default_count
  FROM bank1) AS loan_data;
  
-- 15 answer --
select Loan_Status,count(Loan_Status) As Loan_status_wise_loan from bank1 group by Loan_status;

-- 16 answer --
select Age, count(Age) as Age_wise_loan from bank1 group by Age;

-- 17 answer --
select Verification_Status,count(Verification_Status) as Not_Verified from bank1 where Verification_Status= "Not Verified";

-- 18 answer --
select Term,count(Term) as Loan_Meturity from bank1 group by Term;

SHOW DATABASES;
USE bank_db;
SHOW TABLES;

GRANT ALL PRIVILEGES ON bank_db.* TO 'root'@'localhost';
FLUSH PRIVILEGES;












