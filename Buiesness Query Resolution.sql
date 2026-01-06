-- ---------------------------------------------------------------------------
-- New Database Created
CREATE DATABASE credit_risk_analysis;
USE credit_risk_analysis;
-- ---------------------------------------------------------------------------
-- CREDIT RISK ANALYSIS – 
-- Creating Tables
-- SQL Data Loading
-- ---------------------------------------------------------------------------
CREATE TABLE application_train (
    SK_ID_CURR INT,
    TARGET TINYINT,

    AGE_YEARS DOUBLE,
    EMPLOYED_YEARS DOUBLE,

    AMT_INCOME_TOTAL DOUBLE,
    AMT_CREDIT DOUBLE,
    AMT_ANNUITY DOUBLE,

    NAME_CONTRACT_TYPE VARCHAR(50),
    NAME_INCOME_TYPE VARCHAR(50),
    NAME_EDUCATION_TYPE VARCHAR(100),
    NAME_FAMILY_STATUS VARCHAR(50),

    CODE_GENDER VARCHAR(10),
    FLAG_OWN_CAR VARCHAR(5),
    FLAG_OWN_REALTY VARCHAR(5)
);

TRUNCATE TABLE application_train;
SET GLOBAL local_infile = 1;
LOAD DATA LOCAL INFILE
'C:/Users/mohdf/Desktop/Credit_Risk__Analysis/Cleaned_Files/sql_application_train.csv'
INTO TABLE application_train
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM application_train;

-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS bureau_summary (
    SK_ID_CURR INT,
    total_loans INT,
    total_credit_amount DOUBLE,
    total_overdue_amount DOUBLE
);

TRUNCATE TABLE bureau_summary;

LOAD DATA LOCAL INFILE
'C:/Users/mohdf/Desktop/Credit_Risk__Analysis/Cleaned_Files/clean_bureau_summary.csv'
INTO TABLE bureau_summary
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS previous_application_summary (
    SK_ID_CURR INT,
    total_prev_apps INT,
    total_prev_amount DOUBLE
);

TRUNCATE TABLE previous_application_summary;

LOAD DATA LOCAL INFILE
'C:/Users/mohdf/Desktop/Credit_Risk__Analysis/Cleaned_Files/clean_previous_application_summary.csv'
INTO TABLE previous_application_summary
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM previous_application_summary;
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS installments_summary (
    SK_ID_CURR INT,
    total_installments INT,
    total_amount_paid DOUBLE
);

TRUNCATE TABLE installments_summary;

LOAD DATA LOCAL INFILE
'C:/Users/mohdf/Desktop/Credit_Risk__Analysis/Cleaned_Files/clean_installments_summary.csv'
INTO TABLE installments_summary
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM installments_summary;
-- ---------------------------------------------------------------------------
/* =========================================
   CREDIT RISK ANALYSIS – BASIC SQL QUERIES
   Purpose:
   - Understand overall loan portfolio
   - Analyze default distribution
   - Build strong SQL fundamentals
   ========================================= */
-- Q.1 How many customers applied for loans in total?
SELECT COUNT(*) AS TOTAL_APPLICATIONS
FROM APPLICATION_TRAIN;

-- Q.2 How many customers defaulted on their loans?
SELECT COUNT(*) AS TOTAL_DEFAULTS
FROM APPLICATION_TRAIN
WHERE TARGET = 1;

-- Q.3 What percentage of customers defaulted?
SELECT 
    ROUND(AVG(TARGET) * 100, 2) AS default_rate_percent
FROM application_train;

-- Q.4 How many customers did not default on their loans?
SELECT COUNT(*) AS non_default_customers
FROM application_train
WHERE TARGET = 0;

-- Q.5 What is the average credit amount given to customers?
SELECT 
    ROUND(AVG(AMT_CREDIT), 2) AS avg_credit_amount
FROM application_train;

-- Q.6 What is the average total income of loan applicants?
SELECT
	ROUND(AVG(AMT_INCOME_TOTAL),2) AS AVG_CUSTOMER_INCOME
FROM APPLICATION_TRAIN;

-- Q.7 On average, how much loan amount was given to customers who defaulted?
SELECT 
    ROUND(AVG(AMT_CREDIT), 2) AS avg_credit_defaulted
FROM application_train
WHERE TARGET = 1;

-- Q.8 On average, how much loan amount was given to customers who did NOT default?
SELECT 
    ROUND(AVG(AMT_CREDIT), 2) AS avg_credit_non_defaulted
FROM application_train
WHERE TARGET = 0;

