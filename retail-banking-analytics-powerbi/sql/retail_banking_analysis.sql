-- Sprint 1: Business Understanding and Data Understanding

-- 1.1 Company Background
/* A retail bank provides financial products and services to individual customers. These products
typically include savings and current accounts, debit and credit cards, personal loans, home loans,
and other financial services.

The bank operates through multiple branches and serves a large customer base. Customers regularly 
perform transactions such as deposits, withdrawals, transfers, payments, and loan repayments. Each 
customer may use multiple banking products, and their activity generates large amounts of operational
data.

From a business perspective, the bank needs to understand:

Customer behavior – who the customers are and how they use banking services.
Account activity – account balances, deposits, withdrawals, and transaction frequency.
Transaction patterns – transaction volumes, amounts, types, and trends.
Loan performance – loan amounts, repayments, outstanding balances, and repayment behavior.
Product usage – which banking products are most popular and which customers use multiple products.
Branch performance – customer activity and business performance across different branches.*/

-- 1.2 Role

/*As a Data Analyst supporting the Retail Banking team, my responsibility is to analyze banking data 
and convert it into meaningful business insights. The role involves understanding customer behavior,
 account activity, transaction patterns, loan performance, and banking product usage.
 
 The key responsibilities include:
-Analyzing customer and account data to understand customer behavior.
-Examining transaction data to identify spending, deposit, withdrawal, and transfer patterns.
-Monitoring loan performance and repayment behavior.
-Evaluating the usage and performance of different banking products.
-Comparing branch-level performance and identifying areas for improvement.
-Writing MySQL queries to answer business questions.
-Identifying trends, patterns, and unusual activities in the data.
-Providing data-driven insights and recommendations to support banking-related decisions.*/


-- 1.3 Understanding the ER Diagram

/*The ER diagram represents the structure of the Retail Banking database. 
It contains 7 main tables: customers, branches, accounts, cards, transactions, loans,
 and loan_payments.

-Customers
Customers table's main purpose is to store customer personal and demographic information. It contains 
information about bank customers.
It includes columns such as:
-customer_id – Primary Key
-first_name
-last_name
-date_of_birth
-gender
-city
-state
-customer_since
-kyc_status
-segment
-annual_income
-credit_score
-is_active
The customer_id uniquely identifies each customer and is referenced by other tables such as accounts
 and loans.
 
 - Branches
 The branches table stores information about the bank's branches.
It includes columns such as:
-branch_id – Primary Key
-branch_name
-city
-state
-region
-opening_date
-employee_count
The branch_id uniquely identifies each branch of the bank and is referenced by other tables such as accounts
and loans. A branch can serve many customers' accounts and can also manage multiple loans.

- Accounts
The accounts table contains information about customer bank accounts.

Important columns include:

-account_id – Primary Key
-customer_id – Foreign Key
-branch_id – Foreign Key
-account_type
-open_date
-close_date
-current_balance
-interest_rate
-overdraft_limit
-status
Account_id uniquely identifies each account of a customer. The customer_id connects an account to its
customer, while branch_id identifies the branch associated with the account.

- Cards
The cards table stores information about cards issued for bank accounts.
Important columns include:

-card_id – Primary Key
-account_id – Foreign Key
-card_type
-issue_date
-expiry_date
-credit_limit
-outstanding_balance
-reward_points
-is_active
-network
The account_id connects each card to an account.

- Transactions
The transactions table records financial activities performed through accounts.
Important columns include:

-transaction_id – Primary Key
-account_id – Foreign Key
-transaction_date
-transaction_time
-transaction_type
-amount
-channel
-description
-balance_after
-status
The account_id identifies the account associated with each transaction.This table is particularly
important for analyzing transaction volume, transaction value, customer activity, and transaction
trends.

- Loans
The loans table stores information about loans provided to customers.
Important columns include:

-loan_id – Primary Key
-customer_id – Foreign Key
-branch_id – Foreign Key
-loan_type
-principal_amount
-interest_rate
-tenure_months
-disbursement_date
-maturity_date
-emi_amount
-outstanding_balance
-loan_status
-purpose
A customer can have multiple loans, and a branch can manage multiple loans.

- Loan_payments
The loan_payments table records payments made toward loans.

Important columns include:

-payment_id – Primary Key
-loan_id – Foreign Key
-payment_date
-scheduled_amount
-paid_amount
-principal_paid
-interest_paid
-payment_due
-days_late
-payment_method
-status
The loan_id connects each payment to a specific loan. This table can be used to analyze repayment
behavior, late payments, payment amounts, and loan performance.*/

