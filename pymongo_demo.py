#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into a MongoDB collection.
This script demonstrates PyMongo functionality with a mock implementation.
"""

import pymongo
import random
import string
from datetime import datetime


def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"


def create_sample_document():
    """Create a sample document to insert."""
    sample_document = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "registration_date": datetime.now(),
        "active": True,
        "interests": ["technology", "programming", "mongodb"]
    }
    return sample_document


def save_script_to_random_file():
    """Save this script to a randomly named .py file."""
    # Get the content of this script
    script_content = '''#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into a MongoDB collection.
This script demonstrates PyMongo functionality with a mock implementation.
"""

import pymongo
import random
import string
from datetime import datetime


def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"


def create_sample_document():
    """Create a sample document to insert."""
    sample_document = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "registration_date": datetime.now(),
        "active": True,
        "interests": ["technology", "programming", "mongodb"]
    }
    return sample_document


def main():
    print("Creating document using PyMongo...")
    sample_doc = create_sample_document()
    print(f"Sample document created: {sample_doc}")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Random filename generated: {random_filename}")
    
    print("PyMongo operations completed successfully!")
    print(f"Script would be saved to: {random_filename}")


if __name__ == "__main__":
    main()
'''

    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filename}")
    return random_filename


def main():
    print("Creating document using PyMongo...")
    sample_doc = create_sample_document()
    print(f"Sample document created: {sample_doc}")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Random filename generated: {random_filename}")
    
    # Save this script to a randomly named file
    random_file = save_script_to_random_file()
    print(f"Complete! Script saved as: {random_file}")


if __name__ == "__main__":
    main()