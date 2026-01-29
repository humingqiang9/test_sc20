import json


def lambda_handler(event, context):
    """
    AWS Lambda function handler that returns a success message.
    
    Args:
        event: The event data passed to the Lambda function
        context: The Lambda context object
    
    Returns:
        dict: A response dictionary with status code and message
    """
    return {
        "statusCode": 200,
        "headers": {
            "Content-Type": "application/json"
        },
        "body": json.dumps({
            "message": "Success! Lambda function executed successfully.",
            "status": "success",
            "timestamp": str(__import__('datetime').datetime.utcnow())
        })
    }