-- 1.4 Analytical Thinking from the ER Diagram

/*
1.The Customer team wants to identify customers and understand which customer segment they belong
to. What information would you need?

The Customer team just need the information from the customers table because the information about
the customer such as name,dob,gender,segment,credi score etc all are available in the customers table.
TO identify customers and understand which segment he belongs the team simply need segment information
and customer information form the customers table.

2.Management wants to identify customers who have more than one bank account. Which tables and columns
would you need?

To identify customers who have more than one account i need customers and accounts table's data. 
These tables have information about all customers, all accounts they have and IDs of that accounts.
So from this information i can identify which customer has more than one account.

3.The Branch team wants to compare the accounts associated with different branches. What information
 would you need from the database?

I would need information from accounts and branches table because the accounts table stores all the 
information about accounts and their customers, and which branch they are associated with. And the branches
table stores every information about different branches. So, from the database i would require information 
from accounts and branches table.

4.The bank wants to understand how customers are using their accounts through transactions. Which
tables would you need to connect?

I would need to connect three tables they are:
-customers
-accounts
-transactions
By connecting these three tables i can understand which customer has which accounts and all the 
transactions they have performed through those accounts.
This allows the bank to examine how frequently customers transact, transaction types, transaction
amounts, channels used, and changes in account balances.

5.Management wants to identify which types of transactions are most common and through which channels
they occur. Where would you find this information?

I would fine this information from the transactions table.No other table is required because both
transaction type and channel are directly available in the transactions table.

6.The Loans team wants to understand which customers have loans and what type of loans they have.
 Which tables and columns would you need?

The loans team would require two tables customers and loans and columns such as customer_id,first_name,
last_name from customers table and loan_id,loan_type from the loans table. By connecting these two 
tables the loans team can easily determine which customers have loans and what type of loans they hold.

7.The Loans team wants to examine whether loan customers are making their payments on time. What 
information would you need, and which tables would you connect?

I would require three tables customers,loans and loan_payments from the database.We would examine
days_late, payment_date, scheduled_amount, paid_amount, and status to determine whether payments were
made on time.

8.Management wants to compare loan performance across different branches. Which tables and columns
would you need?

I would need three tables:
1.branches:
branch_id – identifies the branch
branch_name – identifies the branch name
city
state
region

2.loans:
loan_id – identifies the loan
branch_id – links the loan to the branch
customer_id
loan_type
principal_amount
interest_rate
outstanding_balance
loan_status
disbursement_date
maturity_date

3.loan_payments:
payment_id
loan_id – links payments to loans
scheduled_amount
paid_amount
days_late
status

For each branch, we would examine information such as:

Number of loans
Total principal amount
Total outstanding balance
Loan status
Loan types
Total payments received
Late payments
Average days late

This would allow management to compare loan volume, outstanding loans, repayment behavior, and overall
loan performance across branches.

9.The bank wants to understand which customers have cards linked to their accounts. What information
would you need to connect customers, accounts, and cards?

First,i would identify the customer through customer_id. Then use the customer's customer_id to find
their accounts. Finally, use account_id to identify the cards linked to those accounts.

This allows the bank to determine which customers have cards, which accounts the cards are linked to,
and details such as card type, network, active status, and expiry date.

10.Management wants to understand how customers are using different banking products such as accounts,
cards, and loans. Which tables would you bring together?

I would connect four tables customers,accounts,cards and loans. We would examine the number and types
of accounts, cards, and loans held by each customer, along with relevant information such as account
balances, card activity/status, loan amounts, and loan status.

This would help management understand how customers use multiple banking products and identify customers 
with single-product versus multi-product relationships with the bank.*/


-- Sprint 2: Database Setup

-- 2.1 Design the Database from the ER Diagram

create database retail_banking_db;

