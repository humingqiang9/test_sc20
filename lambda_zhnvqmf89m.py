def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event dict that contains data for the event that triggered the function
    context (object): The context object that provides information about the Lambda invocation, function, and runtime environment
    
    Returns:
    dict: A dictionary containing the success message
    """
    # Create the response
    response = {
        'statusCode': 200,
        'body': {
            'message': 'Success! The Lambda function executed successfully.',
            'status': 'success'
        }
    }
    
    return response


# Example usage for testing (optional)
if __name__ == "__main__":
    # Simulate a Lambda invocation
    test_event = {}
    test_context = type('Context', (object,), {
        'function_name': 'test_lambda',
        'function_version': '$LATEST',
        'invoked_function_arn': 'arn:aws:lambda:us-east-1:123456789012:function:test_lambda',
        'memory_limit_in_mb': '128',
        'aws_request_id': 'c6af9ac6-7b61-11e6-9a41-93e812345678',
        'log_group_name': '/aws/lambda/test_lambda',
        'log_stream_name': '2016/11/14/[$LATEST]f2d4b11234567890abcdef1234567890',
    })()
    
    result = lambda_handler(test_event, test_context)
    print(result)