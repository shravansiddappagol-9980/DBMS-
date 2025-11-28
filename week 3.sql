create database bankdatabase;
use bankdatabase;

-- Branch table
CREATE TABLE Branch (
    branch_name VARCHAR(50) PRIMARY KEY,
    branch_city VARCHAR(50),
    assets REAL
);
select * from Branch;

-- BankAccount table
CREATE TABLE BankAccount (
    accno INT PRIMARY KEY,
    branch_name VARCHAR(50),
    balance REAL,
    FOREIGN KEY (branch_name) REFERENCES Branch(branch_name)
);

-- BankCustomer table
CREATE TABLE BankCustomer (
    customer_name VARCHAR(50) PRIMARY KEY,
    customer_street VARCHAR(50),
    customer_city VARCHAR(50)
);

-- Depositer table
CREATE TABLE Depositer (
    customer_name VARCHAR(50),
    accno INT,
    PRIMARY KEY (customer_name, accno),
    FOREIGN KEY (customer_name) REFERENCES BankCustomer(customer_name),
    FOREIGN KEY (accno) REFERENCES BankAccount(accno)
);

-- LOAN table
CREATE TABLE Loan (
    loan_number INT PRIMARY KEY,
    branch_name VARCHAR(50),
    amount REAL,
    FOREIGN KEY (branch_name) REFERENCES Branch(branch_name)
);

-- Branch tuples
INSERT INTO Branch VALUES 
('SBI_ResidencyRoad', 'Mumbai', 50000000),
('HDFC_Andheri', 'Mumbai', 30000000),
('ICICI_Baner', 'Pune', 40000000),
('Axis_Vashi', 'Navi Mumbai', 35000000),
('PNB_Connaught', 'Delhi', 45000000);

select * from Branch;

-- BankAccount tuples
INSERT INTO BankAccount VALUES
(101, 'SBI_ResidencyRoad', 200000),
(102, 'SBI_ResidencyRoad', 150000),
(103, 'HDFC_Andheri', 100000),
(104, 'ICICI_Baner', 250000),
(105, 'Axis_Vashi', 300000);

select * from BankAccount;

-- BankCustomer tuples
INSERT INTO BankCustomer VALUES
('Alice', 'Street 1', 'Mumbai'),
('Bob', 'Street 2', 'Mumbai'),
('Charlie', 'Street 3', 'Pune'),
('David', 'Street 4', 'Navi Mumbai'),
('Eve', 'Street 5', 'Delhi');

select * from BankCustomer;
-- Depositer tuples
INSERT INTO Depositer VALUES
('Alice', 101),
('Alice', 102),
('Bob', 103),
('Charlie', 104),
('David', 105);

-- Loan tuples
INSERT INTO Loan VALUES
(201, 'SBI_ResidencyRoad', 1000000),
(202, 'SBI_ResidencyRoad', 500000),
(203, 'HDFC_Andheri', 750000),
(204, 'ICICI_Baner', 1200000),
(205, 'Axis_Vashi', 900000);

SELECT branch_name, assets/100000 AS "assets in lakhs"
FROM Branch;

SELECT d.customer_name, b.branch_name, COUNT(*) AS num_accounts
FROM Depositer d
JOIN BankAccount b ON d.accno = b.accno
GROUP BY d.customer_name, b.branch_name
HAVING COUNT(*) >= 2;

CREATE VIEW BranchLoanSum AS
SELECT branch_name, SUM(amount) AS total_loan_amount
FROM Loan
GROUP BY branch_name;
SELECT * FROM BranchLoanSum;


