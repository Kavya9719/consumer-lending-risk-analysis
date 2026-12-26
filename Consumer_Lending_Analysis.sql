
-- =====================================================
-- PROJECT: CONSUMER LENDING RISK & PORTFOLIO INTELLIGENCE
-- DATABASE TABLE: loan_data
-- TOOL: SQLITE
-- TOTAL ANALYSES: 13
-- =====================================================


-- ANALYSIS 1: LOAN PORTFOLIO OUTCOMES

SELECT
    loan_status,
    COUNT(*) AS total_loans
FROM loan_data
GROUP BY loan_status;


-- ANALYSIS 2: PORTFOLIO SIZE AND EXPOSURE

SELECT
    COUNT(*) AS total_loans,
    ROUND(SUM(CAST(loan_amnt AS REAL)), 2) AS total_loan_amount,
    ROUND(AVG(CAST(loan_amnt AS REAL)), 2) AS average_loan_amount,
    MIN(CAST(loan_amnt AS REAL)) AS minimum_loan,
    MAX(CAST(loan_amnt AS REAL)) AS maximum_loan
FROM loan_data;


-- ANALYSIS 3: LOAN GRADE AND AVERAGE INTEREST RATE

SELECT
    grade,
    COUNT(*) AS total_loans,
    ROUND(AVG(CAST(loan_amnt AS REAL)), 2) AS average_loan_amount,
    ROUND(AVG(CAST(int_rate AS REAL)), 2) AS average_interest_rate
FROM loan_data
GROUP BY grade
ORDER BY grade;


-- ANALYSIS 4: LOAN PURPOSE BY VOLUME

SELECT
    purpose,
    COUNT(*) AS total_loans,
    ROUND(SUM(CAST(loan_amnt AS REAL)), 2) AS total_loan_amount,
    ROUND(AVG(CAST(loan_amnt AS REAL)), 2) AS average_loan_amount
FROM loan_data
GROUP BY purpose
ORDER BY total_loan_amount DESC;


-- ANALYSIS 5: CHARGE-OFF RATE BY LOAN GRADE

SELECT
    grade,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        AS charged_off_loans,
    ROUND(
        100.0 * SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS charge_off_rate
FROM loan_data
GROUP BY grade
ORDER BY grade;


-- ANALYSIS 6: CHARGE-OFF RATE BY DEBT-TO-INCOME RATIO (DTI)

SELECT
    CASE
        WHEN CAST(dti AS REAL) < 10 THEN 'Below 10'
        WHEN CAST(dti AS REAL) < 20 THEN '10-20'
        WHEN CAST(dti AS REAL) < 30 THEN '20-30'
        ELSE '30 and Above'
    END AS dti_group,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        AS charged_off_loans,
    ROUND(
        100.0 * SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS charge_off_rate
FROM loan_data
WHERE dti IS NOT NULL
  AND TRIM(dti) != ''
GROUP BY dti_group
ORDER BY
    CASE dti_group
        WHEN 'Below 10' THEN 1
        WHEN '10-20' THEN 2
        WHEN '20-30' THEN 3
        ELSE 4
    END;


-- ANALYSIS 7: CHARGE-OFF RATE BY ANNUAL INCOME

SELECT
    CASE
        WHEN CAST(annual_inc AS REAL) < 30000 THEN 'Below 30K'
        WHEN CAST(annual_inc AS REAL) < 60000 THEN '30K-60K'
        WHEN CAST(annual_inc AS REAL) < 100000 THEN '60K-100K'
        ELSE '100K and Above'
    END AS income_group,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        AS charged_off_loans,
    ROUND(
        100.0 * SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS charge_off_rate
FROM loan_data
WHERE annual_inc IS NOT NULL
  AND TRIM(annual_inc) != ''
GROUP BY income_group
ORDER BY
    CASE income_group
        WHEN 'Below 30K' THEN 1
        WHEN '30K-60K' THEN 2
        WHEN '60K-100K' THEN 3
        ELSE 4
    END;


-- ANALYSIS 8: CHARGE-OFF RATE BY LOAN PURPOSE

SELECT
    purpose,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        AS charged_off_loans,
    ROUND(
        100.0 * SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS charge_off_rate
FROM loan_data
GROUP BY purpose
ORDER BY charge_off_rate DESC;


-- ANALYSIS 9: CHARGE-OFF RATE BY EMPLOYMENT LENGTH

SELECT
    emp_length,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        AS charged_off_loans,
    ROUND(
        100.0 * SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS charge_off_rate
FROM loan_data
GROUP BY emp_length
ORDER BY
    CASE
        WHEN emp_length = '< 1 year' THEN 0
        WHEN emp_length = '10+ years' THEN 11
        ELSE CAST(REPLACE(emp_length, ' years', '') AS INTEGER)
    END;


-- ANALYSIS 10: CHARGE-OFF RATE BY HOME OWNERSHIP

SELECT
    home_ownership,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        AS charged_off_loans,
    ROUND(
        100.0 * SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS charge_off_rate
FROM loan_data
GROUP BY home_ownership
ORDER BY charge_off_rate DESC;


-- ANALYSIS 11: CHARGE-OFF RATE BY LOAN TERM

SELECT
    term,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        AS charged_off_loans,
    ROUND(
        100.0 * SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS charge_off_rate
FROM loan_data
GROUP BY term
ORDER BY term;


-- ANALYSIS 12: CHARGE-OFF RATE BY INTEREST RATE

SELECT
    CASE
        WHEN CAST(int_rate AS REAL) < 10 THEN 'Below 10%'
        WHEN CAST(int_rate AS REAL) < 15 THEN '10%-15%'
        WHEN CAST(int_rate AS REAL) < 20 THEN '15%-20%'
        ELSE '20% and Above'
    END AS interest_rate_group,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        AS charged_off_loans,
    ROUND(
        100.0 * SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS charge_off_rate
FROM loan_data
GROUP BY interest_rate_group
ORDER BY
    CASE interest_rate_group
        WHEN 'Below 10%' THEN 1
        WHEN '10%-15%' THEN 2
        WHEN '15%-20%' THEN 3
        ELSE 4
    END;


-- ANALYSIS 13: CHARGE-OFF RATE BY LOAN ISSUE YEAR

SELECT
    SUBSTR(issue_d, -4) AS issue_year,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        AS charged_off_loans,
    ROUND(
        100.0 * SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS charge_off_rate
FROM loan_data
GROUP BY issue_year
ORDER BY issue_year;


-- =====================================================
-- END OF CONSUMER LENDING SQL ANALYSIS
-- =====================================================
