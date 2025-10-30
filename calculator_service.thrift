// Calculator Thrift service definition
namespace py calculator
namespace java calculator.service
namespace cpp calculator

// Exception for calculator operations
exception DivisionByZero {
  1: string message
}

exception MathError {
  1: string message
}

// Another service with mathematical operations
service CalculatorService {
  // Basic arithmetic operations
  i64 add(1: i64 num1, 2: i64 num2),
  i64 subtract(1: i64 num1, 2: i64 num2),
  i64 multiply(1: i64 num1, 2: i64 num2),
  double divide(1: i64 num1, 2: i64 num2) throws (1: DivisionByZero dbz),
  
  // Advanced operations
  i64 power(1: i64 base, 2: i64 exponent) throws (1: MathError me),
  double squareRoot(1: i64 number) throws (1: MathError me),
  
  // Utility functions
  bool isPrime(1: i64 number),
  list<i64> getFactors(1: i64 number),
  
  // Aggregation functions
  i64 sumList(1: list<i64> numbers),
  double averageList(1: list<i64> numbers),
  
  // Health check
  string healthCheck()
}