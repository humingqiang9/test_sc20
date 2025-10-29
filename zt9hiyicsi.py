#!/usr/bin/env python3
"""
A Python script that sets a key-value pair in Redis.
"""

import redis
import sys

def set_redis_key_value(host='localhost', port=6379, db=0, key='mykey', value='myvalue'):
    """
    Connects to Redis and sets a key-value pair.
    
    Args:
        host (str): Redis server host
        port (int): Redis server port
        db (int): Redis database number
        key (str): Key to set
        value (str): Value to set
    
    Returns:
        bool: True if successful, False otherwise
    """
    try:
        # Connect to Redis
        r = redis.Redis(host=host, port=port, db=db, decode_responses=True)
        
        # Set the key-value pair
        result = r.set(key, value)
        
        if result:
            print(f"Successfully set key '{key}' with value '{value}' in Redis")
            return True
        else:
            print(f"Failed to set key '{key}' in Redis")
            return False
            
    except redis.ConnectionError:
        print(f"Error: Could not connect to Redis server at {host}:{port}")
        return False
    except Exception as e:
        print(f"Error: {e}")
        return False

if __name__ == "__main__":
    # Default values
    REDIS_HOST = 'localhost'
    REDIS_PORT = 6379
    REDIS_DB = 0
    KEY = 'new_example_key'
    VALUE = 'new_example_value'
    
    # You can modify these values or pass them as command line arguments
    if len(sys.argv) > 1:
        KEY = sys.argv[1]
    if len(sys.argv) > 2:
        VALUE = sys.argv[2]
    
    success = set_redis_key_value(
        host=REDIS_HOST,
        port=REDIS_PORT,
        db=REDIS_DB,
        key=KEY,
        value=VALUE
    )
    
    if success:
        print("Redis operation completed successfully!")
    else:
        print("Redis operation failed!")
        sys.exit(1)