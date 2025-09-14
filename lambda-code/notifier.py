import boto3
import os

sns = boto3.client("sns")

def notify(event, context):
    topic_arn = os.environ.get("SNS_TOPIC_ARN")
    message = f"ETL job completed with status: {event.get('status')}"
    print(message)
    if topic_arn:
        sns.publish(TopicArn=topic_arn, Message=message)
    return {"status": "NOTIFIED"}