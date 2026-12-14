main :: IO()
main = do
    print $ dividePM (10, 5) == (2, 0)
    print $ dividePM (69, 42) == (1, 27)

    print $ (\ (x, y) -> ((x `div` y, x `mod` y))) (10, 5) == (2, 0)
    print $ (\ (x, y) -> ((x `div` y, x `mod` y))) (69, 42) == (1, 27)

    print $ stoyanF (1, 2) 3 == 6
    print $ ((\ (x, y) z -> x + y + z) (1, 2) 3) == 6

-- `div` и `mod` изискват (Integral a); случаят с делител 0 се проверява
-- преди общия, защото pattern matching-ът върви отгоре надолу.
dividePM :: (Integral a) => (a, a) -> (a, a)
dividePM (_, 0) = error "Division by 0"
dividePM (x, y) = (x `div` y, x `mod` y)

-- Въпрос от упражнението: pattern matching по наредена двойка може да се
-- комбинира с още аргументи - функцията приема двойка и отделно число.
stoyanF :: (Int, Int) -> Int -> Int
stoyanF (x, y) z = x + y + z
