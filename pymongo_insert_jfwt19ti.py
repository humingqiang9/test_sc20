#!/usr/bin/env python3
"""
Python script using PyMongo to insert a document into MongoDB
"""

from pymongo import MongoClient
import datetime

def insert_document():
    # Connect to MongoDB (assuming default localhost:27017)
    try:
        client = MongoClient('mongodb://localhost:27017/')
        
        # Access database
        db = client['test_database']
        
        # Access collection
        collection = db['test_collection']
        
        # Create a document to insert
        document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "created_at": datetime.datetime.utcnow(),
            "random_id": "doc_" + str(hash(datetime.datetime.utcnow()))[-8:]
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the document was inserted
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
    except Exception as e:
        print(f"An error occurred: {e}")
    finally:
        # Close the connection
        client.close()
        print("Connection closed.")

if __name__ == "__main__":
    insert_document()