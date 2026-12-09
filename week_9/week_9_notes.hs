-- AS PROMISED I HAVE WRITTEN WEEK 9 NOTES FOR YOU GUYS

-- WE WILL COVER:

-- - Associativity and Currying
-- - Partial Application
-- - Lazy Evaluation
--   - Infinite lists and list comprehension (crazier)
-- - Tail Recursion vs Non-Tail Recursion
-- - Sorting Algorithms
--   - Selection
--   - Insertion
--   - Quicksort
--   - Mergesort
-- - Correctness
--   - Hoare Triples
--   - Recursive Correctness
-- - Haskell Predicates
-- - Structural Induction (Basics!)
-- - Higher Order Functions
-- - Anonymous/ Lambda Functions
-- - Important Standard Library functions
-- - Function Composition and application with $

-- - Abstract Data Types
-- - Enumerables and Value Constructors
-- - Type parameters
-- - Typeclasses
-- - Records
-- - Type synonyms
-- - Recursive Data Structures

-- I understand that these notes at the start will seem quite
-- disorganised, as topics switch from place to place
-- but the hope is that I'll first lead in with some
-- pre-requisite knowledge
-- and we'll slowly work into more example/ practice based
-- learning, as you gain tools to be able to work
-- on them without too much issue.

-- CURRYING
-- Currying you guys should all have seen.
-- In haskell, ALL FUNCTIONS HAVE AT MOST ONE PARAMETER.
-- but wait... wut??!?! recall the function add.

add :: Num a => a -> a -> a
add x y = x + y

-- basically one of the most simplest functions there are.
-- yet already you can see, it has more than one parameter
-- wadahel??

-- what if
-- what if i told u this is actually a function with a single parameter?

-- craazy right?? well lemme first introduce this idea called 

-- ASSOCIATIVITY of operations

-- basically, whenever we have operators that have the same precedence, we have to think of
-- the associativity of brackets, aka what order do we read the operations from?

-- in maths, most operations are left associative
-- meaning, when we read
-- 1 + 2 - 3 + 4 - 2 - 3 + 5

-- even though there arent any brackets, we read it in a way that feels like the brackets would be
-- (((((1 + 2) - 3) + 4) - 2) - 3) + 5

-- left associative meaning the smallest brackets go around the leftmost side of the operation
-- or, we read the operations by considering each operator from the leftside first

-- even if we did have brackets to denote precedence, like
-- 1 + 2 - (3 + 4) - 2 - (3 + 5)

-- left associativity means we'd read it like
-- (((1 + 2) - (3 + 4)) - 2) - (3 + 5)

-- ok, what about something that's right associative??
-- say we have the following

-- Int -> Int -> Int -> Int

-- and lets say this arrow operator -> is right associative
-- what would it read like, assuming there were brackets?


-- well it would read like
-- Int -> (Int -> (Int -> Int))

-- ok now lets say this arrow operator actually has
-- the meaning of a function,
-- where the left side of the arrow is the parameter type
-- and right side is the return type

-- then, this would read like
-- the parameter of type Int, returns a function
-- of parameter type Int, which returns a function
-- of parameter type Int, which returns Int.

-- and lo and behold!! that's actually exactly
-- how we're able to get functions that only take in a single parameter.

-- so lets take a look at something like subtract instead of add
-- the typing, with brackets look something like this

subtract' :: Num a => a -> (a -> a)
subtract' x y = x - y

-- where subtract is actually a function that takes in a single parameter
-- and outputs another function, that takes in a single parameter
-- and returns the value of x subtracted by y

-- because subtract actually only takes in a single parameter
-- we can give it just a single parameter

subtractBy10 :: Num a => a -> a
subtractBy10 = subtract' 10

-- now if we put a number into subtractBy10, we can use it like you'd expect

-- subtractBy10 50 = 40

-- this works because subtractBy10 is a function that takes in a single value and returns a value
-- and subtract with 10 applied, returns a function that takes in a single value and returns a value

-- this is the essence of partial applications, instead of having to define new functions
-- we can just pass in less parameters than a function expects, and the returned value
-- is just a function that expects the rest of the function


-- LAZY EVALUATION

-- in haskell, the way it evaluates functions is considered lazy

-- because the second it knows it doesn't need to go any further
-- it stops evaluating! work smarter not harder!!

