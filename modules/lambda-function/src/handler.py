"""Minimal lab Lambda: returns runtime metadata (no extra AWS API permissions)."""

import json


def handler(event, context):
    return {
        "statusCode": 200,
        "body": json.dumps(
            {
                "message": "devops-lab-opentofu lambda",
                "function_name": context.function_name,
                "request_id": context.aws_request_id,
                "event_keys": list(event.keys()) if isinstance(event, dict) else [],
            }
        ),
    }