use retail_banking_db;

create table customers(
		customer_id varchar(20) primary key,
        first_name varchar(50) not null,
        last_name varchar(50) not null,
		date_of_birth date,
		gender varchar(20),
		city varchar(50),
		state varchar(30),
		customer_since date not null,
		kyc_status varchar(20) not null,
		segment varchar(30),
		annual_income decimal(12,2) check (annual_income>=0),
		credit_score int check (credit_score BETWEEN 300 AND 900),
		is_active varchar(3) NOT NULL,
		CHECK (customer_since >= date_of_birth)
);

create table branches(
		branch_id varchar(10) primary key,
		branch_name varchar(100) not null,
		city varchar(50) not null,
		state varchar(30) not null,
		region varchar(30) not null,
		opening_date date not null,
		employee_count int not null CHECK (employee_count >= 0) default 0
);

create table accounts(
    account_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL,
    branch_id VARCHAR(20) NOT NULL,
    account_type VARCHAR(30) NOT NULL,
    open_date DATE NOT NULL,
    close_date VARCHAR(50),
    current_balance DECIMAL(15,2) DEFAULT 0.00,
    interest_rate DECIMAL(5,2),
    overdraft_limit DECIMAL(15,2) DEFAULT 0.00,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);

create table cards(
		card_id varchar(20) primary key,
		account_id varchar(20) not null,
		card_type varchar(20) not null,
		issue_date date not null,
		expiry_date date not null,
		credit_limit decimal(12,2) not null check(credit_limit>=0) default 0,
		outstanding_balance decimal(12,2) not null check(outstanding_balance>=0) default 0,
		reward_points int not null check(reward_points>=0) default 0,
		is_active varchar(3) not null,
		network varchar(20) not null,
        CONSTRAINT fk_cards_account
         foreign key(account_id)
          references accounts(account_id),
		CHECK (expiry_date > issue_date),
		CHECK (outstanding_balance <= credit_limit)
);

create table transactions(
		transaction_id varchar(20) primary key,
		account_id varchar(20) not null,
		transaction_date date not null,
		transaction_time time not null,
		transaction_type varchar(30) not null,
		amount decimal(15,2) not null check(amount>0),
		channel varchar(30) not null,
		description varchar(50),
		balance_after decimal(15,2) not null,
		status varchar(20) not null,
        CONSTRAINT fk_transactions_account
         foreign key(account_id)
          references accounts(account_id)
);

create table loans(
		loan_id varchar(20) primary key,
		customer_id varchar(20) not null,
		branch_id varchar(10) not null,
		loan_type varchar(30) not null,
		principal_amount decimal(15,2) not null check(principal_amount>0),
		interest_rate decimal(5,2) not null check(interest_rate>=0),
		tenure_months int not null check(tenure_months>0),
		disbursement_date date not null,
		maturity_date date not null,
		emi_amount decimal(12,2) not null check(emi_amount>0),
		outstanding_balance decimal(15,2) not null check(outstanding_balance>=0),
		loan_status varchar(30) not null,
		purpose varchar(50),
        CONSTRAINT fk_loans_customer
         foreign key(customer_id)
          references customers(customer_id),
		CONSTRAINT fk_loans_branch
		 foreign key(branch_id)
          references branches(branch_id),
		CHECK (maturity_date > disbursement_date),
        CHECK (outstanding_balance <= principal_amount)
);

create table loan_payments(
		payment_id varchar(20) primary key,
		loan_id varchar(20) not null,
		payment_date date not null,
		scheduled_amount decimal(12,2) not null check(scheduled_amount>0),
		paid_amount decimal(12,2) not null check(paid_amount>=0) default 0,
		principal_paid decimal(12,2) not null check(principal_paid>=0) default 0,
		interest_paid decimal(12,2) not null check(interest_paid>=0) default 0,
		penalty decimal(12,2)not null check(penalty>=0) default 0,
		days_late int not null check(days_late>=0) default 0,
		payment_method varchar(30),
		status varchar(20) not null,
        CONSTRAINT fk_loan_payments_loan
         foreign key(loan_id)
          references loans(loan_id)
);


-- 2.2 Data Import

select * from customers;

