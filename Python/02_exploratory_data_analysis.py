# ============================================================
# LIVE CLIMATE IMPACT & ENVIRONMENTAL INTELLIGENCE DASHBOARD
# MODULE 04: EXPLORATORY DATA ANALYSIS (EDA)
# ============================================================

import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import os

print("=" * 70)
print("       EXPLORATORY DATA ANALYSIS")
print("=" * 70)

print("\nAll libraries imported successfully!")







# ============================================================
# STEP 2: LOAD DATASETS
# ============================================================

data_path = "Data/Raw"

# Skip the 3 metadata lines in each CSV file
historical = pd.read_csv(
    os.path.join(data_path, "historical_weather.csv"),
    skiprows=3
)

forecast = pd.read_csv(
    os.path.join(data_path, "weather_forecast.csv"),
    skiprows=3
)

air_quality = pd.read_csv(
    os.path.join(data_path, "air_quality_data.csv"),
    skiprows=3
)

# Convert time columns
historical["time"] = pd.to_datetime(historical["time"])
forecast["time"] = pd.to_datetime(forecast["time"])
air_quality["time"] = pd.to_datetime(air_quality["time"])

print("\nDATASETS LOADED SUCCESSFULLY!")

print("Historical Weather:", historical.shape)
print("Weather Forecast:", forecast.shape)
print("Air Quality:", air_quality.shape)





# ============================================================
# STEP 3: DATASET OVERVIEW
# ============================================================

print("\n")
print("=" * 70)
print("                 DATASET OVERVIEW")
print("=" * 70)

# Historical Weather
print("\n1. HISTORICAL WEATHER - FIRST 5 RECORDS")
print(historical.head())

print("\nHistorical Weather - Statistical Summary")
print(historical.describe())

# Weather Forecast
print("\n2. WEATHER FORECAST - FIRST 5 RECORDS")
print(forecast.head())

print("\nWeather Forecast - Statistical Summary")
print(forecast.describe())

# Air Quality
print("\n3. AIR QUALITY - FIRST 5 RECORDS")
print(air_quality.head())

print("\nAir Quality - Statistical Summary")
print(air_quality.describe())

print("\n" + "=" * 70)
print("             DATASET OVERVIEW COMPLETED")
print("=" * 70)






# ============================================================
# STEP 4: TEMPERATURE ANALYSIS
# ============================================================

print("\n")
print("=" * 70)
print("                 TEMPERATURE ANALYSIS")
print("=" * 70)

# Average temperature
avg_temp = historical["temperature_2m (°C)"].mean()

# Maximum temperature
max_temp = historical["temperature_2m (°C)"].max()

# Minimum temperature
min_temp = historical["temperature_2m (°C)"].min()

# Average apparent temperature
avg_apparent = historical["apparent_temperature (°C)"].mean()

print("\nHistorical Temperature Insights")

print("Average Temperature:", round(avg_temp, 2), "°C")
print("Maximum Temperature:", round(max_temp, 2), "°C")
print("Minimum Temperature:", round(min_temp, 2), "°C")
print("Average Feels-Like Temperature:", round(avg_apparent, 2), "°C")

print("\n" + "=" * 70)
print("             TEMPERATURE ANALYSIS COMPLETED")
print("=" * 70)









# ============================================================
# STEP 5: MONTHLY TEMPERATURE ANALYSIS
# ============================================================

print("\n")
print("=" * 70)
print("             MONTHLY TEMPERATURE ANALYSIS")
print("=" * 70)

# Create Charts folder automatically
os.makedirs("Data/Processed/Charts", exist_ok=True)

# Extract year and month
historical["year"] = historical["time"].dt.year
historical["month"] = historical["time"].dt.month

# Calculate monthly average temperature
monthly_temp = historical.groupby(
    "month"
)["temperature_2m (°C)"].mean()

print("\nMonthly Average Temperature:")
print(monthly_temp.round(2))

# Create temperature trend chart
plt.figure(figsize=(12, 6))

plt.plot(
    monthly_temp.index,
    monthly_temp.values,
    marker="o"
)

plt.title("Monthly Average Temperature Trends")
plt.xlabel("Month")
plt.ylabel("Temperature (°C)")
plt.xticks(range(1, 13))
plt.grid(True)

plt.tight_layout()

