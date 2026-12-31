-- =====================================================
-- CYCLISTIC BIKE-SHARE ANALYSIS
-- GOOGLE DATA ANALYTICS CAPSTONE PROJECT
-- SQL DATA INTEGRATION AND ANALYSIS
-- =====================================================

-- 1. MASTER TABLE CREATION
-- Combine all 15 cleaned monthly tables into one master table.
CREATE OR REPLACE TABLE
`cyclistic_analysis.cyclistic_all_trips` AS


SELECT * FROM `cyclistic_analysis.april_2020`


UNION ALL
SELECT * FROM `cyclistic_analysis.may_2020`


UNION ALL
SELECT * FROM `cyclistic_analysis.june_2020`


UNION ALL
SELECT * FROM `cyclistic_analysis.july_2020`


UNION ALL
SELECT * FROM `cyclistic_analysis.august_2020_part1`


UNION ALL
SELECT * FROM `cyclistic_analysis.august_2020_part2`


UNION ALL
SELECT * FROM `cyclistic_analysis.august_2020_part3`


UNION ALL
SELECT * FROM `cyclistic_analysis.august_2020_part4`


UNION ALL
SELECT * FROM `cyclistic_analysis.september_2020`


UNION ALL
SELECT * FROM `cyclistic_analysis.october_2020`


UNION ALL
SELECT * FROM `cyclistic_analysis.november_2020`


UNION ALL
SELECT * FROM `cyclistic_analysis.december_2020`


UNION ALL
SELECT * FROM `cyclistic_analysis.january_2021`


UNION ALL
SELECT * FROM `cyclistic_analysis.february_2021`


UNION ALL
SELECT * FROM `cyclistic_analysis.march_2021`;


-- 2. TOTAL TRIP COUNT
-- Count all records in the combined master table.
SELECT 
COUNT(*) AS total_trips
 FROM `sylvan-altar-510520-i2.cyclistic_analysis.cyclistic_all_trips`



-- 3. HOURLY RIDERSHIP ANALYSIS
-- Analyse riding patterns by hour and rider type.
-- Calculate the percentage share of rides within each rider group.

SELECT
  member_casual,
  EXTRACT(HOUR FROM started_at) AS start_hour,
  COUNT(*) AS total_rides,
  ROUND(
    COUNT(*) * 100.0 /
    SUM(COUNT(*)) OVER(PARTITION BY member_casual),
    2
  ) AS pct_of_group_rides
FROM
  `cyclistic_analysis.cyclistic_all_trips`
GROUP BY
  member_casual,
  start_hour
ORDER BY
  member_casual,
  total_rides DESC;


-- 4. BIKE TYPE PREFERENCE ANALYSIS
-- Compare bike usage by Casual riders and Annual Members.
-- Calculate the percentage share for each bike type.

SELECT
  member_casual,
  rideable_type,
  COUNT(*) AS total_rides,
  ROUND(
    COUNT(*) * 100.0 /
    SUM(COUNT(*)) OVER(PARTITION BY member_casual),
    2
  ) AS pct_of_group_rides
FROM
  `cyclistic_analysis.cyclistic_all_trips`
GROUP BY
  member_casual,
  rideable_type
ORDER BY
  member_casual,
  total_rides DESC;


-- 5. SEASONAL RIDERSHIP ANALYSIS
-- Group rides into Spring, Summer, Autumn and Winter.
-- Compare seasonal riding patterns by rider type.

WITH seasonal_trips AS (
  SELECT
    member_casual,
    CASE
      WHEN EXTRACT(MONTH FROM started_at) IN (3, 4, 5)
        THEN 'Spring'
      WHEN EXTRACT(MONTH FROM started_at) IN (6, 7, 8)
        THEN 'Summer'
      WHEN EXTRACT(MONTH FROM started_at) IN (9, 10, 11)
        THEN 'Autumn'
      ELSE 'Winter'
    END AS season,
    COUNT(*) AS total_trips
  FROM
    `cyclistic_analysis.cyclistic_all_trips`
  GROUP BY
    member_casual,
    season
)

SELECT
  member_casual,
  season,
  total_trips,
  ROUND(
    total_trips * 100.0 /
    SUM(total_trips) OVER(PARTITION BY member_casual),
    2
  ) AS pct_of_group_rides
FROM seasonal_trips
ORDER BY
  member_casual,
  total_trips DESC;

