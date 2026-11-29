/* SQLPracticeLab – Challenge 9
Automated Invoice Late-Fee Calculation
Challenge 9

Today's concepts: Scalar User-Defined Functions, DATEDIFF(), CASE, date calculations and business rules.
1. Business scenario
A company's finance department wants to automate late-payment fee calculations.

Currently, employees manually calculate late fees for overdue invoices. Your task is to develop a reusable 
SQL Server scalar function that calculates the fee based on the number of overdue days. */

ALTER TABLE dbo.SQLChallenge05_Invoices
ADD
    DueDate DATE NULL,
    PaymentDate DATE NULL;