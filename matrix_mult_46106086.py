import numpy as np

# Create two random matrices
A = np.random.rand(3, 4)
B = np.random.rand(4, 2)

# Perform matrix multiplication
result = np.dot(A, B)
print("Matrix A:", A)
print("Matrix B:", B)
print("Result of A * B:", result)
