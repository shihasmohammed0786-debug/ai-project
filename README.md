# Healthcare Operations Analytics — Capstone Project (Student 3)

## Project Overview

This project focuses on **predicting patient no-shows** to medical appointments and **analysing operational throughput** in clinics using SQL. The dataset contains healthcare appointment records with patient demographics, medical conditions, and appointment attendance data.

## Database Schema

The database consists of three tables in a star schema:

### `dim_patient` (Dimension Table)
- **patient_id** (BIGINT, PK) — Unique patient identifier
- **gender** (VARCHAR) — Patient gender
- **age** (INTEGER) — Patient age
- **age_group** (VARCHAR) — Age category
- **scholarship** (INTEGER) — Bolsa Família enrollment
- **hypertension** (INTEGER) — 1=Yes, 0=No
- **diabetes** (INTEGER) — 1=Yes, 0=No
- **alcoholism** (INTEGER) — 1=Yes, 0=No
- **handicap** (INTEGER) — Handicap level (0-4)

### `dim_neighbourhood` (Dimension Table)
- **neighbourhood_id** (SERIAL, PK) — Unique neighbourhood ID
- **neighbourhood_name** (VARCHAR) — Clinic location name

### `fact_appointments` (Fact Table)
- **appointment_id** (INTEGER, PK) — Unique appointment ID
- **patient_id** (BIGINT, FK → dim_patient) — Patient reference
- **neighbourhood_id** (INTEGER, FK → dim_neighbourhood) — Location reference
- **scheduled_day** (TIMESTAMP) — When the appointment was booked
- **appointment_day** (TIMESTAMP) — Actual appointment date
- **wait_days** (INTEGER) — Days between scheduling and appointment
- **sms_received** (INTEGER) — SMS reminder count
- **no_show** (INTEGER) — 1=Absent, 0=Showed up

## Files

| File | Description |
|------|-------------|
| `create_tables.sql` | PostgreSQL CREATE TABLE DDL statements |
| `queries.sql` | Solutions to all 20 analytical SQL tasks |
| `dim_patient.csv` | Patient dimension data |
| `dim_neighbourhood.csv` | Neighbourhood dimension data |
| `fact_appointments.csv` | Appointment fact data |
| `Student_3_Healthcare_Project_Guide.pdf` | Project guide document |

## Setup Instructions

1. Install PostgreSQL and pgAdmin 4
2. Create a new database named `healthcare_db`
3. Run `create_tables.sql` to create the schema
4. Import the CSV files in order: `dim_patient` → `dim_neighbourhood` → `fact_appointments`
5. Run `queries.sql` to execute the 20 analytical tasks

## Analytical Tasks

The project covers 20 SQL queries spanning:
- Filtering (WHERE, LIKE)
- Aggregations (COUNT, AVG, MAX, MIN)
- Grouping (GROUP BY, HAVING)
- Joins (INNER JOIN)
- Subqueries
- CTEs (Common Table Expressions)
- String functions (UPPER, CONCAT, LEFT, POSITION, REPLACE)

## Date

June 13, 2026
