
# Verification Agency Database Project

## Project Overview
A fictional B-BBEE verification agency database developed using MySQL. The project demonstrates how SQL can be used to manage client information, analyst assignments, verification applications, payments and certificates.

## Technologies Used
- MySQL
- MySQL Workbench 8.0.47
- GitHub

## Database Structure
The database contains five related tables:

1. **Clients** – Stores company information.
2. **Analysts** – Stores analyst details.
3. **VerificationApplications** – Tracks client applications and verification status.
4. **Payments** – Records invoice amounts, payments and outstanding balances.
5. **Certificates** – Stores certificate details and expiry dates.

## SQL Skills Demonstrated
- Creating databases and tables
- Primary keys and foreign keys
- Inserting and updating records
- Filtering and sorting data
- INNER JOIN and LEFT JOIN
- Aggregate functions: COUNT, SUM, AVG, MIN and MAX
- GROUP BY and ORDER BY
- Calculating outstanding balances
- Building multi-table reports

## Project Reports
### Five-Table Join Report
Combines information from all five database tables.

### Financial Summary Report
Calculates total payments received, outstanding balances, average invoices, highest invoices and lowest invoices.

## Project Files
- `create_tables.sql` – Creates the database tables.
- `insert_data.sql` – Inserts fictional sample data.
- `queries.sql` – Contains SQL queries and reports.
- `verification_agency_database.sql` – Additional SQL script.
- `verification_agency_model.mwb` – MySQL Workbench database model.
- `five_table_join_report.png` – Screenshot of the five-table report.
- `financial_summary_report.png` – Screenshot of the financial summary.

## Purpose
This project was created as part of my practical SQL learning journey to develop database management and data analysis skills.

**Note:** All company and employee information used in this project is fictional.
