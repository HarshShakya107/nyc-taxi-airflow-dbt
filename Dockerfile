FROM apache/airflow:3.1.8
RUN pip install --no-cache-dir dbt-core>=1.11.7 dbt-databricks>=1.10.9