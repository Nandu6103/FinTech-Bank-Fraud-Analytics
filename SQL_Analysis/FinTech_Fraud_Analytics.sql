CREATE DATABASE fintech_project;
USE fintech_project;


CREATE TABLE Transaction (
Transaction_ID INT Primary key,
Account_ID INT,
Transaction_amount DECIMAL (12, 2),
Transaction_date DATE,
Transaction_Type VARCHAR (100),
location VARCHAR(100),
device_id VARCHAR(100),
ip_address VARCHAR(50),
merchant_id VARCHAR(50),
channel VARCHAR(50),
customer_age INT,
customer_occupation VARCHAR(100),
transaction_duration INT,
login_attempts INT,
account_balance DECIMAL(12,2),
previous_transaction_date DATE
);

SHOW tables;


SELECT * FROM transaction
LIMIT 10;

SELECT COUNT(*) AS total_transaction;
DESC Transactions;
Drop TABLE transaction;

CREATE TABLE transactions (
    transaction_id VARCHAR(50),
    account_id VARCHAR(50),
    transaction_amount VARCHAR(50),
    transaction_type VARCHAR(50),
    transaction_date VARCHAR(50),
    location VARCHAR(100),
    device_id VARCHAR(100),
    ip_address VARCHAR(100),
    merchant_id VARCHAR(100),
    channel VARCHAR(50),
    customer_age VARCHAR(50),
    customer_occupation VARCHAR(100),
    transaction_duration VARCHAR(50),
    login_attempts VARCHAR(50),
    account_balance VARCHAR(50),
    previous_transaction_date VARCHAR(50)
);


SELECT * FROM transactions;

-- Total Transactions
SELECT COUNT(*) FROM transactions;

-- Total Transaction Value
SELECT SUM(transaction_amount) AS total_value
FROM transactions;

-- Top Transaction Channels
SELECT Channel,
COUNT(*) AS total_transactions
FROM transactions
GROUP BY channel
ORDER BY total_transactions DESC;

-- Average Transaction Amount by Occupation
SELECT customer_occupation,
AVG (transaction_amount) AS avg_amount
FROM transactions
GROUP BY customer_occupation
ORDER BY avg_amount DESC;

-- FRAUD DETECTION QUERIES
-- Large Suspicious Transactions
SELECT *
FROM transactions
WHERE transaction_amount > 900;

-- Multiple Login Attempts
SELECT * FROM transactions 
WHERE login_attempts >3;

-- Very Fast Transactions
SELECT * FROM transactions 
WHERE transaction_duration <150;

-- Same IP Address Activity
SELECT ip_address,
COUNT(*) AS transaction_count 
FROM transactions 
GROUP BY ip_address 
HAVING COUNT(*) >5;

-- MONTHLY TREND ANALYSIS
SELECT DATE_FORMAT(transaction_amount, '%Y-%M') AS month,
SUM(transaction_amount) AS total_amount
FROM transactions
GROUP BY month
ORDER BY month;

-- CUSTOMER SEGMENT
SELECT account_id,
SUM(transaction_amount) AS total_spent,
CASE
WHEN SUM(transaction_amount) >3000 THEN 'HIGH VALUE'
WHEN SUM(transaction_amount) BETWEEN 500 and 2000 THEN 'MEDIUM VALUE'
ELSE 'LOW VALUE'
END AS customer_segment
FROM transactions
GROUP BY account_id;

-- 	INDEXING
CREATE INDEX idx_account
on transactions(account_id);


