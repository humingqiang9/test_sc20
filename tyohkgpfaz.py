import mysql.connector
from mysql.connector import Error

def execute_select_query():
    try:
        # Establish connection to MySQL database
        connection = mysql.connector.connect(
            host='localhost',          # Change this to your MySQL host
            database='your_database',  # Change this to your database name
            user='your_username',      # Change this to your MySQL username
            password='your_password'   # Change this to your MySQL password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Execute SELECT query
            select_query = "SELECT * FROM your_table LIMIT 10;"  # Modify this query as needed
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f'Number of records: {len(records)}')
            for row in records:
                print(row)
                
    except Error as e:
        print(f'Error while connecting to MySQL: {e}')
        
    finally:
        # Close database connection
        if connection.is_connected():
            cursor.close()
            connection.close()
            print('MySQL connection is closed')

if __name__ == '__main__':
    execute_select_query()
