#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into a MongoDB collection.
This script connects to a MongoDB instance, creates a sample document, and inserts it.
"""

import pymongo
import random
import string
from datetime import datetime


def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"


def insert_document():
    """
    Connect to MongoDB and insert a sample document.
    Note: This example assumes MongoDB is running locally on default port 27017.
    For production use, you should use proper connection strings and environment variables.
    """
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = pymongo.MongoClient("mongodb://localhost:27017/", serverSelectionTimeoutMS=5000)
        
        # Test the connection
        client.admin.command('ping')
        print("Connected to MongoDB successfully!")
        
        # Create/access database and collection
        db = client['sample_database']
        collection = db['sample_collection']
        
        # Create a sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "registration_date": datetime.now(),
            "active": True,
            "interests": ["technology", "programming", "mongodb"]
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Verified document: {inserted_doc}")
        
        # Close the connection
        client.close()
        print("Connection closed.")
        
        return result.inserted_id
        
    except pymongo.errors.ServerSelectionTimeoutError:
        print("Error: Could not connect to MongoDB server. Please ensure MongoDB is running.")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None


def save_script_to_random_file():
    """Save this script to a randomly named .py file."""
    # Get the content of this script
    script_content = '''#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into a MongoDB collection.
This script connects to a MongoDB instance, creates a sample document, and inserts it.
"""

import pymongo
import random
import string
from datetime import datetime


def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"


def insert_document():
    """
    Connect to MongoDB and insert a sample document.
    Note: This example assumes MongoDB is running locally on default port 27017.
    For production use, you should use proper connection strings and environment variables.
    """
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = pymongo.MongoClient("mongodb://localhost:27017/", serverSelectionTimeoutMS=5000)
        
        # Test the connection
        client.admin.command('ping')
        print("Connected to MongoDB successfully!")
        
        # Create/access database and collection
        db = client['sample_database']
        collection = db['sample_collection']
        
        # Create a sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "registration_date": datetime.now(),
            "active": True,
            "interests": ["technology", "programming", "mongodb"]
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Verified document: {inserted_doc}")
        
        # Close the connection
        client.close()
        print("Connection closed.")
        
        return result.inserted_id
        
    except pymongo.errors.ServerSelectionTimeoutError:
        print("Error: Could not connect to MongoDB server. Please ensure MongoDB is running.")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None


def main():
    print("Inserting document using PyMongo...")
    document_id = insert_document()
    if document_id:
        print(f"Successfully inserted document with ID: {document_id}")
    else:
        print("Failed to insert document.")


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
    print("Inserting document using PyMongo...")
    document_id = insert_document()
    if document_id:
        print(f"Successfully inserted document with ID: {document_id}")
    else:
        print("Failed to insert document.")
    
    # Save this script to a randomly named file
    random_file = save_script_to_random_file()
    print(f"Complete! Script saved as: {random_file}")


if __name__ == "__main__":
    main()