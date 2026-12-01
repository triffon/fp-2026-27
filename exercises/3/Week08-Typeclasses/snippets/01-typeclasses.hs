-- Typeclass = множество от типове, които поддържат определени операции
-- (нещо като интерфейс). Ограничението (Num a) => казва: "a е произволен тип,
-- стига да е числов", т.е. f работи еднакво за Int, Integer, Double...
f :: (Num a) => a -> a
f x = x + 5

-- Тук ни трябва само сравнение (<=, >), затова най-слабото достатъчно
-- ограничение е Ord - quicksort работи за числа, символи, низове, списъци...
quicksort :: (Ord a) => [a] -> [a]
quicksort [] = []
quicksort (x:xs) = quicksort lower ++ [x] ++ quicksort higher
  where
    lower = [y | y <- xs, y <= x]
    higher = [y | y <- xs, y > x]


-- Кое ограничение да сложим в сигнатурата:
--  - само аритметика (+, -, *)            -> Num
--  - ==, /=                               -> Eq
--  - <, <=, >=, >, min, max               -> Ord
--  - деление (/) или само Float и Double  -> Fractional
--  - div, mod или само Int и Integer      -> Integral
--  - sqrt, pi, sin, **                    -> Floating
--  - тип, който трябва да се отпечатва    -> Show
-- Правило: избираме възможно най-слабото ограничение, което позволява
-- използваните операции - така функцията работи за повече типове.
-- В ghci :t f показва изведения тип: f :: Num a => a -> a.

-- Числовите литерали са полиморфни: 0 не е непременно Int, а "каквото и да е
-- число" - типът му е (Num a) => a и се определя от контекста, в който се ползва.
zero :: (Num a) => a
zero = 0

-- За да извикаме show, типът трябва да е в Show - ограничението се пише в сигнатурата.
describeTwice :: (Show a) => a -> String
describeTwice x = show x ++ " " ++ show x

-- Няколко ограничения се изреждат в скоби, разделени със запетая.
-- Тук елементите (a) трябва да се сравняват, а резултатът (b) е произволно число.
countGreater :: (Ord a, Num b) => a -> [a] -> b
countGreater x xs = sum [1 | y <- xs, y > x]

-- Ограниченията може да са и върху една и съща променлива:
-- сравняваме с 0 (Ord) и събираме (Num).
sumPositive :: (Ord a, Num a) => [a] -> a
sumPositive xs = sum [x | x <- xs, x > 0]

-- Ако ограничението е прекалено слабо, GHC отказва да компилира:
-- wrong :: (Eq a) => a -> a -> Bool
-- wrong x y = x < y -- грешка: Eq дава само == и /=, за < трябва Ord

main :: IO()
main = do
    print $ f (5 :: Int)                 -- 10
    print $ f (2.5 :: Double)            -- 7.5
    print $ quicksort [3, 1, 2 :: Int]   -- [1,2,3]
    print $ quicksort "haskell"          -- "aehklls" - Char е в Ord
    print $ quicksort ["pear", "apple"]  -- ["apple","pear"] - списъците се сравняват лексикографски
    print $ zero + (1 :: Int)            -- 1
    print $ zero + (0.5 :: Double)       -- 0.5
    print $ describeTwice 'x'            -- "'x' 'x'"
    print $ describeTwice [1, 2 :: Int]  -- "[1,2] [1,2]"
    print (countGreater 2 [1, 3, 5 :: Int] :: Int)  -- 2
    print (countGreater 'c' "haskell" :: Double)    -- 6.0
    print $ sumPositive [3, -1, 2 :: Int]           -- 5
