# This is a simple Crystal program demonstrating usage of Shards package manager
# It includes some basic functionality to showcase Crystal syntax

class CrystalExample
  def self.greet(name : String)
    "Hello, #{name}! Welcome to Crystal programming."
  end

  def self.calculate_square(x : Int32)
    x * x
  end

  def self.show_dependencies_info
    puts "This program is managed by Shards, Crystal's package manager."
    puts "Dependencies can be added in shard.yml file."
    puts "To install dependencies, run: shards install"
    puts "To build the project, run: shards build"
  end
end

# Main execution
puts CrystalExample.greet("Crystal Developer")
puts "Square of 5 is: #{CrystalExample.calculate_square(5)}"
puts
CrystalExample.show_dependencies_info

# Example of how to require external dependencies (when added to shard.yml)
# require "dependency_name"