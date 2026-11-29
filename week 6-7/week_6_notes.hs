import Text.Read (look)
-- NOTE, PLEASE READ ALONG THE NOTES COMPLETELY 
-- AND FOLLOW WHAT I ASK OF U!!! PLEASEE!!

-- ALSO NOTE, THESE NOTES ARE NOT EXACT TO HOW I TAUGHT OR WHAT I TAUGHT 
-- (there is asterisks next to content i added*/ expanded** in these notes)
-- (but was sadly not taught in person due to underpreparedness, and/ or time)
-- (there is a minus sign next to content i removed from the list of stuff)
-- (because i feel like week 6 notes are getting too long)
-- IN THE SESSIONS RAN IN WEEK 6

--THE FOLLOWING CONTENTS:
-- - basics
--   - functions
--   - typings **
--   - typeclasses **
--   - constants*
-- - reading errors/ error codes *
-- - if statements
-- - guards
-- - pattern matching **
-- - lists
--   - texas ranges
--   - list methods
--   - list comprehension **
-- - tuples
-- - infix, prefix, suffix notation 
-- - currying -
-- - partial application -
-- - structural induction  -


-- install GHC, you can check out my install_ghc.md notes
-- if you're unable to get it set-up properly

-- if you have ghc, please run `ghci` in your command-line/ terminal
-- its the interactive version of ghci so you don't have to compile over and over

-- in order to load in a .hs source code file into ghci,
-- you use `:l path/to/file.name`

-- if you edited the file and saved it, you can do
-- `:r` inside ghci for the source code to be reloaded in


-- ok lets start!!


-- in haskell, to define a function, you just write the function name
-- its parameters, equals, and then the rest of your function
-- please note that all functions have one parameter

-- so for example
func a b c = a + b + c

-- ok, but we didn't define any types... thats pretty bad practice
-- we might accidentally put in a value to the function
-- which the function never assumed could be a value you'd put in there

-- for example what if i put in, func "wassup" "my" "mentees!!"
-- what do we get???

-- <interactive>:2:1: error: [GHC-39999]
-- No instance for `Num String' arising from a use of `func'

-- dafaq does that mean?????

-- well
--  here is the 👇 line number and 👇 here is the error code
-- <interactive>:2:1: error: [GHC-39999]

-- you can search up a few common error codes in haskell's error index
-- https://errors.haskell.org
-- in there they also provide common examples of when the error may arise
-- and how you can fix it!!! so its super useful!!!!!1


-- try uncommenting, running then searching up the 
-- following errored code's error code, and try to fix it
-- via the error index!!

-- f :: [Int] -> Int
-- f [1..10] = 0 
-- f _ = 1 

-- ok back to topic, so we want to somehow stop errors from happening
-- due to mismanaged parameter types
-- we can fix this by using typing!!!

-- in haskell, to define something of a type, you use the :: operator next to the name

-- so the following function
isPythagoreanTriple a b c = a^2 + b^2 == c^2

-- can now be typed!
isPythagoreanTriple :: Int -> Int -> Int -> Bool
-- (please take notice of how types always start with capital letter)
-- (and variables/ functions do not)

-- notice that the three parameters a b c, is shown to have types Int Int Int
-- and the last type, after the last arrow is of type Bool

-- what if we wanted a function that could be more than just the integers??
-- well we can use generics!!

-- basically we use undefined variables as types,
-- or better known as, type variables!
-- basically, rather than specifically naming a type, you put in a placeholder
-- for the type, that represents it could be ANY type!!

-- take the following code that flips a function's parameters around
-- then calls the function
flip :: (a -> a -> b) -> a -> a -> b
flip f x y = f y x
-- take notice how in our typing, we need to make sure the function's parameters
-- are of the same type, so we can safely flip them without any type errors

-- and take notice of how our return type in the flip function is the same type
-- as the return type in the function flip takes in

-- as we know applying the function will yield a return value of that type
-- simply by definition of types!! how powerful!!


-- ok, but thats gg fucking ez
-- lets try something with a little more nuance

-- try uncommenting the following code

-- generalisedFunc :: a -> a -> a -> a
-- generalisedFunc a b c = a + b + c

-- works the same as before, type variables so we can put in any types
-- not just Int and not just Float

-- but wait, when we try to load it, what do we get?

-- week_6_notes.hs:73:27: error: [GHC-39999]
-- No instance for `Num a' arising from a use of `+'

-- whats that mean? well we can see the error message under there
-- its saying, there isnt an instance Num a, which came from the use of
-- the + operator

