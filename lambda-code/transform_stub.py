def transform(event, context):
    print("Transform Lambda input:", event)
    transformed = {"status": "TRANSFORMED", "data": event.get("data", "").upper()}
    return transformed