select * from branches;

select * from accounts;

select * from cards;

select * from transactions;

select * from loans;

select * from loan_payments;


-- Sprint 3: Basic Analysis / Data Exploration

-- 11.What is the total number of customers?
select count(customer_id) as Total_Customers from customers;

-- 12.What is the total number of accounts?
select count(account_id) as Total_Accounts from accounts;

-- 13.What are the different account types available?
select distinct(account_type) as Account_types_Available from accounts;

-- 14.How many customers are currently active?
select count(customer_id) as Active_Customers from customers where is_active='Yes';

-- 15.What are the different transaction types available?
select distinct(transaction_type) as Transaction_types_Available from transactions;

-- 16.What is the total amount of completed transactions?
select sum(amount) as Total_Amount from transactions;

-- 17.What are the different loan types available?
select distinct(loan_type) as Loan_types_Available from loans;

-- 18.What is the total number of loans?
select count(loan_id) as Total_loans from loans;

-- 19.What are the different card types available?
select distinct(card_type) as Card_types_Available from cards;

-- 20.What is the total outstanding loan balance?
select sum(outstanding_balance) as Total_Outstanding_loan_balance from loans;


-- Sprint 4: Objective-Based Analysis

-- 4.1 Understand Customer Profile and Segmentation

-- Compare customers across different segments.

-- 1.How many customers belong to each segment?
select segment,count(customer_id) as Number_Of_Customers from customers group by segment;

-- 2.What is the average annual income of customers in each segment?
select segment,avg(annual_income) as Average_Income from customers group by segment;

-- 3.How many Number of active customers are there in each segment?  
select segment,count(customer_id) from customers where is_active='Yes' group by segment; 

-- 4. Which segment has the more number of inactive customers?
select segment,count(customer_id) as Total_Inactive_Customers from customers where is_active='No' group by segment order by Total_Inactive_Customers desc limit 1; 


-- Look at customer demographics.

-- 1.What is the distribution of customers by gender?
select gender,count(*) as Total_Customers from customers group by gender;

-- 2. Which city has the majority of customers?
select city,count(*) as Total_Customers from customers group by city order by Total_Customers desc limit 1;

-- 3. The city with majority of customers belong to which state?
select state,city,count(*) as Total_Customers from customers group by state,city order by Total_Customers desc limit 1; 

-- Compare customers across cities and states.

-- 1.How many customers are there in each state?
select state,count(*) as Total_Customers from customers group by state;

-- 2.Which cities have fewer than certain number of customers?
select city,count(*) as Total_Customers from customers group by city having Total_Customers<9;


-- Examine income and credit-score differences.

-- 1.What is the average annual income of customers?
select avg(annual_income) as Average_annual_income from customers;

-- 2.How does the average credit score vary across customer segments?
select segment,avg(credit_score) as Average_credit_score from customers group by segment;

-- 3. Who has higher average annual income active or inactive customers?
select is_active,avg(annual_income) as Average_Annual_Income from customers group by is_active order by Average_Annual_Income desc limit 1;


-- Look at customer activity and KYC status.

-- 1. How many active and inactive customers are there for each gender?
select gender,is_active,count(is_active) from customers group by gender,is_active;

-- 2.Which city has the more number of verified customers?
select city,count(*) as Verified_Customers from customers where kyc_status='Verified' group by city order by  Verified_Customers desc limit 1;


-- Understand customer tenure with the bank.

-- 1.Calculate Tenure of customers who are active.
select customer_id,customer_since,timestampdiff(year,customer_since,curdate()) as Tenure_Years from customers where is_active='Yes';

-- 2.Compare average tenure between active ans inactive customers
select is_active,avg(timestampdiff(year,customer_since,curdate())) as Average_Tenure_Years from customers group by is_active;


-- 4.2 Understand Account Usage and Branch Activity

-- Compare different account types.

-- 1. What are the different types of accounts available?
select distinct(account_type) as Types_of_Accounts_Available from accounts;

-- 2. What is the distribution of customers among different accounts types?
select account_type,count(customer_id) as total_customers from accounts group by account_type;

-- 3. What is the most used account type?
select account_type,count(customer_id) as total_customers from accounts group by account_type order by total_customers desc limit 1;