-- in this sense, we are able to utilise infinite data


-- recall [1..], this gives us a list that counts up from 1 forever

-- because of lazy evaluation, this is perfectly usable, in fact this is
-- quite useful!!

-- say we want to get the first pythagorean triple that adds up to be greater than 100
-- we can use list comprehension and infinite lists

pythTripleSumLargerThan100 :: (Int, Int, Int)
pythTripleSumLargerThan100 = head [(x,y,z) | x <- [1..], y<-[1..x], z<-[1..y], y^2 + z^2 == x^2, x+y+z > 100]

-- here we have to be careful, as x is infinite, we have to be sure y and z are not
-- as this list comprehension works like nested loops,
-- if the inner loops never end, the outer loop never steps
-- so we'd have an issue like x never being 1.


-- TAIL AND NON-TAIL RECURSION

-- there are two types of recursion to consider
-- tail and non-tail recursion

-- non-tail recursion is when there IS computation done ONTO the recursive call
-- in the recursive step

-- tail recursion is when there IS NO computation done ONTO the recursive call
-- in the recursive step, only computation on the PARAMETERS of the recursive call
-- itself

-- the idea is, with non-tail recursion, after you reach the base case
-- the recursion has to go back up each recursive step
-- to do the extra computation, like a ladder, after you climbed
-- down to reach the base case
-- you have to go back up, with the base case, in order to get
-- the other values in each rung, in order to calculate
-- the final output

-- with tail recursion
-- the idea is, the second you reach the base case
-- your final value is already available to return immediately.

-- in that way, tail recursion is a little more efficient than non-tail.

-- non-tail recursion can be very nicely turned into tail recursion
-- through the use of an extra parameter, known as the accumulator
-- the accumulator serves as a sort of memory
-- which allows each recursive call's computation
-- to propagate down, which solves the issue of having to wind
-- back up once we reach the base case, as with non-tail recursion

-- this may be more easy to understand with examples

-- is the following non-tail or tail recursion?

fib :: Int -> Int
fib 0 = 1
fib 1 = 1
fib n = fib (n-1) + fib (n-2)

-- it's non-tail recursion!!
-- why? because fib (n-1) has computation (+ fib (n-2))
-- done on it.

-- is the following non-tail or tail recursion??

length' :: [a] -> Int
length' [] = 0
length' (x:xs) = 1 + length' xs

-- non-tail!! why??
-- its cus you're doing computation (1 +) on the recursive call (length' xs)!!

-- is the following tail or non-tail recursion?

fib' :: Int -> Int
fib' n = fib_helper n 1 1
  where
    fib_helper :: Int -> Int -> Int -> Int
    fib_helper 0 a _ = a
    fib_helper n a b = fib_helper (n-1) (a+b) a

-- its tail!! here you can see, i used a helper function, in order to keep
-- the original function signature, while still being able
-- to convert the function into tail recursion through the use
-- of an accumulating parameter.

-- is the following tail or non-tail recursion?

length'' :: [a] -> Int
length'' = length_helper 0
  where
    length_helper acc [] = acc
    length_helper acc (x:xs) = length_helper (acc+1) xs

-- its tail!!

-- is the following tail or non-tail recursion??

reverse' :: [a] -> [a]
reverse' [] = []
reverse' (x:xs) = reverse' xs ++ [x]

-- its non-tail!!

-- is the following tail or non-tail recursion?

(+-+) :: [a] -> [a] -> [a]
[] +-+ ys = ys
xs +-+ [] = xs
(x:xs) +-+ ys = x : (xs +-+ ys)

-- its non-tail!! can you see how its non-tail, and what standard library function
-- this is actually trying to copy? (hint, it starts with + and ends with +)

-- (ok i wont have you guys guess, its ++ aka list append)

-- can you implement the following function into a tail recursive function?

factorial :: Int -> Int
factorial 0 = 1
factorial n = factorial n * factorial (n-1)

