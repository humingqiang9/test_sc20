# Verify that the serialized array can be loaded correctly
using Serialization

# Find the randomly named array file
array_files = filter(x -> startswith(x, "array_") && endswith(x, ".jls"), readdir("."))

if !isempty(array_files)
    filename = array_files[1]
    println("Loading array from file: ", filename)
    
    # Load the array
    loaded_array = open(filename, "r") do io
        deserialize(io)
    end
    
    println("Loaded array dimensions: ", size(loaded_array))
    println("Array type: ", typeof(loaded_array))
    println("First few elements: ", loaded_array[1:2, 1:2, 1])
else
    println("No array files found!")
end