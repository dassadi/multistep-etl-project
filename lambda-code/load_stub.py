def load(event, context):
    print("Load Lambda input:", event)
    return {"status": "LOADED", "rows_written": 100}