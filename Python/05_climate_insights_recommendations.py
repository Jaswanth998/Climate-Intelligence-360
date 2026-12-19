# ============================================================
# LIVE CLIMATE IMPACT & ENVIRONMENTAL INTELLIGENCE DASHBOARD
# MODULE 07: CLIMATE INSIGHTS & BUSINESS RECOMMENDATIONS
# ============================================================

import pandas as pd
import os

print("\n")
print("=" * 75)
print("       LIVE CLIMATE IMPACT & ENVIRONMENTAL INTELLIGENCE DASHBOARD")
print("=" * 75)
print("             MODULE 07: CLIMATE INSIGHTS & RECOMMENDATIONS")
print("=" * 75)

# ============================================================
# STEP 1: LOAD HISTORICAL DATA
# ============================================================

historical = pd.read_csv(
    "Data/Raw/historical_weather.csv",
    skiprows=3
)

historical["time"] = pd.to_datetime(historical["time"])

historical["month"] = historical["time"].dt.month
historical["year"] = historical["time"].dt.year

print("\nHISTORICAL DATA LOADED SUCCESSFULLY!")
print("Total Records:", len(historical))

# ============================================================
# STEP 2: MONTHLY CLIMATE SUMMARY
# ============================================================

monthly_summary = historical.groupby("month").agg(
    Average_Temperature=("temperature_2m (°C)", "mean"),
    Average_Rainfall=("precipitation (mm)", "mean"),
    Average_Humidity=("relative_humidity_2m (%)", "mean"),
    Average_Wind_Speed=("wind_speed_10m (km/h)", "mean")
).round(2)

print("\nMONTHLY CLIMATE SUMMARY")
print("-" * 75)
print(monthly_summary)

# ============================================================
# STEP 3: IDENTIFY CLIMATE PATTERNS
# ============================================================

hottest_month = monthly_summary["Average_Temperature"].idxmax()
coolest_month = monthly_summary["Average_Temperature"].idxmin()

wettest_month = monthly_summary["Average_Rainfall"].idxmax()
driest_month = monthly_summary["Average_Rainfall"].idxmin()

most_humid_month = monthly_summary["Average_Humidity"].idxmax()
windiest_month = monthly_summary["Average_Wind_Speed"].idxmax()

month_names = {
    1: "January", 2: "February", 3: "March",
    4: "April", 5: "May", 6: "June",
    7: "July", 8: "August", 9: "September",
    10: "October", 11: "November", 12: "December"
}

print("\nKEY CLIMATE INSIGHTS")
print("-" * 75)

print(
    f"Hottest Month: {month_names[hottest_month]} "
    f"({monthly_summary.loc[hottest_month, 'Average_Temperature']:.2f} °C)"
)

print(
    f"Coolest Month: {month_names[coolest_month]} "
    f"({monthly_summary.loc[coolest_month, 'Average_Temperature']:.2f} °C)"
)

print(
    f"Wettest Month: {month_names[wettest_month]} "
    f"({monthly_summary.loc[wettest_month, 'Average_Rainfall']:.2f} mm/hour)"
)

print(
    f"Driest Month: {month_names[driest_month]}"
)

print(
    f"Most Humid Month: {month_names[most_humid_month]}"
)

print(
    f"Windiest Month: {month_names[windiest_month]}"
)

# ============================================================
# STEP 4: BUSINESS RECOMMENDATIONS
# ============================================================

print("\nBUSINESS RECOMMENDATIONS")
print("-" * 75)

print("1. HEAT MANAGEMENT")
print(
    f"   Review heat preparedness during {month_names[hottest_month]}."
)

print("\n2. RAINFALL MANAGEMENT")
print(
    f"   Review drainage and rain preparedness during {month_names[wettest_month]}."
)

print("\n3. HUMIDITY MANAGEMENT")
print(
    f"   Consider humidity-related comfort measures during "
    f"{month_names[most_humid_month]}."
)

print("\n4. WIND MANAGEMENT")
print(
    f"   Review outdoor activity and infrastructure precautions during "
    f"{month_names[windiest_month]}."
)

# ============================================================
# STEP 5: SAVE ANALYSIS OUTPUTS
# ============================================================

output_path = "Data/Processed"

os.makedirs(output_path, exist_ok=True)

monthly_summary.to_csv(
    os.path.join(output_path, "monthly_climate_summary.csv")
)

insights = pd.DataFrame({
    "Climate Indicator": [
        "Hottest Month",
        "Coolest Month",
        "Wettest Month",
        "Driest Month",
        "Most Humid Month",
        "Windiest Month"
    ],
    "Result": [
        month_names[hottest_month],
        month_names[coolest_month],
        month_names[wettest_month],
        month_names[driest_month],
        month_names[most_humid_month],
        month_names[windiest_month]
    ]
})

insights.to_csv(
    os.path.join(output_path, "climate_insights.csv"),
    index=False
)

print("\nOUTPUT FILES SAVED SUCCESSFULLY!")
print("1. Data/Processed/monthly_climate_summary.csv")
print("2. Data/Processed/climate_insights.csv")

print("\n" + "=" * 75)
print("       MODULE 07: CLIMATE INSIGHTS COMPLETED!")
print("=" * 75)