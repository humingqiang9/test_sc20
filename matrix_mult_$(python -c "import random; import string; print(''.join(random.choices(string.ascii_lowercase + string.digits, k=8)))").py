#!/usr/bin/env python3
"""
NumPy script that performs matrix multiplication
"""

import numpy as np

def perform_matrix_multiplication():
    # Create two random matrices
    matrix_a = np.random.rand(3, 4)  # 3x4 matrix
    matrix_b = np.random.rand(4, 2)  # 4x2 matrix
    
    print("Matrix A (3x4):")
    print(matrix_a)
    print("\nMatrix B (4x2):")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    
    print("\nResult of A * B (3x2):")
    print(result)
    
    # Also demonstrate with predefined matrices
    print("\n" + "="*50)
    print("Using predefined matrices:")
    
    A = np.array([[1, 2, 3],
                  [4, 5, 6]])
    
    B = np.array([[7, 8],
                  [9, 10],
                  [11, 12]])
    
    print("Matrix A (2x3):")
    print(A)
    print("\nMatrix B (3x2):")
    print(B)
    
    result2 = np.dot(A, B)
    print("\nResult of A * B (2x2):")
    print(result2)
    
    return result, result2

if __name__ == "__main__":
    perform_matrix_multiplication()