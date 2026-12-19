CREATE DATABASE climate_intelligence_360;

USE climate_intelligence_360;

SHOW DATABASES;




USE climate_intelligence_360;

CREATE TABLE historical_climate (
    climate_id INT AUTO_INCREMENT PRIMARY KEY,
    date DATE NOT NULL,
    average_temperature DECIMAL(6,2),
    maximum_temperature DECIMAL(6,2),
    minimum_temperature DECIMAL(6,2),
    rainfall DECIMAL(8,2),
    average_humidity DECIMAL(6,2),
    maximum_wind_speed DECIMAL(6,2)
);





USE climate_intelligence_360;

SELECT COUNT(*) AS total_records
FROM daily_climate_dashboard;

SELECT *
FROM daily_climate_dashboard
LIMIT 10;





SELECT COUNT(*) AS total_records
FROM daily_climate_dashboard;





SELECT COUNT(*) AS total_records
FROM climate_risk_assessment;

SELECT *
FROM climate_risk_assessment
LIMIT 10;






SELECT COUNT(*) AS total_records
FROM climate_risk_assessment;




SELECT
    Overall_Risk_Level,
    COUNT(*) AS total_days
FROM climate_risk_assessment
GROUP BY Overall_Risk_Level
ORDER BY total_days DESC;





SELECT
    YEAR(date) AS year,
    MONTH(date) AS month,
    Overall_Risk_Level,
    COUNT(*) AS total_days
FROM climate_risk_assessment
GROUP BY
    YEAR(date),
    MONTH(date),
    Overall_Risk_Level
ORDER BY year, month;





SELECT
    YEAR(date) AS year,
    MONTH(date) AS month,
    COUNT(*) AS total_days,
    SUM(CASE WHEN Overall_Risk_Level = 'HIGH' THEN 1 ELSE 0 END) AS high_risk_days,
    SUM(CASE WHEN Overall_Risk_Level = 'MODERATE' THEN 1 ELSE 0 END) AS moderate_risk_days,
    SUM(CASE WHEN Overall_Risk_Level = 'LOW' THEN 1 ELSE 0 END) AS low_risk_days
FROM climate_risk_assessment
GROUP BY YEAR(date), MONTH(date)
ORDER BY high_risk_days DESC, moderate_risk_days DESC;







SELECT
    YEAR(date) AS year,
    COUNT(*) AS total_days,
    SUM(CASE WHEN Overall_Risk_Level = 'HIGH' THEN 1 ELSE 0 END) AS high_risk_days,
    SUM(CASE WHEN Overall_Risk_Level = 'MODERATE' THEN 1 ELSE 0 END) AS moderate_risk_days,
    SUM(CASE WHEN Overall_Risk_Level = 'LOW' THEN 1 ELSE 0 END) AS low_risk_days,
    ROUND(
        100.0 * SUM(CASE WHEN Overall_Risk_Level = 'HIGH' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS high_risk_percentage
FROM climate_risk_assessment
GROUP BY YEAR(date)
ORDER BY year;





SELECT
    YEAR(date) AS year,
    Overall_Risk_Level,
    COUNT(*) AS total_days,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (PARTITION BY YEAR(date)),
        2
    ) AS risk_percentage
FROM climate_risk_assessment
GROUP BY YEAR(date), Overall_Risk_Level
ORDER BY year, total_days DESC;





SELECT
    Overall_Risk_Score,
    Overall_Risk_Level,
    COUNT(*) AS total_days
FROM climate_risk_assessment
GROUP BY
    Overall_Risk_Score,
    Overall_Risk_Level
ORDER BY
    Overall_Risk_Score,
    Overall_Risk_Level;
    
    
    
    
    SELECT
    YEAR(date) AS year,
    MONTH(date) AS month,
    COUNT(*) AS total_days,
    ROUND(AVG(Overall_Risk_Score), 2) AS average_risk_score,
    SUM(CASE WHEN Overall_Risk_Level = 'HIGH' THEN 1 ELSE 0 END) AS high_risk_days
FROM climate_risk_assessment
GROUP BY YEAR(date), MONTH(date)
ORDER BY average_risk_score DESC;





SELECT
    COUNT(*) AS total_records,
    SUM(date IS NULL) AS missing_dates,
    SUM(Average_Temperature IS NULL) AS missing_avg_temp,
    SUM(Maximum_Temperature IS NULL) AS missing_max_temp,
    SUM(Rainfall IS NULL) AS missing_rainfall,
    SUM(Maximum_Wind_Speed IS NULL) AS missing_wind,
    SUM(Overall_Risk_Score IS NULL) AS missing_risk_score,
    SUM(Overall_Risk_Level IS NULL) AS missing_risk_level
FROM climate_risk_assessment;




SELECT
    date,
    COUNT(*) AS duplicate_count
FROM climate_risk_assessment
GROUP BY date
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;



SELECT
    MIN(date) AS first_date,
    MAX(date) AS last_date,
    COUNT(DISTINCT date) AS unique_dates,
    DATEDIFF(MAX(date), MIN(date)) + 1 AS calendar_days
FROM climate_risk_assessment;



SELECT
    Overall_Risk_Level,
    COUNT(*) AS total_days,
    ROUND(COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM climate_risk_assessment), 2
    ) AS percentage
FROM climate_risk_assessment
GROUP BY Overall_Risk_Level
ORDER BY total_days DESC;







SELECT
    YEAR(date) AS year,
    COUNT(*) AS total_days,

    SUM(CASE
        WHEN Overall_Risk_Level = 'HIGH'
        THEN 1 ELSE 0
    END) AS high_risk_days,

    SUM(CASE
        WHEN Overall_Risk_Level = 'MODERATE'
        THEN 1 ELSE 0
    END) AS moderate_risk_days,

    SUM(CASE
        WHEN Overall_Risk_Level = 'LOW'
        THEN 1 ELSE 0
    END) AS low_risk_days,

    ROUND(
        100.0 * SUM(
            CASE WHEN Overall_Risk_Level = 'HIGH'
            THEN 1 ELSE 0 END
        ) / COUNT(*), 2
    ) AS high_risk_percentage

FROM climate_risk_assessment
GROUP BY YEAR(date)
ORDER BY year;







SELECT
    YEAR(date) AS year,
    MONTH(date) AS month,
    COUNT(*) AS total_days,

    ROUND(AVG(Overall_Risk_Score), 2)
        AS average_risk_score,

    SUM(CASE
        WHEN Overall_Risk_Level = 'HIGH'
        THEN 1 ELSE 0
    END) AS high_risk_days,

    SUM(CASE
        WHEN Overall_Risk_Level = 'MODERATE'
        THEN 1 ELSE 0
    END) AS moderate_risk_days

FROM climate_risk_assessment

GROUP BY YEAR(date), MONTH(date)

ORDER BY average_risk_score DESC;