-- Num is what we'd call a type class

-- basically, with types, come with a couple methods specific to the types
-- a type class is sorta like a superclass for types, containing methods which
-- those types can use

-- an example is with Int, you can use the + operator
-- but not with Char, as you can't add characters
-- BUT, with Float, you can still use the + operator
-- and so on so forth with other operators that both Ints and Floats can use

-- so rather than redefining allat, what you can do is
-- have a sort of 'superclass' that has all the operators that all NUMBERs share
-- and have each separate numerical types be a child of that numerical superclass

-- ergo, voila, we have the Num typeclass

-- in order to specify that a type variable is actually under a type class, we do

slightlyMoreSpecificButStillGeneralisedFunc :: Num a => a -> a -> a -> a
slightlyMoreSpecificButStillGeneralisedFunc a b c = a + b + c

-- note that before the type definition, the type classes come with a thick arrow.
-- multiple typeclasses can also be defined under a typeclass likeso

addWhenRightIsGreaterSubtractOtherwise :: (Ord a, Num a) => a -> a -> a
addWhenRightIsGreaterSubtractOtherwise x y = if y > x then x + y else x - y

-- why did we have to add Ord into there? well the Ord typeclass specifies
-- comparisons, such as >=, >, <, <=
-- and we want our elements of type a, to use those comparisons
-- so we specified that type a, is covered by Ord!

-- we can also have constants, so we dont have to use magic numbers!!
-- simply by doing
pi :: Double
pi = 3.14159265
-- because of how only types can have a capital letter at the start
-- constants here also are just lowercase, unlike usual conventions


-- hold up, wait a minute, go back go back
-- what did we use there before talking about constants tho?
-- was that.. was that... an IF STATEMENT!?!?

-- yes! you can use if statements via if ... then ... else ... 
-- note that there must always be an else, as you cannot have functions that return
-- nothing in haskell!! (unless we do some monadic stuff 😨 spooky words)

-- in fact theres a couple ways of doing branching in haskell

-- if statements like before
outputLargerDoubled :: (Ord a, Num a) => a -> a -> a
outputLargerDoubled a b = if a > b then a*2 else b*2
-- if ..some true or false conditional.. then ..some code.. else ..some other code..

-- theres also whats called guards
multWhenRightIsGreaterDivOtherwise :: Int -> Int -> Int
multWhenRightIsGreaterDivOtherwise a b
  | b > a = a * b
  | otherwise = div a b
-- where we have pipes below
-- | ..some boolean conditional.. = ..some code..
-- | ..use `otherwise` for default option if no condition fits.. = ..some code..

-- also did u see that? we use a function called div, thats just integer division
-- but div a b feels a little weird
-- you wouldn't use / 1 2, to mean 1 / 2 would u??
-- so in haskell we can do something nice, and thats putting functions inbetween two
-- parameters for easier reading

-- take for example 5 mod 2, in haskell to write it that way you use the backticks
-- ` operator. please note its the backtick `, located below your escape key
-- and not the apostrophe '

-- so 5 mod 2 is just
mod5And2 :: Int
mod5And2 = 5 `mod` 2

-- we'll talk more about this notation stuff later
-- anyways

-- when we define functions
-- just like in maths, we can define them quite recursively
-- take for example the fibonacci numbers
-- in maths, we'd just define it like so

fib 0 = 1 -- cuz fibonacci at 0 is 1
fib 1 = 1 -- cuz fibonacci at 1 is 1
fib n = fib (n - 1) + fib (n - 2) -- cuz fib at n, is the sum of last 2 nums

-- in fact, we can do the same in haskell!! uncomment the top fib definition
-- and see what happens!!

-- well, did u see?
-- no errors!! infact if you type inside ghci
-- fib 6
-- you'll get the fibonacci number at 6!! which is 13! see!!

-- do you feeel how mathematically inspired functional languages
-- like haskell is now!?

-- anyways, why the fib 0 = 1 and fib 1 = 1 base cases works as a definition
-- in haskell is because of something called pattern matching

-- in haskell, whenever a function is called
-- it looks back into its function definitions
-- from the first definition to the last

-- so in the fibonacci example, when we ran fib 6
-- it first checks if 6 matches with the parameter
-- in the first instance of the fib definition: fib 0 = 1
-- well 6 does not match with 0, so it goes to the next

-- fib 1 = 1
-- turns out, 6 does not match with 1 neither

-- so it goes to the next definition
-- fib n = ...

