rev [] = []
rev (x:xs) = rev xs ++ [x]

quicksort [] = []
quicksort (x:xs) = (quicksort (lesser xs x)) ++ [x] ++ (quicksort (greater xs x))
  where
    lesser xs x = filter (<= x) xs
    greater xs x = filter (> x) xs

fib 0 = 1
fib 1 = 1
fib n = fib (n-1) + fib (n-2)

-- Define a recursive function merge :: Ord a => [a] -> [a] -> [a] that
-- merges two sorted lists to give a single sorted list. For example: merge
-- [2,5,6] [1,3,4] produces [1,2,3,4,5,6].

-- split up the list into each element
-- merging it into sublists but in sorted order
-- keep on doing it

-- take' takes a number as an index, and a list, then returns the list up to the index
take' :: Integral b => b -> [a] -> [a]
take' 0 _ = []
take' _ [] = []
take' x (y:ys) = y : take' (x-1) ys

-- drop' removes elements from the left to the right, some n times
-- drop' 2 [1,2,3,4] = [3,4]
drop' :: Integral b => b -> [a] -> [a]
drop' 0 xs = xs
drop' _ [] = []
drop' x (_:ys) = drop' (x-1) ys

-- length' 
length' :: [a] -> Int
length' [] = 0
length' (_:xs) = 1 + length' xs

merge :: Ord a => [a] -> [a] -> [a]
merge [] xs = xs
merge xs [] = xs
merge (x:xs) (y:ys)
  | x >= y = y : merge (x:xs) ys
  | otherwise = x : merge xs (y:ys)

splitHalf :: Ord a => [a] -> ([a], [a])
splitHalf [] = ([], [])
splitHalf xs = (take' half xs, drop' half xs)
  where
    half = length' xs `div` 2

-- fst (a,b) = a
-- snd (a,b) = b
-- merge sort
-- split it up all the way through
-- merge it up into sub lists and keep on merging!!!!

mergeSort :: Ord a => [a] -> [a]
mergeSort [] = []
mergeSort [x] = [x]
mergeSort xs = let (lefts, rights) = splitHalf xs in merge (mergeSort lefts) (mergeSort rights)

-- pick a pivot, can be any
-- leftside of pivot is all the elmeents smaller than or equal the pivot
-- right side of the pivot is all the elements large than the pivot
quickSort :: Ord a => [a] -> [a]
quickSort [] = []
quickSort (x:xs) = (quickSort [y | y <- xs, y <= x]) ++ [x] ++ (quickSort [y | y <- xs, y > x])

-- implement insertion sort
-- empty list is already sorted
-- non-empty lists can be sorted by sorting the tail, and inserting the head into the result
insertionSort :: Ord a => [a] -> [a]
insertionSort [] = []
insertionSort (x:xs) = insert x (insertionSort xs)

insert :: Ord b => b -> [b] -> [b] -- insert into the right position
insert x [] = [x]
insert x (y:ys)
  | x <= y = x : y : ys
  | otherwise = y : insert x ys

-- implement of quicksort, insertionsort, mergesort, and now... Selection sort!!!
quicksort' :: (Ord a) => [a] -> [a]
quicksort' [] = []
quicksort' (x:xs) = quicksort' (lesser x xs) ++ [x] ++ quicksort' (greater x xs)
  where
    lesser x xs = [y | y <- xs, y <= x]
    greater x xs = [y | y <- xs, y > x]

insertionsort' :: (Ord a) => [a] -> [a]
insert' :: (Ord a) => a -> [a] -> [a]
insert'' :: (Ord a) => a -> [a] -> [a]

-- insert element sorted_list (ascending), places the element in the right place in the already sorted list
insert'' x xs = lesser x xs ++ [x] ++ greater x xs
  where
    lesser x xs = [y | y <- xs, y <= x]
    greater x xs = [y | y <- xs, y > x]

-- swap from the left side all the way to the right place
insert' x [] = [x]
insert' x (y:ys)
  | y < x = y : insert' x ys
  | otherwise = x : y : ys

-- a section that is sorted and empty list is a sorted list
-- everytime we insert an element into a sorted list, the resulting list is also sorted
insertionsort' [] = []
insertionsort' (x:xs) = insert' x (insertionsort' xs)


-- mergesort
-- keep on halving the list until single element lists
-- merge two sublists keep on doing it until its all merged up!!

-- merge assumes you take in two sorted lists, and return one big merged sorted list
merge' :: Ord a => [a] -> [a] -> [a]
merge' [] ys = ys
merge' xs [] = xs
merge' (x:xs) (y:ys)
  | y < x = y : merge' ys (x:xs)
  | y > x = x : merge' (y:ys) xs

getmidpoint :: [a] -> Int
getmidpoint xs = length xs `div` 2

takeHalf :: [a] -> [a]
takeHalf xs = take (getmidpoint xs) xs

dropHalf :: [a] -> [a]
dropHalf xs = drop (getmidpoint xs) xs

mergesort' :: Ord a => [a] -> [a]
mergesort' [] = []
mergesort' [x] = [x]
mergesort' xs = merge' (mergesort' (takeHalf xs)) (mergesort' (dropHalf xs))

-- selection sort
-- splits sorted section and unsorted section, ascending order
-- picks the maximum from unsorted section, and put to the head in sorted section
-- maximum [a] -> maximum element a in the list

-- no good
selectionsort :: Ord a => [a] -> [a]
selectionsort [] = []
selectionsort [x] = [x]
selectionsort (xs) = selectionsort (rest xs) ++ [maxval]
  where
    maxval = maximum xs
    rest [] = []
    rest ys = [z | z <- ys, z /= maxval]


-- currying, partial applications

-- func :: a -> a -> a -> a
-- func :: a -> (a -> (a -> a))
-- func x y z = x + y + z
-- func x = \y -> \z -> x+y+z

-- higher order functions!!

-- applytwice, flip, K combinator, S combinator, I combinators from K and S, map, filter



