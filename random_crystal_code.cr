# Randomly named Crystal file demonstrating usage with Shards package manager
require "./src/example_program"

# This file demonstrates how Crystal code can be organized in multiple files
# and how Shards manages dependencies for the project

module RandomCrystalModule
  VERSION = "1.0.0"
  
  def self.display_info
    puts "This is a randomly named Crystal file: random_crystal_code.cr"
    puts "It works together with the Shards package manager."
    puts "Current module version: #{VERSION}"
  end
  
  def self.perform_calculation(a : Int32, b : Int32)
    result = a + b
    puts "Calculation: #{a} + #{b} = #{result}"
    result
  end
end

# Using the class from our other file
RandomCrystalModule.display_info
puts
RandomCrystalModule.perform_calculation(10, 20)

puts "\nCalling method from example_program.cr:"
puts CrystalExample.greet("User of random_crystal_code.cr")

# Information about using Shards
puts "\nShards commands you can use:"
puts "  shards install    # Install dependencies"
puts "  shards update     # Update dependencies"
puts "  shards build      # Build the project"
puts "  crystal run random_crystal_code.cr  # Run this file directly"