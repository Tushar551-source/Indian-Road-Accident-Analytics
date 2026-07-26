SHOW TABLES;
USE road_accident_project;

SELECT *
FROM indian_roads_dataset
LIMIT 10;
USE road_accident_project;

SELECT *
FROM indian_roads_dataset
LIMIT 10;
DESCRIBE indian_roads_dataset;
SELECT COUNT(*) AS total_records
FROM indian_roads_dataset;
SELECT
SUM(city IS NULL) AS city_null,
SUM(state IS NULL) AS state_null,
SUM(date IS NULL) AS date_null,
SUM(weather IS NULL) AS weather_null,
SUM(cause IS NULL) AS cause_null,
SUM(accident_severity IS NULL) AS severity_null
FROM indian_roads_dataset;
SELECT accident_severity,
       COUNT(*) AS total_accidents
FROM indian_roads_dataset
GROUP BY accident_severity
ORDER BY total_accidents DESC;
SELECT city,
       COUNT(*) AS total_accidents
FROM indian_roads_dataset
GROUP BY city
ORDER BY total_accidents DESC
LIMIT 10;
SELECT state,
       COUNT(*) AS total_accidents
FROM indian_roads_dataset
GROUP BY state
ORDER BY total_accidents DESC;
SELECT state,
       COUNT(*) AS total_accidents
FROM indian_roads_dataset
GROUP BY state
ORDER BY total_accidents DESC;
SELECT road_type,
       COUNT(*) AS total_accidents
FROM indian_roads_dataset
GROUP BY road_type
ORDER BY total_accidents DESC;
SELECT weather,
       COUNT(*) AS total_accidents
FROM indian_roads_dataset
GROUP BY weather
ORDER BY total_accidents DESC;
SELECT traffic_density,
       COUNT(*) AS total_accidents
FROM indian_roads_dataset
GROUP BY traffic_density
ORDER BY total_accidents DESC;
SELECT cause,
       COUNT(*) AS total_accidents
FROM indian_roads_dataset
GROUP BY cause
ORDER BY total_accidents DESC;
SELECT is_peak_hour,
       COUNT(*) AS total_accidents
FROM indian_roads_dataset
GROUP BY is_peak_hour;
SELECT is_weekend,
       COUNT(*) AS total_accidents
FROM indian_roads_dataset
GROUP BY is_weekend;
SELECT day_of_week,
       COUNT(*) AS total_accidents
FROM indian_roads_dataset
GROUP BY day_of_week
ORDER BY total_accidents DESC;
SELECT festival,
       COUNT(*) AS total_accidents
FROM indian_roads_dataset
GROUP BY festival
ORDER BY total_accidents DESC;
SELECT accident_severity,
       ROUND(AVG(casualties),2) AS avg_casualties
FROM indian_roads_dataset
GROUP BY accident_severity;
SELECT road_type,
       ROUND(AVG(risk_score),2) AS avg_risk_score
FROM indian_roads_dataset
GROUP BY road_type
ORDER BY avg_risk_score DESC;
SELECT city,
       SUM(casualties) AS total_casualties
FROM indian_roads_dataset
GROUP BY city
ORDER BY total_casualties DESC
LIMIT 10;
SELECT traffic_signal,
       COUNT(*) AS total_accidents
FROM indian_roads_dataset
GROUP BY traffic_signal;
SELECT vehicles_involved,
       COUNT(*) AS total_accidents
FROM indian_roads_dataset
GROUP BY vehicles_involved
ORDER BY vehicles_involved;
