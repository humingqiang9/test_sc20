# Create a multidimensional array in Julia
using Random

# Create a 3D array (3x4x2)
multi_array = Array{Int, 3}(undef, 3, 4, 2)
for i in 1:3
    for j in 1:4
        for k in 1:2
            multi_array[i, j, k] = rand(1:100)  # Fill with random integers between 1 and 100
        end
    end
end

# Display the array
println("Created 3D array:")
display(multi_array)

# Generate a random filename
random_name = "array_" * string(rand(UInt64)) * ".jls"

# Save the array to the file using Julia's built-in Serialization
using Serialization
open(random_name, "w") do io
    serialize(io, multi_array)
end

println("\nArray saved to file: ", random_name)