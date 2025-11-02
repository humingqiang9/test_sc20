import sqlite3
import random
import string

def create_connection(db_file):
    """Create a database connection to the SQLite database specified by db_file"""
    conn = None
    try:
        conn = sqlite3.connect(db_file)
        print(f'Successfully connected to SQLite database: {db_file}')
    except sqlite3.Error as e:
        print(f'Error connecting to database: {e}')
    return conn

def create_table(conn):
    """Create a sample table in the SQLite database"""
    try:
        cursor = conn.cursor()
        
        # Create a sample table with id, name, and email columns
        create_table_sql = """CREATE TABLE IF NOT EXISTS products (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            product_name TEXT NOT NULL,
            price REAL NOT NULL,
            quantity INTEGER DEFAULT 0,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        );
"""
        
        cursor.execute(create_table_sql)
        conn.commit()
        print('Table "products" created successfully!')
        
        # Insert some sample data
        sample_data = [
            ('Laptop', 999.99, 10),
            ('Mouse', 25.50, 50),
            ('Keyboard', 75.00, 30)
        ]
        
        cursor.executemany('INSERT INTO products (product_name, price, quantity) VALUES (?, ?, ?)', sample_data)
        conn.commit()
        print('Sample data inserted successfully!')
        
    except sqlite3.Error as e:
        print(f'Error creating table: {e}')

def main():
    # Generate a random database filename
    random_db_name = 'store_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.db'
    
    # Create a database connection
    conn = create_connection(random_db_name)
    
    if conn is not None:
        # Create table
        create_table(conn)
        
        # Close connection
        conn.close()
        print(f'Connection to {random_db_name} closed.')
    else:
        print('Error: Cannot create database connection.')

if __name__ == '__main__':
    main()
