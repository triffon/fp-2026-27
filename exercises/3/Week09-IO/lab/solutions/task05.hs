main :: IO()
main = do
    print $ numberLines "Жив е той\nжив е\n" == "1: Жив е той\n2: жив е\n"
    print $ numberLines "one\n\nthree\n" == "1: one\n2: \n3: three\n"
    print $ numberLines "" == ""

    interact numberLines

-- Цялата програма е една чиста функция от входа към изхода.
numberLines :: String -> String
numberLines text = unlines [show i ++ ": " ++ line | (i, line) <- zip [1 :: Int ..] (lines text)]

-- Същото с getContents:
program' :: IO ()
program' = do
    text <- getContents
    putStr (numberLines text)
