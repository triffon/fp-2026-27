import System.IO

-- show :: Show a => a -> String   - стойност към низ
-- read :: Read a => String -> a   - низ към стойност
-- read трябва да знае КЪМ какъв тип да преобразува. Типът се взема от
-- контекста или от анотация:
--   read "42" :: Int
--   read "3.14" :: Double
--   read "[1,2,3]" :: [Int]
--   read "(1,True)" :: (Int, Bool)
-- Без контекст (например print (read "42")) компилаторът не знае кое да избере.
-- Ако низът не е валиден запис на типа, read гърми по време на изпълнение:
--   read "abc" :: Int   ->   *** Exception: Prelude.read: no parse

getInt :: IO Int
getInt = do
    line <- getLine
    return (read line)

-- readLn е съкратено getLine + read: readLn :: Read a => IO a
getDouble :: IO Double
getDouble = readLn

main :: IO ()
main = do
    -- putStr не слага нов ред и изходът често е буфериран: текстът може да се
    -- появи чак след като потребителят въведе нещо. hFlush stdout (от System.IO)
    -- изпразва буфера веднага.
    putStr "First number: "
    hFlush stdout
    x <- getInt
    putStr "Second number: "
    hFlush stdout
    y <- getInt
    putStrLn (show x ++ " + " ++ show y ++ " = " ++ show (x + y))
    putStr "A real number: "
    hFlush stdout
    d <- getDouble
    print (d / 2)
    -- Няколко числа на един ред: words разделя по интервали, map read ги преобразува.
    putStrLn "Several numbers on one line:"
    line <- getLine
    let numbers = map read (words line) :: [Int]
    print (sum numbers)
