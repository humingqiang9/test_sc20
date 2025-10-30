# Ruby class with inheritance and method overriding
class Animal
  def initialize(name)
    @name = name
  end

  def speak
    "#{@name} makes a sound"
  end

  def move
    "#{@name} is moving"
  end
end

class Dog < Animal
  def initialize(name, breed)
    super(name)  # Call parent's initialize method
    @breed = breed
  end

  # Method overriding - child class provides its own implementation
  def speak
    "#{@name} barks loudly!"
  end

  def fetch
    "#{@name} fetches the ball"
  end
end

class Cat < Animal
  # Method overriding - another child class with its own implementation
  def speak
    "#{@name} meows softly"
  end
end

# Example usage:
puts "=== Animal Example ==="
generic_animal = Animal.new("Generic Animal")
puts generic_animal.speak

puts "\n=== Dog Example ==="
dog = Dog.new("Buddy", "Golden Retriever")
puts dog.speak      # This calls the overridden method in Dog class
puts dog.move       # This calls the method from parent class
puts dog.fetch      # This is a method specific to Dog class

puts "\n=== Cat Example ==="
cat = Cat.new("Whiskers")
puts cat.speak      # This calls the overridden method in Cat class
puts cat.move       # This calls the method from parent class