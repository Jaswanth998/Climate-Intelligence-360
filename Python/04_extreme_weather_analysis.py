# ============================================================
# LIVE CLIMATE IMPACT & ENVIRONMENTAL INTELLIGENCE DASHBOARD
# MODULE 06: EXTREME WEATHER ANALYSIS
# ============================================================

import pandas as pd
import matplotlib.pyplot as plt
import os

print("\n")
print("=" * 75)
print("       LIVE CLIMATE IMPACT & ENVIRONMENTAL INTELLIGENCE DASHBOARD")
print("=" * 75)
print("                  MODULE 06: EXTREME WEATHER ANALYSIS")
print("=" * 75)

# ============================================================
# STEP 1: LOAD HISTORICAL WEATHER DATA
# ============================================================

historical = pd.read_csv(
    "Data/Raw/historical_weather.csv",
    skiprows=3
)

historical["time"] = pd.to_datetime(historical["time"])

print("\nHISTORICAL DATA LOADED SUCCESSFULLY!")
print("Total Records:", len(historical))

# ============================================================
# STEP 2: IDENTIFY EXTREME WEATHER EVENTS
# ============================================================

# Thresholds used for this exploratory analysis
HEAT_THRESHOLD = 35       # Temperature in Celsius
RAINFALL_THRESHOLD = 10   # Hourly rainfall in mm
WIND_THRESHOLD = 30       # Wind speed in km/h

historical["extreme_heat"] = (
    historical["temperature_2m (°C)"] >= HEAT_THRESHOLD
)

historical["heavy_rainfall"] = (
    historical["precipitation (mm)"] >= RAINFALL_THRESHOLD
)

historical["high_wind"] = (
    historical["wind_speed_10m (km/h)"] >= WIND_THRESHOLD
)

# ============================================================
# STEP 3: EXTREME WEATHER SUMMARY
# ============================================================

heat_events = historical["extreme_heat"].sum()
rain_events = historical["heavy_rainfall"].sum()
wind_events = historical["high_wind"].sum()

print("\nEXTREME WEATHER SUMMARY")
print("-" * 60)

print("Extreme Heat Records:", heat_events)
print("Heavy Rainfall Records:", rain_events)
print("High Wind Speed Records:", wind_events)

# ============================================================
# STEP 4: MONTHLY EXTREME WEATHER ANALYSIS
# ============================================================

historical["month"] = historical["time"].dt.month

monthly_extremes = historical.groupby("month")[
    ["extreme_heat", "heavy_rainfall", "high_wind"]
].sum()

monthly_extremes.columns = [
    "Extreme Heat",
    "Heavy Rainfall",
    "High Wind"
]

print("\nMONTHLY EXTREME WEATHER EVENTS")
print(monthly_extremes)

# ============================================================
# STEP 5: SAVE EXTREME WEATHER CHART
# ============================================================

chart_path = "Data/Processed/Charts"

os.makedirs(chart_path, exist_ok=True)

monthly_extremes.plot(
    kind="bar",
    figsize=(13, 7)
)

plt.title(
    "Monthly Extreme Weather Events",
    fontsize=16,
    fontweight="bold"
)

plt.xlabel("Month")
plt.ylabel("Number of Hourly Records")
plt.xticks(rotation=0)
plt.legend(title="Weather Events")
plt.grid(axis="y", alpha=0.3)

plt.tight_layout()

plt.savefig(
    os.path.join(chart_path, "extreme_weather_analysis.png"),
    dpi=300,
    bbox_inches="tight"
)

plt.show()
plt.close()

# ============================================================
# STEP 6: COMPLETION
# ============================================================

print("\nExtreme weather chart saved successfully!")

print("\n" + "=" * 75)
print("             EXTREME WEATHER ANALYSIS COMPLETED!")
print("=" * 75)