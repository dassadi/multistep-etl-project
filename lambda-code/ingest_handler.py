import json

def ingest(event, context):
    print("Ingest Lambda triggered:", event)

    sources = [
        {"id": 1, "name": "raw_records", "status": "INGESTED"},
        {"id": 2, "name": "raw_records_2", "status": "INGESTED"}
    ]

    response =  {"status": "INGESTED",
            "sources": sources}

    return response