-- Compare account activity across customers.

-- 1.How many accounts does each customer have?
select customer_id,count(*) as Total_Accounts from accounts group by customer_id order by Total_Accounts desc;

-- 2. How many transactions has each customer made?
select a.customer_id,count(*) as Total_transactions
from accounts a
join transactions t
on a.account_id=t.account_id
group by a.customer_id
order by Total_transactions desc;


-- Examine account balances.

-- 1.What is the total current balance held in Money Market accounts?
select sum(current_balance) as Total_current_balance
from accounts
where account_type='Money Market';

-- 2.How does the average account balance vary by account type?
select account_type,avg(current_balance) as Averge_account_balance
from accounts
group by account_type;


-- Compare account activity across branches.

-- 1.How many accounts are held at each branch?
select branch_id,count(*) as Total_accounts
from accounts
group by branch_id
order by Total_accounts desc;

-- 2. How many active accounts are there for each branch?
select branch_id,count(*) as Total_Active_Accounts
from accounts
where status='Active'
group by branch_id
order by Total_Active_Accounts desc;

-- 3.How many transactions are processed through each branch?
select a.branch_id,count(*) as Total_transactions
from accounts a
join transactions t
on a.account_id=t.account_id
group by branch_id
order by Total_transactions desc;


-- Look at interest rates across account types.

-- 1. What is the average interest rate across different account types?
select account_type,avg(interest_rate) as Average_interest_rate
from accounts
group by account_type;

-- 2. What is the minimum interest rate of each account type?
select account_type,min(interest_rate) as Minimum_interest_rate
from accounts
group by account_type;


-- Identify differences between active and closed accounts.

-- 1. How many active and closed accounts are there?
select status,count(*) as Total_Accounts
from accounts
group by status;

-- 2.Which account type has the highest average balance among active accounts?
select account_type,avg(current_balance) as Average_balance
from accounts
where status='Active'
group by account_type
order by Average_balance desc limit 1;


-- 4.3 Analyze Transaction Patterns

-- Compare different transaction types.

-- 1. What are the different transaction types available?
select distinct(transaction_type) as Transaction_types_available
from transactions;

-- 2.What is the most used transation type?
select transaction_type,count(*) as Total_transactions
from transactions
group by transaction_type
order by Total_transactions desc limit 1;


-- Compare transactions across different channels.

-- 1. Which channel has the most number of failed transactions?
select channel,count(*) as Total_failed_transactions
from transactions
where status='Failed'
group by channel
order by Total_failed_transactions desc limit 1;

-- 2.What is the average transaction amount for each channel?
select channel,avg(amount) as Average_transaction_amount
from transactions
group by channel;


-- Examine transaction amounts.

-- 1. Which transaction type has the lowest transaction amount?
select transaction_type,min(amount) as Transaction_amount
from transactions
group by transaction_type
order by Transaction_amount limit 1;

-- 2. What is average transaction amount of online channel?
select avg(amount) as Average_amount
from transactions
where channel='Online';

-- 3.What is the average transaction amount spent on each description?
select description,avg(amount) as Average_amount
from transactions
group by description;

-- 3.What is the highest transaction amount of fee when transaction is completed?
select transaction_type,max(amount) as Maximum_amount
from transactions
where status='Completed'
group by transaction_type
having transaction_type='Fee';

-- Look at common transaction descriptions.

-- 1.What is the average transaction amount spent on each description?
select description,avg(amount) as Average_amount
from transactions
group by description;

-- 2.Which transaction description occurs most frequently?
select description,count(*) as transaction_count
from transactions
group by description
order by transaction_count desc limit 1;


-- Examine transaction activity over time.

-- 1. How many transactions occured between 2024-01-01 and 2024-02-01?
select count(*) as transaction_count
from transactions
where transaction_date between '2024-01-01' and '2024-02-01';

-- 2.In Which transaction time least number of transactions occur?
select transaction_time,count(*) as transaction_count
from transactions
group by transaction_time
order by transaction_count limit 1;

-- Compare transaction activity across accounts or customer groups.

