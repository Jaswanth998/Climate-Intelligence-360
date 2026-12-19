# 🌍 CLIMATE INTELLIGENCE 360
### Historical Climate Analysis, Environmental Intelligence & Climate Risk Assessment Platform

![Python](https://img.shields.io/badge/Python-Data%20Analysis-blue)
![SQL](https://img.shields.io/badge/SQL-MySQL-orange)
![Power%20BI](https://img.shields.io/badge/Power%20BI-Dashboard-yellow)
![Status](https://img.shields.io/badge/Project-In%20Progress-orange)

---

## 1. Project Overview

**CLIMATE INTELLIGENCE 360** is an end-to-end climate data analytics project designed to analyze historical weather patterns, identify environmental risks, discover seasonal trends, and transform climate data into actionable insights.

The project combines Python-based data analysis, MySQL analytics, and interactive Power BI dashboards to explore temperature, rainfall, humidity, wind speed, and climate risk patterns over a six-year period.

The objective is to demonstrate how data analytics can support environmental monitoring, risk assessment, and informed decision-making.

## 2. Business Problem

Climate and weather patterns influence agriculture, infrastructure, urban planning, water management, and public safety.

However, large volumes of historical weather data are difficult to interpret without proper analytical tools.

This project addresses the following questions:

- How have temperature patterns changed over time?
- Which months experience higher rainfall?
- How does humidity vary across seasons?
- What are the historical wind-speed patterns?
- Which periods show higher climate-risk scores?
- Which climate factors contribute most frequently to identified risks?
- How can historical climate data be converted into meaningful dashboard insights?

## 3. Project Objectives

1. Analyze historical climate data from 2020 to 2025.
2. Perform data cleaning and exploratory data analysis.
3. Identify temperature, rainfall, humidity, and wind patterns.
4. Conduct correlation and statistical analysis.
5. Assess extreme weather conditions.
6. Develop a climate-risk scoring framework.
7. Perform analytical queries using MySQL.
8. Build interactive Power BI dashboards.
9. Present key findings and environmental recommendations.

## 4. Technology Stack

| Technology | Purpose |
|---|---|
| Python | Data analysis and processing |
| Pandas | Data manipulation |
| NumPy | Numerical calculations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| MySQL | Database management and SQL analysis |
| Power BI | Interactive dashboards |
| Git & GitHub | Version control and project documentation |

## 5. Dataset Overview

The project analyzes historical weather observations covering six calendar years.

| Metric | Value |
|---|---:|
| Analysis Period | 2020–2025 |
| Total Daily Records | 2,192 |
| First Date | 2020-01-01 |
| Last Date | 2025-12-31 |
| Years Covered | 6 |
| Average Temperature | 25.76°C |
| Maximum Temperature | 41.40°C |
| Minimum Temperature | 11.10°C |
| Total Rainfall | 5,944 mm |
| Average Humidity | 64.07% |
| Average Wind Speed | 10.02 km/h |

The historical dataset was processed into daily-level records for analytical consistency.

### Key Variables

- Date
- Average Temperature
- Maximum Temperature
- Minimum Temperature
- Rainfall
- Average Humidity
- Maximum Wind Speed
- Climate Risk Indicators

## 6. Python Analysis

Python is used for data preparation, exploratory analysis, statistical investigation, climate-risk calculations, and analytical outputs.

### Python Modules

| Module | Analysis |
|---|---|
| 01 | Data Inspection |
| 02 | Exploratory Data Analysis |
| 03 | Climate Correlation Analysis |
| 04 | Extreme Weather Analysis |
| 05 | Climate Insights and Recommendations |
| 06 | Weather Forecast Analysis |
| 07 | Air Quality Impact Analysis |
| 08 | Climate Risk Scoring |
| 09 | Climate Risk Visualization |
| 10 | Climate KPI Dashboard Preparation |

### Analytical Techniques

- Data quality checks
- Missing-value inspection
- Descriptive statistics
- Trend analysis
- Correlation analysis
- Extreme-weather identification
- Seasonal comparisons
- Climate-risk assessment
- Forecast analysis

## 7. SQL Analysis – MySQL

MySQL is used to store structured climate information and perform analytical queries.

### Database

`climate_intelligence_360`

### Main Tables

- `daily_climate_dashboard`
- `climate_risk_assessment`
- `historical_climate`

### SQL Implementation

The project includes:

- Database and table management
- Data validation
- Historical climate analysis
- Risk distribution analysis
- Monthly and annual comparisons
- Seasonal climate analysis
- Aggregate functions
- Joins
- Analytical views
- Stored procedures
- Indexing
- Master climate intelligence view

### Master View

`vw_climate_intelligence_master`

This view combines historical climate measurements with climate-risk assessment information for consolidated analysis.

## 8. Power BI Dashboard

The Power BI report contains four analytical pages.

### Page 1 – Historical Climate Dashboard

Provides an overview of historical climate conditions.

Key visuals:
- Historical temperature trend
- Historical rainfall trend
- Historical humidity trend
- Historical wind-speed trend
- Monthly temperature comparison
- Monthly rainfall analysis
- Monthly humidity comparison
- Daily maximum vs minimum temperature

### Page 2 – Climate Risk Analysis

Focuses on identifying and understanding climate-risk patterns.

Key visuals:
- Average climate-risk score
- Climate-risk distribution
- Daily climate-risk score trend
- Average risk score by risk level
- Rainfall by risk level
- Temperature by heat-risk category
- Wind speed by wind-risk category

### Page 3 – Monthly Climate Risk Analysis

Provides a monthly overview of climate-risk scores and risk-day distribution.

Key visuals:
- Average annual climate-risk score
- Monthly average climate-risk trend
- Moderate-risk days
- High-risk days
- Monthly risk summary
- Monthly high-risk vs moderate-risk comparison

### Page 4 – Climate Insights & Recommendations

Summarizes the analytical findings and translates them into environmental recommendations.

Key sections:
- Key climate insights
- Key findings
- Environmental recommendations
- Climate risk alerts
- Important observations

## 9. Key Analytical Findings

The historical analysis produced the following observations:

- The average temperature across the dataset was 25.76°C.
- The highest recorded maximum temperature was 41.40°C.
- Total recorded rainfall was 5,944 mm.
- Average humidity was 64.07%.
- Average wind speed was 10.02 km/h.
- July recorded the highest monthly rainfall in the analysis.
- April and May showed elevated maximum temperatures.
- Seasonal differences were observed in rainfall and wind patterns.

### Climate Risk Assessment

The SQL risk assessment currently reports:

| Risk Level | Days | Percentage |
|---|---:|---:|
| LOW | 1,599 | 72.95% |
| MODERATE | 524 | 23.91% |
| HIGH | 69 | 3.15% |
| **TOTAL** | **2,192** | **100%** |

Risk scoring uses project-defined screening rules. These scores are analytical indicators and should not be interpreted as official meteorological warnings.

## 10. Environmental Recommendations

Based on the analytical observations, the project presents recommendations such as:

1. Promote rainwater harvesting.
2. Improve stormwater drainage systems.
3. Increase urban tree plantation.
4. Encourage responsible water conservation.
5. Monitor periods of extreme temperatures.
6. Strengthen climate monitoring and early-warning systems.
7. Promote sustainable energy adoption.

## 11. Project Folder Structure

```text
Project 4 - Live Climate Impact Dashboard/
│
├── Data/
│   ├── Raw/
│   └── Processed/
│
├── Python/
│   ├── 01_data_inspection.py
│   ├── 02_exploratory_data_analysis.py
│   ├── 03_climate_correlation_analysis.py
│   ├── 04_extreme_weather_analysis.py
│   ├── 05_climate_insights_recommendations.py
│   ├── 06_weather_forecast_analysis.py
│   ├── 07_air_quality_impact_analysis.py
│   ├── 08_climate_risk_scoring.py
│   ├── 09_climate_risk_visualization.py
│   └── 10_climate_kpi_dashboard.py
│
├── SQL/
│
├── PowerBI/
│
├── Documentation/
│
└── README.md
```

## 12. How to Run the Project

### Step 1 – Clone the Repository

```bash
git clone <YOUR_GITHUB_REPOSITORY_URL>
```

### Step 2 – Navigate to the Project

```bash
cd "Project 4 - Live Climate Impact Dashboard"
```

### Step 3 – Install Required Python Libraries

```bash
pip install pandas numpy matplotlib seaborn scikit-learn
```

### Step 4 – Run Python Analysis

Run the Python modules in the appropriate order, starting with data inspection and preparation.

Example:

```bash
python Python/01_data_inspection.py
```

### Step 5 – MySQL Analysis

1. Open MySQL Workbench.
2. Create or select the `climate_intelligence_360` database.
3. Execute the SQL scripts.
4. Explore the analytical tables and views.

### Step 6 – Power BI Dashboard

Open the Power BI report and connect or import the required processed climate data and master-view export.

**Note:** The current report uses an exported CSV of the MySQL master view rather than a confirmed live database connection.

## 13. Project Limitations

- The analysis is based on historical weather observations.
- Historical patterns do not guarantee future weather conditions.
- Project-defined risk thresholds are analytical screening rules, not official warning standards.
- Forecast outputs should be interpreted with their model limitations.
- A live weather API integration has not yet been established.
- Risk calculations and dashboard totals require final cross-platform validation.

## 14. Future Enhancements

- Integrate a live weather API.
- Develop improved climate forecasting models.
- Build automated data-refresh workflows.
- Add location-based climate-risk monitoring.
- Develop an interactive Streamlit application.
- Introduce advanced predictive analytics.
- Improve automated climate alerts.

## 15. Conclusion

CLIMATE INTELLIGENCE 360 demonstrates an end-to-end data analytics workflow, from historical climate data processing to database analysis and interactive dashboard development.

By combining Python, MySQL, and Power BI, the project transforms raw climate observations into structured insights that can support environmental analysis and data-driven decision-making.

The project also demonstrates practical skills in data cleaning, exploratory analysis, statistical investigation, SQL querying, risk assessment, data visualization, and analytical storytelling.

---

## Author

**Jaswanth**

B.Tech – Civil Engineering | NIT Warangal

Aspiring Data Analyst

**Technical Skills:** Python | SQL | Power BI | Excel | Data Analytics

---

*Project: CLIMATE INTELLIGENCE 360 – Historical Climate Analysis & Environmental Intelligence Platform*