-- Q.9 What is the average age of loan applicants?
SELECT 
    ROUND(AVG(AGE_YEARS), 1) AS avg_age_years
FROM application_train;

-- Q.10 On average, how many years have customers been employed?
SELECT 
    ROUND(AVG(EMPLOYED_YEARS), 1) AS avg_employed_years
FROM application_train;

/* =========================================
   CREDIT RISK ANALYSIS – INTERMEDIATE SQL QUERIES
   Purpose:
   - Segment customers by demographics & behavior
   - Compare risk across groups
   - Introduce GROUP BY, aggregations, and JOINS
   ========================================= */

-- Q.11 What is the average loan amount for each income type?
SELECT 
    NAME_INCOME_TYPE,
    ROUND(AVG(AMT_CREDIT), 2) AS avg_credit_amount
FROM
    application_train
GROUP BY NAME_INCOME_TYPE
ORDER BY avg_credit_amount DESC;

-- Q.12 What is the default rate (%) for each income type?
SELECT 
    NAME_INCOME_TYPE,
    ROUND(AVG(TARGET) * 100, 2) AS default_rate_percent
FROM
    application_train
GROUP BY NAME_INCOME_TYPE
ORDER BY default_rate_percent DESC;

-- Q.13 What is the average loan amount for each education level?
SELECT 
    NAME_EDUCATION_TYPE,
    ROUND(AVG(AMT_CREDIT), 2) AS avg_credit_amount
FROM
    application_train
GROUP BY NAME_EDUCATION_TYPE
ORDER BY avg_credit_amount DESC;

-- Q.14 What is the default rate (%) for each education level?
SELECT 
    NAME_EDUCATION_TYPE,
    ROUND(AVG(TARGET) * 100, 2) AS default_rate_percent
FROM
    application_train
GROUP BY NAME_EDUCATION_TYPE
ORDER BY default_rate_percent DESC;

-- Q.15 Does owning a house affect the default rate?
SELECT 
    FLAG_OWN_REALTY,
    ROUND(AVG(TARGET) * 100, 2) AS default_rate_percent
FROM
    application_train
GROUP BY FLAG_OWN_REALTY;

-- Q.16 Do customers who have any bureau credit history show a different 
-- default rate compared to those who don’t?
SELECT 
    CASE
        WHEN bs.SK_ID_CURR IS NULL THEN 'No Bureau History'
        ELSE 'Has Bureau History'
    END AS bureau_history_status,
    ROUND(AVG(at.TARGET) * 100, 2) AS default_rate_percent
FROM
    application_train AS at
        LEFT JOIN
    bureau_summary AS bs ON at.SK_ID_CURR = bs.SK_ID_CURR
GROUP BY bureau_history_status;

-- Q.17 Do customers who had previous loan applications show a different default 
-- rate compared to first-time applicants?
SELECT 
    CASE
        WHEN pas.SK_ID_CURR IS NULL THEN 'No Previous Applications'
        ELSE 'Has Previous Applications'
    END AS previous_application_status,
    ROUND(AVG(at.TARGET) * 100, 2) AS default_rate_percent
FROM
    application_train AS at
        LEFT JOIN
    previous_application_summary AS pas ON at.SK_ID_CURR = pas.SK_ID_CURR
GROUP BY previous_application_status;

-- Q.18 Do customers who have made installment payments show a different
-- default rate compared to customers with no installment history?
SELECT 
    CASE
        WHEN ins.SK_ID_CURR IS NULL THEN 'No Installment History'
        ELSE 'Has Installment History'
    END AS installment_history_status,
    ROUND(AVG(at.TARGET) * 100, 2) AS default_rate_percent
FROM
    application_train AS at
        LEFT JOIN
    installments_summary AS ins ON at.SK_ID_CURR = ins.SK_ID_CURR
GROUP BY installment_history_status;

-- Q.19 Does the number of bureau loans a customer has relate to their default rate?
SELECT 
    CASE
        WHEN bs.total_loans IS NULL THEN 'No Bureau Loans'
        WHEN bs.total_loans = 1 THEN '1 Loan'
        WHEN bs.total_loans BETWEEN 2 AND 3 THEN '2–3 Loans'
        ELSE '4+ Loans'
    END AS bureau_loan_bucket,
    ROUND(AVG(at.TARGET) * 100, 2) AS default_rate_percent
FROM
    application_train AS at
        LEFT JOIN
    bureau_summary AS bs ON at.SK_ID_CURR = bs.SK_ID_CURR
