import Control.Monad (when, unless)
import System.Environment (getArgs)

main :: IO()
main = do
    print $ verdict 42 50 == "По-малко!"
    print $ verdict 42 10 == "Повече!"
    print $ verdict 42 42 == "Позна!"
    print $ finalMessage 1 == "Позна от 1 опит."
    print $ finalMessage 7 == "Позна от 7 опита."

    args <- getArgs
    let secret = case args of
            [s] -> read s
            _ -> 42
    putStrLn "Намислих число от 1 до 100."
    guessLoop secret 1

verdict :: Int -> Int -> String
verdict secret guess
    | guess < secret = "Повече!"
    | guess > secret = "По-малко!"
    | otherwise = "Позна!"

finalMessage :: Int -> String
finalMessage 1 = "Позна от 1 опит."
finalMessage attempts = "Позна от " ++ show attempts ++ " опита."

-- Броят опити е параметър на рекурсията - така пазим "състояние" в цикъла.
guessLoop :: Int -> Int -> IO ()
guessLoop secret attempts = do
    putStr "Твоят опит: "
    guess <- readLn
    putStrLn (verdict secret guess)
    when (guess == secret) $ putStrLn (finalMessage attempts)
    unless (guess == secret) $ guessLoop secret (attempts + 1)
