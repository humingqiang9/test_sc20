import pandas as pd
import random
import string
import os

def create_sample_dataframe():
    """Create a sample DataFrame for demonstration."""
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 30, 35, 28, 32, 27, 31, 29],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 52000, 68000, 58000]
    }
    df = pd.DataFrame(data)
    return df

def filter_dataframe(df):
    """Filter the DataFrame based on some criteria."""
    # Filter for people older than 28 and salary greater than 55000
    filtered_df = df[(df['Age'] > 28) & (df['Salary'] > 55000)]
    return filtered_df

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    filename = f"filtered_data_{random_string}.py"
    return filename

def save_filtered_data_to_file(filtered_df, output_filename):
    """Save the filtered DataFrame to a Python file."""
    with open(output_filename, 'w') as f:
        f.write("# Filtered DataFrame saved to Python file\n")
        f.write("import pandas as pd\n\n")
        f.write("# Data as a dictionary\n")
        f.write(f"data = {filtered_df.to_dict('records')}\n\n")
        f.write("# Convert to DataFrame\n")
        f.write("df = pd.DataFrame(data)\n\n")
        f.write("# Display the filtered DataFrame\n")
        f.write("print('Filtered DataFrame:')\n")
        f.write("print(df)\n")

def main():
    print("Creating sample DataFrame...")
    original_df = create_sample_dataframe()
    print("Original DataFrame:")
    print(original_df)
    print()
    
    print("Filtering DataFrame (Age > 28 and Salary > 55000)...")
    filtered_df = filter_dataframe(original_df)
    print("Filtered DataFrame:")
    print(filtered_df)
    print()
    
    print("Generating random filename...")
    random_filename = generate_random_filename()
    print(f"Random filename: {random_filename}")
    
    print("Saving filtered data to Python file...")
    save_filtered_data_to_file(filtered_df, random_filename)
    print(f"Filtered data saved to {random_filename}")
    
    # Execute the generated file to verify it works
    print("\nExecuting the generated file to verify...")
    exec(open(random_filename).read())

if __name__ == "__main__":
    main()