SELECT
    'Heat Risk' AS risk_factor,
    SUM(CASE WHEN Heat_Risk > 0 THEN 1 ELSE 0 END) AS risk_days,
    ROUND(
        100.0 * SUM(CASE WHEN Heat_Risk > 0 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS risk_percentage
FROM climate_risk_assessment

UNION ALL

SELECT
    'Rainfall Risk',
    SUM(CASE WHEN Rainfall_Risk > 0 THEN 1 ELSE 0 END),
    ROUND(
        100.0 * SUM(CASE WHEN Rainfall_Risk > 0 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    )
FROM climate_risk_assessment

UNION ALL

SELECT
    'Wind Risk',
    SUM(CASE WHEN Wind_Risk > 0 THEN 1 ELSE 0 END),
    ROUND(
        100.0 * SUM(CASE WHEN Wind_Risk > 0 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    )
FROM climate_risk_assessment;








SELECT
    YEAR(date) AS year,
    COUNT(*) AS total_days,

    SUM(CASE
        WHEN Overall_Risk_Level = 'HIGH'
        THEN 1 ELSE 0
    END) AS high_risk_days,

    ROUND(
        100.0 * SUM(
            CASE WHEN Overall_Risk_Level = 'HIGH'
            THEN 1 ELSE 0 END
        ) / COUNT(*), 2
    ) AS high_risk_percentage,

    ROUND(AVG(Overall_Risk_Score), 2)
        AS average_risk_score

FROM climate_risk_assessment

GROUP BY YEAR(date)
ORDER BY year;






SELECT
    date,
    Maximum_Temperature,
    Rainfall,
    Maximum_Wind_Speed,
    Overall_Risk_Score,
    Overall_Risk_Level
FROM climate_risk_assessment
ORDER BY
    Overall_Risk_Score DESC,
    Maximum_Temperature DESC,
    Rainfall DESC
LIMIT 20;







USE climate_intelligence_360;

SELECT
    date,
    YEAR(date) AS year,
    Maximum_Temperature,
    Rainfall,
    Maximum_Wind_Speed,
    Overall_Risk_Score,
    Overall_Risk_Level,

    RANK() OVER (
        PARTITION BY YEAR(date)
        ORDER BY Overall_Risk_Score DESC
    ) AS annual_risk_rank

FROM climate_risk_assessment

ORDER BY year, annual_risk_rank

LIMIT 50;







USE climate_intelligence_360;

WITH ranked_climate AS (
    SELECT
        date,
        YEAR(date) AS year,
        Maximum_Temperature,
        Rainfall,
        Maximum_Wind_Speed,
        Overall_Risk_Score,
        Overall_Risk_Level,

        ROW_NUMBER() OVER (
            PARTITION BY YEAR(date)
            ORDER BY
                Overall_Risk_Score DESC,
                Maximum_Temperature DESC,
                Rainfall DESC
        ) AS risk_rank

    FROM climate_risk_assessment
)

SELECT *
FROM ranked_climate
WHERE risk_rank <= 5
ORDER BY year, risk_rank;






USE climate_intelligence_360;

SELECT
    YEAR(date) AS year,
    COUNT(*) AS total_days,

    SUM(CASE
        WHEN Overall_Risk_Level = 'HIGH' THEN 1
        ELSE 0
    END) AS high_risk_days,

    SUM(CASE
        WHEN Overall_Risk_Level = 'MODERATE' THEN 1
        ELSE 0
    END) AS moderate_risk_days,

    SUM(CASE
        WHEN Overall_Risk_Level = 'LOW' THEN 1
        ELSE 0
    END) AS low_risk_days,

    ROUND(AVG(Overall_Risk_Score), 2)
        AS average_risk_score,

    ROUND(
        100.0 * SUM(
            CASE WHEN Overall_Risk_Level = 'HIGH'
            THEN 1 ELSE 0 END
        ) / COUNT(*), 2
    ) AS high_risk_percentage

FROM climate_risk_assessment
GROUP BY YEAR(date)
ORDER BY year;









USE climate_intelligence_360;

SELECT
    CASE
        WHEN MONTH(date) IN (12, 1, 2) THEN 'Winter'
        WHEN MONTH(date) IN (3, 4, 5) THEN 'Summer'
        WHEN MONTH(date) IN (6, 7, 8, 9) THEN 'Monsoon'
        ELSE 'Post-Monsoon'
    END AS season,

    COUNT(*) AS total_days,

    SUM(CASE
        WHEN Overall_Risk_Level = 'HIGH' THEN 1
        ELSE 0
    END) AS high_risk_days,

    ROUND(AVG(Overall_Risk_Score), 2)
        AS average_risk_score

FROM climate_risk_assessment

GROUP BY season
ORDER BY average_risk_score DESC;







USE climate_intelligence_360;

SELECT
    MONTH(date) AS month_number,

    MONTHNAME(date) AS month_name,

    COUNT(*) AS total_days,

    SUM(
        CASE
            WHEN Overall_Risk_Level = 'HIGH'
            THEN 1 ELSE 0
        END
    ) AS high_risk_days,

    ROUND(
        AVG(Overall_Risk_Score), 2
    ) AS average_risk_score

FROM climate_risk_assessment

GROUP BY
    MONTH(date),
    MONTHNAME(date)

ORDER BY
    average_risk_score DESC;
    
    
    
    
    

USE climate_intelligence_360;

SELECT
    'Heat Risk' AS risk_factor,

    SUM(CASE WHEN Heat_Risk > 0
        THEN 1 ELSE 0 END) AS risk_days,

    ROUND(
        100.0 * SUM(CASE WHEN Heat_Risk > 0
        THEN 1 ELSE 0 END) / COUNT(*), 2
    ) AS risk_percentage

FROM climate_risk_assessment

UNION ALL

SELECT
    'Rainfall Risk',

    SUM(CASE WHEN Rainfall_Risk > 0
        THEN 1 ELSE 0 END),

    ROUND(
        100.0 * SUM(CASE WHEN Rainfall_Risk > 0
        THEN 1 ELSE 0 END) / COUNT(*), 2
    )

FROM climate_risk_assessment

UNION ALL

SELECT
    'Wind Risk',

    SUM(CASE WHEN Wind_Risk > 0
        THEN 1 ELSE 0 END),

    ROUND(
        100.0 * SUM(CASE WHEN Wind_Risk > 0
        THEN 1 ELSE 0 END) / COUNT(*), 2
    )

FROM climate_risk_assessment;









USE climate_intelligence_360;

SELECT
    YEAR(date) AS year,

    COUNT(*) AS total_days,

    SUM(
        CASE
            WHEN Overall_Risk_Level = 'HIGH'
            THEN 1 ELSE 0
        END
    ) AS high_risk_days,

    SUM(
        CASE
            WHEN Overall_Risk_Level = 'MODERATE'
            THEN 1 ELSE 0
        END
    ) AS moderate_risk_days,

    ROUND(AVG(Overall_Risk_Score), 2)
        AS average_risk_score,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN Overall_Risk_Level = 'HIGH'
                THEN 1 ELSE 0
            END
        ) / COUNT(*), 2
    ) AS high_risk_percentage

FROM climate_risk_assessment

GROUP BY YEAR(date)

ORDER BY year;






USE climate_intelligence_360;

SELECT
    date,
    Maximum_Temperature,
    Rainfall,
    Maximum_Wind_Speed,
    Heat_Risk,
    Rainfall_Risk,
    Wind_Risk,
    Overall_Risk_Score,
    Overall_Risk_Level

FROM climate_risk_assessment

ORDER BY
    Overall_Risk_Score DESC,
    Maximum_Temperature DESC,
    Rainfall DESC

LIMIT 20;









USE climate_intelligence_360;

SELECT
    YEAR(date) AS year,
    COUNT(*) AS total_days,

    SUM(
        CASE WHEN Heat_Risk > 0
        THEN 1 ELSE 0 END
    ) AS heat_risk_days,

    ROUND(
        AVG(Maximum_Temperature), 2
    ) AS average_max_temperature,

    ROUND(
        MAX(Maximum_Temperature), 2
    ) AS highest_temperature,

    ROUND(
        100.0 * SUM(
            CASE WHEN Heat_Risk > 0
            THEN 1 ELSE 0 END
        ) / COUNT(*), 2
    ) AS heat_risk_percentage

FROM climate_risk_assessment

GROUP BY YEAR(date)
ORDER BY year;






USE climate_intelligence_360;

SELECT
    YEAR(date) AS year,

    COUNT(*) AS total_days,

    SUM(
        CASE WHEN Rainfall_Risk > 0
        THEN 1 ELSE 0 END
    ) AS rainfall_risk_days,

    ROUND(AVG(Rainfall), 2)
        AS average_rainfall,

    ROUND(MAX(Rainfall), 2)
        AS highest_rainfall,

    ROUND(
        100.0 * SUM(
            CASE WHEN Rainfall_Risk > 0
            THEN 1 ELSE 0 END
        ) / COUNT(*), 2
    ) AS rainfall_risk_percentage

FROM climate_risk_assessment

GROUP BY YEAR(date)

ORDER BY year;




USE climate_intelligence_360;

SELECT
    YEAR(date) AS year,
    COUNT(*) AS total_days,

    SUM(
        CASE
            WHEN Wind_Risk > 0 THEN 1
            ELSE 0
        END
    ) AS wind_risk_days,

    ROUND(AVG(Maximum_Wind_Speed), 2)
        AS average_wind_speed,

    ROUND(MAX(Maximum_Wind_Speed), 2)
        AS highest_wind_speed,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN Wind_Risk > 0 THEN 1
                ELSE 0
            END
        ) / COUNT(*), 2
    ) AS wind_risk_percentage

FROM climate_risk_assessment
GROUP BY YEAR(date)
ORDER BY year;




