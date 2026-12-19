# ============================================================
# PROJECT: LIVE CLIMATE IMPACT & ENVIRONMENTAL INTELLIGENCE
# MODULE: DATA INSPECTION
# AUTHOR: JASWANTH GOUD
# TECHNOLOGY: PYTHON, PANDAS, NUMPY, API, POWER BI
# ============================================================

import pandas as pd
import numpy as np
import requests
import matplotlib.pyplot as plt

print("=" * 65)
print(" LIVE CLIMATE IMPACT & ENVIRONMENTAL INTELLIGENCE DASHBOARD")
print("=" * 65)

print("\nProject Status: INITIALIZATION SUCCESSFUL")
print("Python: Ready")
print("Pandas: Ready")
print("NumPy: Ready")
print("Requests: Ready")
print("Matplotlib: Ready")

print("\nAll libraries imported successfully!")
print("Ready for climate data analysis.")

print("=" * 65)







# ============================================================
# LIVE CLIMATE IMPACT & ENVIRONMENTAL INTELLIGENCE DASHBOARD
# MODULE 01: DATA INSPECTION
# ============================================================

import pandas as pd
import os

print("=" * 70)
print("   LIVE CLIMATE IMPACT & ENVIRONMENTAL INTELLIGENCE DASHBOARD")
print("                    DATASET INSPECTION")
print("=" * 70)

# Dataset folder
data_path = "Data/Raw"

# Function to load Open-Meteo CSV files
def load_dataset(filename):
    file_path = os.path.join(data_path, filename)

    return pd.read_csv(
        file_path,
        skiprows=3,
        engine="python",
        on_bad_lines="warn"
    )

# Load datasets
historical = load_dataset("historical_weather.csv")
forecast = load_dataset("weather_forecast.csv")
air_quality = load_dataset("air_quality_data.csv")

# Display dataset information
datasets = {
    "Historical Weather": historical,
    "Weather Forecast": forecast,
    "Air Quality": air_quality
}

for name, df in datasets.items():
    print(f"\n{name}")
    print("-" * 50)
    print("Rows:", df.shape[0])
    print("Columns:", df.shape[1])
    print("Column Names:")
    print(df.columns.tolist())

print("\n" + "=" * 70)
print("DATASET INSPECTION COMPLETED!")
print("=" * 70)








# ============================================================
# MODULE 02: DATA QUALITY ANALYSIS
# ============================================================

print("\n")
print("=" * 70)
print("                 DATA QUALITY ANALYSIS")
print("=" * 70)

for name, df in datasets.items():

    print(f"\nDATASET: {name}")
    print("-" * 50)

    # Missing values
    print("\nMissing Values:")
    print(df.isnull().sum())

    # Duplicate records
    print("\nDuplicate Records:")
    print(df.duplicated().sum())

    # Data types
    print("\nColumn Data Types:")
    print(df.dtypes)

    # Dataset information
    print("\nDataset Information:")
    print("Total Rows:", df.shape[0])
    print("Total Columns:", df.shape[1])

print("\n" + "=" * 70)
print("             DATA QUALITY CHECK COMPLETED")
print("=" * 70)









# ============================================================
# MODULE 03: DATA CLEANING
# ============================================================

print("\n")
print("=" * 70)
print("                 DATA CLEANING")
print("=" * 70)

# Convert time columns into datetime
for name, df in datasets.items():

    df["time"] = pd.to_datetime(df["time"])

    print(f"\n{name}")
    print("Time column converted successfully!")
    print("Data type:", df["time"].dtype)

print("\nDATA CLEANING COMPLETED!")
print("=" * 70)

