module Problems where

import Prelude hiding (lookup)
import GHC.Conc (par)
import Control.Exception.Base (patError)

{-

enum Ordering {
  LT, GT, EQ
}

-}

-- 0-9
-- infixr, infixl, infix

-- (1 + 2) + 3
-- infixl: +, -, *, /, `div`
-- infixr: $, **, ^
-- infix: ==, /=, <=, ...

($$) :: (a -> b) -> a -> b
f $$ x = f x
-- ($$) f x = f x

infixr 0 $$

-- 01. Да се дефинира функция lookup, която намира
-- първия елемент (отляво на дясно) в списък,
-- който изпълнява даден предикат.

lookup :: (a -> Bool) -> [a] -> a
lookup p lst =
  case filter p lst of
    [] -> error "no such element"
    x:_ -> x

-- 02. Да се дефинира функциите sortBy и groupBy от миналия път.
-- Да се реши задача 11 от предния път, като хората
-- се групират по възраст в намаляващ ред, а при
-- множество хора в група - да се сортират
-- лексикографски по техните имена.
-- <

partition :: (a -> Bool) -> [a] -> ([a], [a])
partition p lst = (filter p lst, filter (not . p) lst)

-- partition = filter p + filter (not . p)

-- [1,-1,2,4,2]
sortBy :: (a -> a -> Ordering) -> [a] -> [a]
sortBy _ [] = []
sortBy cmp (pivot:xs) = sortBy cmp lt ++ [pivot] ++ sortBy cmp geq
  where
    (lt, geq) = partition ((== LT) . (`cmp` pivot)) xs

groupBy :: (a -> a -> Bool) -> [a] -> [[a]]
groupBy _ [] = []
groupBy p (x:xs) =
  (x : takeWhile (p x) xs) : groupBy p (dropWhile (p x) xs)

-- span = takeWhile p + dropWhile p

type Person = (String, Int)

-- sort desc by age, sort asc by name
sortPeople :: [Person] -> [Person]
sortPeople = sortBy cmp
  where 
    cmp :: Person -> Person -> Ordering
    cmp (name1, age1) (name2, age2) =
      case age1 `compare` age2 of
        LT -> GT
        EQ -> name1 `compare` name2
        GT -> LT

groupByAge :: [Person] -> [[Person]]
groupByAge = groupBy (\p1 p2 -> snd p1 == snd p2) . sortPeople

people :: [Person]
people =
  [ ("Cindy", 22)
  , ("Bob", 34)
  , ("Alex", 22)
  , ("Dora", 22)
  , ("Ema", 20)
  ]

-- 03. Да се дефинира функция maximumBy, подобна на тези от задача 01.
maximumBy = undefined

-- 04. (Задача от контролно 1 на Информатика/СИ, 2025-2026г.)
-- Музикално произведение ще представяме като наредена четворка,
-- състояща се от име, изпълнител, жанр и времетраене (в секунди).
-- Плейлист ще представяме като списък от музикални произведения.
-- Да се дефинират следните функции:

type Playlist = () -- да се напише типът

duration :: Playlist -> Int
duration = undefined

shorterThan :: Int -> Playlist
shorterThan = undefined

-- списък от уникалните изпълнители
artists :: Playlist -> [String]
artists = undefined

-- списък от имената на песните от най-често
-- срещаните жанрове
mostPopularGenre :: Playlist -> [String]
mostPopularGenre = undefined


-- 05. Да се дефинира функцията accumulate в Haskell.
-- Какъв е нейният тип?

accumulate
  :: Ord a
  => (b -> b -> b)
  -> b
  -> a
  -> a
  -> (a -> b)
  -> (a -> a)
  -> b
accumulate op nv a b term next
  | a > b = nv
  | otherwise = term a `op` accumulate op nv (next a) b term next

-- accumulate op True 1 n (\x -> even x)

-- 06. Използвайки функцията accumulate от задача 05,
-- да се дефинират следните функции. Допълнете типовете,
-- ако е необходимо.

-- x == f(x)

isFixpoint :: Eq a => (a -> a) -> a -> Bool
isFixpoint f x = x == f x

-- списък от всички неподвижни точки на функцията
-- в дадения интервал
fixpoints :: (Eq a, Num a, Ord a) => (a -> a) -> a -> a -> [a]
fixpoints f a b =
  accumulate (++) [] a b (\i -> if isFixpoint f i then [i] else []) (+ 1)

-- намира стойността x в интервала [a;b],
-- за която f(x) има минимална стойност
argmin f a b = undefined

-- 07. Да се дефинират следните два комбинатора:

(&&&) :: (a -> b) -> (a -> c) -> a -> (b, c)
(&&&) f g x = (f x, g x)

on :: (b -> b -> c) -> (a -> b) -> a -> a -> c
on op f x y = f x `op` f y

infixl 4 `on`

-- sort asc by age, sort asc by name
sortPeople' :: [Person] -> [Person]
-- sortPeople' = sortBy (\(name1, age1) (name2, age2) -> (age1, name1) `compare` (age2, name2))
-- sortPeople' = sortBy (\p1 p2 -> f p1 `compare` f p2)
  -- where
    -- f = snd &&& fst
sortPeople' = sortBy (compare `on` snd &&& fst)

-- 08. Да се дефинира функция, която приема цяло положително
-- число n и списък от елементи и връща списък от всички
-- подинтервали с дължина n на оригиналния списък.

suffixes :: [a] -> [[a]]
suffixes [] = [[]]
suffixes lst@(_:xs) = lst : suffixes xs

suffixes' :: [a] -> [[a]]
suffixes' = scanr (:) []

-- [1,2,3,4,5] ~> 
intervals :: Int -> [a] -> [[a]]
intervals n lst = map (take n) $ filter ((>= n) . length) $ suffixes lst

-- [1,2,3] ~> [1,2], [2,3]
