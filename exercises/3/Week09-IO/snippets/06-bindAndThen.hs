import Data.Char (toUpper)

-- do е синтактична захар. Под нея стоят два оператора:
--   (>>=) :: IO a -> (a -> IO b) -> IO b   - "bind": подава резултата на
--                                            първото действие на функция
--   (>>)  :: IO a -> IO b -> IO b          - "then": изпълнява едното след
--                                            другото, резултатът на първото се изхвърля
-- и функцията fmap (или операторът <$>), която прилага чиста функция
-- върху резултата на действие:
--   (<$>) :: (a -> b) -> IO a -> IO b

-- С do нотация.
greetDo :: IO ()
greetDo = do
    putStrLn "Name?"
    name <- getLine
    putStrLn ("Hi, " ++ name)

-- Без do - това е точно в какво се превежда горното:
--   действие          ->   действие >> останалото
--   x <- действие     ->   действие >>= \ x -> останалото
greetBind :: IO ()
greetBind =
    putStrLn "Name?" >>
    getLine >>= \ name ->
    putStrLn ("Hi, " ++ name)

-- Кратки варианти, които често се срещат:
echo :: IO ()
echo = getLine >>= putStrLn

echoUpper :: IO ()
echoUpper = getLine >>= putStrLn . map toUpper

-- <$> прилага чиста функция върху резултата, без да го "изваждаме" с <-.
readInt :: IO Int
readInt = read <$> getLine

lineLength :: IO Int
lineLength = length <$> getLine

-- Същото като readInt, написано с do:
readIntDo :: IO Int
readIntDo = do
    line <- getLine
    return (read line)

main :: IO ()
main = do
    greetDo
    greetBind
    n <- readInt
    print (n * 2)
    len <- lineLength
    putStrLn ("Length: " ++ show len)
