# ============================================================
# LIVE CLIMATE IMPACT & ENVIRONMENTAL INTELLIGENCE DASHBOARD
# MODULE 12: CLIMATE KPI DASHBOARD PREPARATION
# ============================================================

import pandas as pd
import os
import csv

print("\n")
print("=" * 75)
print("   LIVE CLIMATE IMPACT & ENVIRONMENTAL INTELLIGENCE DASHBOARD")
print("              MODULE 12: CLIMATE KPI DASHBOARD")
print("=" * 75)


# ============================================================
# STEP 1: LOAD HISTORICAL WEATHER DATA
# ============================================================

file_path = "Data/Raw/historical_weather.csv"

header_row = None

with open(file_path, "r", encoding="utf-8-sig", newline="") as file:
    reader = csv.reader(file)

    for index, row in enumerate(reader):
        if row and row[0].strip().lower() == "time":
            header_row = index
            break

if header_row is None:
    raise ValueError("Historical weather CSV header not found!")

historical = pd.read_csv(file_path, skiprows=header_row)

historical.columns = historical.columns.str.strip()

historical["time"] = pd.to_datetime(
    historical["time"], errors="coerce"
)

historical = historical.dropna(subset=["time"])

print("\nHISTORICAL DATA LOADED SUCCESSFULLY!")
print("Total Records:", len(historical))


# ============================================================
# STEP 2: CALCULATE CLIMATE KPIs
# ============================================================

required_columns = [
    "temperature_2m (°C)",
    "precipitation (mm)",
    "relative_humidity_2m (%)",
    "wind_speed_10m (km/h)"
]

for column in required_columns:
    if column not in historical.columns:
        raise ValueError(f"Missing required column: {column}")

for column in required_columns:
    historical[column] = pd.to_numeric(
        historical[column], errors="coerce"
    )

total_days = historical["time"].dt.date.nunique()

average_temperature = historical[
    "temperature_2m (°C)"
].mean()

maximum_temperature = historical[
    "temperature_2m (°C)"
].max()

minimum_temperature = historical[
    "temperature_2m (°C)"
].min()

total_rainfall = historical[
    "precipitation (mm)"
].sum()

average_humidity = historical[
    "relative_humidity_2m (%)"
].mean()

average_wind_speed = historical[
    "wind_speed_10m (km/h)"
].mean()


# ============================================================
# STEP 3: CREATE KPI SUMMARY
# ============================================================

kpi_summary = pd.DataFrame({
    "KPI": [
        "Total Days Analysed",
        "Average Temperature (°C)",
        "Maximum Temperature (°C)",
        "Minimum Temperature (°C)",
        "Total Rainfall (mm)",
        "Average Humidity (%)",
        "Average Wind Speed (km/h)"
    ],

    "Value": [
        total_days,
        round(average_temperature, 2),
        round(maximum_temperature, 2),
        round(minimum_temperature, 2),
        round(total_rainfall, 2),
        round(average_humidity, 2),
        round(average_wind_speed, 2)
    ]
})

print("\nCLIMATE KPI SUMMARY")
print("=" * 75)
print(kpi_summary.to_string(index=False))


# ============================================================
# STEP 4: SAVE KPI DATASET
# ============================================================

os.makedirs("Data/Processed", exist_ok=True)

output_file = "Data/Processed/climate_kpi_summary.csv"

kpi_summary.to_csv(output_file, index=False)

print("\nKPI DATASET SAVED SUCCESSFULLY!")
print("Location:", output_file)


# ============================================================
# STEP 5: CREATE DAILY CLIMATE DATASET
# ============================================================

historical["date"] = historical["time"].dt.date

daily_climate = historical.groupby("date").agg(
    Average_Temperature=("temperature_2m (°C)", "mean"),
    Maximum_Temperature=("temperature_2m (°C)", "max"),
    Minimum_Temperature=("temperature_2m (°C)", "min"),
    Total_Rainfall=("precipitation (mm)", "sum"),
    Average_Humidity=("relative_humidity_2m (%)", "mean"),
    Average_Wind_Speed=("wind_speed_10m (km/h)", "mean")
).round(2).reset_index()

daily_climate.to_csv(
    "Data/Processed/daily_climate_dashboard.csv",
    index=False
)

print("\nDAILY CLIMATE DATASET SAVED!")
print("Total Daily Records:", len(daily_climate))


# ============================================================
# MODULE 12 COMPLETED
# ============================================================

print("\nOUTPUT FILES SAVED SUCCESSFULLY!")
print("1. Data/Processed/climate_kpi_summary.csv")
print("2. Data/Processed/daily_climate_dashboard.csv")

print("\n" + "=" * 75)
print("       MODULE 12: CLIMATE KPI DASHBOARD COMPLETED!")
print("=" * 75)