SELECT
    YEAR(date) AS year,
    MONTH(date) AS month,
    MONTHNAME(date) AS month_name,

    COUNT(*) AS total_days,

    SUM(
        CASE
            WHEN Wind_Risk > 0 THEN 1
            ELSE 0
        END
    ) AS wind_risk_days,

    ROUND(AVG(Maximum_Wind_Speed), 2)
        AS average_wind_speed,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN Wind_Risk > 0 THEN 1
                ELSE 0
            END
        ) / COUNT(*), 2
    ) AS wind_risk_percentage

FROM climate_risk_assessment
GROUP BY
    YEAR(date),
    MONTH(date),
    MONTHNAME(date)
ORDER BY
    wind_risk_percentage DESC;
    
    
    





SELECT
    CASE
        WHEN MONTH(date) IN (12, 1, 2) THEN 'Winter'
        WHEN MONTH(date) IN (3, 4, 5) THEN 'Summer'
        WHEN MONTH(date) IN (6, 7, 8) THEN 'Monsoon'
        ELSE 'Post-Monsoon'
    END AS season,

    COUNT(*) AS total_days,

    SUM(CASE
        WHEN Wind_Risk > 0 THEN 1
        ELSE 0
    END) AS wind_risk_days,

    ROUND(AVG(Maximum_Wind_Speed), 2)
        AS average_wind_speed,

    ROUND(MAX(Maximum_Wind_Speed), 2)
        AS highest_wind_speed,

    ROUND(
        100.0 * SUM(CASE
            WHEN Wind_Risk > 0 THEN 1
            ELSE 0
        END) / COUNT(*), 2
    ) AS wind_risk_percentage

FROM climate_risk_assessment

GROUP BY season

ORDER BY wind_risk_percentage DESC;






SELECT
    date,
    Maximum_Wind_Speed,
    Wind_Risk,
    Overall_Risk_Score,
    Overall_Risk_Level
FROM climate_risk_assessment
ORDER BY
    Maximum_Wind_Speed DESC,
    Wind_Risk DESC
LIMIT 20;









WITH ranked_wind AS (
    SELECT
        YEAR(date) AS year,
        date,
        Maximum_Wind_Speed,
        Wind_Risk,
        Overall_Risk_Level,

        ROW_NUMBER() OVER (
            PARTITION BY YEAR(date)
            ORDER BY Maximum_Wind_Speed DESC
        ) AS wind_rank

    FROM climate_risk_assessment
)

SELECT *
FROM ranked_wind
WHERE wind_rank <= 3
ORDER BY year, wind_rank;






SELECT
    Wind_Risk,
    COUNT(*) AS total_days,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM climate_risk_assessment),
        2
    ) AS percentage,

    ROUND(AVG(Maximum_Wind_Speed), 2)
        AS average_wind_speed,

    MAX(Maximum_Wind_Speed)
        AS highest_wind_speed

FROM climate_risk_assessment

GROUP BY Wind_Risk
ORDER BY Wind_Risk;





SELECT
    YEAR(date) AS year,
    COUNT(*) AS total_days,

    SUM(
        CASE
            WHEN Wind_Risk > 0 THEN 1
            ELSE 0
        END
    ) AS wind_risk_days,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN Wind_Risk > 0 THEN 1
                ELSE 0
            END
        ) / COUNT(*), 2
    ) AS wind_risk_percentage,

    RANK() OVER (
        ORDER BY
            SUM(CASE
                WHEN Wind_Risk > 0 THEN 1
                ELSE 0
            END) * 100.0 / COUNT(*) DESC
    ) AS annual_wind_risk_rank

FROM climate_risk_assessment
GROUP BY YEAR(date)
ORDER BY annual_wind_risk_rank;







SELECT
    YEAR(date) AS year,
    MONTH(date) AS month,
    MONTHNAME(date) AS month_name,
    COUNT(*) AS total_days,

    SUM(
        CASE
            WHEN Wind_Risk > 0 THEN 1
            ELSE 0
        END
    ) AS wind_risk_days,

    ROUND(AVG(Maximum_Wind_Speed), 2) AS average_wind_speed,

    MAX(Maximum_Wind_Speed) AS highest_wind_speed,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN Wind_Risk > 0 THEN 1
                ELSE 0
            END
        ) / COUNT(*), 2
    ) AS wind_risk_percentage

FROM climate_risk_assessment

GROUP BY
    YEAR(date),
    MONTH(date),
    MONTHNAME(date)

ORDER BY
    wind_risk_percentage DESC;
    
    
    
    
    
    
SELECT
    CASE
        WHEN MONTH(date) IN (12, 1, 2) THEN 'Winter'
        WHEN MONTH(date) IN (3, 4, 5) THEN 'Summer'
        WHEN MONTH(date) IN (6, 7, 8, 9) THEN 'Monsoon'
        ELSE 'Post-Monsoon'
    END AS season,

    COUNT(*) AS total_days,

    SUM(
        CASE
            WHEN Wind_Risk > 0 THEN 1
            ELSE 0
        END
    ) AS wind_risk_days,

    ROUND(AVG(Maximum_Wind_Speed), 2)
        AS average_wind_speed,

    MAX(Maximum_Wind_Speed) AS highest_wind_speed,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN Wind_Risk > 0 THEN 1
                ELSE 0
            END
        ) / COUNT(*), 2
    ) AS wind_risk_percentage

FROM climate_risk_assessment

GROUP BY season

ORDER BY wind_risk_percentage DESC;









