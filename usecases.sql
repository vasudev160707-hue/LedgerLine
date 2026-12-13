USE LedgerLine;

-- =====================================================
-- LEDGERLINE: BANKING & TRANSACTION MANAGEMENT SYSTEM
-- 30 SQL USE CASES
-- =====================================================


-- Q1. Display all customers.
-- Business Interpretation: Retrieves all registered customers.
SELECT * FROM Customers;


-- Q2. Display customer names, emails and cities.
-- Business Interpretation: Shows basic customer contact details.
SELECT full_name, email, city
FROM Customers;


-- Q3. Display all active bank accounts.
-- Business Interpretation: Identifies accounts currently active.
SELECT *
FROM Accounts
WHERE status = 'Active';


-- Q4. Display savings accounts.
-- Business Interpretation: Retrieves savings account details.
SELECT account_number, account_type, balance
FROM Accounts
WHERE account_type = 'Savings';


-- Q5. Display accounts having balance greater than 25000.
-- Business Interpretation: Identifies accounts with high balances.
SELECT account_number, balance
FROM Accounts
WHERE balance > 25000;


-- Q6. Display accounts in descending order of balance.
-- Business Interpretation: Ranks accounts from highest to lowest balance.
SELECT account_number, balance
FROM Accounts
ORDER BY balance DESC;


-- Q7. Display the five accounts with highest balances.
-- Business Interpretation: Shows top five accounts by balance.
SELECT account_number, balance
FROM Accounts
ORDER BY balance DESC
LIMIT 5;


-- Q8. Display unique account types.
-- Business Interpretation: Lists different account types offered.
SELECT DISTINCT account_type
FROM Accounts;


-- Q9. Display customers living in Chandigarh.
-- Business Interpretation: Retrieves customers from Chandigarh.
SELECT customer_id, full_name, city
FROM Customers
WHERE city = 'Chandigarh';


-- Q10. Display transactions greater than 5000.
-- Business Interpretation: Identifies high-value transactions.
SELECT transaction_id, account_id, transaction_type, amount
FROM Transactions
WHERE amount > 5000;


-- =====================================================
-- AGGREGATE AND GROUPING QUERIES
-- =====================================================


-- Q11. Count total customers.
-- Business Interpretation: Calculates total registered customers.
SELECT COUNT(*) AS total_customers
FROM Customers;


-- Q12. Calculate total balance of all accounts.
-- Business Interpretation: Calculates combined account balance.
SELECT SUM(balance) AS total_bank_balance
FROM Accounts;


-- Q13. Find average account balance.
-- Business Interpretation: Calculates average balance across accounts.
SELECT AVG(balance) AS average_balance
FROM Accounts;


-- Q14. Display highest and lowest account balances.
-- Business Interpretation: Shows the range of account balances.
SELECT
    MAX(balance) AS highest_balance,
    MIN(balance) AS lowest_balance
FROM Accounts;


-- Q15. Count accounts branch-wise.
-- Business Interpretation: Compares accounts across branches.
SELECT branch_id, COUNT(*) AS total_accounts
FROM Accounts
GROUP BY branch_id;


-- =====================================================
-- JOIN QUERIES
-- =====================================================


-- Q16. Display account details with branch names.
-- Business Interpretation: Connects accounts with their branches.
SELECT
    a.account_number,
    a.account_type,
    a.balance,
    b.branch_name
FROM Accounts a
JOIN Branches b
ON a.branch_id = b.branch_id;


-- Q17. Display customers and their account numbers.
-- Business Interpretation: Shows customer-account relationships.
SELECT
    c.full_name,
    a.account_number,
    a.account_type
FROM Customers c
JOIN Customer_Accounts ca
ON c.customer_id = ca.customer_id
JOIN Accounts a
ON ca.account_id = a.account_id;


-- Q18. Display transaction details with account numbers.
-- Business Interpretation: Shows transaction history with account details.
SELECT
    t.transaction_id,
    a.account_number,
    t.transaction_type,
    t.amount,
    t.transaction_datetime
