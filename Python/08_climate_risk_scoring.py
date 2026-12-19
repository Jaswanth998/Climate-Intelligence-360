# ============================================================
# LIVE CLIMATE IMPACT & ENVIRONMENTAL INTELLIGENCE DASHBOARD
# MODULE 10: CLIMATE RISK SCORING
# ============================================================

import pandas as pd
import numpy as np
import os
import csv

print("\n" + "=" * 75)
print("       LIVE CLIMATE IMPACT & ENVIRONMENTAL INTELLIGENCE DASHBOARD")
print("                  MODULE 10: CLIMATE RISK SCORING")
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
historical["time"] = pd.to_datetime(historical["time"])

print("\nHISTORICAL DATA LOADED SUCCESSFULLY!")
print("Total Records:", len(historical))


# ============================================================
# STEP 2: CREATE DAILY CLIMATE DATA
# ============================================================

historical["date"] = historical["time"].dt.date

daily = historical.groupby("date").agg(
    Average_Temperature=("temperature_2m (°C)", "mean"),
    Maximum_Temperature=("temperature_2m (°C)", "max"),
    Rainfall=("precipitation (mm)", "sum"),
    Average_Humidity=("relative_humidity_2m (%)", "mean"),
    Maximum_Wind_Speed=("wind_speed_10m (km/h)", "max")
).reset_index()

print("\nDAILY CLIMATE DATA CREATED!")
print("Daily Records:", len(daily))


# ============================================================
# STEP 3: CALCULATE CLIMATE RISK SCORES
# ============================================================

# These are project-defined screening thresholds.
# They are not official government warning thresholds.

daily["Heat_Risk"] = np.select(
    [
        daily["Maximum_Temperature"] >= 40,
        daily["Maximum_Temperature"] >= 35
    ],
    [3, 2],
    default=1
)

daily["Rainfall_Risk"] = np.select(
    [
        daily["Rainfall"] >= 100,
        daily["Rainfall"] >= 50
    ],
    [3, 2],
    default=1
)

daily["Wind_Risk"] = np.select(
    [
        daily["Maximum_Wind_Speed"] >= 60,
        daily["Maximum_Wind_Speed"] >= 40
    ],
    [3, 2],
    default=1
)

print("\nCLIMATE RISK SCORES CALCULATED!")


# ============================================================
# STEP 4: CALCULATE OVERALL CLIMATE RISK
# ============================================================

daily["Overall_Risk_Score"] = (
    daily["Heat_Risk"]
    + daily["Rainfall_Risk"]
    + daily["Wind_Risk"]
)

daily["Overall_Risk_Level"] = np.select(
    [
        daily["Overall_Risk_Score"] >= 8,
        daily["Overall_Risk_Score"] >= 6
    ],
    [
        "HIGH",
        "MODERATE"
    ],
    default="LOW"
)

print("\nOVERALL CLIMATE RISK SUMMARY")

print(
    daily["Overall_Risk_Level"]
    .value_counts()
    .reindex(["HIGH", "MODERATE", "LOW"], fill_value=0)
)


# ============================================================
# STEP 5: SAVE CLIMATE RISK REPORT
# ============================================================

os.makedirs("Data/Processed", exist_ok=True)

daily.to_csv(
    "Data/Processed/climate_risk_assessment.csv",
    index=False
)

print("\nCLIMATE RISK REPORT SAVED SUCCESSFULLY!")


# ============================================================
# STEP 6: DISPLAY KEY INSIGHTS
# ============================================================

highest_risk = daily.loc[
    daily["Overall_Risk_Score"].idxmax()
]

print("\nKEY CLIMATE RISK INSIGHTS")

print("Highest Risk Date:", highest_risk["date"])
print("Highest Risk Score:", highest_risk["Overall_Risk_Score"])
print("Risk Level:", highest_risk["Overall_Risk_Level"])

print(
    "\nAverage Maximum Temperature:",
    round(daily["Maximum_Temperature"].mean(), 2),
    "°C"
)

print(
    "Average Daily Rainfall:",
    round(daily["Rainfall"].mean(), 2),
    "mm"
)

print(
    "Average Maximum Wind Speed:",
    round(daily["Maximum_Wind_Speed"].mean(), 2),
    "km/h"
)


# ============================================================
# MODULE 10 COMPLETED
# ============================================================

print("\nOUTPUT FILE:")
print("Data/Processed/climate_risk_assessment.csv")

print("\n" + "=" * 75)
print("          MODULE 10: CLIMATE RISK SCORING COMPLETED!")
print("=" * 75)





