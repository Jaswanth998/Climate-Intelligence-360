# ============================================================
# LIVE CLIMATE IMPACT & ENVIRONMENTAL INTELLIGENCE DASHBOARD
# MODULE 08: WEATHER FORECAST ANALYSIS
# ============================================================

import pandas as pd
import matplotlib.pyplot as plt
import os
import csv

print("\n")
print("=" * 75)
print("   LIVE CLIMATE IMPACT & ENVIRONMENTAL INTELLIGENCE DASHBOARD")
print("                 MODULE 08: WEATHER FORECAST ANALYSIS")
print("=" * 75)




# ============================================================
# STEP 1: LOAD FORECAST DATA
# ============================================================

file_path = "Data/Raw/weather_forecast.csv"

header_row = None

with open(file_path, "r", encoding="utf-8-sig", newline="") as file:
    reader = csv.reader(file)

    for index, row in enumerate(reader):
        if row and row[0].strip().lower() == "time":
            header_row = index
            break

if header_row is None:
    raise ValueError("Forecast CSV header not found!")

forecast = pd.read_csv(file_path, skiprows=header_row)
forecast.columns = forecast.columns.str.strip()

if "time" not in forecast.columns:
    raise ValueError("Time column missing from forecast CSV.")

forecast["time"] = pd.to_datetime(forecast["time"])

temp_col = next(
    (col for col in forecast.columns if col.startswith("temperature_2m")),
    None
)

if temp_col is None:
    raise ValueError("Temperature column not found!")

print("\nFORECAST DATA LOADED SUCCESSFULLY!")
print("Total Records:", len(forecast))
print("Columns:", forecast.columns.tolist())


# ============================================================
# STEP 2: TEMPERATURE SUMMARY
# ============================================================

print("\nFORECAST TEMPERATURE SUMMARY")

print("Average Temperature:",
      round(forecast[temp_col].mean(), 2), "°C")

print("Maximum Temperature:",
      round(forecast[temp_col].max(), 2), "°C")

print("Minimum Temperature:",
      round(forecast[temp_col].min(), 2), "°C")


# ============================================================
# STEP 3: DAILY FORECAST ANALYSIS
# ============================================================

forecast["date"] = forecast["time"].dt.date

daily_forecast = forecast.groupby("date").agg(
    Average_Temperature=(temp_col, "mean"),
    Maximum_Temperature=(temp_col, "max"),
    Minimum_Temperature=(temp_col, "min")
).round(2)

print("\nDAILY WEATHER FORECAST")
print(daily_forecast)


# ============================================================
# STEP 4: SAVE FORECAST DATA
# ============================================================

os.makedirs("Data/Processed/Charts", exist_ok=True)

daily_forecast.to_csv(
    "Data/Processed/daily_weather_forecast.csv"
)

print("\nDaily forecast saved successfully!")


# ============================================================
# STEP 5: TEMPERATURE FORECAST CHART
# ============================================================

plt.figure(figsize=(12, 6))

plt.plot(
    forecast["time"],
    forecast[temp_col],
    marker="o",
    markersize=3,
    label="Forecast Temperature"
)

plt.title("Upcoming Weather Temperature Forecast")
plt.xlabel("Date and Time")
plt.ylabel("Temperature (°C)")
plt.xticks(rotation=45)
plt.grid(True)
plt.legend()
plt.tight_layout()

plt.savefig(
    "Data/Processed/Charts/weather_forecast_temperature.png",
    dpi=300
)

plt.show()
plt.close()


# ============================================================
# MODULE 08 COMPLETED
# ============================================================

print("\nOUTPUT FILES SAVED SUCCESSFULLY!")
print("1. Data/Processed/daily_weather_forecast.csv")
print("2. Data/Processed/Charts/weather_forecast_temperature.png")

print("\n" + "=" * 75)
print("MODULE 08: WEATHER FORECAST ANALYSIS COMPLETED!")
print("=" * 75)