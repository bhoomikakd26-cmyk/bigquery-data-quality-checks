
-- CARELOOP CLINICS: DATA QUALITY CHECKS
-- Platform: Google BigQuery
-- Table: bhoomika-bq-practice.careloop_data.appointments

-- 1. Total number of records
SELECT COUNT(*) AS total_records
FROM `bhoomika-bq-practice.careloop_data.appointments`;

-- 2. Check duplicate appointment IDs
SELECT appointment_id, COUNT(*) AS duplicate_count
FROM `bhoomika-bq-practice.careloop_data.appointments`
GROUP BY appointment_id
HAVING COUNT(*) > 1;

-- 3. Check NULL values in key columns
SELECT
  COUNTIF(appointment_id IS NULL) AS null_appointment_id,
  COUNTIF(patient_id IS NULL) AS null_patient_id,
  COUNTIF(clinic_id IS NULL) AS null_clinic_id,
  COUNTIF(booked_on IS NULL) AS null_booked_on,
  COUNTIF(appt_date IS NULL) AS null_appt_date,
  COUNTIF(age IS NULL) AS null_age,
  COUNTIF(gender IS NULL) AS null_gender,
  COUNTIF(distance_km IS NULL) AS null_distance,
  COUNTIF(fee_inr IS NULL) AS null_fee,
  COUNTIF(booking_channel IS NULL) AS null_booking_channel,
  COUNTIF(visit_type IS NULL) AS null_visit_type,
  COUNTIF(reminder_sent IS NULL) AS null_reminder,
  COUNTIF(prior_no_shows IS NULL) AS null_prior_no_shows,
  COUNTIF(status IS NULL) AS null_status
FROM `bhoomika-bq-practice.careloop_data.appointments`;

-- 4. Check invalid values
SELECT
  COUNTIF(age < 0 OR age > 100) AS invalid_age,
  COUNTIF(distance_km < 0) AS invalid_distance,
  COUNTIF(fee_inr < 0) AS invalid_fee,
  COUNTIF(prior_no_shows < 0) AS invalid_prior_no_shows,
  COUNTIF(appt_date < booked_on) AS invalid_appointment_dates
FROM `bhoomika-bq-practice.careloop_data.appointments`;

-- 5. Summary statistics
SELECT
  COUNT(*) AS total_records,
  ROUND(AVG(fee_inr), 2) AS average_fee,
  MAX(fee_inr) AS maximum_fee,
  ROUND(AVG(distance_km), 2) AS average_distance_km,
  MAX(distance_km) AS maximum_distance_km
FROM `bhoomika-bq-practice.careloop_data.appointments`;

-- 6. Identify potential fee and distance outliers using IQR
WITH quartiles AS (
  SELECT
    APPROX_QUANTILES(fee_inr, 4)[OFFSET(1)] AS q1_fee,
    APPROX_QUANTILES(fee_inr, 4)[OFFSET(3)] AS q3_fee,
    APPROX_QUANTILES(distance_km, 4)[OFFSET(1)] AS q1_distance,
    APPROX_QUANTILES(distance_km, 4)[OFFSET(3)] AS q3_distance
  FROM `bhoomika-bq-practice.careloop_data.appointments`
)
SELECT
  COUNTIF(a.fee_inr > q.q3_fee + 1.5 * (q.q3_fee - q.q1_fee))
    AS high_fee_outliers,
  COUNTIF(a.distance_km > q.q3_distance + 1.5 * (q.q3_distance - q.q1_distance))
    AS high_distance_outliers
FROM `bhoomika-bq-practice.careloop_data.appointments` AS a
CROSS JOIN quartiles AS q;

-- 7. Appointment status distribution
SELECT
  status,
  COUNT(*) AS total_appointments,
  ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM `bhoomika-bq-practice.careloop_data.appointments`
GROUP BY status
ORDER BY total_appointments DESC;

-- 8. No-show rate
SELECT
  COUNT(*) AS total_appointments,
  COUNTIF(status = 'No-Show') AS no_show_appointments,
  ROUND(
    COUNTIF(status = 'No-Show') * 100.0 / COUNT(*), 2
  ) AS no_show_percentage
FROM `bhoomika-bq-practice.careloop_data.appointments`;
