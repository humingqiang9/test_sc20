import pandas as pd

# This script was randomly generated

def load_filtered_data():
    """Load and return the filtered DataFrame."""
    data = {
        'Name': ['Bob', 'Charlie', 'Frank', 'Grace'],
        'Age': [30, 35, 40, 33],
        'City': ['London', 'Paris', 'Berlin', 'Madrid'],
        'Salary': [60000, 70000, 80000, 65000]
    }
    
    df = pd.DataFrame(data)
    return df

if __name__ == "__main__":
    df = load_filtered_data()
    print("Filtered DataFrame loaded from randomly named file:")
    print(df)
