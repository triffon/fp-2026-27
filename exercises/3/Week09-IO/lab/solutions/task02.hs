import Control.Monad (replicateM)

main :: IO()
main = do
    print $ average [4, 8, 15, 16, 23] == 13.2
    print $ average [5] == 5.0
    print $ average [] == 0
    print $ report [4, 8, 15, 16, 23] == "Сума: 66, средно: 13.2"
    print $ report [] == "Сума: 0, средно: 0.0"

    n <- readLn
    xs <- readNumbers n
    putStrLn (report xs)

average :: [Int] -> Double
average [] = 0
average xs = fromIntegral (sum xs) / fromIntegral (length xs)

report :: [Int] -> String
report xs = "Сума: " ++ show (sum xs) ++ ", средно: " ++ show (average xs)

-- Рекурсивно, както readAndSum от лекцията, но събираме числата в списък.
readNumbers :: Int -> IO [Int]
readNumbers 0 = return []
readNumbers n = do
    x <- readLn
    xs <- readNumbers (n - 1)
    return (x : xs)

-- sequence изпълнява списък от n еднакви действия и събира резултатите.
readNumbers' :: Int -> IO [Int]
readNumbers' n = sequence (replicate n readLn)

-- replicateM прави точно това в една стъпка.
readNumbers'' :: Int -> IO [Int]
readNumbers'' n = replicateM n readLn