-- ohhh snap!! because we just used a parameter/ variable
-- and variables can be ANY value, constrained by only its type
-- 6 does match with ANY value

-- so fib 6 runs as according to the fib n = ... definition of fib


-- we can use pattern matching in an even broader way
-- let me introduce you the concept of lists

-- a list is very much just a dynamically sized array
-- where a list can have however many items as you want (hardware allowing)
-- but the items must be the same type

-- to do typing for a list you use square brackets []
-- with  the type of the element inside

-- so
returnList :: a -> a -> a -> [a]
returnList a b c = [a,b,c]

-- note that you can't have a type of []
-- as a list with a type, can still be empty
-- so having a type for that doesnt make sense

-- we can write lists like the pythonic way
increasingNumbersFrom1To10 :: [Int]
increasingNumbersFrom1To10 = [1,2,3,4,5,6,7,8,9,10]

-- and just like python, we can also do ranges, a.k.a texas ranges
better1To10 :: [Int]
better1To10 = [1..10]
-- where we do .. meaning "im too lazy to write it down use ur imagination"
-- similar to how we write ranges in normal maths notation

-- and just like in normal maths notation, values can have a next value
-- to demonstrate a sort of 'step' between elements
evenVals0To10 :: [Int]
evenVals0To10 = [0,2..10]
-- this gets us [0,2,4,6,8,10]


-- try typing the following into ghci
-- to hopefully get the list counting down from 69 to 1
-- [69..1]

-- what did u get?? are u confused?
-- you might be asking me now, why?!?!? why must this happen!? how come!?!?!? all of my life amounts to nothing now!!!!!!!

-- first of all calm down silly mentee, im here for you, and i will be here for you
-- second of all
-- this is due to how haskell internally defines ranges, and how if theres no step
-- it always assumes that your step value is +1
-- so because of that, we need the next value of the list, as a sort of step

-- so something like
properGoingDownNums = [10,9..1]
-- [10,9,8,7,6,5,4,3,2,1]

-- if we don't include the last number, the one after the two dots
-- the resulting list becomes INFINITE INFINITE INFINITE INFINITE INFINITE INFINITE ..

-- try writing in ghci (note, to stop it, you can do ctrl+c/ cmd+c for macs i think)
-- [1..]

-- you can also do steps
-- [1,3..]


-- lists are super cool!
-- there are also methods you can use on your lists

-- for example the : operator, or the concatenate operator
-- adds an element to the head of the list
-- so 1:[1,2,3,4]
-- becomes [1,1,2,3,4]

-- in fact, all lists are actually just elements concatenated to the empty list
-- in haskell the [a,b,c] notation is just sugar
-- for a:b:c:[]
-- this will be useful for later when we talk more on pattern matching!!

-- lists can also have other lists appended onto the end with the ++ operator
-- so you can do something like [1,2,3] ++ [2,3,4]
-- this is considerably slower than just adding a single element to the head
-- as you can imagine, by the fact that all lists are just
-- concatenations of elements to the empty list

-- like in sets in maths, we can also use set builder notation!!
-- except we call this, list comprehension (like in python!)

-- to use list comprehension, we start with a list, pipe, what the elements will be
-- based off on, and any conditions that must hold for each element in the list

-- so for example, lets say i want a list of all even square numbers from 1 to 100

evenSquares :: [Int]
evenSquares = [x^2 | x <- [1..10], even (x^2)]

-- we can have even more variables in our set builder notation, and
-- the lists these variables are based off on could be infinite too
-- which just results in a list comprehension thats infinite aswell
-- for example if we want all the pythagorean triples EVER

allPythTriple :: [(Int, Int, Int)]
allPythTriple = [(a,b,c) | c <- [1..], b <- [1..c], a <- [1..b], a^2 + b^2 == c^2]

-- if you type in ghci, allPythTriple
-- you'll see it trying to load in everything

-- take note of two things, for one, b's list is defined in terms of c,
-- and a's list is defined in terms of b
-- thats because you can think of this as a bunch of nested for loops
-- where c is the biggest outside loop, b the second, and a the third

-- if you had all three lists be infinite lists
-- you'll always be stuck on c = 1, b = 1, and a = whatever the fuck the element is on
-- which causes some issues

-- you also should notice that i used some wonky parenthesis
-- which even extended into our type definition

-- does this remind you of when we declared multiple type classes??

-- well these parenthesis are known as tuples
-- the same tuples you'd see in maths in fact!! 
-- an example being coordinates (x, y)
-- or vectors! (x, y) again lol

