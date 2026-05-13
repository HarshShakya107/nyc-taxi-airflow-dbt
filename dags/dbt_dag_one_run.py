from airflow.sdk import dag      
from pendulum import datetime
from airflow.timetables.trigger import CronTriggerTimetable
from airflow.operators.bash import BashOperator
@dag(
    dag_id="dbt_dag",
    start_date=datetime(year=2026, month=4, day=8, tz="UTC"),
    schedule=CronTriggerTimetable(cron="0 16 1 * *", timezone="UTC"),
    end_date=datetime(year=2027, month=1, day=1, tz="UTC"),
    is_paused_upon_creation=False,
)
def dbt_dag():

    dbt_run = BashOperator(
        task_id="dbt_run",
        bash_command="cd /opt/airflow/nyc_taxi_trip_with_airflow && dbt run ",
    )
    dbt_run

nyc_taxi_dag = dbt_dag()  