SELECT
    'Heat Risk' AS risk_factor,
    SUM(CASE WHEN Heat_Risk > 0 THEN 1 ELSE 0 END) AS risk_days,
    ROUND(
        100.0 * SUM(CASE WHEN Heat_Risk > 0 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS risk_percentage
FROM climate_risk_assessment

UNION ALL

SELECT
    'Rainfall Risk',
    SUM(CASE WHEN Rainfall_Risk > 0 THEN 1 ELSE 0 END),
    ROUND(
        100.0 * SUM(CASE WHEN Rainfall_Risk > 0 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    )
FROM climate_risk_assessment

UNION ALL

SELECT
    'Wind Risk',
    SUM(CASE WHEN Wind_Risk > 0 THEN 1 ELSE 0 END),
    ROUND(
        100.0 * SUM(CASE WHEN Wind_Risk > 0 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    )
FROM climate_risk_assessment;




SELECT
    YEAR(date) AS year,
    COUNT(*) AS total_days,

    SUM(CASE WHEN Heat_Risk > 0 THEN 1 ELSE 0 END)
        AS heat_risk_days,

    SUM(CASE WHEN Rainfall_Risk > 0 THEN 1 ELSE 0 END)
        AS rainfall_risk_days,

    SUM(CASE WHEN Wind_Risk > 0 THEN 1 ELSE 0 END)
        AS wind_risk_days,

    ROUND(AVG(Overall_Risk_Score), 2)
        AS average_risk_score

FROM climate_risk_assessment

GROUP BY YEAR(date)
ORDER BY year;






SELECT
    MONTH(date) AS month_number,
    MONTHNAME(date) AS month_name,

    COUNT(*) AS total_days,

    SUM(CASE WHEN Heat_Risk > 0 THEN 1 ELSE 0 END)
        AS heat_risk_days,

    SUM(CASE WHEN Rainfall_Risk > 0 THEN 1 ELSE 0 END)
        AS rainfall_risk_days,

    SUM(CASE WHEN Wind_Risk > 0 THEN 1 ELSE 0 END)
        AS wind_risk_days,

    ROUND(AVG(Overall_Risk_Score), 2)
        AS average_risk_score

FROM climate_risk_assessment

GROUP BY MONTH(date), MONTHNAME(date)

ORDER BY average_risk_score DESC;








SELECT
    MONTH(date) AS month_number,
    MONTHNAME(date) AS month_name,
    COUNT(*) AS total_days,

    SUM(
        CASE WHEN Heat_Risk > 0 THEN 1 ELSE 0 END
    ) AS heat_risk_days,

    ROUND(AVG(Maximum_Temperature), 2)
        AS average_max_temperature,

    MAX(Maximum_Temperature) AS highest_temperature,

    ROUND(
        100.0 * SUM(
            CASE WHEN Heat_Risk > 0 THEN 1 ELSE 0 END
        ) / COUNT(*), 2
    ) AS heat_risk_percentage

FROM climate_risk_assessment

GROUP BY MONTH(date), MONTHNAME(date)

ORDER BY heat_risk_percentage DESC;








SELECT
    MONTH(date) AS month_number,
    MONTHNAME(date) AS month_name,
    COUNT(*) AS total_days,

    SUM(
        CASE WHEN Rainfall_Risk > 0 THEN 1 ELSE 0 END
    ) AS rainfall_risk_days,

    ROUND(AVG(Rainfall), 2) AS average_rainfall,

    MAX(Rainfall) AS highest_rainfall,

    ROUND(
        100.0 * SUM(
            CASE WHEN Rainfall_Risk > 0 THEN 1 ELSE 0 END
        ) / COUNT(*), 2
    ) AS rainfall_risk_percentage

FROM climate_risk_assessment

GROUP BY MONTH(date), MONTHNAME(date)

ORDER BY rainfall_risk_percentage DESC;







SELECT
    MONTH(date) AS month_number,
    MONTHNAME(date) AS month_name,
    COUNT(*) AS total_days,

    SUM(
        CASE WHEN Wind_Risk > 0 THEN 1 ELSE 0 END
    ) AS wind_risk_days,

    ROUND(AVG(Maximum_Wind_Speed), 2)
        AS average_wind_speed,

    MAX(Maximum_Wind_Speed) AS highest_wind_speed,

    ROUND(
        100.0 * SUM(
            CASE WHEN Wind_Risk > 0 THEN 1 ELSE 0 END
        ) / COUNT(*), 2
    ) AS wind_risk_percentage

FROM climate_risk_assessment

GROUP BY MONTH(date), MONTHNAME(date)

ORDER BY wind_risk_percentage DESC;





SELECT
    date,
    Maximum_Temperature,
    Rainfall,
    Maximum_Wind_Speed,
    Heat_Risk,
    Rainfall_Risk,
    Wind_Risk,
    Overall_Risk_Score,
    Overall_Risk_Level

FROM climate_risk_assessment

ORDER BY
    Overall_Risk_Score DESC,
    Maximum_Temperature DESC,
    Rainfall DESC

LIMIT 20;








USE climate_intelligence_360;

SELECT
    Heat_Risk,
    Rainfall_Risk,
    Wind_Risk,
    COUNT(*) AS total_days,
    ROUND(COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM climate_risk_assessment), 2)
        AS percentage_of_days,
    ROUND(AVG(Overall_Risk_Score), 2) AS average_risk_score
FROM climate_risk_assessment
GROUP BY
    Heat_Risk,
    Rainfall_Risk,
    Wind_Risk
ORDER BY
    total_days DESC;
    
    
    



SELECT
    COUNT(*) AS combined_risk_days,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM climate_risk_assessment),
        2
    ) AS combined_risk_percentage,
    ROUND(AVG(Overall_Risk_Score), 2) AS average_risk_score
FROM climate_risk_assessment
WHERE Heat_Risk = 1
  AND Rainfall_Risk = 1
  AND Wind_Risk = 1;
  
  
  
  
  
  
  
  SELECT
    COUNT(*) AS multiple_risk_days,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM climate_risk_assessment),
        2
    ) AS multiple_risk_percentage,
    ROUND(AVG(Overall_Risk_Score), 2) AS average_risk_score
FROM climate_risk_assessment
WHERE (Heat_Risk + Rainfall_Risk + Wind_Risk) >= 2;







SELECT
    CASE
        WHEN Heat_Risk = 1 AND Rainfall_Risk = 1 AND Wind_Risk = 0
            THEN 'Heat + Rainfall'
        WHEN Heat_Risk = 1 AND Rainfall_Risk = 0 AND Wind_Risk = 1
            THEN 'Heat + Wind'
        WHEN Heat_Risk = 0 AND Rainfall_Risk = 1 AND Wind_Risk = 1
            THEN 'Rainfall + Wind'
        WHEN Heat_Risk = 1 AND Rainfall_Risk = 1 AND Wind_Risk = 1
            THEN 'All Three Risks'
    END AS risk_combination,
    COUNT(*) AS total_days,
    ROUND(AVG(Overall_Risk_Score), 2) AS average_risk_score
FROM climate_risk_assessment
WHERE (Heat_Risk + Rainfall_Risk + Wind_Risk) >= 2
GROUP BY risk_combination
ORDER BY total_days DESC;








SELECT
    YEAR(date) AS year,
    COUNT(*) AS total_days,
    SUM(
        CASE
            WHEN (Heat_Risk + Rainfall_Risk + Wind_Risk) >= 2
            THEN 1 ELSE 0
        END
    ) AS multiple_risk_days,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN (Heat_Risk + Rainfall_Risk + Wind_Risk) >= 2
                THEN 1 ELSE 0
            END
        ) / COUNT(*), 2
    ) AS multiple_risk_percentage
FROM climate_risk_assessment
GROUP BY YEAR(date)
ORDER BY year;




SELECT
    MONTH(date) AS month_number,
    MONTHNAME(date) AS month_name,
    COUNT(*) AS total_days,
    SUM(
        CASE
            WHEN (Heat_Risk + Rainfall_Risk + Wind_Risk) >= 2
            THEN 1 ELSE 0
        END
    ) AS multiple_risk_days,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN (Heat_Risk + Rainfall_Risk + Wind_Risk) >= 2
                THEN 1 ELSE 0
            END
        ) / COUNT(*), 2
    ) AS multiple_risk_percentage
FROM climate_risk_assessment
GROUP BY MONTH(date), MONTHNAME(date)
ORDER BY multiple_risk_percentage DESC;





SELECT
    season,
    COUNT(*) AS total_days,
    SUM(
        CASE
            WHEN (Heat_Risk + Rainfall_Risk + Wind_Risk) >= 2
            THEN 1 ELSE 0
        END
    ) AS multiple_risk_days,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN (Heat_Risk + Rainfall_Risk + Wind_Risk) >= 2
                THEN 1 ELSE 0
            END
        ) / COUNT(*), 2
    ) AS multiple_risk_percentage
FROM (
    SELECT *,
        CASE
            WHEN MONTH(date) IN (6, 7, 8, 9) THEN 'Monsoon'
            WHEN MONTH(date) IN (10, 11) THEN 'Post-Monsoon'
            WHEN MONTH(date) IN (3, 4, 5) THEN 'Summer'
            ELSE 'Winter'
        END AS season
    FROM climate_risk_assessment
) AS climate_seasons
GROUP BY season
ORDER BY multiple_risk_percentage DESC;








SELECT
    date,
    Maximum_Temperature,
    Rainfall,
    Maximum_Wind_Speed,
    Heat_Risk,
    Rainfall_Risk,
    Wind_Risk,
    Overall_Risk_Score,
    Overall_Risk_Level
FROM climate_risk_assessment
WHERE (Heat_Risk + Rainfall_Risk + Wind_Risk) >= 2
ORDER BY
    (Heat_Risk + Rainfall_Risk + Wind_Risk) DESC,
    Overall_Risk_Score DESC,
    Maximum_Temperature DESC
LIMIT 20;









SELECT
    YEAR(date) AS year,
    CASE
        WHEN Heat_Risk = 1 AND Rainfall_Risk = 1 AND Wind_Risk = 0
            THEN 'Heat + Rainfall'
        WHEN Heat_Risk = 1 AND Rainfall_Risk = 0 AND Wind_Risk = 1
            THEN 'Heat + Wind'
        WHEN Heat_Risk = 0 AND Rainfall_Risk = 1 AND Wind_Risk = 1
            THEN 'Rainfall + Wind'
        WHEN Heat_Risk = 1 AND Rainfall_Risk = 1 AND Wind_Risk = 1
            THEN 'All Three Risks'
    END AS risk_combination,
    COUNT(*) AS total_days
FROM climate_risk_assessment
WHERE (Heat_Risk + Rainfall_Risk + Wind_Risk) >= 2
GROUP BY
    YEAR(date),
    risk_combination
ORDER BY
    year,
    total_days DESC;
    
    
    
    
    
    
    


WITH annual_risk AS (
    SELECT
        YEAR(date) AS year,
        COUNT(*) AS total_days,
        SUM(
            CASE
                WHEN (Heat_Risk + Rainfall_Risk + Wind_Risk) >= 2
                THEN 1 ELSE 0
            END
        ) AS multiple_risk_days
    FROM climate_risk_assessment
    GROUP BY YEAR(date)
)
SELECT
    year,
    total_days,
    multiple_risk_days,
    ROUND(
        multiple_risk_days * 100.0 / total_days, 2
    ) AS multiple_risk_percentage
