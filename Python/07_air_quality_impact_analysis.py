# ============================================================
# LIVE CLIMATE IMPACT & ENVIRONMENTAL INTELLIGENCE DASHBOARD
# MODULE 09: AIR QUALITY IMPACT ANALYSIS
# ============================================================

import pandas as pd
import matplotlib.pyplot as plt
import os
import csv

print("\n" + "=" * 75)
print("   LIVE CLIMATE IMPACT & ENVIRONMENTAL INTELLIGENCE DASHBOARD")
print("                 MODULE 09: AIR QUALITY IMPACT ANALYSIS")
print("=" * 75)


# ============================================================
# STEP 1: LOAD AIR QUALITY DATA
# ============================================================

file_path = "Data/Raw/air_quality_data.csv"

header_row = None

with open(file_path, "r", encoding="utf-8-sig", newline="") as file:
    reader = csv.reader(file)

    for index, row in enumerate(reader):
        if row and row[0].strip().lower() == "time":
            header_row = index
            break

if header_row is None:
    raise ValueError("Air quality CSV header not found!")

air_quality = pd.read_csv(file_path, skiprows=header_row)

air_quality.columns = air_quality.columns.str.strip()
air_quality["time"] = pd.to_datetime(air_quality["time"])

print("\nAIR QUALITY DATA LOADED SUCCESSFULLY!")
print("Total Records:", len(air_quality))
print("Columns:", air_quality.columns.tolist())


# ============================================================
# STEP 2: IDENTIFY POLLUTANT COLUMNS
# ============================================================

pollutants = [
    "pm2_5",
    "pm10",
    "nitrogen_dioxide",
    "sulphur_dioxide",
    "ozone"
]

pollutant_columns = {}

for pollutant in pollutants:
    matches = [
        col for col in air_quality.columns
        if col.lower().startswith(pollutant)
    ]

    if matches:
        pollutant_columns[pollutant] = matches[0]

print("\nPOLLUTANT COLUMNS IDENTIFIED:")
print(pollutant_columns)

if not pollutant_columns:
    raise ValueError("No pollutant columns found!")


# ============================================================
# STEP 3: POLLUTANT STATISTICAL SUMMARY
# ============================================================

print("\nPOLLUTANT STATISTICAL SUMMARY")

for name, column in pollutant_columns.items():

    print(f"\n{name.upper()}")

    print("Average:",
          round(air_quality[column].mean(), 2))

    print("Maximum:",
          round(air_quality[column].max(), 2))

    print("Minimum:",
          round(air_quality[column].min(), 2))


# ============================================================
# STEP 4: DAILY POLLUTION ANALYSIS
# ============================================================

air_quality["date"] = air_quality["time"].dt.date

daily_pollution = air_quality.groupby("date")[
    list(pollutant_columns.values())
].mean().round(2)

daily_pollution.columns = list(pollutant_columns.keys())

print("\nDAILY POLLUTION SUMMARY")
print(daily_pollution)


# ============================================================
# STEP 5: SAVE PROCESSED DATA
# ============================================================

os.makedirs("Data/Processed/Charts", exist_ok=True)

daily_pollution.to_csv(
    "Data/Processed/daily_air_quality_summary.csv"
)

print("\nDaily air quality data saved successfully!")


# ============================================================
# STEP 6: PM2.5 AND PM10 TREND CHART
# ============================================================

plt.figure(figsize=(12, 6))

for pollutant in ["pm2_5", "pm10"]:

    if pollutant in pollutant_columns:

        column = pollutant_columns[pollutant]

        plt.plot(
            air_quality["time"],
            air_quality[column],
            label=pollutant.upper()
        )

plt.title("Particulate Matter Pollution Trends")
plt.xlabel("Date and Time")
plt.ylabel("Concentration (µg/m³)")
plt.legend()
plt.grid(True)
plt.xticks(rotation=45)
plt.tight_layout()

plt.savefig(
    "Data/Processed/Charts/particulate_matter_trends.png",
    dpi=300
)

plt.close()


# ============================================================
# STEP 7: OTHER POLLUTANT ANALYSIS
# ============================================================

other_pollutants = [
    name for name in pollutant_columns
    if name not in ["pm2_5", "pm10"]
]

if other_pollutants:

    plt.figure(figsize=(12, 6))

    for pollutant in other_pollutants:

        column = pollutant_columns[pollutant]

        plt.plot(
            air_quality["time"],
            air_quality[column],
            label=pollutant.upper()
        )

    plt.title("Other Air Pollutant Trends")
    plt.xlabel("Date and Time")
    plt.ylabel("Concentration (µg/m³)")
    plt.legend()
    plt.grid(True)
    plt.xticks(rotation=45)
    plt.tight_layout()

    plt.savefig(
        "Data/Processed/Charts/other_pollutant_trends.png",
        dpi=300
    )

    plt.close()


# ============================================================
# MODULE 09 COMPLETED
# ============================================================

print("\nOUTPUT FILES SAVED SUCCESSFULLY!")

print("1. Data/Processed/daily_air_quality_summary.csv")
print("2. Data/Processed/Charts/particulate_matter_trends.png")
print("3. Data/Processed/Charts/other_pollutant_trends.png")

print("\n" + "=" * 75)
print("       MODULE 09: AIR QUALITY IMPACT ANALYSIS COMPLETED!")
print("=" * 75)