
from datetime import datetime
from airflow.sdk import dag, task

@dag(
    dag_id="hello_dag",
    start_date=datetime(2026, 12, 1),
    schedule=None,
    catchup=False
)
def hello_dag():

    @task
    def say_hello():
        print("Hello Bhawani! My first DAG is running successfully.")

    say_hello()

hello_dag()
