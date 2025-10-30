/**
 * A Scala trait with both abstract and concrete methods
 */
trait RandomTrait9372 {
  // Abstract methods (no implementation)
  def abstractMethod1: String
  def abstractMethod2(x: Int): Int
  
  // Concrete method (with implementation)
  def concreteMethod1(): String = {
    "This is a concrete method implementation"
  }
  
  // Another concrete method using abstract methods
  def concreteMethod2(): String = {
    s"Result: ${abstractMethod1}"
  }
  
  // Concrete method with parameters
  def calculateSquare(x: Int): Int = {
    x * x
  }
}

// Example implementation of the trait
class ExampleImpl extends RandomTrait9372 {
  def abstractMethod1: String = "Implemented abstract method 1"
  
  def abstractMethod2(x: Int): Int = x + 10
}