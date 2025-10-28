def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event: The event object passed to the Lambda function
    context: The context object passed to the Lambda function
    
    Returns:
    dict: A dictionary containing the status code and success message
    """
    # Return a success message
    return {
        'statusCode': 200,
        'body': {
            'message': 'Success! The Lambda function executed successfully.',
            'status': 'OK'
        },
        'headers': {
            'Content-Type': 'application/json'
        }
    }

# Example usage (optional)
if __name__ == "__main__":
    # Simulate a Lambda call
    result = lambda_handler({}, {})
    print(result)