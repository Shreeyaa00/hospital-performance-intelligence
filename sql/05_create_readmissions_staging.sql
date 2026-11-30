
-- =========================================================
-- Hospital Performance Intelligence Platform
-- Step 14: Create Readmissions Staging Table
-- Source: ma_readmissions.csv
-- Expected records: 910
-- Expected columns: 21
-- =========================================================

CREATE TABLE IF NOT EXISTS staging.ma_readmissions_raw (

    facility_id TEXT,
    facility_name TEXT,
    address TEXT,
    city_town TEXT,
    state TEXT,
    zip_code TEXT,
    county_parish TEXT,
    telephone_number TEXT,

    measure_id TEXT,
    measure_name TEXT,
    compared_to_national TEXT,

    denominator TEXT,
    score TEXT,
    lower_estimate TEXT,
    higher_estimate TEXT,

    number_of_patients TEXT,
    number_of_patients_returned TEXT,

    footnote TEXT,
    start_date TEXT,
    end_date TEXT,

    county_fips_full TEXT
);

-- Verify table creation
SELECT
    table_schema,
    table_name
FROM information_schema.tables
WHERE table_schema = 'staging'
  AND table_name = 'ma_readmissions_raw';