-- note, i want the final function to have the exact same function signature
-- with the difference only being the name (factorial' instead of factorial)

-- working area (the answer is at the bottom)



























-- ok i trust you've made your best attempt
-- and or possibly succeeded!
-- the implementation i've gone for is the following

factorial'' :: Int -> Int
factorial'' n = fact_helper n 1
  where
    fact_helper 0 acc = acc
    fact_helper n acc = fact_helper (n-1) (acc*n)

-- you can notice in tail recursion, our recursive calls
-- ALWAYS decreases/ shrinks the inputs of the function
-- (the parameters converge towards the base case)
-- and once base case is reached, the result is flushed
-- in the form of the accumulator parameter



-- SORTING ALGORITHMS

-- okay now we quickly go through to different sorting algorithms that are good to
-- practice implementing

-- Selection sort!!

-- selection sort works like so
-- we split the list into a 'sorted' part
-- and an 'unsorted' part

-- with each sorting step, we SELECT the next element from
-- the unsorted part thats
-- either the smallest element or largest element
-- depending on if the order is descending or ascending,
-- and add it onto the sorted part of the list.
-- making sure we remove it from the unsorted list

-- please attempt to implement the sorting algo in ascending order!!
-- you may skip to the answer if you really really cannot
-- figure it out! as solving this is a good practice
-- to see if you're comfortable with recursion

-- please remember, you're able to use helper functions
-- alongside with any solution method you want
-- the answer is just one example, but theres many ways of solving
-- the same question!!

-- working space!!
-- the type signature is provided for u this time round! (lucky you!!)


-- selectionsort :: Ord a => [a] -> [a]


















-- answers!

selectionsort' :: Ord a => [a] -> [a]
selectionsort' [] = []
selectionsort' xs = smallest : selectionsort' (delete smallest xs)
  where
    smallest = minimum xs
    delete x (y:ys)
      | x /= y = y: delete x ys
      | otherwise = ys
    
-- this implementation reads super easily right?
-- where selection sort is just
-- the smallest element of the list, concatenated to a sorted list

-- super interesting right??

-- notice how we used our own function, as if it already works in
-- the recursive step! this is similar to how in proof by induction
-- we're able to use an assumption (the inductive hypothesis)
-- in our recursive step itself!

-- okay, now lets try something else, with a little less help
-- this time

-- insertion sort!

-- insertion sort, like selection sort, has a 'sorted' part
-- and an 'unsorted' part.
-- the next element of the unsorted part
-- gets 'inserted' into the correct spot in the sorted part!

-- until you reach the end of the list, and everything sorted!

-- please implement this for ascending order!

-- work space!! (good luck! try thinking of having more helper functions like before)



















-- solution!!

insertionsort' :: Ord a => [a] -> [a]
insertionsort' [] = []
insertionsort' (x:xs) = insert x (insertionsort' xs)
  where
    insert x [] = [x]
    insert x (y:ys) -- we can assume xs is sorted, as we pass in a sorted list
      | x >= y = y : insert x ys
      | otherwise = x : y : ys

