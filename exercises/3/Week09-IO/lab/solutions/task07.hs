import Data.List (isInfixOf)
import System.Environment (getArgs)

main :: IO()
main = do
    print $ grepLines "юнак" poem == [(3, "юнак с дълбока на гърди рана,"), (4, "юнак във младост и в сила мъжка.")]
    print $ grepLines "Гошо" poem == []
    print $ grepReport "юнак" poem == "3: юнак с дълбока на гърди рана,\n4: юнак във младост и в сила мъжка.\nСъвпадения: 2\n"
    print $ grepReport "Гошо" poem == "Съвпадения: 0\n"

    args <- getArgs
    case args of
        [pattern] -> interact (grepReport pattern)
        [pattern, file] -> do
            text <- readFile file
            putStr (grepReport pattern text)
        _ -> putStrLn "Употреба: runghc task07.hs <низ> [<файл>]"

poem :: String
poem = "Жив е той, жив е! Там на Балкана,\nпотънал в кърви, лежи и пъшка\nюнак с дълбока на гърди рана,\nюнак във младост и в сила мъжка.\n"

grepLines :: String -> String -> [(Int, String)]
grepLines pattern text = [(i, line) | (i, line) <- zip [1 ..] (lines text), pattern `isInfixOf` line]

grepReport :: String -> String -> String
grepReport pattern text = unlines ([show i ++ ": " ++ line | (i, line) <- matches] ++ ["Съвпадения: " ++ show (length matches)])
  where
    matches = grepLines pattern text
