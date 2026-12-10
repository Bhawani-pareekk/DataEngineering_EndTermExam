from datetime import datetime
import pendulum

from airflow import DAG
from airflow.operators.bash import BashOperator
from airflow.operators.python import BranchPythonOperator, PythonOperator

IST = pendulum.timezone("Asia/Kolkata")


def check_visits(**context):
    data = {"member": "Neel", "visits": 6}
    context["ti"].xcom_push(key="visit_info", value=data)
    return data


def decide_branch(**context):
    info = context["ti"].xcom_pull(task_ids="check_visits", key="visit_info")
    visits = info["visits"]
    if visits < 8:
        return "send_reminder"
    return "send_thanks"


def update_dashboard(**context):
    info = context["ti"].xcom_pull(task_ids="check_visits", key="visit_info")
    print(f"Updating dashboard for {info['member']} (visits={info['visits']}).")


with DAG(
    dag_id="gym_reminder",
    start_date=datetime(2026, 1, 5, 8, 0, tzinfo=IST),
    schedule="0 8 * * 1",  # Every Monday at 08:00 Asia/Kolkata
    catchup=False,
    tags=["gym", "branching"],
) as dag:
    check_visits_task = PythonOperator(
        task_id="check_visits",
        python_callable=check_visits,
    )

    decide_branch_task = BranchPythonOperator(
        task_id="decide_branch",
        python_callable=decide_branch,
    )

    send_reminder_task = BashOperator(
        task_id="send_reminder",
        bash_command='echo "Reminder: Neel has only 6 gym visits this cycle. Time to hit the gym!"',
    )

    send_thanks_task = BashOperator(
        task_id="send_thanks",
        bash_command='echo "Thanks: Neel has 8 or more gym visits. Keep up the great streak!"',
    )

    update_dashboard_task = PythonOperator(
        task_id="update_dashboard",
        python_callable=update_dashboard,
        trigger_rule="none_failed_min_one_success",
    )

    check_visits_task >> decide_branch_task
    decide_branch_task >> [send_reminder_task, send_thanks_task]
    [send_reminder_task, send_thanks_task] >> update_dashboard_task


    
    # Skipped task for this data: send_thanks is skipped because visits is 6 (not >= 8).
    # Why update_dashboard Needs a Special Trigger Rule
     # Default behavior (all_success): By default in Airflow, a downstream task only runs if all
     #  upstream parent tasks succeed. When BranchPythonOperator picks one branch, the unselected 
     # branch (send_thanks) is marked skipped. Under all_success, Airflow sees a skipped parent and
     #  skips update_dashboard too.