FROM annual_risk
ORDER BY multiple_risk_days DESC;






SELECT
    COUNT(*) AS total_days,
    SUM(
        CASE
            WHEN Heat_Risk + Rainfall_Risk + Wind_Risk >= 2
            THEN 1 ELSE 0
        END
    ) AS multiple_risk_days,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN Heat_Risk + Rainfall_Risk + Wind_Risk >= 2
                THEN 1 ELSE 0
            END
        ) / COUNT(*), 2
    ) AS multiple_risk_percentage
FROM climate_risk_assessment;





SELECT
    CASE
        WHEN Heat_Risk = 1 AND Rainfall_Risk = 1 AND Wind_Risk = 0
            THEN 'Heat + Rainfall'
        WHEN Heat_Risk = 1 AND Rainfall_Risk = 0 AND Wind_Risk = 1
            THEN 'Heat + Wind'
        WHEN Heat_Risk = 0 AND Rainfall_Risk = 1 AND Wind_Risk = 1
            THEN 'Rainfall + Wind'
        WHEN Heat_Risk = 1 AND Rainfall_Risk = 1 AND Wind_Risk = 1
            THEN 'All Three Risks'
    END AS risk_combination,
    COUNT(*) AS total_days
FROM climate_risk_assessment
WHERE Heat_Risk + Rainfall_Risk + Wind_Risk >= 2
GROUP BY risk_combination
ORDER BY total_days DESC;








SELECT
    MONTH(date) AS month_number,
    MONTHNAME(date) AS month_name,
    COUNT(*) AS total_days,
    SUM(
        CASE
            WHEN Heat_Risk + Rainfall_Risk + Wind_Risk >= 2
            THEN 1 ELSE 0
        END
    ) AS multiple_risk_days,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN Heat_Risk + Rainfall_Risk + Wind_Risk >= 2
                THEN 1 ELSE 0
            END
        ) / COUNT(*), 2
    ) AS multiple_risk_percentage
FROM climate_risk_assessment
GROUP BY MONTH(date), MONTHNAME(date)
ORDER BY multiple_risk_percentage DESC;




SELECT
    MONTH(date) AS month_number,
    MONTHNAME(date) AS month_name,

    SUM(CASE
        WHEN Heat_Risk = 1 AND Rainfall_Risk = 1 AND Wind_Risk = 0
        THEN 1 ELSE 0
    END) AS heat_rainfall_days,

    SUM(CASE
        WHEN Heat_Risk = 1 AND Rainfall_Risk = 0 AND Wind_Risk = 1
        THEN 1 ELSE 0
    END) AS heat_wind_days,

    SUM(CASE
        WHEN Heat_Risk = 0 AND Rainfall_Risk = 1 AND Wind_Risk = 1
        THEN 1 ELSE 0
    END) AS rainfall_wind_days,

    SUM(CASE
        WHEN Heat_Risk = 1 AND Rainfall_Risk = 1 AND Wind_Risk = 1
        THEN 1 ELSE 0
    END) AS all_three_risks

FROM climate_risk_assessment

GROUP BY MONTH(date), MONTHNAME(date)
ORDER BY month_number;








SELECT
    YEAR(date) AS year,

    SUM(CASE
        WHEN Heat_Risk = 1 AND Rainfall_Risk = 1 AND Wind_Risk = 0
        THEN 1 ELSE 0
    END) AS heat_rainfall_days,

    SUM(CASE
        WHEN Heat_Risk = 1 AND Rainfall_Risk = 0 AND Wind_Risk = 1
        THEN 1 ELSE 0
    END) AS heat_wind_days,

    SUM(CASE
        WHEN Heat_Risk = 0 AND Rainfall_Risk = 1 AND Wind_Risk = 1
        THEN 1 ELSE 0
    END) AS rainfall_wind_days,

    SUM(CASE
        WHEN Heat_Risk = 1 AND Rainfall_Risk = 1 AND Wind_Risk = 1
        THEN 1 ELSE 0
    END) AS all_three_risks

FROM climate_risk_assessment
GROUP BY YEAR(date)
ORDER BY year;








SELECT
    YEAR(date) AS year,
    COUNT(*) AS total_days,

    SUM(
        CASE
            WHEN Heat_Risk + Rainfall_Risk + Wind_Risk >= 2
            THEN 1 ELSE 0
        END
    ) AS multiple_risk_days,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN Heat_Risk + Rainfall_Risk + Wind_Risk >= 2
                THEN 1 ELSE 0
            END
        ) / COUNT(*), 2
    ) AS multiple_risk_percentage

FROM climate_risk_assessment
GROUP BY YEAR(date)
ORDER BY multiple_risk_percentage DESC;







SELECT
    date,
    Maximum_Temperature,
    Rainfall,
    Maximum_Wind_Speed,
    Heat_Risk,
    Rainfall_Risk,
    Wind_Risk,
    Overall_Risk_Score,
    Overall_Risk_Level
FROM climate_risk_assessment
WHERE Heat_Risk + Rainfall_Risk + Wind_Risk >= 2
ORDER BY
    (Heat_Risk + Rainfall_Risk + Wind_Risk) DESC,
    Overall_Risk_Score DESC
LIMIT 30;








SELECT
    YEAR(date) AS year,
    CASE
        WHEN Heat_Risk = 1 AND Rainfall_Risk = 1 AND Wind_Risk = 0
            THEN 'Heat + Rainfall'
        WHEN Heat_Risk = 1 AND Rainfall_Risk = 0 AND Wind_Risk = 1
            THEN 'Heat + Wind'
        WHEN Heat_Risk = 0 AND Rainfall_Risk = 1 AND Wind_Risk = 1
            THEN 'Rainfall + Wind'
        WHEN Heat_Risk = 1 AND Rainfall_Risk = 1 AND Wind_Risk = 1
            THEN 'All Three Risks'
    END AS risk_combination,
    COUNT(*) AS total_days
FROM climate_risk_assessment
WHERE Heat_Risk + Rainfall_Risk + Wind_Risk >= 2
GROUP BY
    YEAR(date),
    risk_combination
ORDER BY year, total_days DESC;








SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT date) AS unique_dates,

    COUNT(*) - COUNT(DISTINCT date) AS duplicate_records,

    SUM(CASE WHEN date IS NULL THEN 1 ELSE 0 END) AS null_dates,

    SUM(CASE WHEN Maximum_Temperature IS NULL THEN 1 ELSE 0 END)
        AS missing_temperature,

    SUM(CASE WHEN Rainfall IS NULL THEN 1 ELSE 0 END)
        AS missing_rainfall,

    SUM(CASE WHEN Maximum_Wind_Speed IS NULL THEN 1 ELSE 0 END)
        AS missing_wind_speed

FROM climate_risk_assessment;











SELECT
    Overall_Risk_Score,
    Overall_Risk_Level,
    COUNT(*) AS total_days,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM climate_risk_assessment),
        2
    ) AS percentage,

    ROUND(AVG(Maximum_Temperature), 2)
        AS average_temperature,

    ROUND(AVG(Rainfall), 2)
        AS average_rainfall,

    ROUND(AVG(Maximum_Wind_Speed), 2)
        AS average_wind_speed

FROM climate_risk_assessment

GROUP BY
    Overall_Risk_Score,
    Overall_Risk_Level

ORDER BY Overall_Risk_Score;





CREATE OR REPLACE VIEW vw_climate_risk_summary AS
SELECT
    YEAR(date) AS climate_year,
    MONTH(date) AS month_number,
    MONTHNAME(date) AS month_name,

    COUNT(*) AS total_days,

    SUM(CASE
        WHEN Overall_Risk_Level = 'LOW' THEN 1
        ELSE 0
    END) AS low_risk_days,

    SUM(CASE
        WHEN Overall_Risk_Level = 'MODERATE' THEN 1
        ELSE 0
    END) AS moderate_risk_days,

    SUM(CASE
        WHEN Overall_Risk_Level = 'HIGH' THEN 1
        ELSE 0
    END) AS high_risk_days,

    ROUND(AVG(Overall_Risk_Score), 2) AS average_risk_score

FROM climate_risk_assessment