-- 1.What is the average number of transactions per account?
select avg(transaction_count) as avg_transactions_per_account
from(
select account_id,count(*) as transaction_count
from transactions
group by account_id
) as account_transactions;

-- 2.How transaction activity vary across different customer groups?
select c.segment,count(*) as transaction_count
from accounts a
join transactions t on a.account_id=t.account_id
join customers c on a.customer_id=c.customer_id
group by segment;

-- Look at how transaction activity affects account balances.

-- 1.How many transactions does each account have, and what is its current balance?
SELECT 
    a.account_id,
    COUNT(t.transaction_id) AS transaction_count,
    a.current_balance
FROM accounts a
LEFT JOIN transactions t
    ON a.account_id = t.account_id
GROUP BY a.account_id, a.current_balance
ORDER BY transaction_count DESC;

-- 2.How does the average current balance vary with the number of transactions per account?
SELECT 
    transaction_count,
    AVG(current_balance) AS avg_current_balance
FROM (
    SELECT 
        a.account_id,
        a.current_balance,
        COUNT(t.transaction_id) AS transaction_count
    FROM accounts a
    LEFT JOIN transactions t
        ON a.account_id = t.account_id
    GROUP BY a.account_id, a.current_balance
) AS account_activity
GROUP BY transaction_count
ORDER BY transaction_count;

-- 4.4 Evaluate Loan Performance and Repayment Behaviour

-- Compare different loan types.

-- 1. What are the different types of loans avilable?
select distinct(loan_type) as Loan_types_available
from loans;

-- 2. What is the average interest rate for each loan type?
select loan_type,avg(interest_rate) as Aaverage_interest_rate
from loans
group by loan_type;

-- 3. What is the maximum tenure_months for each loan type?
select loan_type,max(tenure_months) as Maximum_tenure
from loans
group by loan_type;


-- Compare loans based on their purpose.

-- 1. Identify on each purpose how many number of loans are held?
select purpose,count(*) as Total_Loans
from loans
group by purpose
order by Total_loans desc;

-- 2.Which loan purpose has the highest average interest rate?
select purpose,avg(interest_rate) as Average_interest_rate
from loans
group by purpose
order by Average_interest_rate desc
limit 1;


-- Examine loan amounts and outstanding balances.

-- 1.What is the average principal amount and outstanding balance for each loan type?
select loan_type,avg(principal_amount) as Average_principal_amount,
				 avg(outstanding_balance) as Average_outstanding_balance
from loans
group by loan_type;

-- 2. Which loan type has the highest total principal amount?
select loan_type,sum(principal_amount) as total_principal_amount
from loans
group by loan_type
order by total_principal_amount desc 
limit 1;


-- Compare loan statuses.

-- 1. Identify how loans are distributed with loan_status?
select loan_status,count(*) as Total_loans
from loans
group by loan_status;

-- 2. Which loan purpose has more number of completed loans?
select purpose,count(*) as Total_completed_loans
from loans
where loan_status='Closed'
group by purpose
order by Total_completed_loans desc
limit 1;

-- 3.How does the average principal amount vary across different loan statuses?
select loan_status,avg(principal_amount) as Average_principal_amount
from loans
group by loan_status
order by Average_principal_amount desc;


-- Identify loans with repayment delays.

-- 1.Which loan types have the highest number of loans in arrears?
select loan_type,count(loan_status) as loans_in_arrears
from loans
where loan_status='In Arrears'
group by loan_type
order by loans_in_arrears desc
limit 1;

-- 2. How many delayed loan payments are there in each loan type?
select l.loan_type,count(*) as Delayed_loans
from loans l
join loan_payments lp
on l.loan_id=lp.loan_id
where days_late>0
group by l.loan_type
order by Delayed_loans desc;


-- Examine penalties and late payments.

-- 1.How do penalties differ between late and on-time loan payments?
select 
	case
	when days_late>0 then 'late'
	else 'on time'
	end as Payment_status,
count(*) as Total_payments,
sum(penalty) as Total_penalty,
avg(penalty) as Average_penalty 
from loan_payments
group by Payment_status;

-- 2.Which loan types generate the highest penalties due to late payments?
select l.loan_type,count(*) as Total_loan_payments,
				   sum(penalty) as Total_penalty,
                   avg(penalty) as average_penalty
