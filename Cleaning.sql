SELECT TOP (1000) [LoanID]
      ,[Age]
      ,[Income]
      ,[LoanAmount]
      ,[CreditScore]
      ,[MonthsEmployed]
      ,[NumCreditLines]
      ,[InterestRate]
      ,[LoanTerm]
      ,[DTIRatio]
      ,[Education]
      ,[EmploymentType]
      ,[MaritalStatus]
      ,[HasMortgage]
      ,[HasDependents]
      ,[LoanPurpose]
      ,[HasCoSigner]
      ,[Default]
  FROM [loan_Finance].[dbo].[Loan_default]

  use loan_Finance;
select * from dbo.Loan_default;
select Distinct(LoanID) from dbo.Loan_default;
select count(*) from dbo.Loan_default
having count(*)>1;

ALTER TABLE loan_default
ADD customer_id INT IDENTITY(1,1);

select Income from dbo.Loan_default
where Income < 25000




SELECT Income,
       Income * 2 AS New_Income
FROM dbo.Loan_default
WHERE Income < 25000;

EXEC sp_rename 'loan_default.[default]', 'defaults', 'COLUMN';

-- clean all text column trim

select 
trim(education)as TRim_Education,
trim(Maritalstatus) as Trim_Marital_Status,
trim(loanpurpose)as Trim_loan_purpose
from loan_default;


ALTER TABLE dbo.Loan_default
ALTER COLUMN Income FLOAT;        ---- change the data type of columns

ALTER TABLE dbo.Loan_default
ALTER COLUMN LoanAmount FLOAT;  ---- change the data type of columns

EXEC sp_help 'loan_default';   -- data type check

-- Total customers
-- total LoanAmount 
-- Total Income 

select count(*) as Total_customers,sum(loanAmount)as total_loan_amount,sum(income)as Total_income from loan_default;
select sum(income)as Total_income from loan_default;

--- problem statement


-- default rate by age group

select 
 CASE 
 when age between 18 and 30 then '18-30'
 when age between 31 and 40 then '31-40'
 when age between 41 and 50 then '41-50'
 when age between 51 and 60 then '51-60'
 when age between 61 and 70 then '61-70'
 else '70+'
 end as age_group,
 
 COUNT(*) * 100.0 / (SELECT COUNT(*) FROM loan_default) AS default_rate
 from loan_default
 group by 
  CASE 
 when age between 18 and 30 then '18-30'
 when age between 31 and 40 then '31-40'
 when age between 41 and 50 then '41-50'
 when age between 51 and 60 then '51-60'
 when age between 61 and 70 then '61-70'
 else '70+'
 end order by age_group desc;


 -- avg loan amount Defaultor vs non defaultor

 select defaults,
 case
 when defaults=0 then 'Non_defaultors'
 when defaults=1 then 'defaultors'
 else 'default'
 end as defaults_status,
 avg(loanAmount) as avg_loanAmount
 from loan_default
 group by 
 defaults,
 case
 when defaults=0 then 'Non_defaultors'
 when defaults=1 then 'defaultors'
 else 'default'
 end;

 -- top 5 loanpurpose by default count

select  top 5 loanpurpose, count(*) as default_count from loan_default
where defaults =1
group by loanpurpose
order by default_count desc;

-- custumer with income< 30000 and default 1

 select *from loan_default where income >30000 and defaults=1;

 select count(*) from Loan_default