GROUP BY
    YEAR(date),
    MONTH(date),
    MONTHNAME(date);
    
    
    
    
    SELECT *
FROM vw_climate_risk_summary
ORDER BY climate_year, month_number;








CREATE OR REPLACE VIEW vw_annual_climate_risk AS
SELECT
    YEAR(date) AS climate_year,

    COUNT(*) AS total_days,

    SUM(CASE
        WHEN Overall_Risk_Level = 'LOW' THEN 1
        ELSE 0
    END) AS low_risk_days,

    SUM(CASE
        WHEN Overall_Risk_Level = 'MODERATE' THEN 1
        ELSE 0
    END) AS moderate_risk_days,

    SUM(CASE
        WHEN Overall_Risk_Level = 'HIGH' THEN 1
        ELSE 0
    END) AS high_risk_days,

    ROUND(
        SUM(CASE WHEN Overall_Risk_Level = 'HIGH' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS high_risk_percentage,

    ROUND(AVG(Overall_Risk_Score), 2) AS average_risk_score

FROM climate_risk_assessment
GROUP BY YEAR(date);




SELECT *
FROM vw_annual_climate_risk
ORDER BY climate_year;









CREATE OR REPLACE VIEW vw_climate_risk_factors AS

SELECT
    'Heat' AS risk_factor,
    SUM(Heat_Risk) AS risk_days,
    ROUND(AVG(Heat_Risk) * 100, 2) AS risk_percentage,
    ROUND(AVG(Maximum_Temperature), 2) AS average_measurement
FROM climate_risk_assessment

UNION ALL

SELECT
    'Rainfall',
    SUM(Rainfall_Risk),
    ROUND(AVG(Rainfall_Risk) * 100, 2),
    ROUND(AVG(Rainfall), 2)
FROM climate_risk_assessment

UNION ALL

SELECT
    'Wind',
    SUM(Wind_Risk),
    ROUND(AVG(Wind_Risk) * 100, 2),
    ROUND(AVG(Maximum_Wind_Speed), 2)
FROM climate_risk_assessment;






SELECT *
FROM vw_climate_risk_factors
ORDER BY risk_days DESC;






CREATE OR REPLACE VIEW vw_high_risk_days AS
SELECT
    date,
    Average_Temperature,
    Maximum_Temperature,
    Rainfall,
    Maximum_Wind_Speed,
    Heat_Risk,
    Rainfall_Risk,
    Wind_Risk,
    Overall_Risk_Score,
    Overall_Risk_Level
FROM climate_risk_assessment
WHERE Overall_Risk_Level = 'HIGH';


SELECT *
FROM vw_high_risk_days
ORDER BY Overall_Risk_Score DESC, date DESC;




SHOW INDEX FROM climate_risk_assessment;



SHOW INDEX FROM climate_risk_assessment;



USE climate_intelligence_360;


SHOW INDEX FROM climate_risk_assessment;





CREATE INDEX idx_date_risk
ON climate_risk_assessment(date, Overall_Risk_Level(10));


SHOW INDEX FROM climate_risk_assessment;


CREATE INDEX idx_date_risk
ON climate_risk_assessment(date(10), Overall_Risk_Level(10));



SHOW INDEX FROM climate_risk_assessment;





CREATE INDEX idx_date_risk
ON climate_risk_assessment(date(10), Overall_Risk_Level(10));




SHOW INDEX FROM climate_risk_assessment;







CREATE INDEX idx_date_risk
ON climate_risk_assessment(date(10), Overall_Risk_Level(10));


SHOW INDEX FROM climate_risk_assessment;





SHOW CREATE TABLE climate_risk_assessment;







SELECT
    date,
    LENGTH(date) AS date_length,
    STR_TO_DATE(date, '%Y-%m-%d') AS converted_date
FROM climate_risk_assessment
LIMIT 10;






SELECT
    COUNT(*) AS total_records,
    SUM(
        CASE
            WHEN STR_TO_DATE(date, '%Y-%m-%d') IS NULL
            THEN 1
            ELSE 0
        END
    ) AS invalid_dates
FROM climate_risk_assessment;





ALTER TABLE climate_risk_assessment
MODIFY COLUMN date DATE;




DESCRIBE climate_risk_assessment;




SELECT
    COUNT(*) AS total_records,
    MIN(date) AS first_date,
    MAX(date) AS last_date,
    COUNT(DISTINCT date) AS unique_dates
FROM climate_risk_assessment;






SELECT
    date,
    COUNT(*) AS record_count
FROM climate_risk_assessment
GROUP BY date
HAVING COUNT(*) > 1
ORDER BY record_count DESC;







SELECT
    COUNT(*) AS total_records,

    SUM(CASE WHEN date IS NULL THEN 1 ELSE 0 END) AS missing_dates,

    SUM(CASE WHEN Average_Temperature IS NULL THEN 1 ELSE 0 END) AS missing_avg_temp,

    SUM(CASE WHEN Maximum_Temperature IS NULL THEN 1 ELSE 0 END) AS missing_max_temp,

    SUM(CASE WHEN Rainfall IS NULL THEN 1 ELSE 0 END) AS missing_rainfall,

    SUM(CASE WHEN Maximum_Wind_Speed IS NULL THEN 1 ELSE 0 END) AS missing_wind

FROM climate_risk_assessment;






SELECT
    Overall_Risk_Level,
    COUNT(*) AS total_days,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM climate_risk_assessment),
        2
    ) AS percentage,
    MIN(Overall_Risk_Score) AS minimum_score,
    MAX(Overall_Risk_Score) AS maximum_score
FROM climate_risk_assessment
GROUP BY Overall_Risk_Level
ORDER BY minimum_score;







SELECT
    YEAR(date) AS climate_year,
    MONTH(date) AS month_number,
    MONTHNAME(date) AS month_name,

    COUNT(*) AS total_days,

    ROUND(AVG(Average_Temperature), 2) AS avg_temperature,
    ROUND(AVG(Rainfall), 2) AS avg_rainfall,
    ROUND(AVG(Maximum_Wind_Speed), 2) AS avg_wind_speed,
    ROUND(AVG(Overall_Risk_Score), 2) AS avg_risk_score,

    SUM(CASE
        WHEN Overall_Risk_Level = 'HIGH' THEN 1
        ELSE 0
    END) AS high_risk_days

FROM climate_risk_assessment

GROUP BY
    YEAR(date),
    MONTH(date),
    MONTHNAME(date)

ORDER BY
    climate_year,
    month_number;
    
    
    
    
    
    
    
SELECT
    YEAR(date) AS climate_year,
    MONTHNAME(date) AS month_name,
    COUNT(*) AS high_risk_days,
    ROUND(AVG(Overall_Risk_Score), 2) AS average_risk_score,
    ROUND(MAX(Maximum_Temperature), 2) AS maximum_temperature,
    ROUND(SUM(Rainfall), 2) AS total_rainfall
FROM climate_risk_assessment
WHERE Overall_Risk_Level = 'HIGH'
GROUP BY YEAR(date), MONTH(date), MONTHNAME(date)
ORDER BY high_risk_days DESC
LIMIT 10;









DELIMITER //

CREATE PROCEDURE sp_monthly_climate_summary(IN p_year INT)
BEGIN
    SELECT
        YEAR(date) AS climate_year,
        MONTHNAME(date) AS month_name,
        COUNT(*) AS total_days,
        ROUND(AVG(Average_Temperature), 2) AS avg_temperature,
        ROUND(AVG(Rainfall), 2) AS avg_rainfall,
        ROUND(AVG(Maximum_Wind_Speed), 2) AS avg_wind_speed,
        ROUND(AVG(Overall_Risk_Score), 2) AS avg_risk_score,
        SUM(CASE
            WHEN Overall_Risk_Level = 'HIGH' THEN 1
            ELSE 0
        END) AS high_risk_days
    FROM climate_risk_assessment
    WHERE YEAR(date) = p_year
    GROUP BY YEAR(date), MONTH(date), MONTHNAME(date)
    ORDER BY MONTH(date);
END //

DELIMITER ;




CALL sp_monthly_climate_summary(2024);


CALL sp_monthly_climate_summary(2025);





DELIMITER //

