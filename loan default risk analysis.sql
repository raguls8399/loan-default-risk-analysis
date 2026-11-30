create database loan;
use loan;
select * from borrower_profiles;
select * from loan_applications;

-- Q1 WAHT IS THE OVERALL DEFAULT RATE.
select count(*) as total_loans,
sum(defaulted) as total_defaults,
round(sum(defaulted)/count(*)*100,2) as default_percentage
from loan_applications;

-- Q2 HOW DOES IT BREAK DOWN BY CREDIT SSCORE RANGE.
select case 
when bp.credit_Score between 520 and 599 then '520 - 599'
when bp.credit_Score between 600 and 649 then '600 - 649'
when bp.credit_Score between 650 and 699 then '650 - 699'
when bp.credit_Score between 700 and 749 then '700 - 749'
when bp.credit_Score >= 750 then '750'
else 'below 520'
end as credit_Score_bucket,
count(*) as total_loans,
sum(defaulted) as total_defaults,
round(sum(defaulted)/count(*)*100,2) as default_percentage
from loan_applications la
join borrower_profiles bp on la.borrower_id = bp.borrower_id
group by credit_Score_bucket
order by credit_Score_bucket;

-- Q3 IS THERE A RELATIONSHIP BETWEEN A BORROWER'S DEBT-TO-INCOME (DTI) RATIO AND THE LIKELIHOOD OF DEFAULTING?
select case
when dti_ratio < 20 then '19-20'
when dti_ratio between 20 and 29 then'19-20'
when dti_ratio between 30 and 39 then'30-39'
when dti_ratio between 40 and 49 then'40-49'
else '50+'
end as dti_ratio_bucket,
count(*) as total_loans,
sum(defaulted) as total_defaults,
round(sum(defaulted)/count(*)*100,2) as default_percentage
from loan_applications 
group by dti_ratio_bucket
order by dti_ratio_bucket;

-- Q4 WHICH LOAN PURPOSES HAVE THE HIGHEST DEFAULT RATES?
select loan_purpose,
count(*) as total_loans,
sum(defaulted) as total_defaults,
round(sum(defaulted)/count(*)*100,2) as default_percentage
from loan_applications
group by loan_purpose
order by default_percentage desc; 

-- Q5 DOES THE AVERAGE LOAN AMOUNT DIFFER SIGNIFICANTLY BETWEEN DEFAULTED AND NON-DEFAULTED LOANS?
select
defaulted,
count(*) as total_loans,
round(avg(loan_amount), 0) as avg_loan_amount,
min(loan_amount) as min_loan,
max(loan_amount) as max_loan
from loan_applications
group by defaulted;

-- Q6. HOW DO EMPLOYMENT STATUS AFFECT DEFAULT RISK?

select
bp.employment_status,
count(*) as total_loans,
sum(la.defaulted) as total_defaults,
round(sum(la.defaulted)/count(*)*100,2) as default_percent
from loan_applications la
join borrower_profiles bp on la.borrower_id = bp.borrower_id
group by employment_status
order by default_percent desc;

-- Q7. HOW DO YEARS EMPLOYED AFFECT DEFAULT RISK?
select
case
when bp.years_employed < 2 then '<2 years'
when bp.years_employed between 2 and 5 then '2-5 years'
when bp.years_employed between 5 and 10 then '6-10 years'
else '10+ years'
end as employment_tenure,
count(*) as total_loans,
sum(la.defaulted) as total_defaults,
round(sum(la.defaulted)/count(*)*100,2) as default_percent
from loan_applications la
join borrower_profiles bp on la.borrower_id = bp.borrower_id
group by employment_tenure
order by
case employment_tenure 
when '<2 years' then 1
when '2-5- years' then 2
when '6-10 years' then 3
when '10+ years' then 4
else 5
end asc;

-- Q8 ARE BORROWERS WITH LESS THAN 2 YEARS OF EMPLOYMENT MORE LIKELY TO DEFAULT?
select
case
when bp.years_employed < 2 then '<2 years'
else '2+ years'
end as employment_group,
count(*) as total_loans,
sum(la.defaulted) as total_defaults,
round(sum(la.defaulted)/count(*)*100,2) as default_percent
from loan_applications la
join borrower_profiles bp on la.borrower_id = bp.borrower_id
group by employment_group
order by employment_group;