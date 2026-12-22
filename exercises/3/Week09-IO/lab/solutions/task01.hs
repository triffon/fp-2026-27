main :: IO()
main = do
    print $ greeting "Гошо" == "Здравей, Гошо!"
    print $ greeting "" == "Здравей, !"
    print $ sumLine 2 3 == "2 + 3 = 5"
    print $ sumLine (-7) 7 == "-7 + 7 = 0"

    program

greeting :: String -> String
greeting name = "Здравей, " ++ name ++ "!"

sumLine :: Int -> Int -> String
sumLine x y = show x ++ " + " ++ show y ++ " = " ++ show (x + y)

-- С do нотация. readLn = getLine + read, а типът Int идва от sumLine.
program :: IO ()
program = do
    putStr "Име: "
    name <- getLine
    putStrLn (greeting name)
    putStr "Първо число: "
    x <- readLn
    putStr "Второ число: "
    y <- readLn
    putStrLn (sumLine x y)
