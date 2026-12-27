# Chicago Crime Data Analysis Using SQL

**SQL Data Analytics Portfolio Project | R. Kabithish**

## Project Overview

This project explores reported crime incidents in Chicago using **Microsoft SQL Server** and **SQL Server Management Studio (SSMS)**. It demonstrates importing a public dataset, validating and preparing records, and writing SQL queries to investigate incident categories, locations, timing, and arrest-related indicators.

The analysis uses a **100,000-record subset of 2025 crime records**, not the complete citywide dataset. Findings describe this selected subset only.

## Objectives

- Identify the most frequently recorded crime categories.
- Examine incident counts across police districts and community areas.
- Explore monthly, hourly, weekday, and weekend patterns.
- Measure the share of records flagged for arrest and domestic-related incidents.
- Demonstrate SQL-based data validation and transparent reporting.

## Tools and Technologies

- **Microsoft SQL Server**: relational database and SQL analysis
- **SQL Server Management Studio (SSMS)**: query development and database management
- **SQL / T-SQL**: data cleaning, validation, aggregation, and reporting
- **CSV**: source data format

## Data Source and Scope

- **Provider:** Chicago Police Department / City of Chicago Data Portal
- **Source dataset:** [Crimes - 2001 to Present](https://data.cityofchicago.org/Public-Safety/Crimes-2001-to-Present/ijzp-q8t2)
- **Subset analyzed:** 100,000 records selected from 2025 data
- **Working database:** `ChicagoCrimeAnalysis`
- **Raw staging table:** `dbo.ChicagoCrimes_Staging`
- **Final analysis table:** `dbo.ChicagoCrimes`

The source dataset is updated over time and can contain revised incident details. The subset used here was **not a random sample**. Avoid interpreting its counts as totals for Chicago in 2025.

## Workflow

1. Obtained and reduced the large public dataset to a manageable subset.
2. Created the `ChicagoCrimeAnalysis` database and destination table.
3. Imported the CSV into a text-based staging table to avoid premature data-type conversions.
4. Checked record counts, duplicate IDs, missing values, date formats, numeric fields, and text lengths.
5. Converted staging values into the typed final table, preserving missing optional values as SQL `NULL`.
6. Executed SQL queries to explore patterns and summarize results.

## Data Quality Checks

| Measure | Observed result |
|---|---:|
| Imported records | 100,000 |
| Duplicate crime IDs | 0 |
| Invalid crime dates | 0 |
| Invalid update dates | 0 |
| Missing location descriptions | 596 |
| Missing latitude values | 1,530 |
| Missing longitude values | 1,530 |

Missing location fields were preserved as missing rather than filled with fabricated coordinates or descriptions. Numerical and text-length conversion checks were also completed before loading the final table.

## Verified Findings: Crime Categories

| Rank | Category | Incidents |
|---:|---|---:|
| 1 | THEFT | 22,972 |
| 2 | BATTERY | 18,033 |
| 3 | CRIMINAL DAMAGE | 11,386 |
| 4 | ASSAULT | 9,025 |
| 5 | MOTOR VEHICLE THEFT | 7,645 |
| 6 | OTHER OFFENSE | 6,823 |
| 7 | DECEPTIVE PRACTICE | 6,204 |
| 8 | BURGLARY | 4,748 |
| 9 | NARCOTICS | 2,780 |
| 10 | CRIMINAL TRESPASS | 2,327 |

- **Theft** accounts for **22.97%** of the analyzed records.
- **Battery** accounts for **18.03%**.
- **Theft, battery, and criminal damage combined** account for **52.39%** of the analyzed records.

These are **subset-level descriptive findings**, not estimates of Chicago-wide crime rates.

## Analysis Questions

The accompanying SQL script contains queries for:

1. Total records
2. Top 10 crime categories
3. Top five police districts by incident count
4. Arrest-flagged incident percentage
5. Monthly incident counts
6. Top 10 incident location types
7. Domestic-related incident percentage
8. Weekday versus weekend incident counts
9. Incident counts by hour of day
10. Top 10 community-area codes by incident count
11. Final-table data-quality summary
12. Staging versus final-table record-count verification

Results for questions 3–10 can be reproduced by running the script; numeric conclusions for those sections are not claimed here without saved outputs.

## Repository Files

```text
chicago-crime-sql-analysis/
├── README.md
└── Chicago_Crime_Analysis_Final.sql
```

The SQL script is **read-only**. It assumes the database and tables have already been created and populated. It does not include the original database setup or CSV-import process.

## How to Run the Analysis

1. Open **SSMS** and connect to your SQL Server instance.
2. Ensure `ChicagoCrimeAnalysis` exists and `dbo.ChicagoCrimes` contains the prepared data.
3. Open `Chicago_Crime_Analysis_Final.sql` in SSMS.
4. Execute the entire script, or run individual numbered sections.
5. Review the Results pane and save relevant outputs for reporting.

If you have not imported the dataset, first prepare your own compatible database/table from the official source. The analysis script alone does not import data.

## SQL Skills Demonstrated

`SELECT`, `WHERE`, `DISTINCT`, `TOP`, `COUNT`, `SUM`, `MAX`, `GROUP BY`, `ORDER BY`, `CASE`, `ROUND`, `NULLIF`, `TRY_CONVERT`, `DATEPART`, `MONTH`, `YEAR`, and basic transactional data preparation.

## Limitations and Responsible Interpretation

- The dataset used here contains only **100,000 selected records from 2025**. It is not a random or complete citywide sample.
- Incident counts do not adjust for population, area size, or reporting differences; they are **not crime rates**.
- Some incident times may be estimates, so hourly patterns require caution.
- Missing geographic fields limit location-based analyses.
- An arrest flag is **not** equivalent to a solved case or conviction.
- Source records may be revised after download.

## Author

**R. Kabithish**  
SQL and data analytics portfolio project.

## Attribution

Data: [City of Chicago Data Portal, Crimes - 2001 to Present](https://data.cityofchicago.org/Public-Safety/Crimes-2001-to-Present/ijzp-q8t2). This is an independent educational analysis and is not an official Chicago Police Department report.
