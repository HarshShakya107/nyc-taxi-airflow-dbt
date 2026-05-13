# 🚕 NYC Taxi Trip Analytics — dbt + Airflow Pipeline

A production-grade data engineering pipeline that processes New York City taxi trip data across multiple vehicle types (Yellow, Green, FHV, FHVHV) using **dbt** for data transformation and **Apache Airflow** for orchestration, containerized with **Docker**.

---

## 📁 Project Structure

```
AIRFLOW/
├── config/
├── dags/
│   └── dbt_dag_one_run.py          # Airflow DAG — triggers dbt run monthly
├── logs/
├── plugins/
├── nyc_taxi_trip_with_airflow/     # dbt Project Root
│   ├── analyses/
│   ├── dbt_packages/
│   ├── logs/
│   ├── macros/                     # Reusable Jinja2 SQL macros
│   │   ├── add_col_value.sql
│   │   ├── agg.sql
│   │   ├── avge.sql
│   │   ├── count.sql
│   │   ├── diff.sql
│   │   ├── multi_agg_report.sql
│   │   ├── not_null.sql
│   │   ├── performance.sql
│   │   ├── performance_py.sql
│   │   ├── previous.sql
│   │   ├── previous_diff.sql
│   │   ├── ranking.sql
│   │   ├── real_value.sql
│   │   └── schema_generation.sql
│   ├── models/
│   │   ├── bronze/                 # Raw ingestion layer
│   │   ├── silver/                 # Cleaned & combined layer
│   │   └── gold/                   # Analytics & reporting layer
│   ├── seeds/
│   ├── snapshots/
│   ├── tests/
│   ├── dbt_project.yml
│   ├── packages.yml
│   ├── package-lock.yml
│   ├── profiles.yml
│   └── README.md
├── .env
├── .gitignore
├── .python-version
├── docker-compose.yaml
├── Dockerfile
├── main.py
├── pyproject.toml
└── uv.lock
```

---

## 🏗️ Data Architecture — Medallion Layers

### 🥉 Bronze Layer — Raw Ingestion
Stores raw, unmodified data as-is from source systems.

| Model | Description |
|---|---|
| `raw_yellow_tripdata` | NYC Yellow Cab raw trip records |
| `raw_green_tripdata` | NYC Green Cab raw trip records |
| `raw_fhv_tripdata` | For-Hire Vehicle raw trip records |
| `raw_fhvhv_tripdata` | High-Volume For-Hire Vehicle raw records |
| `raw_taxi_zone_lookup` | Taxi zone reference data |
| `null_values_monitoring_yellow_tripdata` | Null value audit for yellow trip data |

---

### 🥈 Silver Layer — Cleaned & Unified
Applies data quality checks, type casting, and combines datasets.

| Model | Description |
|---|---|
| `clean_yellow_tripdata` | Cleaned yellow cab records |
| `clean_green_tripdata` | Cleaned green cab records |
| `clean_fhv_tripdata` | Cleaned FHV records |
| `clean_fhvhv_tripdata` | Cleaned FHVHV records |
| `clean_raw_taxi_zone_lookup` | Cleaned zone reference table |
| `combined_tripdata` | All vehicle types unified into one dataset |

---

### 🥇 Gold Layer — Analytics & Reporting
Business-ready models for dashboards, reporting, and analysis.

**Fact Tables**
- `fact_combined_tripdata` — Central fact table (all trip types)
- `fact_fhv_tripdata` — FHV-specific fact table
- `fact_fhvhv_tripdata` — FHVHV-specific fact table

**Dimension Tables**
- `dim_location` — Pickup/dropoff location dimensions
- `dim_vendor` — Vendor reference
- `dim_payment` — Payment type reference
- `dim_rate_code` — Rate code reference

**Aggregated Reports**
- `combined_trip_by_month_year` — Monthly trip volume trends
- `combined_trip_by_vendor` — Trip breakdown by vendor
- `combined_trip_by_payment` — Trip breakdown by payment type
- `combined_trip_by_rate_code` — Trip breakdown by rate code
- `combined_trip_by_loacation` — Trip aggregations by location
- `combined_trip_passenger_count_by_l...` — Passenger count by location

**Performance & Ranking Models**
- `combined_performance` — Performance vs. average analysis
- `combined_ranking` — Ranked trip metrics
- `combined_passenger_by_location` — Passenger distribution by zone

