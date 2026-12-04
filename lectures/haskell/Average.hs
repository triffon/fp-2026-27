module Main where
getInt :: IO Int
getInt = do line <- getLine
            return (read line)

findAverage :: IO Double
findAverage = do putStr "Моля, въведете брой: "
                 n <- getInt
                 s <- readAndSum n
                 return (fromIntegral s / fromIntegral n)

readAndSum :: Int -> IO Int
readAndSum 0 = return 0
readAndSum n = do putStr "Моля, въведете число: "
                  x <- getInt
                  s <- readAndSum (n - 1)
                  return (x + s)

main = do avg <- findAverage
          putStrLn ("Средното аритметично е: " ++ show avg)
