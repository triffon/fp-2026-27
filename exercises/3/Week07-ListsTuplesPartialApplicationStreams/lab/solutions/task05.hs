main :: IO()
main = do
    print $ pack [1, 2, 3, 7, 8 ,9] == [[1,2,3],[7,8,9]]
    print $ pack [1, 7, 8 ,9] == [[1],[7,8,9]]
    print $ pack [1, 9] == [[1],[9]]
    print $ pack [1, 7, 8 ,10] == [[1],[7,8],[10]]

    print $ packFoldr [1, 2, 3, 7, 8 ,9] == [[1,2,3],[7,8,9]]
    print $ packFoldr [1, 7, 8 ,9] == [[1],[7,8,9]]
    print $ packFoldr [1, 9] == [[1],[9]]
    print $ packFoldr [1, 7, 8 ,10] == [[1],[7,8],[10]]

pack :: [Int] -> [[Int]]
pack [] = []
pack (x:xs) = map reverse $ helper x [] xs
 where
    -- Текущата група я пазим обърната: r е последният ѝ (най-голям) елемент,
    -- а rs - останалите. Така проверката "y е следващото число" е просто y == r + 1,
    -- а в края обръщаме всяка група с map reverse.
    helper :: Int -> [Int] -> [Int] -> [[Int]]
    helper r rs [] = [r:rs]
    helper r rs (y:ys)
     | y == r + 1 = helper y (r:rs) ys
     | otherwise = (r:rs) : helper y [] ys

-- Алтернативно решение: foldr отдясно наляво - всеки елемент x или се залепя
-- пред първата вече готова група (ако тя започва с x + 1), или отваря нова.
-- Групите се строят в правилния ред, така че не ни трябва нито обръщане, нито акумулатор.
packFoldr :: [Int] -> [[Int]]
packFoldr = foldr step []
 where
    step x ((y:ys):rest) | y == x + 1 = (x:y:ys) : rest
    step x groups = [x] : groups