**Vehicle-Specific Reports**
- `fhv_passenger_by_location`
- `fhv_passenger_count_by_location`
- `fhvhv_passenger_by_location`
- `fhvhv_passenger_count_by_location`
- `fhvhv_performance`

---

## ⚙️ Macros Reference

Custom Jinja2 macros stored in `macros/` for DRY SQL logic.

| Macro | Purpose |
|---|---|
| `agg(agg_type, col, alias)` | Generic aggregation (sum, avg, etc.) with rounding |
| `avge(col, alias, partition, order)` | Window-based average |
| `diff(col, alias, partition, order)` | Difference from windowed average |
| `previous(col, alias, partition, order)` | LAG value (previous period) |
| `previous_diff(col, alias, partition, order)` | Difference from previous period value |
| `performance(col, partition, order)` | Labels rows as above/below/average |
| `performance_py(col, partition, order)` | Labels rows as improved/declined/stable vs prior year |
| `ranking(column)` | RANK() over a column descending |
| `count(columns, alias)` | Multi-column COUNT generator |
| `add_col_value(column)` | Concatenates column values with `+` |
| `not_null(columns)` | Generates `IS NOT NULL` chain for multiple columns |
| `real_value(col, payment_col)` | Returns 0 for no-charge payment type (type 3), else actual value |
| `multi_agg_report(cols, alias, agg_list, table, group_by)` | UNION ALL aggregation report across multiple columns and functions |
| `generate_schema_name(custom_schema_name, node)` | Custom schema routing — uses custom schema if provided, else default |

---

## 🔄 Airflow DAG — `dbt_dag`

File: `dags/dbt_dag_one_run.py`

| Property | Value |
|---|---|
| DAG ID | `dbt_dag` |
| Schedule | `0 16 1 * *` — 1st of every month at 16:00 UTC |
| Start Date | 2026-04-08 |
| End Date | 2027-01-01 |
| Paused on Creation | No (runs immediately when deployed) |

**Task:** Executes `dbt run` inside the dbt project directory via `BashOperator`.

```python
bash_command = "cd /opt/airflow/nyc_taxi_trip_with_airflow && dbt run"
```

---

## 🐳 Docker Setup

The project runs fully containerized using Docker Compose.

```bash
# Build and start all services
docker-compose up --build -d

# Stop services
docker-compose down

# View Airflow logs
docker-compose logs -f airflow
```

Airflow UI is accessible at: `http://localhost:8080`

---

## 🚀 Getting Started

### Prerequisites
- Docker & Docker Compose
- Python 3.x (managed via `.python-version` + `uv`)

### 1. Clone the Repository
```bash
git clone <your-repo-url>
cd AIRFLOW
```

### 2. Configure Environment Variables
```bash
cp .env.example .env
# Edit .env with your database credentials and Airflow settings
```

### 3. Start the Stack
```bash
docker-compose up --build -d
```

### 4. Trigger dbt Manually (optional)
```bash
cd nyc_taxi_trip_with_airflow
dbt run          # Run all models
dbt test         # Run all tests
dbt docs serve   # Launch docs server
```

---

## 🧪 Testing

dbt tests are defined under the `tests/` directory and in `properties.yml` files within each model layer.

```bash
dbt test                          # Run all tests
dbt test --select bronze          # Test only bronze layer
dbt test --select model_name      # Test a specific model
```

---

## 📦 dbt Packages

Packages used in this project are listed in `packages.yml`. Install with:

```bash
dbt deps
```

---

## 🗂️ Seeds

Reference data (lookup tables) managed via dbt seeds are stored in `seeds/`.

```bash
dbt seed    # Load seed data into the database
```

---

## 📸 Snapshots

Slowly Changing Dimension (SCD) tracking is configured in `snapshots/`.

```bash
dbt snapshot    # Run snapshots
```

---

## 📊 dbt Docs

Generate and serve the full lineage graph and documentation:

```bash
dbt docs generate
dbt docs serve
```

---

## 🛠️ Tech Stack

| Tool | Role |
|---|---|
| **dbt** | SQL-based data transformation |
| **Apache Airflow** | Pipeline orchestration & scheduling |
| **Docker / Docker Compose** | Containerization |
| **Python (uv)** | Environment & dependency management |
| **Jinja2 (via dbt macros)** | Dynamic SQL generation |

---

## 📄 License

This project is for educational and portfolio purposes. NYC Taxi Trip data is publicly available via the [NYC Taxi & Limousine Commission (TLC)](https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page).
