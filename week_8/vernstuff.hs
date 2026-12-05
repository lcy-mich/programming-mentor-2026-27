
increment :: Int -> Int
increment x = x + 1


add' :: (Int -> (Int -> Int))
add' x y = x + y

-- smallerThan 3 :: (Int -> Int)
-- currying
-- EVERY SINGLE FUNCTION IN HASKELL ONLY EVER TAKES IN A SINGLE
-- PARAMETER and OUTPUTS a SINGLE VALUE

-- symbolic function names are by default infix


-- monus, minus but o
-- its normal minus, but if we ever get negative return 0
(*&^%$) :: Int -> Int -> Int
x *&^%$ y
  | x < y = 0
  | otherwise = x - y

monus :: Int -> Int -> Int
monus x y = x *&^%$ y

isPythagoreanTriple' :: Int -> Int -> Int -> Bool
isPythagoreanTriple' a b c = a^2 + b^2 == c^2

isNotPythagoreanTriple' :: Int -> Int -> Int -> Bool
isNotPythagoreanTriple' a b c = a^2 + b^2 /= c^2

-- TYPECLASSES
-- a type is part of the typeclass
-- it inherits the methods that the typeclass defines it to have

-- Ord, Orderable, >= <= > <
-- Num, numeric type, Int, Integer, Float, Double, Real, Nat
-- +, -
-- Ordered

-- Eq, Equatable, == /=, necessary for some pattern matchings

-- Integral, for any types that are integer-like, Int, Integer

genericMonus :: (Num a, Ord a) => a -> a -> a
genericMonus x y
  | x < y = 0
  | otherwise = x - y


-- constant

pi :: Double
pi = 3.1415926


-- branching and conditionals

-- if statements
-- guards
-- case ofs (switch case, match case)

checkIsZero :: (Num a, Eq a) => a -> String
checkIsZero x = if x == 0 
                  then "congrats, itz zero" 
                  else "womp womp"

-- add When Right param Is Greater Subtract Otherwise
-- make it generic!