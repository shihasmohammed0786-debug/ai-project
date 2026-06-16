-- ============================================================
-- Healthcare Operations Analytics
-- CREATE TABLE Statements
-- Capstone Project Guide — Student 3
-- ============================================================

CREATE TABLE dim_patient (
    patient_id    BIGINT PRIMARY KEY,
    gender        VARCHAR(10),
    age           INTEGER,
    age_group     VARCHAR(15),
    scholarship   INTEGER,
    hypertension  INTEGER,
    diabetes      INTEGER,
    alcoholism    INTEGER,
    handicap      INTEGER
);

CREATE TABLE dim_neighbourhood (
    neighbourhood_id  SERIAL PRIMARY KEY,
    neighbourhood_name VARCHAR(100) NOT NULL
);

CREATE TABLE fact_appointments (
    appointment_id    INTEGER PRIMARY KEY,
    patient_id        BIGINT REFERENCES dim_patient(patient_id),
    neighbourhood_id  INTEGER REFERENCES dim_neighbourhood(neighbourhood_id),
    scheduled_day     TIMESTAMP,
    appointment_day   TIMESTAMP,
    wait_days         INTEGER,
    sms_received      INTEGER,
    no_show           INTEGER
);
