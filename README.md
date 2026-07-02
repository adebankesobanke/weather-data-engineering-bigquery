# Weather Data Engineering with Google BigQuery

## Project Overview

This project demonstrates the design and implementation of a cloud-based data warehouse using Google BigQuery for structured weather data analysis.

The objective was to ingest a structured weather dataset from a CSV file, design an optimized warehouse schema, resolve cloud authentication challenges, and perform analytical SQL queries to support data-driven decision making.

The project simulates a real-world cloud data engineering workflow involving data ingestion, schema design, SQL analytics, and warehouse validation.

---

## Project Architecture

```
Local CSV Dataset
        │
        ▼
Python + Pandas
        │
        ▼
Google BigQuery
        │
        ▼
Data Validation
        │
        ▼
SQL Analytics
```

---

## Technologies Used

- Python
- Pandas
- Google BigQuery
- Google Cloud Platform (GCP)
- pandas-gbq
- SQL
- Git
- GitHub

---

## Dataset

The project uses a structured weather dataset containing observations such as:

- Date
- Temperature
- Humidity
- Wind Speed
- Cloud Cover

The dataset was loaded into Google BigQuery for cloud-based analysis.

---

## Project Workflow

### 1. Data Validation

- Loaded weather CSV using Pandas
- Verified dataset integrity
- Checked column names and data types
- Confirmed row counts before ingestion

---

### 2. Google BigQuery Integration

Configured Google Cloud authentication using a Service Account and uploaded the dataset into BigQuery using Python.

---

### 3. Warehouse Schema Design

Designed an optimized BigQuery schema using appropriate analytical data types.

Example:

| Column | Data Type |
|---------|-----------|
| date | DATE |
| temperature | FLOAT64 |
| humidity | INT64 |
| wind_speed | FLOAT64 |
| cloud_cover | FLOAT64 |

---

### 4. Authentication Troubleshooting

Resolved JWT authentication failures during cloud integration by:

- Regenerating service account credentials
- Updating authentication configuration
- Verifying project permissions
- Confirming successful BigQuery connectivity

---

### 5. Data Cleaning

Corrected inconsistent column names including:

- Cloud Cover → cloud_cover

Validated schema consistency after upload.

---

### 6. SQL Analysis

Performed exploratory SQL analysis including:

- Total observations
- Average temperature
- Highest temperature
- Lowest temperature
- Dataset validation queries

---

## Example SQL Queries

```sql
SELECT COUNT(*)
FROM weather_dataset.weather_table;
```

```sql
SELECT AVG(temperature)
FROM weather_dataset.weather_table;
```

```sql
SELECT MAX(temperature)
FROM weather_dataset.weather_table;
```

---

## Repository Structure

```
weather-data-engineering-bigquery/

├── README.md
├── upload_to_bigquery.py
├── schema.sql
├── sql_queries.sql
├── requirements.txt
├── weather.csv
└── screenshots/
```

---

## Skills Demonstrated

- Cloud Data Warehousing
- Google BigQuery
- Python Data Engineering
- SQL Analytics
- Data Validation
- Schema Design
- Cloud Authentication
- ETL Concepts
- Git Version Control

---

## Lessons Learned

This project strengthened my understanding of:

- Cloud-based data warehouse design
- BigQuery schema optimization
- Python-to-BigQuery integration
- Authentication and cloud configuration
- SQL-based analytical querying
- Data validation in cloud environments

---

## Future Improvements

Future enhancements include:

- Automated data ingestion pipelines
- Scheduled BigQuery jobs
- Dashboard development using Looker Studio
- Partitioned and clustered BigQuery tables
- Cloud Functions for automated uploads
- Data quality validation framework
