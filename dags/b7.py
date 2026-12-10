from airflow.providers.standard.operators.bash import BashOperator
from airflow.providers.standard.operators.python import PythonOperator
from airflow.sdk import DAG
import pendulum

ist = pendulum.timezone("Asia/Kolkata")


def send_notification():
    print("Backup Complete")


with DAG(
    dag_id="daily_backup",
    # 11:30 PM in 24-hour cron format is hour 23, minute 30
    schedule="30 23 * * *",
    start_date=pendulum.datetime(2026, 12, 1, 23, 30, tz=ist),
    catchup=False,
) as dag:
    export_data = BashOperator(
        task_id="export_data",
        bash_command='echo "Exporting daily backup data..."',
    )

    notify = PythonOperator(
        task_id="notify",
        python_callable=send_notification,
    )

    export_data >> notify