USE VerificationAgency;

-- 1. View all clients
SELECT * FROM Clients;

-- 2. View all analysts
SELECT * FROM Analysts;

-- 3. View applications with client and analyst details
SELECT
    Clients.CompanyName,
    Analysts.FirstName,
    Analysts.LastName,
    VerificationApplications.ApplicationDate,
    VerificationApplications.VerificationStatus
FROM VerificationApplications
JOIN Clients
ON VerificationApplications.ClientID = Clients.ClientID
JOIN Analysts
ON VerificationApplications.AnalystID = Analysts.AnalystID;

-- 4. Calculate outstanding balances
SELECT
    Clients.CompanyName,
    Payments.InvoiceAmount,
    Payments.AmountPaid,
    (Payments.InvoiceAmount - Payments.AmountPaid) AS OutstandingBalance
FROM Payments
JOIN VerificationApplications
ON Payments.ApplicationID = VerificationApplications.ApplicationID
JOIN Clients
ON VerificationApplications.ClientID = Clients.ClientID;

-- 5. Count applications by verification status
SELECT
    VerificationStatus,
    COUNT(*) AS TotalApplications
FROM VerificationApplications
GROUP BY VerificationStatus;

-- 6. Total money received
SELECT
    SUM(AmountPaid) AS TotalMoneyReceived
FROM Payments;

-- 7. Total outstanding payments
SELECT
    SUM(InvoiceAmount - AmountPaid) AS TotalOutstanding
FROM Payments;

-- 8. Average invoice amount
SELECT
    AVG(InvoiceAmount) AS AverageInvoice
FROM Payments;

-- 9. Highest invoice amount
SELECT MAX(InvoiceAmount) AS HighestInvoice
FROM Payments;

-- 10. Lowest invoice amount
SELECT MIN(InvoiceAmount) AS LowestInvoice
FROM Payments;

-- 11. Payments grouped by payment status
SELECT
    PaymentStatus,
    COUNT(*) AS NumberOfPayments,
    SUM(AmountPaid) AS TotalPaid
FROM Payments
GROUP BY PaymentStatus;

-- 12. Find clients with outstanding balances
SELECT
    Clients.CompanyName,
    Payments.InvoiceAmount,
    Payments.AmountPaid,
    (Payments.InvoiceAmount - Payments.AmountPaid) AS OutstandingBalance
FROM Payments
JOIN VerificationApplications
ON Payments.ApplicationID = VerificationApplications.ApplicationID
JOIN Clients
ON VerificationApplications.ClientID = Clients.ClientID
WHERE Payments.InvoiceAmount > Payments.AmountPaid;

-- 13. View certificates ordered by expiry date
SELECT
    CertificateNumber,
    BEELevel,
    IssueDate,
    ExpiryDate,
    CertificateStatus
FROM Certificates
ORDER BY ExpiryDate ASC;
