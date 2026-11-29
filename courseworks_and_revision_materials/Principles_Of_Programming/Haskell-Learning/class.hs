-- div, mod and list comp

fib :: Int -> Int
fib 0 = 1
fib 1 = 1
fib n = (fib (n-1)) + (fib (n-2))

-- lambda functions/ anonymous functions
-- (map )
-- -- currying and partial application
-- func :: [Int] -> Int
-- func xs

-- 1 : [1,2,3]
-- [1,2,3] ++ [1]


halfEvens :: [Int] -> [Int] -- halves each even number in a list
halfEvens [] = []
halfEvens xs = [if x `mod` then | x <- xs]

-- quicksort you have a list of nums
-- pick a pivot, middle is usually optimal, can pick any
-- go through list, any bigger values go left of pivot
-- smaller values go right of pivot
-- quick sort on the left and right side
quicksort [] = []
quicksort (x:xs) = (quicksort [y | y <- xs, y >= x]) ++ [x] ++ (quicksort [y | y <- xs, y <= x])