-- here we defined a separate helper function called insert
-- and all we're doing is inserting x, which is from
-- the 'unsorted part'
-- into the sorted part (insertionsort' xs)

-- now onto quicksort!!!

-- this should start being a lot more easier to think of now!

-- quicksort works as so,
-- you pick an element as a pivot, which can be any element from the list.
-- and left of the pivot, you place all elements either smaller than or equal
-- to the pivot, and right of the pivot, you place all the rest of the elements
-- of course that is for ascending order, if it was descending you'd put the 
-- greater elements on the left and vice versa
-- you then sort both sides of the pivot using what we just did above

-- in that way, you place the pivot in between, two sorted lists
-- where the left sorted list is always smaller than or equal the pivot
-- and right sorted list, always greater

-- workspace (now implement it!!)




















-- solution!!

-- okay, this implementation is
-- actually really really simple
-- as you're literally translating one to one what the english
-- instructions are telling you

quicksort' :: Ord a => [a] -> [a]
-- first for some base cases
quicksort' [] = []
-- now for the magic!
quicksort' (x:xs) = quicksort' [y | y <- xs, y <= x] ++ [x] ++ quicksort' [y | y <- xs, y > x]
-- of course we can make this much more readable, by using
-- where clauses, but essentially this recursive step is exactly how we
-- defined quicksort in english!
-- we're putting the pivot, in between two lists, where left is smaller than or equal the pivot
-- and right is larger than the pivot. with both sides also being sorted!


-- ok, now for something scarier!!
-- mergesort!!

-- before implementing mergesort
-- I want you to implement the merge function, which will be used as
-- a helper function!!

-- merge, takes in two SORTED lists, and merges them into a single SORTED list
-- please when implementing it, use the fact that the two parameter lists
-- are already assumed to be SORTED

-- work space!!

-- merge :: Ord a => [a] -> [a] -> [a]





















-- ok, so now for your solution!!

merge' :: Ord a => [a] -> [a] -> [a]
merge' [] ys = ys
merge' xs [] = xs
merge' (x:xs) (y:ys)
  | x <= y = x : merge' xs (y:ys)
  | otherwise = y : merge' (x:xs) ys

-- now with merge, i want to introduce the splitAt standard library function
-- splitAt has the function signature of
-- splitAt :: Int -> [a] -> ([a], [a])

-- splitAt takes an index, and a list, and returns a tuple
-- of the original list split at the index

-- so something like splitAt 3 [1,2,3,4,5]
-- returns ([1,2,3], [4,5])

-- there are also two other standard library functions
-- take and drop!

-- take has the function signature
-- take :: Int -> [a] -> [a]

-- drop has the function signature
-- drop :: Int -> [a] -> [a]

-- where take, takes an amount, and a list
-- and returns that amount of elements from the list
-- so take 3 [1,2,3,4] returns [1,2,3]

-- and drop, takes an amount and a list
-- and returns a list, with an amount of elements
-- dropped from the start
-- so drop 3 [1,2,3,4] returns [4]

-- now for the big challenge!

-- please implement
-- take'
-- drop'
-- and splitAt'

-- after you've defined take' and drop'
-- you may use these in splitAt' if you wish.

-- btw, if take or drop has a number greater than the amount of elements in the list
-- its all good to just return the entire list/ empty list

-- workspace (good luck!!)




























-- solutions!!

take'' :: Int -> [a] -> [a]
take'' 0 _ = [] --  on implementation, be real careful
take'' _ [] = [] -- about your base cases!!
take'' x (y:ys) = y : take'' (x-1) ys

drop'' :: Int -> [a] -> [a]
drop'' 0 xs = xs
drop'' n (x:xs) = drop'' (n-1) xs

splitAt'' :: Int -> [a] -> ([a], [a])
splitAt'' n xs = (take'' n xs, drop'' n xs)

-- you can see how nice splitAt becomes with the 
-- take and drop functions used as helper functions!!

-- ok now for mergesort!! the monster!!

-- mergesort goes like this:
-- mergesort, splits up the list by half, and half, and half
-- until each of the split up lists contain only a single element!!

-- and then you take two lists, and merge them!!
-- (as a single element list is sorted by default!)

-- until you've merged them all, and return a single, sorted list!!

-- okay! now implement!!!

-- (feel free to use the helper functions we've defined prior!)
-- (be sure to look at the assumptions of each)
-- (of your helper functions if you used them!)

-- workspace
































-- solution!
-- we'll be using our helper functions we've defined at the start!

mergesort' :: Ord a => [a] -> [a]
mergesort' [] = []
mergesort' [x] = [x] -- this is necessary as we want it
-- to stop splitting at single element lists!!
mergesort' xs = merge' (mergesort' left) (mergesort' right)
  where
    (left, right) = splitAt'' (length' xs `div` 2) xs


-- CORRECTNESS!!

-- Hoare Triples are strings of three parts
-- {Precondition} Program {Postcondition}

-- preconditions are just logical formulae
-- that describe the initial constraints
-- on the function/ program's parameters/ inputs

-- program is just the program/ function itself

-- postconditions are just logical formulae
-- that describe the final constraints
-- on the function/ program's output!

-- basically, if all inputs satisfy the precondition
-- and all outputs satisfy the post condition

-- then your program is correct!

-- for correctness of recursive functions
-- you also need to consider a recursive variant!!

-- a recursive variant is just a part of your code
-- that uses the function's parameters,
-- and 'shrinks' per recursive call

-- this is to ensure your recursive function
-- eventually converges to the base case.

-- if a recursive function does not have a recursive variant
-- you would see how the recursive function would
-- never reach the base case, and thus loop forever, which is a no no!!!


-- HASKELL PREDICATES

-- are just haskell functions that return a boolean!!
-- it's the same idea as predicates in discrete maths/ logic

-- these are used sometimes to help test for correctness
-- in haskell functions
