
# BigQuery Data Quality Checks

## Project Overview
This project demonstrates SQL practice using Google BigQuery. It includes analysis of a public e-commerce dataset and data quality checks on the CareLoop Clinics appointment dataset.

## Tools Used
- Google BigQuery
- SQL (Standard SQL)
- GitHub

## Project 1: Public E-commerce Dataset Analysis

Dataset: `thelook_ecommerce` (Google BigQuery public dataset)

SQL concepts practised:
- COUNT and DISTINCT
- WHERE and GROUP BY
- ORDER BY and LIMIT
- INNER JOIN
- Common Table Expressions (CTEs)
- Window functions (RANK)
- Aggregations and revenue analysis
- Monthly revenue trends

Key observations:
- Total orders: 125,317
- Unique customers: 79,919
- Completed orders: 31,166
- Most frequent order status: Shipped (37,702)

## Project 2: CareLoop Clinics – Appointment Data Quality

Dataset: CareLoop Clinics appointment dataset  
Table: `careloop_data.appointments`

The dataset contains 990 appointment records.

Data quality checks performed:
- Total record count
- Duplicate appointment ID checks
- NULL value checks in key columns
- Invalid value checks
- Summary statistics
- Potential outlier detection using the IQR method
- Appointment status distribution
- No-show rate calculation

Key findings:
- Total appointments: 990
- Duplicate appointment IDs: 0
- No-show appointments: 218
- Attended appointments: 772
- No-show rate: 22.02%
- Average appointment fee: ₹635.71
- Average patient travel distance: 9.50 km
- Potential high-fee outliers identified using the IQR method: 3 (flagged for review, not automatically treated as errors)
- Potential high-distance outliers: 0

## Repository Structure

- `public_dataset_practice.sql` – SQL queries using the public e-commerce dataset.
- `careloop_data_quality.sql` – Data quality checks on the CareLoop appointment dataset.
- `README.md` – Project overview and findings.

## Objective

To strengthen practical SQL skills, understand analytical queries, and demonstrate how data quality checks can support reliable data analysis.