FROM Transactions t
JOIN Accounts a
ON t.account_id = a.account_id;


-- Q19. Display transfers with source and destination accounts.
-- Business Interpretation: Tracks money transfers between accounts.
SELECT
    tr.transfer_id,
    source.account_number AS source_account,
    destination.account_number AS destination_account,
    tr.amount,
    tr.status
FROM Transfers tr
JOIN Accounts source
ON tr.source_account_id = source.account_id
JOIN Accounts destination
ON tr.destination_account_id = destination.account_id;


-- Q20. Display loan details with customer and branch names.
-- Business Interpretation: Shows loan information with customer and branch.
SELECT
    l.loan_id,
    c.full_name,
    b.branch_name,
    l.principal_amount,
    l.annual_interest_rate,
    l.status
FROM Loans l
JOIN Customers c
ON l.customer_id = c.customer_id
JOIN Branches b
ON l.branch_id = b.branch_id;


-- =====================================================
-- SUBQUERIES AND ADVANCED QUERIES
-- =====================================================


-- Q21. Display accounts with balance above average.
-- Business Interpretation: Finds accounts above average bank balance.
SELECT account_number, balance
FROM Accounts
WHERE balance > (
    SELECT AVG(balance)
    FROM Accounts
);


-- Q22. Find customers who have taken at least one loan.
-- Business Interpretation: Retrieves customers with loan records.
SELECT customer_id, full_name
FROM Customers
WHERE customer_id IN (
    SELECT customer_id
    FROM Loans
);


-- Q23. Find customers who have never taken a loan.
-- Business Interpretation: Identifies customers without loan records.
SELECT customer_id, full_name
FROM Customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM Loans
);


-- Q24. Display accounts that have no transactions.
-- Business Interpretation: Identifies accounts with no transaction history.
SELECT account_id, account_number
FROM Accounts
WHERE account_id NOT IN (
    SELECT account_id
    FROM Transactions
);


-- Q25. Find customers who own more than one account.
-- Business Interpretation: Identifies customers linked to multiple accounts.
SELECT customer_id, full_name
FROM Customers
WHERE customer_id IN (
    SELECT customer_id
    FROM Customer_Accounts
    GROUP BY customer_id
    HAVING COUNT(account_id) > 1
);


-- =====================================================
-- BANKING REPORTS AND BUSINESS QUERIES
-- =====================================================


-- Q26. Display transaction totals by transaction type.
-- Business Interpretation: Summarizes transaction count and total amount.
SELECT
    transaction_type,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM Transactions
GROUP BY transaction_type;


-- Q27. Display completed transfers greater than 10000.
-- Business Interpretation: Identifies large completed fund transfers.
SELECT
    transfer_id,
    source_account_id,
    destination_account_id,
    amount
FROM Transfers
WHERE status = 'Completed'
AND amount > 10000;


-- Q28. Display loans with principal greater than 100000.
-- Business Interpretation: Identifies high-value loans.
SELECT
    loan_id,
    customer_id,
    principal_amount,
    annual_interest_rate,
    status
FROM Loans
WHERE principal_amount > 100000;


-- Q29. Display pending or overdue loan repayments.
-- Business Interpretation: Helps monitor unpaid installments.
SELECT
    repayment_id,
    loan_id,
    due_date,
    amount_due,
    amount_paid,
    status
FROM Loan_Repayments
WHERE status IN ('Pending', 'Overdue');


-- Q30. Calculate total due, paid and remaining amount per loan.
-- Business Interpretation: Provides loan-wise repayment summary.
SELECT
    loan_id,
    SUM(amount_due) AS total_due,
    SUM(amount_paid) AS total_paid,
    SUM(amount_due - amount_paid) AS remaining_amount
FROM Loan_Repayments
GROUP BY loan_id;


-- =====================================================
-- END OF 30 SQL USE CASES
-- =====================================================