import Data.List

main :: IO()
main = do
    print $ isImage [] [] == True
    print $ isImage [1, 2, 3] [2, 3, 4] == True
    print $ isImage [1, 2, 3] [4, 6, 9] == False
    print $ isImage [1, 2, 3] [2, 5, 4] == False
    print $ isImage [21, 23, 24, 22, 25, 26, 24] [24, 26, 27, 25, 28, 29, 27] == True

-- Такова n съществува точно когато всички разлики y_i - x_i са равни,
-- т.е. след nub остава най-много една различна стойност (0 за празни списъци).
isImage :: [Int] -> [Int] -> Bool
isImage xs ys = (length $ nub $ zipWith (-) ys xs) < 2
