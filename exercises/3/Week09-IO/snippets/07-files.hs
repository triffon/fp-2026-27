import Data.Char (toUpper)
import System.IO

-- Най-простият начин - цял файл наведнъж (type FilePath = String):
--   readFile   :: FilePath -> IO String          - мързеливо прочита файла
--   writeFile  :: FilePath -> String -> IO ()    - презаписва файла
--   appendFile :: FilePath -> String -> IO ()    - добавя в края на файла
--   readFile'  :: FilePath -> IO String          - прочита целия файл веднага (System.IO)

copyFile :: FilePath -> FilePath -> IO ()
copyFile from to = do
    contents <- readFile from
    writeFile to contents

logLine :: String -> IO ()
logLine message = appendFile "log.txt" (message ++ "\n")

-- Работа с handle (пример от лекцията) - по-ниско ниво, както FILE* в C:
--   openFile :: FilePath -> IOMode -> IO Handle
--   data IOMode = ReadMode | WriteMode | AppendMode | ReadWriteMode
--   hGetLine, hGetContents, hPutStr, hPutStrLn, hClose, hIsEOF
-- stdin, stdout и stderr също са Handle: putStrLn = hPutStrLn stdout.
encrypt :: (Char -> Char) -> FilePath -> FilePath -> IO ()
encrypt cypher inFile outFile = do
    h1 <- openFile inFile ReadMode
    s <- hGetContents h1
    h2 <- openFile outFile WriteMode
    hPutStr h2 (map cypher s)
    hClose h1
    hClose h2

-- Внимание: hGetContents е мързелив. Ако затворим файла, преди да сме
-- използвали низа, той ще е празен (или ще получим грешка "handle is closed").
--
-- withFile отваря файла, изпълнява действието и винаги го затваря накрая:
--   withFile :: FilePath -> IOMode -> (Handle -> IO r) -> IO r
firstLine :: FilePath -> IO String
firstLine path = withFile path ReadMode hGetLine

-- Чете файл ред по ред до края.
printNumbered :: FilePath -> IO ()
printNumbered path = withFile path ReadMode (loop 1)
  where
    loop :: Int -> Handle -> IO ()
    loop n h = do
        eof <- hIsEOF h
        if eof
            then return ()
            else do
                line <- hGetLine h
                putStrLn (show n ++ ": " ++ line)
                loop (n + 1) h

main :: IO ()
main = do
    writeFile "hello.txt" "Hello, file!\nSecond line\n"
    appendFile "hello.txt" "Third line\n"
    s <- readFile "hello.txt"
    putStr s
    l <- firstLine "hello.txt"
    putStrLn ("First line: " ++ l)
    printNumbered "hello.txt"
    encrypt toUpper "hello.txt" "hello-upper.txt"
    upper <- readFile "hello-upper.txt"
    putStr upper
