import Control.Monad (forM, forM_, replicateM, replicateM_)

-- Действията са стойности, така че можем да правим списъци от действия
-- и да ги обработваме с функции от по-висок ред.
--
--   sequence    :: [IO a] -> IO [a]            - изпълнява всички, събира резултатите
--   sequence_   :: [IO a] -> IO ()             - изпълнява всички, изхвърля резултатите
--   mapM        :: (a -> IO b) -> [a] -> IO [b]   - mapM f = sequence . map f
--   mapM_       :: (a -> IO b) -> [a] -> IO ()
--   forM, forM_ - същите като mapM, mapM_, но с разменени аргументи (удобно с ламбда)
--   replicateM  :: Int -> IO a -> IO [a]       - повтаря действие n пъти
--   replicateM_ :: Int -> IO a -> IO ()
-- (Истинските им типове са по-общи - работят за всяка монада, ще ги видим по-късно.)

getInt :: IO Int
getInt = readLn

-- Чете n числа - пример от лекцията.
getInts :: Int -> IO [Int]
getInts n = sequence (replicate n getInt)

-- Същото с replicateM.
getInts' :: Int -> IO [Int]
getInts' n = replicateM n getInt

printList :: Show a => [a] -> IO ()
printList = mapM_ print

main :: IO ()
main = do
    printList [1, 2, 3]
    mapM_ putStrLn ["one", "two", "three"]
    sequence_ [putStrLn "a", putStrLn "b"]
    forM_ [1 .. 3] $ \ i ->
        putStrLn (show i ++ " squared is " ++ show (i * i))
    replicateM_ 2 (putStrLn "Hi!")
    putStrLn "How many numbers?"
    n <- getInt
    xs <- getInts n
    putStrLn ("Average: " ++ show (fromIntegral (sum xs) / fromIntegral n))
    -- forM връща резултатите - тук питаме за оценка по всеки предмет.
    grades <- forM ["FP", "DIS", "OOP"] $ \ subject -> do
        putStrLn ("Grade for " ++ subject ++ ":")
        readLn :: IO Double
    print grades
