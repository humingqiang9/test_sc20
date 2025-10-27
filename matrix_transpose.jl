# Julia program to create a matrix and perform transpose operation

println("Creating a matrix and performing transpose operation")

# Create a 3x3 matrix
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original matrix:")
display(matrix)
println()

# Perform transpose operation
transposed_matrix = transpose(matrix)

println("Transposed matrix:")
display(transposed_matrix)
println()

# Create another example with a non-square matrix
println("Another example with a 2x4 matrix:")
matrix2 = [1 2 3 4; 5 6 7 8]

println("Original matrix:")
display(matrix2)
println()

transposed_matrix2 = transpose(matrix2)

println("Transposed matrix:")
display(transposed_matrix2)
println()

# Demonstrate using the ' operator for transpose
println("Using ' operator for transpose:")
println("matrix' = ")
display(matrix')
println()

# Show that transpose of transpose returns original matrix
println("Transpose of transpose returns original matrix:")
original = transpose(transpose(matrix))
println("transpose(transpose(matrix)) == matrix: ", original == matrix)