import Control.Monad (forM_)

main :: IO()
main = do
    print $ padLeft 3 "7" == "  7"
    print $ padLeft 1 "42" == "42"
    print $ tableRows 3 == [" 1 2 3", " 2 4 6", " 3 6 9"]
    print $ tableRows 4 == ["  1  2  3  4", "  2  4  6  8", "  3  6  9 12", "  4  8 12 16"]
    print $ tableRows 0 == []
    print $ tableRow 4 3 == "  3  6  9 12"

    n <- readLn
    printTable n

padLeft :: Int -> String -> String
padLeft width s = replicate (width - length s) ' ' ++ s

-- Всяка клетка е широка колкото най-голямото число (n * n) плюс един интервал.
tableRow :: Int -> Int -> String
tableRow n i = concat [padLeft width (show (i * j)) | j <- [1 .. n]]
  where
    width = length (show (n * n)) + 1

tableRows :: Int -> [String]
tableRows n = map (tableRow n) [1 .. n]

-- Целият текст е готов като чиста стойност - остава само да го отпечатаме.
printTable :: Int -> IO ()
printTable n = mapM_ putStrLn (tableRows n)

-- forM_ е mapM_ с разменени аргументи - удобно, когато тялото е ламбда.
printTable' :: Int -> IO ()
printTable' n = forM_ [1 .. n] $ \ i ->
    putStrLn (tableRow n i)
