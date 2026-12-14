main :: IO()
main = do
    print $ average [4, 5, 6] == 5.0
    print $ average [5.5, 6, 4.5, 6] == 5.5

    print $ gpa [("ФП", 6), ("ЛП", 5), ("ДИС", 4)] == 5.0
    print $ scholarship (gpa [("ФП", 6), ("ЛП", 5), ("ДИС", 4)]) == 100
    print $ scholarship 5.95 == 200
    print $ scholarship 4.5 == 0
    print $ scholarship 5.5 == 150

-- Версията, която НЕ се компилира:
--
-- average xs = sum xs / length xs
--
-- length връща Int, а (/) е дефинирано само за типове от класа Fractional.
-- Int не е инстанция на Fractional (целите числа не се делят "истински"), а
-- Haskell никога не преобразува типове сам - грешката е от вида
-- "No instance for (Fractional Int) arising from a use of '/'".
-- Решението е fromIntegral, което превръща Int-а в произволен числов тип
-- (тук - същия Fractional тип a като елементите на списъка).
average :: (Fractional a) => [a] -> a
average xs = sum xs / fromIntegral (length xs)

-- Защо average [1, 2, 3] работи, а average (map length [[1], [2, 3]]) - не?
-- Литералите 1, 2, 3 са полиморфни ((Num a) => a) и компилаторът избира
-- (defaulting) типа Double, който е Fractional. Резултатът на length обаче е
-- конкретно Int и за него няма какво да се избира - няма инстанция
-- Fractional Int.
gpa :: [(String, Double)] -> Double
gpa = average . map snd

-- Праговете за стипендия - guards отгоре надолу, първият верен печели.
scholarship :: Double -> Int
scholarship grade
    | grade < 5.00 = 0
    | grade < 5.50 = 100
    | grade < 5.90 = 150
    | otherwise = 200
