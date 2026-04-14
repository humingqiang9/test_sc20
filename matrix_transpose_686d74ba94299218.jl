# 创建矩阵并进行转置操作

# 创建一个 3x4 的矩阵
A = [1 2 3 4;
     5 6 7 8;
     9 10 11 12]

println("原始矩阵 A:")
display(A)

# 进行转置操作
A_transpose = transpose(A)

println("\n转置后的矩阵 A':")
display(A_transpose)

# 也可以使用 ' 运算符进行转置
A_transpose2 = A'

println("\n使用 ' 运算符转置后的矩阵:")
display(A_transpose2)

println("\n矩阵维度:")
println("原始矩阵: ", size(A))
println("转置矩阵: ", size(A_transpose))
