
-- =========================================================
-- Hospital Performance Intelligence Platform
-- Step 3: Create Hospital Master Staging Table
-- Source: ma_hospital_master.csv
-- Expected records: 84
-- Expected columns: 41
-- =========================================================

CREATE TABLE IF NOT EXISTS staging.ma_hospital_master_raw (

    facility_id TEXT,
    facility_name TEXT,
    address TEXT,
    city_town TEXT,
    state TEXT,
    zip_code TEXT,
    county_parish TEXT,
    telephone_number TEXT,
    hospital_type TEXT,
    hospital_ownership TEXT,
    emergency_services TEXT,
    birthing_friendly_designation TEXT,
    hospital_overall_rating TEXT,
    hospital_overall_rating_footnote TEXT,

    mort_group_measure_count TEXT,
    facility_mort_measures TEXT,
    mort_measures_better TEXT,
    mort_measures_no_different TEXT,
    mort_measures_worse TEXT,
    mort_group_footnote TEXT,

    safety_group_measure_count TEXT,
    facility_safety_measures TEXT,
    safety_measures_better TEXT,
    safety_measures_no_different TEXT,
    safety_measures_worse TEXT,
    safety_group_footnote TEXT,

    readm_group_measure_count TEXT,
    facility_readm_measures TEXT,
    readm_measures_better TEXT,
    readm_measures_no_different TEXT,
    readm_measures_worse TEXT,
    readm_group_footnote TEXT,

    pt_exp_group_measure_count TEXT,
    facility_pt_exp_measures TEXT,
    pt_exp_group_footnote TEXT,

    te_group_measure_count TEXT,
    facility_te_measures TEXT,
    te_group_footnote TEXT,

    county_key TEXT,
    county_fips_full TEXT,
    state_fips TEXT
);

-- Verify table creation
SELECT
    table_schema,
    table_name
FROM information_schema.tables
WHERE table_schema = 'staging'
  AND table_name = 'ma_hospital_master_raw';
