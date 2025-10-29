import random
import string
import os

def generate_random_verilog_filename():
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    filename = f"{random_string}.v"
    return filename

# Generate a random filename
random_filename = generate_random_verilog_filename()
print(random_filename)