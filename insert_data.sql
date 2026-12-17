USE VerificationAgency;

INSERT INTO Clients
(CompanyName, Industry, Location, AnnualTurnover)
VALUES
('ABC Holdings', 'Construction', 'Johannesburg', 45000000),
('XYZ Solutions', 'ICT', 'Pretoria', 12000000),
('Bright Future', 'Tourism', 'Durban', 8500000),
('Smart Group', 'Financial Services', 'Midrand', 25000000);

INSERT INTO Analysts
(FirstName, LastName, Department, Email)
VALUES
('Thabo', 'Mokoena', 'Verification', 'thabo@example.com'),
('Sarah', 'Nkosi', 'Quality Review', 'sarah@example.com'),
('James', 'Dlamini', 'Verification', 'james@example.com'),
('Lerato', 'Molefe', 'Administration', 'lerato@example.com');

INSERT INTO VerificationApplications
(ClientID, AnalystID, ApplicationDate, VerificationStatus)
VALUES
(1, 1, '2026-12-01', 'In Progress'),
(2, 2, '2026-12-03', 'Completed'),
(3, 3, '2026-12-05', 'Pending'),
(4, 4, '2026-12-08', 'In Progress');

INSERT INTO Payments
(ApplicationID, InvoiceAmount, AmountPaid, PaymentDate, PaymentStatus)
VALUES
(1, 5000.00, 5000.00, '2026-12-10', 'Paid'),
(2, 7500.00, 7500.00, '2026-12-11', 'Paid'),
(3, 4500.00, 2000.00, '2026-12-12', 'Partially Paid'),
(4, 6000.00, 3000.00, '2026-12-13', 'Partially Paid');

INSERT INTO Certificates
(ApplicationID, CertificateNumber, BEELevel, IssueDate, ExpiryDate, CertificateStatus)
VALUES
(2, 'BEE-2026-001', 2, '2026-12-12', '2027-12-11', 'Issued'),
(4, 'BEE-2026-002', 4, '2026-12-15', '2027-12-14', 'Issued');

