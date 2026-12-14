import Control.Monad (when, unless, forever)

-- В Haskell няма while и for. Цикъл във вход/изход = рекурсивно действие.

-- Чете n числа и връща сумата им (пример от лекцията).
readAndSum :: Int -> IO Int
readAndSum 0 = return 0
readAndSum n = do
    x <- readLn
    s <- readAndSum (n - 1)
    return (x + s)

-- Цикъл "докато": повтаря, докато потребителят не въведе палиндром.
-- if ... then ... else do - в клона може да има няколко действия.
askPalindrome :: IO ()
askPalindrome = do
    putStrLn "Enter a palindrome:"
    line <- getLine
    if line == reverse line
        then putStrLn "Thank you!"
        else do
            putStrLn (line ++ " is not a palindrome!")
            askPalindrome

-- Състояние в цикъла = параметър на рекурсивната функция.
-- Тук броим колко реда са въведени до празен ред.
countLines :: Int -> IO Int
countLines count = do
    line <- getLine
    if null line
        then return count
        else countLines (count + 1)

-- when :: Bool -> IO () -> IO ()     - изпълнява действието, ако условието е True
-- unless :: Bool -> IO () -> IO ()   - изпълнява действието, ако условието е False
-- Удобни са, когато иначе бихме писали else return ().
echoUntilQuit :: IO ()
echoUntilQuit = do
    line <- getLine
    when (line /= "quit") $ do
        putStrLn (reverse line)
        echoUntilQuit

checkAge :: Int -> IO ()
checkAge age = do
    unless (age >= 18) $ putStrLn "Too young!"
    when (age >= 18) $ putStrLn "Welcome!"

-- forever :: IO a -> IO b   - повтаря действието безкрайно
-- (програмата спира с Ctrl+C или с грешка, например край на входа).
shout :: IO ()
shout = forever $ do
    line <- getLine
    putStrLn (line ++ "!")

main :: IO ()
main = do
    putStrLn "How many numbers?"
    n <- readLn
    s <- readAndSum n
    putStrLn ("Sum: " ++ show s)
    askPalindrome
    putStrLn "Type some lines, empty line to stop:"
    k <- countLines 0
    putStrLn ("You typed " ++ show k ++ " lines.")
    putStrLn "Type lines, quit to stop:"
    echoUntilQuit
    checkAge 17
