# 🌍 CLIMATE INTELLIGENCE 360

### Historical Climate Analysis, Environmental Intelligence & Climate Risk Assessment Platform

![Python](https://img.shields.io/badge/Python-Data%20Analysis-blue)
![MySQL](https://img.shields.io/badge/MySQL-Database-orange)
![Power%20BI](https://img.shields.io/badge/Power%20BI-Dashboard-yellow)
![Status](https://img.shields.io/badge/Status-Validation%20in%20Progress-orange)

## 1. Project Overview

**CLIMATE INTELLIGENCE 360** is an end-to-end climate data analytics
project that explores historical weather patterns, identifies
environmental risk indicators, and translates climate observations into
actionable insights.

The project combines Python for data preparation and analysis, MySQL for
structured storage and analytical querying, and Power BI for interactive
reporting. The analysis covers daily climate observations from **1
January 2020 to 31 December 2025**.

## 2. Business Problem

Historical weather datasets contain valuable information, but raw
observations can be difficult to interpret. This project organizes and
analyzes climate measurements to answer questions such as:

-   How do temperature patterns vary over time?
-   Which months record higher rainfall?
-   How does humidity vary across the analysis period?
-   What patterns appear in historical wind speed?
-   How are project-defined climate-risk indicators distributed?
-   Which periods deserve closer attention based on the selected
    screening rules?

## 3. Project Objectives

1.  Inspect and prepare historical climate data.
2.  Perform exploratory data analysis and descriptive statistics.
3.  Analyze temperature, rainfall, humidity, and wind patterns.
4.  Explore relationships among climate variables.
5.  Identify extreme-weather observations.
6.  Build a climate-risk screening framework.
7.  Store and analyze structured data using MySQL.
8.  Develop interactive Power BI dashboards.
9.  Communicate findings and environmental recommendations.

## 4. Technology Stack

  Technology       Use
  ---------------- -------------------------------------
  Python           Data preparation and analysis
  Pandas           Data manipulation
  NumPy            Numerical operations
  Matplotlib       Data visualization
  Seaborn          Statistical visualization
  MySQL            Data storage and SQL analysis
  Power BI         Interactive dashboards
  Git and GitHub   Version control and project sharing

## 5. Dataset Overview

The daily analytical dataset contains **2,192 records** across six
calendar years.

  Metric                  Project result
  --------------------- ----------------
  Analysis period             2020--2025
  Daily records                    2,192
  Average temperature           25.76 °C
  Maximum temperature           41.40 °C
  Minimum temperature           11.10 °C
  Total rainfall                5,944 mm
  Average humidity                64.07%
  Average wind speed          10.02 km/h

The dataset includes date, temperature, rainfall, humidity, and wind
measurements. Check the source dataset and processing scripts for the
exact definition and aggregation method of each field.

## 6. Python Analysis

  ------------------------------------------------------------------------------
  Script                                     Analysis
  ------------------------------------------ -----------------------------------
  `01_data_inspection.py`                    Data inspection

  `02_exploratory_data_analysis.py`          Exploratory data analysis

  `03_climate_correlation_analysis.py`       Climate correlation analysis

  `04_extreme_weather_analysis.py`           Extreme-weather analysis

  `05_climate_insights_recommendations.py`   Climate insights and
                                             recommendations

  `06_weather_forecast_analysis.py`          Weather forecast analysis

  `07_air_quality_impact_analysis.py`        Air-quality impact analysis

  `08_climate_risk_scoring.py`               Climate-risk scoring

  `09_climate_risk_visualization.py`         Climate-risk visualization

  `10_climate_kpi_dashboard.py`              Climate KPI preparation
  ------------------------------------------------------------------------------

The workflow includes data-quality checks, descriptive analysis, trend
exploration, correlation analysis, extreme-weather review, risk scoring,
and visualization.

## 7. MySQL Database and Analysis

**Database:** `climate_intelligence_360`

Main tables: - `daily_climate_dashboard` - `climate_risk_assessment` -
`historical_climate`

The SQL work includes data validation, joins, aggregations, monthly and
annual analysis, seasonal analysis, analytical views, stored procedures,
and indexing.

### Master analytical view

`vw_climate_intelligence_master`

This view combines historical climate measurements with risk-assessment
fields for consolidated analysis. The view was exported to CSV and that
export was imported into Power BI; the current report should be treated
as an imported-data report, not a confirmed live database connection.

## 8. Power BI Dashboard

The report contains four pages:

### Page 1 --- Historical Climate Dashboard

-   Historical temperature, rainfall, humidity, and wind-speed trends
-   Monthly temperature, rainfall, and humidity comparisons
-   Daily maximum versus minimum temperature

### Page 2 --- Climate Risk Analysis

-   Average climate-risk score
-   Climate-risk distribution
-   Daily climate-risk score trend
-   Average score by risk level
-   Rainfall by risk category
-   Temperature by heat-risk category
-   Wind speed by wind-risk category

### Page 3 --- Monthly Climate Risk Analysis

-   Monthly average climate-risk trend
-   Moderate-risk-day and high-risk-day summaries
-   Monthly risk summary table
-   Monthly comparison of risk days

### Page 4 --- Climate Insights & Recommendations

-   Key climate insights and findings
-   Environmental recommendations
-   Climate-risk alerts and explanatory notes

## 9. Selected Findings

The current historical dashboard reports: - Average temperature: **25.76
°C** - Maximum temperature: **41.40 °C** - Minimum temperature: **11.10
°C** - Total rainfall: **5,944 mm** - Average humidity: **64.07%** -
Average wind speed: **10.02 km/h** - Daily records analyzed: **2,192**

The analysis identified seasonal variation in climate measurements. July
recorded the highest monthly rainfall in the current analysis, while
April and May showed elevated maximum temperatures.

### SQL risk-assessment summary

The current SQL risk-assessment table reports:

  Risk level          Days      Share
  ------------ ----------- ----------
  LOW                1,599     72.95%
  MODERATE             524     23.91%
  HIGH                  69      3.15%
  **Total**      **2,192**   **100%**

**Validation note:** These SQL counts do not currently match the monthly
Power BI page, which has displayed 593 moderate-risk days and 0
high-risk days. The Python scoring script also contains a different
scoring scale from the current SQL model. Reconcile Python logic, SQL
results, and Power BI measures before treating risk totals as final.

## 10. Risk-Scoring Methodology and Limitations

The intended common framework uses three binary indicators: - Heat risk:
0 or 1 - Rainfall risk: 0 or 1 - Wind risk: 0 or 1

The overall score is the sum of the three indicators:

    Overall score Risk level
  --------------- ------------
                0 LOW
                1 MODERATE
           2 or 3 HIGH

This is the current SQL reference definition. The Python scoring script
still needs to be aligned with it, and the Power BI risk measures need
to be revalidated.

These are **project-defined analytical screening rules**, not official
meteorological warning thresholds or a substitute for professional
emergency guidance.

## 11. Environmental Recommendations

Based on the patterns explored, the project discusses recommendations
including: 1. Promote rainwater harvesting. 2. Improve stormwater
drainage planning. 3. Increase urban tree plantation. 4. Encourage
responsible water conservation. 5. Monitor periods of elevated
temperatures. 6. Strengthen access to reliable climate monitoring and
official early-warning information. 7. Support sustainable energy
practices.

These are general analytical suggestions, not location-specific policy
or engineering advice.

## 12. Repository Structure

``` text
Project 4 - Live Climate Impact Dashboard/
├── Data/
│   ├── Raw/
│   └── Processed/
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
├── SQL/
├── PowerBI/
├── Documentation/
└── README.md
```

Adjust the example folder names if your repository uses different names.

## 13. How to Run

### Clone the repository

``` bash
git clone <YOUR_GITHUB_REPOSITORY_URL>
cd "<YOUR_PROJECT_FOLDER>"
```

### Install Python dependencies

``` bash
pip install pandas numpy matplotlib seaborn scikit-learn
```

Install any additional packages imported by the scripts. Check the
Python files for exact dependencies and add a `requirements.txt` file
for reproducibility.

### Run the analysis

Run scripts from the project root in the appropriate order, beginning
with data inspection:

``` bash
python Python/01_data_inspection.py
```

Continue with the remaining scripts after confirming their input and
output file paths.

### Run SQL analysis

1.  Open MySQL Workbench.
2.  Create or select the `climate_intelligence_360` database.
3.  Execute the project's SQL scripts in the documented order.
4.  Review the tables and analytical views.

### Open the Power BI report

Open the `.pbix` file in Power BI Desktop and ensure its imported data
files are available at the expected paths. The current report uses a CSV
export of the MySQL master view rather than a verified live MySQL
connection.

## 14. Project Limitations

-   The project analyzes historical observations; historical patterns do
    not guarantee future conditions.
-   Forecast results depend on the selected data and model and should be
    evaluated separately.
-   Risk thresholds are project-defined screening rules.
-   Python, SQL, and Power BI risk outputs require final reconciliation.
-   A live weather API integration has not yet been established.
-   The current Power BI master dataset is imported from CSV; automatic
    live refresh is not established.

## 15. Future Enhancements

-   Integrate a live weather API.
-   Improve and validate forecasting models.
-   Automate data ingestion and refresh.
-   Add location-based climate monitoring.
-   Develop a Streamlit application.
-   Add automated alerts based on documented thresholds.
-   Establish repeatable data-quality and cross-platform validation
    tests.

## 16. Conclusion

CLIMATE INTELLIGENCE 360 demonstrates an end-to-end analytics workflow
using Python, MySQL, and Power BI. It transforms historical weather
observations into structured analysis, risk indicators, and interactive
visual reporting.

The project showcases practical experience in data inspection, data
preparation, exploratory analysis, SQL querying, visualization,
analytical storytelling, and dashboard development.

------------------------------------------------------------------------

## Author

**Jaswanth**\
B.Tech, Civil Engineering --- NIT Warangal\
Aspiring Data Analyst

**Skills:** Python \| SQL \| MySQL \| Power BI \| Excel \| Data
Analytics

*Project status: Core analysis and dashboard development completed;
risk-score standardization and final cross-platform validation remain in
progress.*
