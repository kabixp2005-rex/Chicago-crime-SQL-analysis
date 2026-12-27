/*
CHICAGO CRIME DATA ANALYSIS | SQL PORTFOLIO PROJECT
Author: R. Kabithish
Platform: Microsoft SQL Server / SQL Server Management Studio
Database: ChicagoCrimeAnalysis | Table: dbo.ChicagoCrimes
Scope: 100,000 selected crime records from 2025.
Source: City of Chicago Data Portal, Crimes - 2001 to Present
https://data.cityofchicago.org/Public-Safety/Crimes-2001-to-Present/ijzp-q8t2

IMPORTANT LIMITATIONS
- This is a nonrandom subset of the source data, not all 2025 incidents.
- Results describe the analyzed subset only, not citywide totals or rates.
- Do not interpret incident counts as population-adjusted crime rates.
- Dates may reflect estimated occurrence times.
- This script is read-only; it does not create, update, or delete data.
*/
USE ChicagoCrimeAnalysis;
GO

-- 01. How many incident records are in the analysis table?
SELECT COUNT(*) AS TotalCrimes
FROM dbo.ChicagoCrimes;
GO

-- 02. Which 10 crime types have the highest incident counts?
SELECT TOP (10)
    primary_type AS CrimeType,
    COUNT(*) AS TotalCrimes
FROM dbo.ChicagoCrimes
GROUP BY primary_type
ORDER BY TotalCrimes DESC, CrimeType;
GO

-- 03. Which five police districts have the highest incident counts?
SELECT TOP (5)
    district AS PoliceDistrict,
    COUNT(*) AS TotalCrimes
FROM dbo.ChicagoCrimes
WHERE district IS NOT NULL
GROUP BY district
ORDER BY TotalCrimes DESC, PoliceDistrict;
GO

-- 04. What share of incidents is marked with an arrest?
SELECT
    COUNT(*) AS TotalCrimes,
    SUM(CASE WHEN arrest = 1 THEN 1 ELSE 0 END) AS IncidentsWithArrest,
    ROUND(100.0 * SUM(CASE WHEN arrest = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0), 2) AS ArrestPercentage
FROM dbo.ChicagoCrimes;
GO

-- 05. How many incidents occurred in each month in the dataset?
SELECT
    YEAR([date]) AS CrimeYear,
    MONTH([date]) AS CrimeMonth,
    COUNT(*) AS TotalCrimes
FROM dbo.ChicagoCrimes
WHERE [date] IS NOT NULL
GROUP BY YEAR([date]), MONTH([date])
ORDER BY CrimeYear, CrimeMonth;
GO

-- 06. Which 10 location types have the highest incident counts?
SELECT TOP (10)
    location_description AS LocationType,
    COUNT(*) AS TotalCrimes
FROM dbo.ChicagoCrimes
WHERE location_description IS NOT NULL
GROUP BY location_description
ORDER BY TotalCrimes DESC, LocationType;
GO

-- 07. How many incidents are marked domestic-related?
SELECT
    COUNT(*) AS TotalCrimes,
    SUM(CASE WHEN domestic = 1 THEN 1 ELSE 0 END) AS DomesticCrimes,
    SUM(CASE WHEN domestic = 0 THEN 1 ELSE 0 END) AS NonDomesticCrimes,
    SUM(CASE WHEN domestic IS NULL THEN 1 ELSE 0 END) AS UnknownDomesticStatus,
    ROUND(100.0 * SUM(CASE WHEN domestic = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0), 2) AS DomesticPercentage
FROM dbo.ChicagoCrimes;
GO

-- 08. Weekday versus weekend incident counts.
-- DATEFIRST 1 sets Monday=1 and Sunday=7 for this session.
SET DATEFIRST 1;
SELECT
    CASE WHEN DATEPART(WEEKDAY, [date]) IN (6, 7)
         THEN 'Weekend' ELSE 'Weekday' END AS DayCategory,
    COUNT(*) AS TotalCrimes,
    ROUND(100.0 * COUNT(*) /
        NULLIF((SELECT COUNT(*) FROM dbo.ChicagoCrimes WHERE [date] IS NOT NULL), 0), 2)
        AS CrimePercentage
FROM dbo.ChicagoCrimes
WHERE [date] IS NOT NULL
GROUP BY CASE WHEN DATEPART(WEEKDAY, [date]) IN (6, 7)
              THEN 'Weekend' ELSE 'Weekday' END
ORDER BY TotalCrimes DESC;
GO

-- 09. What are the incident counts by hour (0-23)?
SELECT
    DATEPART(HOUR, [date]) AS CrimeHour,
    COUNT(*) AS TotalCrimes
FROM dbo.ChicagoCrimes
WHERE [date] IS NOT NULL
GROUP BY DATEPART(HOUR, [date])
ORDER BY CrimeHour;
GO

-- 10. Which 10 community-area codes have the highest counts?
-- The dataset uses numeric community-area codes, not area names.
SELECT TOP (10)
    community_area AS CommunityArea,
    COUNT(*) AS TotalCrimes
FROM dbo.ChicagoCrimes
WHERE community_area IS NOT NULL
GROUP BY community_area
ORDER BY TotalCrimes DESC, CommunityArea;
GO

-- 11. Data-quality summary for the final analysis table.
SELECT
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT id) AS UniqueCrimeIDs,
    SUM(CASE WHEN location_description IS NULL THEN 1 ELSE 0 END)
        AS MissingLocationDescription,
    SUM(CASE WHEN latitude IS NULL THEN 1 ELSE 0 END) AS MissingLatitude,
    SUM(CASE WHEN longitude IS NULL THEN 1 ELSE 0 END) AS MissingLongitude
FROM dbo.ChicagoCrimes;
GO

-- 12. Verify the final table and imported staging table counts.
SELECT 'Final analysis table' AS TableName, COUNT(*) AS RecordCount
FROM dbo.ChicagoCrimes
UNION ALL
SELECT 'Staging table', COUNT(*)
FROM dbo.ChicagoCrimes_Staging;
GO
