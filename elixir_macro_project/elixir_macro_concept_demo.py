"""
Python demonstration of the Elixir macro concept that prints compile-time information
and saves it to a randomly named file.
"""

import datetime
import random
import inspect
import os


def print_and_save_compile_info():
    """
    A function that mimics the behavior of an Elixir macro that prints compile-time information
    and saves it to a randomly named .ex file.
    """
    # Get runtime information (similar to compile-time info in Elixir)
    frame = inspect.currentframe().f_back
    file = frame.f_code.co_filename
    function = frame.f_code.co_name
    line = frame.f_lineno
    module = frame.f_globals.get('__name__', '__main__')
    
    # Create runtime info dictionary (similar to compile info)
    runtime_info = {
        'file': file,
        'module': module,
        'function': function,
        'line': line,
        'timestamp': datetime.datetime.utcnow().isoformat(),
        'random_id': random.randint(100000, 999999)  # Random ID for uniqueness
    }
    
    # Print runtime information
    print("Runtime information (similar to compile-time info in Elixir):")
    print(f"File: {repr(runtime_info['file'])}")
    print(f"Module: {repr(runtime_info['module'])}")
    print(f"Function: {repr(runtime_info['function'])}")
    print(f"Line: {runtime_info['line']}")
    print(f"Timestamp: {runtime_info['timestamp']}")
    print(f"Random ID: {runtime_info['random_id']}")
    
    # Generate random filename with .ex extension to match the Elixir context
    random_filename = f"compile_info_{runtime_info['random_id']}_{random.randint(1, 999)}.ex"
    
    # Create Elixir-like content that would be saved
    content = f'''# Runtime information saved at {runtime_info['timestamp']}
# Generated from file: {runtime_info['file']}
# In module: {runtime_info['module']}
# At line: {runtime_info['line']}

defmodule CompileInfo_{runtime_info['random_id']} do
  def get_info do
    %{{ 
      file: {repr(runtime_info['file'])},
      module: {repr(runtime_info['module'])},
      function: {repr(runtime_info['function'])},
      line: {runtime_info['line']},
      timestamp: "{runtime_info['timestamp']}",
      random_id: {runtime_info['random_id']}
    }}
  end
end
'''
    
    # Write to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(content)
    
    print(f"Runtime information saved to: {random_filename}")
    
    return runtime_info


def example_function():
    """Example function to demonstrate the macro-like behavior."""
    print("\n--- Calling macro-like function inside example_function ---")
    runtime_info = print_and_save_compile_info()
    print(f"Function returned: {runtime_info}")


def another_example():
    """Another example function."""
    print("\n--- Calling macro-like function inside another_example ---")
    print_and_save_compile_info()


if __name__ == "__main__":
    print("=== Demonstrating the Elixir macro concept in Python ===")
    
    # Call the functions to trigger the "macro"
    example_function()
    another_example()
    
    # List the generated files
    generated_files = [f for f in os.listdir('.') if f.startswith('compile_info_') and f.endswith('.ex')]
    print(f"\nGenerated files:")
    for file in generated_files:
        print(f"- {file}")
    
    print("\nThis Python script demonstrates the concept of an Elixir macro that:")
    print("1. Prints compile-time information (simulated with runtime info here)")
    print("2. Saves the information to a randomly named .ex file")
    print("3. The actual Elixir implementation is in macro_with_compile_info.ex")