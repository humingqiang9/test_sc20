import redis
import random
import string

# Connect to Redis (assumes Redis is running on localhost:6379)
r = redis.Redis(host='localhost', port=6379, db=0)

# Generate a random key and value
random_key = 'key_' + ''.join(random.choices(string.ascii_letters + string.digits, k=10))
random_value = 'value_' + ''.join(random.choices(string.ascii_letters + string.digits, k=15))

# Set the key-value pair in Redis
r.set(random_key, random_value)

print(f"Set key: {random_key} with value: {random_value}")

# Verify the value was set
retrieved_value = r.get(random_key)
print(f"Retrieved value: {retrieved_value.decode('utf-8')}")