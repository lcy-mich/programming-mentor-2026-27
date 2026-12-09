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

-- say we want to get the first pythagorean triple that adds up to be greater than 10000
-- we can use list comprehension and infinite lists