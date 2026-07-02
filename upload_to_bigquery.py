import os

import pandas as pd
from pandas_gbq import to_gbq


# --------------------------------------------------
# Google Cloud Configuration
# --------------------------------------------------

os.environ["GOOGLE_APPLICATION_CREDENTIALS"] = "service_account.json"

PROJECT_ID = "your_project_id"
DATASET = "weather_dataset"
TABLE = "weather_table"

CSV_FILE = "weather.csv"


# --------------------------------------------------
# Load Dataset
# --------------------------------------------------

df = pd.read_csv(CSV_FILE)

print("Dataset Preview:")
print(df.head())

print("\nDataset Information:")
print(df.info())


# --------------------------------------------------
# Upload to Google BigQuery
# --------------------------------------------------

to_gbq(
    dataframe=df,
    destination_table=f"{DATASET}.{TABLE}",
    project_id=PROJECT_ID,
    if_exists="replace"
)

print("\nWeather dataset uploaded successfully.")