from loans l
join loan_payments lp
on l.loan_id=lp.loan_id
where days_late>0
group by l.loan_type
order by Total_penalty desc;

-- Compare repayment behaviour across loan types or branches.

-- 1.How do on-time and delayed payments vary across different loan types?
select 
		l.loan_type,
        case
			when days_late>0 then 'Delayed'
			else 'On time'
        end as Payment_status,
        count(*) as Total_payments
from loans l
join loan_payments lp
on l.loan_id=lp.loan_id
group by l.loan_type,Payment_status
order by l.loan_type,Payment_status;

-- 2. Which branch encounters more number of late repayments
select l.branch_id,b.branch_name,count(*) as Total_late_repayments
from branches b
join loans l on b.branch_id=l.branch_id
join loan_payments lp on l.loan_id=lp.loan_id
where days_late>0
group by l.branch_id
order by Total_late_repayments desc
limit 1;


-- Look at payment methods used by customers.

-- 1. Which payment method is used by most of the customers?
select payment_method,count(*) as Usage_frequency
from loan_payments
group by payment_method
order by Usage_frequency desc
limit 1;

-- 2. Which payment method has the highest number of pending loan payments?”
select payment_method,count(*) as Total_payments
from loan_payments
where status='Pending'
group by payment_method
order by Total_payments desc
limit 1;


-- 4.5 Understand Card Usage and Product Engagement

-- Compare different card types

-- 1.How many total number of cards issued per each card type?
select card_type,count(*) as Total_issued_cards
from cards
group by card_type;

-- 2.Which card type has the highest number of active cards?
select card_type,count(*) as Total_cards
from cards
where is_active='Yes'
group by card_type;


-- Examine credit limits and outstanding balances.

-- 1.What is the average credit limit for each card type?
select card_type,avg(credit_limit) as Average_limit
from cards
group by card_type;

-- 2.Which card type has the highest average outstanding balance?
select card_type,avg(outstanding_balance) as Highest_oustanding_balance
from cards
group by card_type
order by Highest_oustanding_balance desc
limit 1;


-- Compare active and inactive cards.

-- 1.How many active and inactive cards are there in each network?
select network,is_active,count(*) as Total_cards
from cards
group by network,is_active
order by network,is_active desc;

-- 2. What is the average credit limit of active cards?
select avg(credit_limit) as Average_credit_limit
from cards
where is_active='Yes';


-- Examine reward points.

-- 1.Which customer has the more number of reward points?
select a.customer_id,c.reward_points
from accounts a
join cards c
on a.account_id=c.account_id
order by c.reward_points desc
limit 1;

-- 2.Which network has the least average number of reward points>
select network,avg(reward_points) as Average_points
from cards
group by network
order by Average_points
limit 1; 


-- Compare card usage across accounts and networks.

-- 1. Which cards and how many times they are used for ATM Withdrawal transactions?
select c.card_id,count(*) as Total_transactions
from accounts a
join cards c on a.account_id=c.account_id
join transactions t on a.account_id=t.account_id
where t.transaction_type='ATM Withdrawal'
group by c.card_id
order by Total_transactions desc;

-- 2. How many accounts does each card type has?
select card_type,count(*) as Total_accounts
from cards
group by card_type;


-- Identify customers using multiple banking products.

-- 1.How many customers have a savings account and a credit card?
select count(*) as Total_customers
from customers c
join accounts a on c.customer_id=a.customer_id
join cards ca on a.account_id=ca.account_id
where account_type='Savings' and card_type='Credit';

-- 2.Which customers have a savings account, a credit card, and taken a eductaion loan?
select c.customer_id
from customers c
join accounts a on c.customer_id=a.customer_id
join cards ca on a.account_id=ca.account_id
join loans l on c.customer_id=l.customer_id
where a.account_type='Savings' and ca.card_type='Credit' and l.loan_type='Education';


-- Look at relationships between cards, accounts, and loans.

-- 1.Which card type has the highest usage frequency among customers who have taken an education loan?
select ca.card_type,count(*) as Usage_frequency
from customers c
join accounts a on c.customer_id=a.customer_id
join cards ca on a.account_id=ca.account_id
join loans l on c.customer_id=l.customer_id
where l.purpose='Education'
group by ca.card_type
order by Usage_frequency desc 
limit 1;

