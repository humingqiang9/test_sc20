-- Lua script to create student grade table, calculate average, and save to a random named file

-- Create a table to store student grades
local student_grades = {
    {name = "Alice", score = 85},
    {name = "Bob", score = 92},
    {name = "Charlie", score = 78},
    {name = "Diana", score = 96},
    {name = "Eve", score = 88}
}

-- Function to calculate average score
function calculate_average(grades)
    local total = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        total = total + student.score
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- Calculate the average score
local average_score = calculate_average(student_grades)

-- Print the results
print("Student Grades:")
for i, student in ipairs(student_grades) do
    print("  " .. student.name .. ": " .. student.score)
end
print("Average Score: " .. average_score)

-- Generate a random filename
math.randomseed(os.time())
local random_filename = "student_grades_" .. math.random(100000, 999999) .. ".lua"

-- Write the table and average to the random named file
local file = io.open(random_filename, "w")
if file then
    file:write("-- Student grades data\n")
    file:write("local student_grades = {\n")
    for i, student in ipairs(student_grades) do
        file:write("    {name = \"" .. student.name .. "\", score = " .. student.score .. "},\n")
    end
    file:write("}\n\n")
    file:write("-- Average score\n")
    file:write("local average_score = " .. average_score .. "\n\n")
    file:write("-- Return the data\n")
    file:write("return {\n")
    file:write("    grades = student_grades,\n")
    file:write("    average = average_score\n")
    file:write("}\n")
    file:close()
    
    print("Data saved to: " .. random_filename)
else
    print("Error: Could not create file " .. random_filename)
end