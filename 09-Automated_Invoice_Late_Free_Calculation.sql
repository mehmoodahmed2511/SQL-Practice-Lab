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


UPDATE dbo.SQLChallenge05_Invoices
SET
    DueDate = '2026-01-10',
    PaymentDate = '2026-01-10'
WHERE InvoiceID = 5001;

UPDATE dbo.SQLChallenge05_Invoices
SET
    DueDate = '2026-01-10',
    PaymentDate = '2026-01-20'
WHERE InvoiceID = 5002;

UPDATE dbo.SQLChallenge05_Invoices
SET
    DueDate = '2026-01-10',
    PaymentDate = '2026-01-25'
WHERE InvoiceID = 5003;

UPDATE dbo.SQLChallenge05_Invoices
SET
    DueDate = '2026-01-10',
    PaymentDate = '2026-01-26'
WHERE InvoiceID = 5004;

UPDATE dbo.SQLChallenge05_Invoices
SET
    DueDate = '2026-02-01',
    PaymentDate = NULL
WHERE InvoiceID = 5005;

UPDATE dbo.SQLChallenge05_Invoices
SET
    DueDate = '2026-02-15',
    PaymentDate = NULL
WHERE InvoiceID = 5006;

UPDATE dbo.SQLChallenge05_Invoices
SET
    DueDate = '2026-01-10',
    PaymentDate = '2026-01-05'
WHERE InvoiceID = 5007;

SELECT *
FROM dbo.SQLChallenge05_Invoices
ORDER BY InvoiceID;

--Correcting Invoices--
-- Correct Invoice 5002
UPDATE dbo.SQLChallenge05_Invoices
SET InvoiceStatus = 'Paid'
WHERE InvoiceID = 5002;


-- Correct Invoice 5006--
UPDATE dbo.SQLChallenge05_Invoices
SET InvoiceStatus = 'Overdue'
WHERE InvoiceID = 5006;


-- Correct Invoice 5007
UPDATE dbo.SQLChallenge05_Invoices
SET
    DueDate = '2026-02-15',
    InvoiceStatus = 'Overdue'
WHERE InvoiceID = 5007;



