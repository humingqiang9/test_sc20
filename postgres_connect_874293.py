#!/usr/bin/env python3
"""
PostgreSQL Connection Script using psycopg2
This script demonstrates how to connect to a PostgreSQL database using psycopg2.
"""

import psycopg2
from psycopg2 import sql
import os
from typing import Optional


def connect_to_postgres(
    host: str = "localhost",
    database: str = "postgres",
    user: str = "postgres",
    password: str = "password",
    port: int = 5432
) -> Optional[psycopg2.extensions.connection]:
    """
    Connect to PostgreSQL database
    
    Args:
        host: Database host
        database: Database name
        user: Database user
        password: Database password
        port: Database port
    
    Returns:
        Connection object if successful, None otherwise
    """
    try:
        # Establish connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None


def execute_query(connection: psycopg2.extensions.connection, query: str):
    """
    Execute a query on the provided connection
    
    Args:
        connection: Active PostgreSQL connection
        query: SQL query to execute
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        # If it's a SELECT query, fetch results
        if query.strip().upper().startswith("SELECT"):
            results = cursor.fetchall()
            for row in results:
                print(row)
        
        connection.commit()
        cursor.close()
        
    except psycopg2.Error as e:
        print(f"Error executing query: {e}")
        connection.rollback()


def main():
    """Main function to demonstrate PostgreSQL connection"""
    print("PostgreSQL Connection Example")
    print("-" * 30)
    
    # Get database credentials from environment variables if available
    db_host = os.getenv("DB_HOST", "localhost")
    db_name = os.getenv("DB_NAME", "postgres")
    db_user = os.getenv("DB_USER", "postgres")
    db_pass = os.getenv("DB_PASS", "password")
    db_port = int(os.getenv("DB_PORT", "5432"))
    
    # Connect to PostgreSQL
    conn = connect_to_postgres(
        host=db_host,
        database=db_name,
        user=db_user,
        password=db_pass,
        port=db_port
    )
    
    if conn:
        # Example: Create a test table
        create_table_query = """
        CREATE TABLE IF NOT EXISTS test_table (
            id SERIAL PRIMARY KEY,
            name VARCHAR(100) NOT NULL,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        );
        """
        
        execute_query(conn, create_table_query)
        
        # Example: Insert some data
        insert_query = """
        INSERT INTO test_table (name) VALUES 
        ('Test Entry 1'),
        ('Test Entry 2'),
        ('Test Entry 3')
        ON CONFLICT DO NOTHING;
        """
        
        execute_query(conn, insert_query)
        
        # Example: Select data
        select_query = "SELECT * FROM test_table;"
        print("\nData from test_table:")
        execute_query(conn, select_query)
        
        # Close the connection
        conn.close()
        print("\nConnection closed.")


if __name__ == "__main__":
    main()