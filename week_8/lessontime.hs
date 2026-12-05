
 -- filter, map, foldr, foldl, foldr1, foldl1

 -- definition higher order function

 -- a function that takes in another function

-- takes a func, and param
-- applies the function twice onto the param
-- return the result
applyTwice :: (a -> a) -> a -> a
applyTwice f x = (f . f) x

flip' :: (a -> a -> b) -> a -> a -> b
flip' f x y = f y x

-- filter takes in a function that outputs a boolean given an
-- element
-- takes in also, a list
-- and filters the list, using the function

-- list comprehension
-- recursion
filter' :: (a -> Bool) -> [a] -> [a]
filter' f [] = []
filter' f (x:xs)
  | f x = x : filter' f xs
  | otherwise = filter' f xs

-- f(x) g(x) , f(g(x)) f o g

add :: Num a => a -> a -> a
add x y = x + y

-- all functions have only 1 parameter!!!
-- currying 

-- partial application, uses the fact haskell functions
-- use currying to get 'multiple parameters'
-- so you can supply less parameters than the function
-- expects

add' = \y -> 1 + y


-- take a pivot
-- anything less than pivot put on left
-- anything greater, put on right
-- both sides should be sorted

-- splitAt

-- list methods
-- [1,2,3] ++ [2,3,4] = [1,2,3,2,3,4]
-- 1 : [1,2,3] = [1,1,2,3]

-- recursion
quicksort :: Ord a => [a] -> [a]
quicksort [] = []
quicksort (x:xs) = quicksort smaller ++ [x] ++ quicksort greater
  where
    smaller = [y | y <- xs, y <= x]
    greater = [y | y <- xs, y > x]
  
-- proof by induction
-- inductive hypothesis


-- forms of recursive functions

-- tail

-- acc

-- non-tail

fib 0 = 1
fib 1 = 1
fib n = fib (n-1) + fib (n-2)

len [] = 0
len (x:xs) = 1 + len xs


-- tail recursive verison of length? think of accumulators!!
length' :: [a] -> Int
length' x = length'_ x 0

length'_ :: [a] -> Int -> Int
length'_ [] acc = acc
length'_ (x:xs) acc = length'_ (xs) (acc + 1)

length'' :: Num a => [a] -> a
length'' = foldl (\acc x -> 1 + acc) 0

-- foldr, foldl


-- foldl' :: (a -> b -> a) -> a -> [b] -> a
-- foldr' :: (b -> a -> a) -> a -> [b] -> a

-- implement foldr' using recursion
-- implement foldl'


-- takes in a function, and a list
-- applies function to
-- each element of list
-- map' (+1) [1,2,3] = [2,3,4]
-- map'
-- higher order funcitons
-- recursion
-- list comprehension

-- implement fibonacci
-- tail recursion without folds
-- non tail recursion
-- tail recursion using folds




-- data types in haskell


-- data NameOfDataType = somestuf 

data NatTo3 = Zero | One | Two | Three

data TrafficLights = Red | Yellow | Green

data Possibly = Yes | No | Maybe deriving (Show, Eq)

data IntVector = IntVector Float Float

-- func (IntVector 2.0 3.0)

-- x == Green

canIDrive :: TrafficLights -> Bool
canIDrive Green = True
canIDrive x = False

isAtleastTwoBig (x:y:xs) = True
isAtleastTwoBig (x:xs) = False

canIDrive' :: TrafficLights -> Possibly
canIDrive' Red = No
canIDrive' Yellow = Maybe
canIDrive' Green = Yes
                  