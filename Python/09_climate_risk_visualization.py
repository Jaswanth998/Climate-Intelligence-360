# ============================================================
# LIVE CLIMATE IMPACT & ENVIRONMENTAL INTELLIGENCE DASHBOARD
# MODULE 11: CLIMATE RISK CALIBRATION & VISUALIZATION
# ============================================================

import pandas as pd
import matplotlib.pyplot as plt
import numpy as np
import os

print("\n" + "=" * 75)
print("       MODULE 11: CLIMATE RISK CALIBRATION & VISUALIZATION")
print("=" * 75)


# ============================================================
# STEP 1: LOAD DAILY CLIMATE RISK DATA
# ============================================================

file_path = "Data/Processed/climate_risk_assessment.csv"

daily = pd.read_csv(file_path)

daily["date"] = pd.to_datetime(daily["date"])

print("\nDATA LOADED SUCCESSFULLY!")
print("Total Records:", len(daily))


# ============================================================
# STEP 2: EXAMINE DATA DISTRIBUTION
# ============================================================

print("\nCLIMATE VARIABLE DISTRIBUTION")

columns = [
    "Maximum_Temperature",
    "Rainfall",
    "Maximum_Wind_Speed"
]

print(daily[columns].describe().round(2))


# ============================================================
# STEP 3: CALIBRATE RISK THRESHOLDS
# ============================================================

# These are exploratory, dataset-relative thresholds.
# They are NOT official weather warning thresholds.

heat_threshold = daily["Maximum_Temperature"].quantile(0.90)
rain_threshold = daily["Rainfall"].quantile(0.90)
wind_threshold = daily["Maximum_Wind_Speed"].quantile(0.90)

print("\nDATASET-RELATIVE 90TH PERCENTILE THRESHOLDS")

print("Heat:", round(heat_threshold, 2), "°C")
print("Rainfall:", round(rain_threshold, 2), "mm")
print("Wind:", round(wind_threshold, 2), "km/h")


# ============================================================
# STEP 4: RECALCULATE RISK SCORES
# ============================================================

daily["Heat_Risk"] = (
    daily["Maximum_Temperature"] >= heat_threshold
).astype(int)

daily["Rainfall_Risk"] = (
    daily["Rainfall"] >= rain_threshold
).astype(int)

daily["Wind_Risk"] = (
    daily["Maximum_Wind_Speed"] >= wind_threshold
).astype(int)

daily["Overall_Risk_Score"] = (
    daily["Heat_Risk"]
    + daily["Rainfall_Risk"]
    + daily["Wind_Risk"]
)

daily["Overall_Risk_Level"] = np.select(
    [
        daily["Overall_Risk_Score"] >= 2,
        daily["Overall_Risk_Score"] >= 1
    ],
    [
        "HIGH",
        "MODERATE"
    ],
    default="LOW"
)

print("\nUPDATED CLIMATE RISK DISTRIBUTION")

print(
    daily["Overall_Risk_Level"]
    .value_counts()
    .reindex(["HIGH", "MODERATE", "LOW"], fill_value=0)
)


# ============================================================
# STEP 5: SAVE UPDATED RISK REPORT
# ============================================================

os.makedirs("Data/Processed/Charts", exist_ok=True)

daily.to_csv(
    "Data/Processed/climate_risk_assessment.csv",
    index=False
)

print("\nUPDATED RISK REPORT SAVED!")


# ============================================================
# STEP 6: MONTHLY RISK ANALYSIS
# ============================================================

daily["month"] = daily["date"].dt.month

monthly_risk = daily.groupby("month").agg(
    Average_Risk_Score=("Overall_Risk_Score", "mean"),
    High_Risk_Days=(
        "Overall_Risk_Level",
        lambda x: (x == "HIGH").sum()
    ),
    Moderate_Risk_Days=(
        "Overall_Risk_Level",
        lambda x: (x == "MODERATE").sum()
    )
).round(2)

print("\nMONTHLY CLIMATE RISK SUMMARY")
print(monthly_risk)


# ============================================================
# STEP 7: CREATE RISK VISUALIZATION
# ============================================================

plt.figure(figsize=(10, 6))

risk_counts = daily["Overall_Risk_Level"].value_counts()

risk_counts = risk_counts.reindex(
    ["LOW", "MODERATE", "HIGH"],
    fill_value=0
)

plt.bar(
    risk_counts.index,
    risk_counts.values
)

plt.title("Climate Risk Distribution")
plt.xlabel("Risk Level")
plt.ylabel("Number of Days")
plt.grid(axis="y")
plt.tight_layout()

plt.savefig(
    "Data/Processed/Charts/climate_risk_distribution.png",
    dpi=300
)

plt.close()


# ============================================================
# STEP 8: MONTHLY RISK TREND
# ============================================================

plt.figure(figsize=(12, 6))

plt.plot(
    monthly_risk.index,
    monthly_risk["Average_Risk_Score"],
    marker="o"
)

plt.title("Monthly Average Climate Risk Score")
plt.xlabel("Month")
plt.ylabel("Average Risk Score")
plt.xticks(range(1, 13))
plt.grid(True)
plt.tight_layout()

plt.savefig(
    "Data/Processed/Charts/monthly_climate_risk_trend.png",
    dpi=300
)

plt.close()


# ============================================================
# STEP 9: SAVE MONTHLY SUMMARY
# ============================================================

monthly_risk.to_csv(
    "Data/Processed/monthly_climate_risk_summary.csv"
)

print("\nOUTPUT FILES SAVED SUCCESSFULLY!")

print("1. Data/Processed/climate_risk_assessment.csv")
print("2. Data/Processed/monthly_climate_risk_summary.csv")
print("3. Data/Processed/Charts/climate_risk_distribution.png")
print("4. Data/Processed/Charts/monthly_climate_risk_trend.png")


# ============================================================
# MODULE 11 COMPLETED
# ============================================================

print("\n" + "=" * 75)
print("MODULE 11: CLIMATE RISK VISUALIZATION COMPLETED!")
print("=" * 75)