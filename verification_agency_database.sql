USE VerificationAgency;

CREATE TABLE Certificates (
	CertificateID INT PRIMARY KEY AUTO_INCREMENT,
    ApplicationID INT,
    CertificateNumber VARCHAR(50),
    BEELevel INT,
    IssueDate DATE,
    ExpiryDate DATE,
    CertificateStatus VARCHAR(30),
    FOREIGN KEY (ApplicationID)
    REFERENCES VerificationApplications(ApplicationID)
);

SHOW TABLES;

INSERT INTO Certificates 
(ApplicationID, CertificateNumber, BEELevel, IssueDate, ExpiryDate, CertificateStatus)
VALUES
(2, 'BEE-2026-001' , 2, '2026-12-12' , '2027-12-11' , 'Issued'),
(4, 'BEE-2026-002' , 4, '2026-12-15' , '2027-12-14' , 'Issued');

SELECT * FROM Certificates;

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

SELECT 
	Clients.CompanyName,
    Analysts.FirstName,
    Analysts.LastName,
    VerificationApplications.VerificationStatus,
    Payments.InvoiceAmount,
    Payments.AmountPaid,
    (Payments.InvoiceAmount - Payments.AmountPaid) AS OutstandingBalance
FROM VerificationApplications
JOIN Clients
	ON VerificationApplications.ClientID = Clients.ClientID
JOIN Analysts 
	ON VerificationApplications.AnalystID = Analysts.AnalystID
JOIN Payments
	ON VerificationApplications.ApplicationID = Payments.ApplicationID;
    
SELECT
	Clients.CompanyName,
    Analysts.FirstName,
    Analysts.LastName,
    VerificationApplications.VerificationStatus,
    Payments.InvoiceAmount,
    Payments.AmountPaid,
    Certificates.CertificateNumber,
    Certificates.BEELevel,
    Certificates.CertificateStatus
FROM VerificationApplications
JOIN Clients
	ON VerificationApplications.ClientID = Clients.ClientID
JOIN Analysts
	ON VerificationApplications.AnalystID = Analysts.AnalystID
JOIN Payments
	ON VerificationApplications.ApplicationID = Payments.ApplicationID
LEFT JOIN Certificates
	ON VerificationApplications.ApplicationID = Certificates.ApplicationID;
    
    SELECT * FROM Certificates;
    
USE VerificationAgency;
SELECT
	VerificationApplications.ApplicationID,
    VerificationApplications.AnalystID,
    Analysts.FirstName,
    Analysts.LastName,
    Certificates.CertificateNumber
FROM VerificationApplications
JOIN Analysts
	ON VerificationApplications.AnalystID = Analysts.AnalystID
LEFT JOIN Certificates
	ON VerificationApplications.ApplicationID = Certificates.ApplicationID;
    
SELECT * FROM Analysts;

SELECT * FROM VerificationApplications;

USE VerificationAgency;

SELECT
	VerificationStatus,
    COUNT(*) AS TotalApplications
FROM VerificationApplications
GROUP BY VerificationStatus;

SELECT 
	SUM(AmountPaid) AS TotalMoneyReceived
FROM Payments;

SELECT
	SUM(InvoiceAmount - AmountPaid) AS TotalOutstanding
FROM Payments;

SELECT
	AVG(InvoiceAmount) AS AverageInvoice
FROM Payments;

SELECT
	MAX(InvoiceAmount) AS HighestInvoice
FROM Payments;

SELECT
	MIN(InvoiceAmount) AS LowestInvoice
FROM Payments;

SELECT
	PaymentStatus,
    COUNT(*) AS NumberOfPayments,
    SUM(AmountPaid) AS TotalPiad
FROM Payments
GROUP BY PaymentStatus;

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

SELECT
	CertificateNumber,
    BEELevel,
    IssueDate,
    ExpiryDate,
    CertificateStatus
FROM Certificates
ORDER BY ExpiryDate ASC;

SELECT
	Clients.CompanyName,
    Clients.Industry,
    Analysts.FirstName,
    Analysts.LastName,
    VerificationApplications.VerificationStatus,
    Payments.InvoiceAmount,
    Payments.AmountPaid,
    (Payments.InvoiceAmount - Payments.AmountPaid) AS OutstandingBalance,
    Certificates.CertificateNumber,
    Certificates.BEELevel
FROM VerificationApplications
JOIN Clients
	ON VerificationApplications.ClientID = Clients.ClientID
JOIN Analysts
	ON VerificationApplications.AnalystID = Analysts.AnalystID
LEFT JOIN Payments
	ON VerificationApplications.ApplicationID = Payments.ApplicationID
LEFT JOIN Certificates
	ON VerificationApplications.ApplicationID = Certificates.ApplicationID
ORDER BY Clients.CompanyName ASC;