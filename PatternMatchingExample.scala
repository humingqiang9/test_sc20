object PatternMatchingExample {
  def matchExample(x: Any): String = x match {
    case 1 => "One"
    case 2 => "Two"
    case 3 => "Three"
    case s: String if s.length > 5 => s"Long string: $s"
    case s: String => s"Short string: $s"
    case n: Int if n < 0 => s"Negative number: $n"
    case n: Int => s"Positive number: $n"
    case _: List[_] => "A list"
    case _ => "Something else"
  }

  def main(args: Array[String]): Unit = {
    println(matchExample(1))           // One
    println(matchExample(-5))          // Negative number: -5
    println(matchExample("Hello"))     // Short string: Hello
    println(matchExample("Hello World")) // Long string: Hello World
    println(matchExample(List(1,2,3))) // A list
    println(matchExample(3.14))        // Something else
  }
}