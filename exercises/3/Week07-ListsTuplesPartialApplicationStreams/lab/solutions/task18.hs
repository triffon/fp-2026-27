main :: IO()
main = do
    print $ (take 10 intPairs) == [(0,0), (0,1), (1,0), (0,-1), (1,1), (-1,0), (0,2), (1,-1), (-1,1), (2,0)]

nats :: [Int]
nats = [1 ..]

-- Същите диагонали като в задача 16, но без излишното търсене на y:
-- за диагонал z и първа компонента x втората е еднозначно определена.
natPairs :: [(Int, Int)]
natPairs = [ (x, y) | z <- nats, x <- [1 .. z], y <- [z - x + 1]]

natToInt :: Int -> Int
natToInt x = if odd x then div (1 - x) 2 else div x 2

-- Двойките естествени числа вече са изброени, остава да преобразуваме
-- всяка компонента с биекцията от задача 17.
intPairs :: [(Int, Int)]
intPairs = [ (natToInt x, natToInt y) | (x, y) <- natPairs]
