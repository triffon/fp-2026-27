main :: IO()
main = do
    print $ swap (1, 2)               -- (2,1)
    print $ swap ("a", "b")           -- ("b","a")
    print $ sumTriple (1, 2, 3)       -- 6
    print $ sumTriple (1.5, 2.5, 3.0) -- 7.0
    print $ addPairs (1, 2) (10, 20)  -- (11,22)
    print $ scale 3 (1, 2)            -- (3,6)
    -- Ламбда също може да приема образец вместо име на аргумент.
    print $ (\ (x, y) -> x * y) (3, 4)                                      -- 12
    print $ map (\ (name, age) -> name ++ " is " ++ show age) [("Ann", 20), ("Bob", 25)] -- ["Ann is 20","Bob is 25"]
    -- fst/snd работят само за двойки; за тройки ползваме pattern matching.
    print $ fst (1, 'a')              -- 1

-- type може да има параметри: Pair a е синоним на (a, a) за всяко a.
-- Синонимът не е нов тип - (1, 2) е едновременно (Int, Int) и Pair Int.
type Pair a = (a, a)
type Triple a = (a, a, a)

-- Pattern matching по двойка/тройка в аргументите ...
swap :: Pair a -> Pair a
swap (x, y) = (y, x)

sumTriple :: (Num a) => Triple a -> a
sumTriple (x, y, z) = x + y + z

-- ... по няколко кортежа наведнъж ...
addPairs :: (Num a) => Pair a -> Pair a -> Pair a
addPairs (x1, y1) (x2, y2) = (x1 + x2, y1 + y2)

-- ... и в комбинация с обикновени аргументи.
scale :: (Num a) => a -> Pair a -> Pair a
scale k (x, y) = (k * x, k * y)