-- 2.Do customers with multiple accounts tend to have more loans?
select c.customer_id,count(a.account_id) as Total_accounts,count(l.loan_id) as Total_loans
from customers c
join accounts a on c.customer_id=a.customer_id
join loans l on c.customer_id=l.customer_id
group by c.customer_id
order by Total_accounts desc;


-- SQL Deliverable

-- ER diagram interpretation and Sprint 1.4 logical solutions.
/*
Explained the purpose of all 7 tables: customers, branches, accounts, cards, transactions, loans,
and loan_payments.
Identified primary keys, foreign keys, and relationships between tables.
Answered the 10 logical business questions in Sprint 1.4 by identifying the required tables and 
columns.


-- MySQL database created from the provided ER diagram.

Created the retail_banking_db database.

Created all 7 tables based on the ER diagram.
Applied:
-Primary keys
-Foreign keys
-NOT NULL constraints
-CHECK constraints
-Default values
Established relationships between customers, accounts, cards, transactions, loans, branches, and 
loan payments.


-- Imported and verified project data.

Imported project data into the respective tables.
Verified the imported data using SELECT * queries for:
-Customers
-Branches
-Accounts
-Cards
-Transactions
-Loans
-Loan payments


-- SQL queries for Sprint 3.

Performed basic analysis to understand:

-Total customers and accounts
-Active customers
-Available account types
-Transaction types
-Total transaction amount
-Loan types and total loans
-Card types
-Total outstanding loan balance.


-- Your analytical questions for each Sprint 4 objective.

4.1 Customer Profile and Segmentation

Analyzed:

Customer distribution across segments
Income differences between segments
Active/inactive customers
Customer demographics
State and city distribution
Income and credit-score differences
KYC status
Customer tenure

4.2 Account Usage and Branch Activity

Analyzed:

Account types and their usage
Number of accounts per customer
Transaction activity per customer
Account balances
Branch-level account activity
Branch transaction activity
Interest rates
Active vs. closed accounts

4.3 Transaction Patterns

Analyzed:

Transaction types
Transaction channels
Failed transactions
Transaction amounts
Transaction descriptions
Transaction activity over time
Transaction activity across customer groups
Relationship between transaction activity and account balances

4.4 Loan Performance and Repayment Behaviour

Analyzed:

Loan types
Loan purposes
Interest rates
Principal and outstanding balances
Loan statuses
Loans in arrears
Delayed payments
Penalties
Repayment behavior by loan type
Branch-level late repayments
Payment methods
Pending payments

4.5 Card Usage and Product Engagement

Analyzed:

Card types
Active cards
Credit limits
Outstanding balances
Card networks
Reward points
Card usage across accounts
Customers using multiple banking products
Relationships between cards, accounts, and loans


-- Findings and business insights.

For each objective, the SQL results should be converted into business insights, rather than simply 
presenting query outputs.

For example:

Finding: The analysis shows that one particular account type has the highest number of customers.

Business insight: The bank could focus on retaining customers using this account type while
identifying opportunities to cross-sell other financial products.

Another example from your multi-product analysis:

Finding: Customers with multiple banking products can be identified by connecting customers,
accounts, cards, and loans.

Business insight: These customers represent opportunities for cross-selling and deeper customer 
engagement.


-- Final conclusions and recommendations wherever appropriate.

My final section summarizes the major findings across all objectives and provide actionable 
recommendations, such as:

1. Customer segmentation: Target different customer segments with appropriate banking products.
2. Account management: Focus on account types with high usage and investigate inactive/closed 
accounts.
3. Transaction optimization: Monitor failed transactions and high-volume channels to improve 
customer experience.
4. Loan management: Closely monitor loan types and branches with high delayed repayments or 
penalties.
5. Product engagement: Identify customers using multiple products and target them for cross-selling.
6. Card management: Evaluate card types based on usage, credit limits, outstanding balances, and 
reward engagement.
7. Branch performance: Compare branches based on account activity, transactions, loan volume, and 
repayment behavior.