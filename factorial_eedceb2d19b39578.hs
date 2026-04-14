-- | Compute the factorial of a non-negative integer.
--   factorial n returns n! = 1 * 2 * ... * n
--   factorial 0 = 1 by definition
factorial :: Integer -> Integer
factorial 0 = 1
factorial n
  | n < 0     = error "factorial: negative input"
  | otherwise = n * factorial (n - 1)

-- Example usage (uncomment to test):
-- main :: IO ()
-- main = print (factorial 5)  -- Output: 120
