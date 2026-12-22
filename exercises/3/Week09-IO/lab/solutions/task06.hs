import Control.Monad (forM, when)
import System.Environment (getArgs)

main :: IO()
main = do
    print $ wc "hello world\nbye\n" == (2, 3, 16)
    print $ wc "" == (0, 0, 0)
    print $ wc "no newline" == (1, 2, 10)
    print $ formatWc (2, 3, 16) "notes.txt" == "2 3 16 notes.txt"
    print $ total [(2, 3, 16), (8, 47, 268)] == (10, 50, 284)

    args <- getArgs
    if null args
        then putStrLn "Употреба: runghc task06.hs <файл> [<файл> ...]"
        else wcFiles args

type Counts = (Int, Int, Int)

-- (редове, думи, символи)
wc :: String -> Counts
wc text = (length (lines text), length (words text), length text)

formatWc :: Counts -> String -> String
formatWc (l, w, c) name = unwords [show l, show w, show c, name]

total :: [Counts] -> Counts
total counts = (sum [l | (l, _, _) <- counts], sum [w | (_, w, _) <- counts], sum [c | (_, _, c) <- counts])

-- forM връща броячите на всички файлове, за да изведем общия ред накрая.
wcFiles :: [FilePath] -> IO ()
wcFiles files = do
    counts <- forM files $ \ file -> do
        text <- readFile file
        let c = wc text
        putStrLn (formatWc c file)
        return c
    when (length files > 1) $ putStrLn (formatWc (total counts) "total")
