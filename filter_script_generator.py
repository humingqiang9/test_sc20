import pandas as pd
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def create_and_filter_dataframe():
    """Create a sample DataFrame and filter it."""
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 30, 35, 28, 22, 40, 33, 27],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
        'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
    }
    
    df = pd.DataFrame(data)
    print("Original DataFrame:")
    print(df)
    print("\n")
    
    # Filter the DataFrame: select people older than 28
    filtered_df = df[df['Age'] > 28]
    print("Filtered DataFrame (Age > 28):")
    print(filtered_df)
    print("\n")
    
    return filtered_df

def save_filtered_script(filtered_df):
    """Save the filtering operation to a randomly named Python file."""
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the content for the new Python file
    script_content = f'''import pandas as pd

# This script was randomly generated

def load_filtered_data():
    """Load and return the filtered DataFrame."""
    data = {{
        'Name': {filtered_df['Name'].tolist()!r},
        'Age': {filtered_df['Age'].tolist()!r},
        'City': {filtered_df['City'].tolist()!r},
        'Salary': {filtered_df['Salary'].tolist()!r}
    }}
    
    df = pd.DataFrame(data)
    return df

if __name__ == "__main__":
    df = load_filtered_data()
    print("Filtered DataFrame loaded from randomly named file:")
    print(df)
'''

    # Write the content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    return random_filename

def main():
    print("Creating and filtering DataFrame...")
    filtered_df = create_and_filter_dataframe()
    
    print("Saving filtered data to a randomly named Python file...")
    random_filename = save_filtered_script(filtered_df)
    
    print(f"Process completed! Check the file: {random_filename}")

if __name__ == "__main__":
    main()