CREATE PROCEDURE sp_annual_climate_summary()
BEGIN
    SELECT
        YEAR(date) AS climate_year,
        COUNT(*) AS total_days,
        ROUND(AVG(Average_Temperature), 2) AS avg_temperature,
        ROUND(AVG(Maximum_Temperature), 2) AS avg_max_temperature,
        ROUND(SUM(Rainfall), 2) AS total_rainfall,
        ROUND(AVG(Maximum_Wind_Speed), 2) AS avg_wind_speed,
        ROUND(AVG(Overall_Risk_Score), 2) AS avg_risk_score,
        SUM(CASE
            WHEN Overall_Risk_Level = 'HIGH' THEN 1
            ELSE 0
        END) AS high_risk_days
    FROM climate_risk_assessment
    GROUP BY YEAR(date)
    ORDER BY climate_year;
END //

DELIMITER ;






CALL sp_annual_climate_summary();









DELIMITER //

CREATE PROCEDURE sp_high_risk_days(IN p_year INT)
BEGIN
    SELECT
        date,
        Average_Temperature,
        Maximum_Temperature,
        Rainfall,
        Maximum_Wind_Speed,
        Overall_Risk_Score,
        Overall_Risk_Level
    FROM climate_risk_assessment
    WHERE YEAR(date) = p_year
      AND Overall_Risk_Level = 'HIGH'
    ORDER BY Overall_Risk_Score DESC, date DESC;
END //

DELIMITER ;



CALL sp_high_risk_days(2024);



SHOW PROCEDURE STATUS
WHERE Db = 'climate_intelligence_360';




SELECT
    (SELECT COUNT(*) FROM daily_climate_dashboard) AS dashboard_records,
    (SELECT COUNT(*) FROM climate_risk_assessment) AS risk_records,
    (
        SELECT COUNT(*)
        FROM daily_climate_dashboard d
        INNER JOIN climate_risk_assessment r
            ON d.date = r.date
    ) AS matching_dates;
    
    
    
    
    
    SELECT
    d.date AS dashboard_date,
    r.date AS risk_date
FROM daily_climate_dashboard d
LEFT JOIN climate_risk_assessment r
    ON d.date = r.date
WHERE r.date IS NULL

UNION ALL

SELECT
    d.date AS dashboard_date,
    r.date AS risk_date
FROM climate_risk_assessment r
LEFT JOIN daily_climate_dashboard d
    ON r.date = d.date
WHERE d.date IS NULL;






SELECT
    date,
    COUNT(*) AS record_count
FROM daily_climate_dashboard
GROUP BY date
HAVING COUNT(*) > 1
ORDER BY record_count DESC;








SELECT
    'daily_climate_dashboard' AS table_name,
    COUNT(*) AS total_records
FROM daily_climate_dashboard

UNION ALL

SELECT
    'climate_risk_assessment' AS table_name,
    COUNT(*) AS total_records
FROM climate_risk_assessment;





SELECT
    Overall_Risk_Score,
    Overall_Risk_Level,
    COUNT(*) AS total_days
FROM climate_risk_assessment
GROUP BY Overall_Risk_Score, Overall_Risk_Level
ORDER BY Overall_Risk_Score;






SELECT
    date,
    Overall_Risk_Score,
    Overall_Risk_Level
FROM climate_risk_assessment
WHERE
    (Overall_Risk_Score = 0 AND Overall_Risk_Level <> 'LOW')
    OR
    (Overall_Risk_Score = 1 AND Overall_Risk_Level <> 'MODERATE')
    OR
    (Overall_Risk_Score = 2 AND Overall_Risk_Level <> 'HIGH')
    OR
    Overall_Risk_Score NOT IN (0, 1, 2)
    OR
    Overall_Risk_Level NOT IN ('LOW', 'MODERATE', 'HIGH');
    
    
    
    
    SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN Overall_Risk_Score IS NULL THEN 1 ELSE 0 END) AS missing_scores,
    SUM(CASE WHEN Overall_Risk_Level IS NULL THEN 1 ELSE 0 END) AS missing_levels
FROM climate_risk_assessment;





SELECT
    SUM(CASE WHEN Average_Temperature < 0 THEN 1 ELSE 0 END) AS negative_avg_temp,
    SUM(CASE WHEN Maximum_Temperature < 0 THEN 1 ELSE 0 END) AS negative_max_temp,
    SUM(CASE WHEN Rainfall < 0 THEN 1 ELSE 0 END) AS negative_rainfall,
    SUM(CASE WHEN Maximum_Wind_Speed < 0 THEN 1 ELSE 0 END) AS negative_wind_speed
FROM climate_risk_assessment;





SELECT
    COUNT(*) AS invalid_temperature_records
FROM climate_risk_assessment
WHERE Maximum_Temperature < Average_Temperature;




SELECT
    date,
    Rainfall,
    Maximum_Wind_Speed
FROM climate_risk_assessment
WHERE Rainfall > 50
   OR Maximum_Wind_Speed > 30
ORDER BY Rainfall DESC, Maximum_Wind_Speed DESC;






SELECT
    YEAR(date) AS climate_year,
    COUNT(*) AS extreme_weather_days,
    SUM(CASE WHEN Rainfall > 50 THEN 1 ELSE 0 END) AS high_rainfall_days,
    SUM(CASE WHEN Maximum_Wind_Speed > 30 THEN 1 ELSE 0 END) AS high_wind_days
FROM climate_risk_assessment
WHERE Rainfall > 50
   OR Maximum_Wind_Speed > 30
GROUP BY YEAR(date)
ORDER BY climate_year;






SELECT
    MONTH(date) AS month_number,
    MONTHNAME(date) AS month_name,
    COUNT(*) AS extreme_weather_days,
    SUM(CASE WHEN Rainfall > 50 THEN 1 ELSE 0 END) AS high_rainfall_days,
    SUM(CASE WHEN Maximum_Wind_Speed > 30 THEN 1 ELSE 0 END) AS high_wind_days
FROM climate_risk_assessment
WHERE Rainfall > 50
   OR Maximum_Wind_Speed > 30
GROUP BY MONTH(date), MONTHNAME(date)
ORDER BY extreme_weather_days DESC;





SELECT
    date,
    YEAR(date) AS climate_year,
    MONTHNAME(date) AS month_name,
    Rainfall,
    Maximum_Temperature,
    Maximum_Wind_Speed,
    Overall_Risk_Level
FROM climate_risk_assessment
ORDER BY Rainfall DESC
LIMIT 10;




SELECT
    date,
    YEAR(date) AS climate_year,
    MONTHNAME(date) AS month_name,
    Maximum_Wind_Speed,
    Average_Temperature,
    Rainfall,
    Overall_Risk_Score,
    Overall_Risk_Level
FROM climate_risk_assessment
ORDER BY Maximum_Wind_Speed DESC
LIMIT 10;







SELECT
    CASE
        WHEN MONTH(date) IN (12, 1, 2) THEN 'Winter'
        WHEN MONTH(date) IN (3, 4, 5) THEN 'Summer'
        WHEN MONTH(date) IN (6, 7, 8, 9) THEN 'Monsoon'
        ELSE 'Post-Monsoon'
    END AS season,

    COUNT(*) AS total_days,
    ROUND(AVG(Average_Temperature), 2) AS avg_temperature,
    ROUND(AVG(Rainfall), 2) AS avg_rainfall,
    ROUND(AVG(Maximum_Wind_Speed), 2) AS avg_wind_speed,
    ROUND(AVG(Overall_Risk_Score), 2) AS avg_risk_score,

    SUM(CASE
        WHEN Overall_Risk_Level = 'HIGH' THEN 1
        ELSE 0
    END) AS high_risk_days

FROM climate_risk_assessment
GROUP BY season
ORDER BY FIELD(
    season,
    'Winter',
    'Summer',
    'Monsoon',
    'Post-Monsoon'
);








SELECT
    CASE
        WHEN MONTH(date) IN (12, 1, 2) THEN 'Winter'
        WHEN MONTH(date) IN (3, 4, 5) THEN 'Summer'
        WHEN MONTH(date) IN (6, 7, 8, 9) THEN 'Monsoon'
        ELSE 'Post-Monsoon'
    END AS season,

    SUM(Heat_Risk) AS heat_risk_days,
    SUM(Rainfall_Risk) AS rainfall_risk_days,
    SUM(Wind_Risk) AS wind_risk_days,

    COUNT(*) AS total_days

FROM climate_risk_assessment
GROUP BY season
ORDER BY FIELD(
    season,
    'Winter',
    'Summer',
    'Monsoon',
    'Post-Monsoon'
);






