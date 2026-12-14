-- do слепва няколко действия в едно. Те се изпълняват отгоре надолу,
-- а стойността на целия do блок е стойността на последното действие.
--
--   x <- действие   - изпълнява действието и именува резултата му
--                     (действие :: IO a, тогава x :: a)
--   let x = израз   - обикновена (чиста) локална дефиниция, БЕЗ in
--   return x        - "празно" действие, което само връща x (return :: a -> IO a)
main :: IO ()
main = do
    putStrLn "What is your name?"
    name <- getLine
    let greeting = "Hello, " ++ name ++ "!"
    putStrLn greeting
    putStrLn ("Your name has " ++ show (length name) ++ " letters.")
    answer <- askYesNo "Do you like Haskell?"
    if answer
        then putStrLn "Great!"
        else do
            putStrLn "Give it some time."
            putStrLn "It grows on you."

-- Собствено действие, което връща стойност. <- и return са "противоположни":
-- <- изважда стойност от действие, return я опакова обратно.
askYesNo :: String -> IO Bool
askYesNo question = do
    putStrLn (question ++ " (y/n)")
    line <- getLine
    return (line == "y")

-- return НЕ прекратява функцията като в C++/Java - само създава действие.
-- Тук то се изпълнява, резултатът му се изхвърля и програмата продължава.
returnDoesNotExit :: IO ()
returnDoesNotExit = do
    return ()
    putStrLn "still running"

-- let в do не е let ... in. Ако напишем in, следващите редове стават част
-- от израза след in и do блокът "свършва" - лесно се стига до грешки.
letInDo :: IO ()
letInDo = do
    let x = 5
        y = 7
    print (x + y)

-- Разлика между = и <-:
--   let line = getLine   - line :: IO String (самото действие, не е изпълнено)
--   line <- getLine      - line :: String (резултатът от изпълнението)
twoReads :: IO ()
twoReads = do
    let readIt = getLine
    first <- readIt
    second <- readIt
    putStrLn (second ++ " " ++ first)