# Automatically save chart
plt.savefig(
    "Data/Processed/Charts/monthly_temperature.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()
plt.close()

print("\nChart saved successfully!")
print("\nMONTHLY TEMPERATURE ANALYSIS COMPLETED!")








# ============================================================
# STEP 6: MONTHLY RAINFALL ANALYSIS
# ============================================================

print("\n")
print("=" * 70)
print("             MONTHLY RAINFALL ANALYSIS")
print("=" * 70)

# Calculate monthly average rainfall
monthly_rainfall = historical.groupby(
    "month"
)["precipitation (mm)"].mean()

print("\nMonthly Average Rainfall:")
print(monthly_rainfall.round(2))

# Create rainfall chart
plt.figure(figsize=(12, 6))

plt.bar(
    monthly_rainfall.index,
    monthly_rainfall.values
)

plt.title("Monthly Average Rainfall Trends")
plt.xlabel("Month")
plt.ylabel("Rainfall (mm)")
plt.xticks(range(1, 13))
plt.grid(axis="y")

plt.tight_layout()

# Save chart automatically
plt.savefig(
    "Data/Processed/Charts/monthly_rainfall.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()
plt.close()

print("\nRainfall chart saved successfully!")
print("\nMONTHLY RAINFALL ANALYSIS COMPLETED!")








# ============================================================
# STEP 7: MONTHLY HUMIDITY ANALYSIS
# ============================================================

print("\n")
print("=" * 70)
print("             MONTHLY HUMIDITY ANALYSIS")
print("=" * 70)

# Calculate monthly average humidity
monthly_humidity = historical.groupby(
    "month"
)["relative_humidity_2m (%)"].mean()

print("\nMonthly Average Humidity:")
print(monthly_humidity.round(2))

# Create humidity chart
plt.figure(figsize=(12, 6))

plt.plot(
    monthly_humidity.index,
    monthly_humidity.values,
    marker="o"
)

plt.title("Monthly Average Relative Humidity")
plt.xlabel("Month")
plt.ylabel("Humidity (%)")
plt.xticks(range(1, 13))
plt.grid(True)

plt.tight_layout()

# Save chart automatically
plt.savefig(
    "Data/Processed/Charts/monthly_humidity.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()
plt.close()

print("\nHumidity chart saved successfully!")
print("\nMONTHLY HUMIDITY ANALYSIS COMPLETED!")






# ============================================================
# STEP 8: MONTHLY WIND SPEED ANALYSIS
# ============================================================

print("\n")
print("=" * 70)
print("             MONTHLY WIND SPEED ANALYSIS")
print("=" * 70)

# Calculate monthly average wind speed
monthly_wind = historical.groupby(
    "month"
)["wind_speed_10m (km/h)"].mean()

print("\nMonthly Average Wind Speed:")
print(monthly_wind.round(2))

# Create wind speed chart
plt.figure(figsize=(12, 6))

plt.plot(
    monthly_wind.index,
    monthly_wind.values,
    marker="o"
)

plt.title("Monthly Average Wind Speed Trends")
plt.xlabel("Month")
plt.ylabel("Wind Speed (km/h)")
plt.xticks(range(1, 13))
plt.grid(True)

plt.tight_layout()

# Save chart automatically
plt.savefig(
    "Data/Processed/Charts/monthly_wind_speed.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()
plt.close()

print("\nWind speed chart saved successfully!")
print("\nMONTHLY WIND SPEED ANALYSIS COMPLETED!")







# ============================================================
# STEP 9: AIR QUALITY ANALYSIS
# ============================================================

print("\n")
print("=" * 70)
print("                 AIR QUALITY ANALYSIS")
print("=" * 70)

os.makedirs("Data/Processed/Charts", exist_ok=True)

# Automatically identify column names
pm25_col = next(c for c in air_quality.columns if c.startswith("pm2_5"))
pm10_col = next(c for c in air_quality.columns if c.startswith("pm10"))

# CHART 1: PM2.5 AND PM10

plt.figure(figsize=(12, 6))

plt.plot(air_quality["time"], air_quality[pm25_col], label="PM2.5")
plt.plot(air_quality["time"], air_quality[pm10_col], label="PM10")

plt.title("Particulate Matter Trends")
plt.xlabel("Date")
plt.ylabel("Concentration (µg/m³)")
plt.legend()
plt.grid(True)
plt.xticks(rotation=45)
plt.tight_layout()

plt.savefig("Data/Processed/Charts/particulate_matter.png", dpi=300)
plt.show()
plt.close()

print("Particulate matter chart saved!")

# CHART 2: OTHER AIR POLLUTANTS

pollutants = [
    "carbon_monoxide",
    "nitrogen_dioxide",
    "sulphur_dioxide",
    "ozone"
]

plt.figure(figsize=(12, 6))

for prefix in pollutants:
    col = next(c for c in air_quality.columns if c.startswith(prefix))
    plt.plot(air_quality["time"], air_quality[col], label=prefix)

plt.title("Air Pollutant Trends")
plt.xlabel("Date")
plt.ylabel("Concentration (µg/m³)")
plt.legend()
plt.grid(True)
plt.xticks(rotation=45)
plt.tight_layout()

plt.savefig("Data/Processed/Charts/other_air_pollutants.png", dpi=300)
plt.show()
plt.close()

print("Other pollutant chart saved!")
print("\nAIR QUALITY ANALYSIS COMPLETED!")