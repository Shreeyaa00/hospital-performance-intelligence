# Data Sources and Methodology

## 1. Project Overview

The Hospital Performance Intelligence Platform integrates hospital-level healthcare quality data with county-level demographic, socioeconomic, holiday, and weather information for Massachusetts.

The objective is to build a reliable analytical foundation for exploring hospital performance, patient experience, readmissions, and potential relationships with community and environmental factors.

## 2. Data Sources

| Dataset | Source | Geographic Coverage | Time Coverage |
|---|---|---|---|
| CMS Hospital General Information | Centers for Medicare & Medicaid Services (CMS) | Massachusetts hospitals | Latest downloaded release |
| HCAHPS | CMS | Reporting Massachusetts hospitals | July 2024 – June 2025 |
| Unplanned Hospital Visits and Readmissions | CMS | Reporting Massachusetts hospitals | 2021–2024 reporting periods |
| ACS DP02 | U.S. Census Bureau | 14 Massachusetts counties | 2024 ACS 5-Year Estimates |
| ACS DP03 | U.S. Census Bureau | 14 Massachusetts counties | 2024 ACS 5-Year Estimates |
| ACS DP05 | U.S. Census Bureau | 14 Massachusetts counties | 2024 ACS 5-Year Estimates |
| Public Holidays | Nager.Date API | United States and Massachusetts-applicable records | 2021–2025 |
| Historical Weather | Open-Meteo Archive API | 14 Massachusetts county reference points | 2021–2025 |

## 3. Geographic Integration

County-level datasets are integrated using the five-digit Massachusetts county FIPS identifier.

Hospital records are linked to county-level information through their county assignment and the corresponding FIPS mapping.

The hospital master dataset retains all 84 Massachusetts hospitals, including facilities without corresponding HCAHPS or readmissions records.

## 4. External Data Processing

### Census

Selected demographic, educational, economic, and health insurance indicators were extracted from ACS DP02, DP03, and DP05 tables.

The three datasets were integrated into one county-level dataset containing 14 Massachusetts counties.

### Public Holidays

Public holiday records were retrieved for 2021–2025 using the Nager.Date API.

Records were retained when they were national holidays or explicitly applicable to Massachusetts.

Some holidays have multiple API records with different classifications. These records are preserved in the source-derived dataset. For date-level analysis, distinct holiday dates should be used to avoid duplicate date joins.

The dataset does not represent every local observance, school closure, or hospital-specific holiday schedule.

### Historical Weather

Daily historical weather data was retrieved from Open-Meteo for 14 Massachusetts county reference coordinates.

The dataset contains daily mean, maximum, and minimum temperature, precipitation, rain, snowfall, and maximum wind speed.

Weather observations represent the API's returned grid points, which may differ slightly from the requested Census county reference coordinates. They should be interpreted as county-level approximations rather than hospital-specific measurements.

## 5. Data Quality and Validation

Validation checks included:

- Missing-value analysis
- Duplicate-record checks
- Primary and candidate key checks
- County FIPS mapping validation
- Date-range and reporting-period checks
- Record-count consistency
- Numeric value and logical consistency checks

Missing CMS reporting records are treated as unavailable data rather than zero performance.

## 6. Planned Database Architecture

The datasets will be loaded into PostgreSQL using separate dimension and fact tables.

The intended analytical model will preserve the original grain of each dataset and avoid fact-to-fact joins that could inflate counts or distort measures.

Table relationships and analytical views will be developed before connecting the database to Tableau.