main :: IO()
main = do
    print $ (take 8 $ myCycle [1, 2, 3]) == [1, 2, 3, 1, 2, 3, 1, 2]
    print $ (take 8 $ myCycleKnot [1, 2, 3]) == [1, 2, 3, 1, 2, 3, 1, 2]

myCycle :: [a] -> [a]
myCycle xs = xs ++ myCycle xs

-- Алтернативно решение: потокът се дефинира чрез самия себе си ("завързан възел") -
-- ys е xs, последвано от ys. Благодарение на мързеливото оценяване това е
-- един споделен цикличен списък, а не ново извикване на всяко повторение.
myCycleKnot :: [a] -> [a]
myCycleKnot xs = ys
 where
    ys = xs ++ ys
