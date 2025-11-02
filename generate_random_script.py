import random
import string
import os
import shutil

# Read the original script content
with open('/workspace/pymongo_script.py', 'r') as f:
    script_content = f.read()

# Generate a random filename with .py extension
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
random_filepath = f'/workspace/{random_filename}'

# Write the content to the new random filename
with open(random_filepath, 'w') as f:
    f.write(script_content)

print(f"PyMongo script saved to: {random_filepath}")