GROUP BY bureau_loan_bucket
ORDER BY default_rate_percent DESC

-- Q.20 Does having any overdue amount in bureau records affect the default rate?
SELECT 
    CASE
        WHEN
            bs.total_overdue_amount IS NULL
                OR bs.total_overdue_amount = 0
        THEN
            'No Overdue Amount'
        ELSE 'Has Overdue Amount'
    END AS overdue_status,
    ROUND(AVG(at.TARGET) * 100, 2) AS default_rate_percent
FROM
    application_train AS at
        LEFT JOIN
    bureau_summary AS bs ON at.SK_ID_CURR = bs.SK_ID_CURR
GROUP BY overdue_status;

/* =========================================
   CREDIT RISK ANALYSIS – ADVANCED SQL QUERIES
   Purpose:
   - Combine multiple risk signals
   - Simulate real bank decision logic
   - Use multi-table JOINs in a clean way
   ========================================= */
-- Q.21 Do customers with bureau history AND previous loan applications 
-- default more than others?
SELECT 
    CASE
        WHEN
            bs.SK_ID_CURR IS NOT NULL
                AND pas.SK_ID_CURR IS NOT NULL
        THEN
            'Has Bureau + Previous Loans'
        ELSE 'Others'
    END AS credit_history_type,
    ROUND(AVG(at.TARGET), 3) AS default_rate
FROM
    application_train AS at
        LEFT JOIN
    bureau_summary AS bs ON at.SK_ID_CURR = bs.SK_ID_CURR
        LEFT JOIN
    previous_application_summary AS pas ON at.SK_ID_CURR = pas.SK_ID_CURR
GROUP BY credit_history_type;

-- Q.22 Do customers who have overdue amounts and no installment repayment
-- history default more?
SELECT 
    CASE
        WHEN
            bs.total_overdue_amount > 0
                AND ins.SK_ID_CURR IS NULL
        THEN
            'Overdue + No Repayment History'
        ELSE 'Others'
    END AS risk_group,
    ROUND(AVG(at.TARGET), 3) AS default_rate
FROM
    application_train AS at
        LEFT JOIN
    bureau_summary AS bs ON at.SK_ID_CURR = bs.SK_ID_CURR
        LEFT JOIN
    installments_summary AS ins ON at.SK_ID_CURR = ins.SK_ID_CURR
GROUP BY risk_group;

-- Q.23 Do customers whose loan amount is high compared to their income default more?
SELECT 
    CASE
        WHEN at.AMT_CREDIT > at.AMT_INCOME_TOTAL THEN 'Loan Greater Than Income'
        ELSE 'Loan Less Than or Equal to Income'
    END AS loan_income_comparison,
    ROUND(AVG(at.TARGET), 4) AS default_rate
FROM
    application_train AS at
GROUP BY loan_income_comparison;

-- Q.24 Among customers who are financially stressed (loan > income and/or bureau overdue), 
-- what is the default rate?
SELECT 
    ROUND(AVG(TARGET) * 100, 2) AS default_percentage
FROM
    (SELECT 
        at.TARGET
    FROM
        application_train AS at
    LEFT JOIN bureau_summary AS bs ON at.SK_ID_CURR = bs.SK_ID_CURR
    LEFT JOIN previous_application_summary AS pas ON at.SK_ID_CURR = pas.SK_ID_CURR
    WHERE
        at.AMT_CREDIT > at.AMT_INCOME_TOTAL
            OR bs.total_overdue_amount > 0) AS high_risk_customers;

-- Q.25 Do customers with strong credit history everywhere default less (in %) than others?
WITH credit_profile AS (
    SELECT
        at.SK_ID_CURR,
        at.TARGET,
        CASE
            WHEN bs.SK_ID_CURR IS NOT NULL
             AND pas.SK_ID_CURR IS NOT NULL
             AND ins.SK_ID_CURR IS NOT NULL
            THEN 'Strong Credit Profile'
            ELSE 'Weak Credit Profile'
        END AS credit_type
    FROM application_train AS at
    LEFT JOIN bureau_summary AS bs
        ON at.SK_ID_CURR = bs.SK_ID_CURR
    LEFT JOIN previous_application_summary AS pas
        ON at.SK_ID_CURR = pas.SK_ID_CURR
    LEFT JOIN installments_summary AS ins
        ON at.SK_ID_CURR = ins.SK_ID_CURR
)

SELECT
    credit_type,
    ROUND(AVG(TARGET) * 100, 2) AS default_percentage
FROM credit_profile
GROUP BY credit_type;