SELECT
    COUNT(*) AS total_days,

    ROUND(AVG(Average_Temperature), 2) AS avg_temperature,

    ROUND(AVG(Maximum_Temperature), 2) AS avg_max_temperature,

    ROUND(SUM(Rainfall), 2) AS total_rainfall,

    ROUND(AVG(Maximum_Wind_Speed), 2) AS avg_wind_speed,

    SUM(CASE WHEN Overall_Risk_Level = 'LOW'
        THEN 1 ELSE 0 END) AS low_risk_days,

    SUM(CASE WHEN Overall_Risk_Level = 'MODERATE'
        THEN 1 ELSE 0 END) AS moderate_risk_days,

    SUM(CASE WHEN Overall_Risk_Level = 'HIGH'
        THEN 1 ELSE 0 END) AS high_risk_days,

    ROUND(AVG(Overall_Risk_Score), 2) AS average_risk_score

FROM climate_risk_assessment;







SELECT
    'daily_climate_dashboard' AS table_name,
    COUNT(*) AS total_records,
    COUNT(DISTINCT date) AS unique_dates
FROM daily_climate_dashboard

UNION ALL

SELECT
    'climate_risk_assessment',
    COUNT(*),
    COUNT(DISTINCT date)
FROM climate_risk_assessment

UNION ALL

SELECT
    'historical_climate',
    COUNT(*),
    COUNT(DISTINCT date)
FROM historical_climate;



SELECT *
FROM historical_climate
LIMIT 5;






USE climate_intelligence_360;

SELECT
    'daily_climate_dashboard' AS table_name,
    COUNT(*) AS total_records
FROM daily_climate_dashboard

UNION ALL

SELECT
    'climate_risk_assessment',
    COUNT(*)
FROM climate_risk_assessment

UNION ALL

SELECT
    'historical_climate',
    COUNT(*)
FROM historical_climate;













SELECT
    Heat_Risk,
    Rainfall_Risk,
    Wind_Risk,
    Overall_Risk_Score,
    Overall_Risk_Level,
    COUNT(*) AS total_days
FROM climate_risk_assessment
GROUP BY
    Heat_Risk,
    Rainfall_Risk,
    Wind_Risk,
    Overall_Risk_Score,
    Overall_Risk_Level
ORDER BY
    Overall_Risk_Score;
    
    
    
    
    
    
    SELECT COUNT(*) AS inconsistent_records
FROM climate_risk_assessment
WHERE Overall_Risk_Score <>
      (Heat_Risk + Rainfall_Risk + Wind_Risk);
      
      
      
      
      
SELECT COUNT(*) AS incorrect_risk_labels
FROM climate_risk_assessment
WHERE
    (Overall_Risk_Score = 0 AND Overall_Risk_Level <> 'LOW')
    OR
    (Overall_Risk_Score = 1 AND Overall_Risk_Level <> 'MODERATE')
    OR
    (Overall_Risk_Score >= 2 AND Overall_Risk_Level <> 'HIGH');
    
    
    
    
    
    SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN Heat_Risk NOT IN (0,1) THEN 1 ELSE 0 END) AS invalid_heat_flags,
    SUM(CASE WHEN Rainfall_Risk NOT IN (0,1) THEN 1 ELSE 0 END) AS invalid_rainfall_flags,
    SUM(CASE WHEN Wind_Risk NOT IN (0,1) THEN 1 ELSE 0 END) AS invalid_wind_flags
FROM climate_risk_assessment;







USE climate_intelligence_360;

DESCRIBE historical_climate;




SHOW CREATE TABLE historical_climate;




DESCRIBE historical_climate;






SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'climate_intelligence_360'
  AND TABLE_NAME = 'historical_climate'
ORDER BY ORDINAL_POSITION;




SELECT COUNT(*) AS total_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'climate_intelligence_360'
AND TABLE_NAME = 'historical_climate';




SHOW CREATE TABLE historical_climate;





SELECT
    ORDINAL_POSITION,
    COLUMN_NAME,
    COLUMN_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'climate_intelligence_360'
AND TABLE_NAME = 'historical_climate'
ORDER BY ORDINAL_POSITION;







SELECT
    GROUP_CONCAT(
        COLUMN_NAME
        ORDER BY ORDINAL_POSITION
        SEPARATOR ', '
    ) AS all_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'climate_intelligence_360'
AND TABLE_NAME = 'historical_climate';





SELECT
    COUNT(*) AS total_records,
    MIN(date) AS first_date,
    MAX(date) AS last_date,
    COUNT(DISTINCT date) AS unique_dates
FROM historical_climate_daily_import;






INSERT INTO historical_climate (
    date,
    average_temperature,
    maximum_temperature,
    minimum_temperature,
    rainfall,
    average_humidity,
    maximum_wind_speed
)
SELECT
    date,
    average_temperature,
    maximum_temperature,
    minimum_temperature,
    rainfall,
    average_humidity,
    maximum_wind_speed
FROM historical_climate_daily_import;






SELECT
    COUNT(*) AS total_records,
    MIN(date) AS first_date,
    MAX(date) AS last_date,
    COUNT(DISTINCT date) AS unique_dates
FROM historical_climate;





SELECT
    COUNT(*) AS unmatched_dates
FROM historical_climate h
LEFT JOIN daily_climate_dashboard d
    ON h.date = d.date
WHERE d.date IS NULL;







SELECT
    COUNT(*) AS mismatched_temperature_records
FROM historical_climate h
JOIN daily_climate_dashboard d
    ON h.date = d.date
WHERE ABS(h.average_temperature - d.Average_Temperature) > 0.01;



SELECT
    COUNT(*) AS mismatched_rainfall_records
FROM historical_climate h
JOIN daily_climate_dashboard d
    ON h.date = d.date
WHERE ABS(h.rainfall - d.Rainfall) > 0.01;


DESCRIBE daily_climate_dashboard;




SELECT
    COUNT(*) AS mismatched_rainfall_records
FROM historical_climate h
JOIN daily_climate_dashboard d
    ON h.date = STR_TO_DATE(d.date, '%Y-%m-%d')
WHERE ABS(h.rainfall - d.Total_Rainfall) > 0.01;



SELECT
    COUNT(*) AS mismatched_humidity_records
FROM historical_climate h
JOIN daily_climate_dashboard d
    ON h.date = STR_TO_DATE(d.date, '%Y-%m-%d')
WHERE ABS(h.average_humidity - d.Average_Humidity) > 0.01;



DESCRIBE daily_climate_dashboard;





SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'climate_intelligence_360'
AND TABLE_NAME = 'daily_climate_dashboard';




SELECT
    COUNT(*) AS mismatched_wind_records
FROM historical_climate h
JOIN daily_climate_dashboard d
    ON h.date = STR_TO_DATE(d.date, '%Y-%m-%d')
WHERE ABS(h.maximum_wind_speed - d.Average_Wind_Speed) > 0.01;




SELECT
    'historical_climate' AS table_name,
    COUNT(*) AS total_records,
    COUNT(DISTINCT date) AS unique_dates,
    SUM(date IS NULL) AS missing_dates
FROM historical_climate

UNION ALL

SELECT
    'daily_climate_dashboard',
    COUNT(*),
    COUNT(DISTINCT STR_TO_DATE(date, '%Y-%m-%d')),
    SUM(date IS NULL)
FROM daily_climate_dashboard

UNION ALL

SELECT
    'climate_risk_assessment',
    COUNT(*),
    COUNT(DISTINCT date),
    SUM(date IS NULL)
FROM climate_risk_assessment;








CREATE OR REPLACE VIEW vw_climate_intelligence_master AS
SELECT
    h.date,
    h.average_temperature,
    h.maximum_temperature,
    h.minimum_temperature,
    h.rainfall,
    h.average_humidity,
    h.maximum_wind_speed,
    r.Heat_Risk,
    r.Rainfall_Risk,
    r.Wind_Risk,
    r.Overall_Risk_Score,
    r.Overall_Risk_Level
FROM historical_climate h
JOIN climate_risk_assessment r
    ON h.date = r.date;
    
    
    
    
    
    SELECT *
FROM vw_climate_intelligence_master
LIMIT 10;



SELECT COUNT(*) AS total_records
FROM vw_climate_intelligence_master;




SELECT *
FROM vw_climate_intelligence_master;