-- in a tuple, the ordering matters, cus the location of the element
-- has a sort of meaning in a tuple, like in coordinates
-- the left element in the tuple always means the x-axis coord
-- and right element in the tuple always means the y-axis coord

-- in a sense, you can imagine that each element in a tuple has its own type
-- thats why when we write out types for tuples, we define each element's type

pairOfLetterAndNumber :: (Char, Int)
pairOfLetterAndNumber = ('C', 4)

-- you can see the first part of the tuple can always ever be a character
-- and second can always ever be an int


-- like with just regular ol' numbers
-- you can do pattern matching on both lists and tuples!!

-- for example, say we want to pattern match on a tuple with 0 on first element
-- and return the second element when it is zero, otherwise return first element

getSecondIf0 :: (Num a, Eq a) => (a, a) -> a
getSecondIf0 (0, x) = x
getSecondIf0 (x, _) = x
-- notice how for one parameter i type matched it to the underscore? _
-- thats call the wildcard

-- basically its when i dont care about a parameter, and want to throw
-- it outta there!! thats when i use the underscore!!

-- alternatively you can use the fst and snd methods, to get left element and right
-- element of a tuple

-- fst (1,2) gets u 1
-- snd (1,2) gets u 2

-- be careful though, as fst and snd relies on assumption
-- that its only two elements in your tuple, when you can have tuples
-- of whatever size you want, so long as you have its typing

-- fst and snd can be re-implemented by yourself using pattern matching
-- alone! can you try to implement it real quick?? here's the typing as a hint

fst' :: (a, b) -> a
snd' :: (a, b) -> b

-- please implement fst'' and snd'' by yourself now! 
-- remember to write down the typings too!!

-- workspace






































-- the answers here!

fst' (a, b) = a
snd' (a, b) = b

-- so incredibly nice right!?


-- anyways, remember what i told u guys about lists being all concatenations
-- to the empty list? aka 1:2:3:[] == [1,2,3] ??
-- well u can do list comprehension using that fact aswell!!

head' :: [a] -> a
head' (x:xs) = x

-- where x is the last concatenated item, being at the front of the list
-- and xs is the rest of the list

-- you can also get the first two, or three, or however many

firstTwo :: [a] -> (a,a)
firstTwo (x1:x2:xs) = (x1, x2)
-- but be careful! this is pattern matching only on lists with 2 or more elements
-- why 2 or more? well thats because xs could be pattern matched to the empty
-- list [], which also means head' accepts only lists with at least 1 element
-- any less and you get runtime errored!! yipes 😨


-- to prevent errors, we use base cases to cover for empty lists
-- for example

headOfIntListUnlessEmptyInWhichGiveMe67 :: [Int] -> Int
headOfIntListUnlessEmptyInWhichGiveMe67 [] = 67
headOfIntListUnlessEmptyInWhichGiveMe67 (x:xs) = x
-- note that we use parenthesis around x:xs, so that haskell knows
-- its a single operation (concat) that we're using
-- and not a weird malformed parameter name

-- you can also do base cases on lists with exactly 1 element, or exactly 2
-- like so
tickleMe :: [a] -> String
tickleMe [_] = "hahaha ok ok stop"
tickleMe [_, _] = "HAHAHAHA OMG WAIIT--"
tickleMe _ = "ok thats enough 🐱✋"

-- notice we're using the wildcard again, as i never actually use those parameters



-- ok back to that one time when i was talking about mod and div
-- do u remember?
-- 1 mod 2 in haskell is written as
mod1And2 :: Int
mod1And2 = mod 1 2

-- infact all functions in haskell, including the operators are written
-- with the function at the start, and parameters afterwards

-- this is called prefix notation, because the methods are at the start

-- in normal maths, we usually put operators in between parameters

-- that is called infix notation
-- so 1 + 1, 2 * 2, 3 ^ 2 etc.

-- similar to how we can use infix notation for functions using backticks
-- we can use prefix notation for operators using parenthesis!
addition :: Int -> Int -> Int
addition a b = (+) a b

-- we can also define infix operators by using parenthesis around the name
(!$) :: Int -> Int -> Int
(!$) a b = mod a b

lookAtMeMamaImInfixNow :: Int
lookAtMeMamaImInfixNow = 6 !$ 7
-- if you use non alphabetical letters, then you can use your infix operator
-- directly as an infix operator
-- but alphabetical names still require the backticks sadly


