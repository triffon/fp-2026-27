import Data.Char (toUpper)

-- getContents :: IO String - целият стандартен вход като един низ.
-- Низът е мързелив: прочита се парче по парче, когато ни потрябва,
-- така че програмата може да обработва вход, който още се въвежда
-- (или е огромен файл).
--
-- interact :: (String -> String) -> IO ()
-- interact f = do
--     s <- getContents
--     putStr (f s)
-- Цялата програма става една чиста функция от входа към изхода.
--
-- Полезни чисти функции за работа с текст:
--   lines   "a\nb\n"  == ["a", "b"]       unlines ["a", "b"] == "a\nb\n"
--   words   "a  b c"  == ["a", "b", "c"]  unwords ["a", "b"] == "a b"

-- Пример от лекцията: маха интервалите от входа.
noSpaces :: String -> String
noSpaces = filter (/= ' ')

shout :: String -> String
shout = map toUpper

-- Обръща всеки ред поотделно.
reverseLines :: String -> String
reverseLines = unlines . map reverse . lines

main :: IO ()
main = interact reverseLines

-- Същото с getContents:
main' :: IO ()
main' = do
    s <- getContents
    putStr (reverseLines s)

-- Изпълнение с вход от файл (пренасочване на стандартния вход):
--   runghc 07-lazyIO.hs < ../lab/poem.txt
-- При ръчно въвеждане краят на входа се обозначава с Ctrl+D (Ctrl+Z на Windows).
