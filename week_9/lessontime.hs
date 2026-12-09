
-- ADT Abstract Data Types


-- define some datatypes

data Int' = One | Two | Three | Four-- ..--values of the datatype 

checkIsOne :: Int' -> Bool
checkIsOne One = True
checkIsOne _ = False



-- enum



data DaysOfTheWeek = Monday | Tuesday -- ..
-- recursive data types

data Day = DayNumber Int | Monday' | Tuesday' | Wednesday deriving (Show, Eq)

day2daynum :: Day -> Int
day2daynum (DayNumber x) = x
day2daynum Monday' = 1
day2daynum Tuesday' = 2

-- ...

-- typeclasses, Eq, Ord, Num, Read, Show


-- Eq (equalities)
-- ==  /=

-- Ord 
-- > < >= <=

-- Num
-- + * abs 

-- Show
-- printStrLn -- IO only (monadic programming) DONT CONSIDER
-- show -- it allows you to turn a value into a string to be printed

data IntVector = IntVector Int Int deriving Show

-- integer vector addition
(#) :: IntVector -> IntVector -> IntVector
(IntVector a b) # (IntVector c d) = IntVector (a + c) (b + d)

-- -- scalar multiplication with integer vector
-- (&) :: Integral a => a -> IntVector -> IntVector
-- x & (IntVector a b) = IntVector (x * a) (x * b)

-- recursive datatypes
data OurList a = EmptyList | Concat a (OurList a) -- concatenate element to the front of list
--   [a] = [] | x:[x]

-- [1,2,3,4,5],  1:2:3:4:5:[]

-- binary tree
data Tree a = EmptyTree | Node a (Tree a) (Tree a)

-- empty tree is height of 0
-- a single node tree is height of 1
--    1
--   /\
--  2 3
-- /
-- 4
-- height of 3 

-- implement using recursion
treeHeight :: Tree a -> Int
treeHeight EmptyTree = 0
treeHeight (Node _ a b) = 1 + max (treeHeight a) (treeHeight b)

--             mirrored
--    1                  1
--   / \                / \
--  2   3              3   2
-- /                        \
-- 4                         4
-- implement using recursion
treeMirror :: Tree a -> Tree a
treeMirror EmptyTree = EmptyTree
treeMirror (Node x a b) = Node x (treeMirror b) (treeMirror a)

-- structural induction (maths 😭🥀😨🤮😩🤮)


-- working with weak induction mostly

-- 3 steps of any proof by induction??

-- base case

-- inductive hypothesis (assumptions)

-- proving an inductive step




-- prove that
-- treeHeight x == treeHeight . treeMirror x

-- . is function composition

-- f(g(x)) == f . g x


-- base case
-- prove treeHeight EmptyTree == treeHeight . treeMirror EmptyTree
-- LHS
--  treeHeight EmptyTree = 0          by definition of treeHeight
-- RHS
--  treeHeight . treeMirror EmptyTree
--    = treeHeight (treeMirror EmptyTree)     by def of function composition
--  treeHeight (treeMirror EmptyTree) = treeHeight EmptyTree        by def treeMirror 
-- treeHeight EmptyTree = 0 by definition of treeHeight
-- LHS = RHS, base case holds

-- inductive hypothesis
-- assume for some Tree, k, this works
-- treeHeight k == treeHeight . treeMirror k

-- inductive step
-- prove
-- treeHeight (Node _ a b)
-- == treeHeight . treeMirror (Node _ a b)

-- LHS
-- treeHeight (Node _ a b)
--  = 1 + max (treeHeight a) (treeHeight b)    by def. of treeHeight
-- RHS
-- treeHeight . treeMirror (Node _ a b)
-- treeHeight (treeMirror (Node _ a b))     by def. function composition
-- treeHeight (Node _ (treeMirror b) (treeMirror a))   bydef treeMirror
-- 1 + max (treeHeight (treeMirror b)) (treeHeight (treeMirror a))   bydef treeHeight
-- 1 + max (treeHeight . treeMirror b) (treeHeight . treeMirror a) bydef function composition
-- 1 + max (treeHeight b) (treeHeight a) = LHS  by commutativity of max
-- RHS = LHS, QED

-- inductive step
-- prove
-- treeHeight (Node a (Tree x) (Tree y)) == treeHeight . treeMirror (Node a (Tree x) (Tree y))
-- 3 steps of proof by induction
-- show base case is valid
-- assume inductive hypothesis
-- show inductive step is valid




-- [a] = [] | x:xs where xs is a list of type [a]

-- reverse :: [a] -> [a]
-- reverse [] = []
-- reverse (x:xs) = reverse xs ++ [x]

-- length :: [a] -> Int
-- length [] = 0
-- length (x:xs) = 1 + length xs

-- ++ :: [a] -> [a] -> [a]
-- xs ++ [] = xs
-- [] ++ xs = xs
-- xs ++ ys = 


-- prove length xs == length . reverse xs



-- hoare triples
-- {Pre condition} Function/ program {Post condition}



-- merge
-- pre condition: the arguments are lists that are sorted
-- post condition: a single list that contains all the elements from the two argument lists
--- and also sorted

-- predicateFunction xs = sort xs == xs




-- invariant is just a condition that always is true, no matter the loop amount
-- variants are for recursion
-- input space shrinks over time, to reach base case

-- more about this VERY IN DETAIL IN YEAR 2


-- implement zipWith'

-- recursively
-- list comprehension
-- maybe with other higher order functions (you're allowed to use zip)
zipWith' :: (a -> b -> c) -> [a] -> [b] -> [c]
-- zipWith' (\x y -> x + y) [1,2,3] [2,3,4] = [3, 5, 7]
zipWith' f xs ys = map (\(x, y) -> f x y) (zip xs ys)

-- recursive
-- higher order
foldl1 :: (a -> a -> a) -> [a] -> a 
foldl1 f (x:xs) = foldl f x xs 

-- recursive
-- higher order
foldr1 :: (a -> a -> a) -> [a] -> a
foldr1 f xs = foldr f (last xs) (init xs)

-- list before last elem  last is last elem
-- init last
-- head tail
-- head is first elem tail is list after first element