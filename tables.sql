CREATE DATABASE LedgerLine;
USE LedgerLine;

-- 1. CUSTOMERS
CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    phone VARCHAR(15),
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 2. BRANCHES
CREATE TABLE Branches (
    branch_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL,
    city VARCHAR(50) NOT NULL,
    phone VARCHAR(15)
);

-- 3. ACCOUNTS
CREATE TABLE Accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    account_number VARCHAR(20) NOT NULL UNIQUE,
    branch_id INT NOT NULL,
    account_type VARCHAR(30) NOT NULL,
    opening_date DATE NOT NULL,
    balance DECIMAL(12,2) DEFAULT 0.00,
    status VARCHAR(20) DEFAULT 'Active',

    FOREIGN KEY (branch_id)
        REFERENCES Branches(branch_id),

    CHECK (balance >= 0),
    CHECK (status IN ('Active', 'Inactive', 'Closed'))
);

-- 4. CUSTOMER_ACCOUNTS
CREATE TABLE Customer_Accounts (
    customer_id INT NOT NULL,
    account_id INT NOT NULL,
    holder_role VARCHAR(30) DEFAULT 'Primary',
    linked_date DATE NOT NULL,

    PRIMARY KEY (customer_id, account_id),

    FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id),

    FOREIGN KEY (account_id)
        REFERENCES Accounts(account_id)
);

-- 5. TRANSACTIONS
CREATE TABLE Transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT NOT NULL,
    transaction_type VARCHAR(20) NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    transaction_datetime DATETIME DEFAULT CURRENT_TIMESTAMP,
    reference_code VARCHAR(50) NOT NULL UNIQUE,
    status VARCHAR(20) DEFAULT 'Posted',
    description VARCHAR(255),

    FOREIGN KEY (account_id)
        REFERENCES Accounts(account_id),

    CHECK (amount > 0),
    CHECK (transaction_type IN ('Deposit', 'Withdrawal', 'Fee')),
    CHECK (status IN ('Pending', 'Posted', 'Failed', 'Reversed'))
);

-- 6. TRANSFERS
CREATE TABLE Transfers (
    transfer_id INT AUTO_INCREMENT PRIMARY KEY,
    source_account_id INT NOT NULL,
    destination_account_id INT NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    transfer_datetime DATETIME DEFAULT CURRENT_TIMESTAMP,
    reference_code VARCHAR(50) NOT NULL UNIQUE,
    status VARCHAR(20) DEFAULT 'Pending',

    FOREIGN KEY (source_account_id)
        REFERENCES Accounts(account_id),

    FOREIGN KEY (destination_account_id)
        REFERENCES Accounts(account_id),

    CHECK (source_account_id <> destination_account_id),
    CHECK (amount > 0),
    CHECK (status IN ('Pending', 'Completed', 'Failed', 'Reversed'))
);

-- 7. LOANS
CREATE TABLE Loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    principal_amount DECIMAL(12,2) NOT NULL,
    annual_interest_rate DECIMAL(5,2) NOT NULL,
    start_date DATE NOT NULL,
    term_months INT NOT NULL,
    status VARCHAR(20) DEFAULT 'Active',

    FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id),

    FOREIGN KEY (branch_id)
        REFERENCES Branches(branch_id),

    CHECK (principal_amount > 0),
    CHECK (annual_interest_rate >= 0),
    CHECK (term_months > 0),
    CHECK (status IN ('Active', 'Closed', 'Defaulted'))
);

-- 8. LOAN_REPAYMENTS
CREATE TABLE Loan_Repayments (
    repayment_id INT AUTO_INCREMENT PRIMARY KEY,
    loan_id INT NOT NULL,
    due_date DATE NOT NULL,
    payment_date DATE,
    amount_due DECIMAL(12,2) NOT NULL,
    amount_paid DECIMAL(12,2) DEFAULT 0.00,
    status VARCHAR(20) DEFAULT 'Pending',

    FOREIGN KEY (loan_id)
        REFERENCES Loans(loan_id),

    CHECK (amount_due > 0),
    CHECK (amount_paid >= 0),
    CHECK (status IN ('Pending', 'Paid', 'Partial', 'Overdue'))
);

SHOW TABLES;