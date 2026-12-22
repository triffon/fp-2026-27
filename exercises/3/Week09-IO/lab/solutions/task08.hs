import Data.Char (isAsciiLower, isAsciiUpper, ord, chr)
import System.Environment (getArgs)
import System.IO

main :: IO()
main = do
    print $ shiftChar 3 'a' == 'd'
    print $ shiftChar 3 'z' == 'c'
    print $ shiftChar (-1) 'A' == 'Z'
    print $ shiftChar 3 '!' == '!'
    print $ shiftChar 3 'ж' == 'ж'
    print $ caesar 3 "Hello, World!" == "Khoor, Zruog!"
    print $ caesar 13 (caesar 13 "Haskell") == "Haskell"
    print $ caesar (-5) (caesar 5 "Meet me at 6 pm.") == "Meet me at 6 pm."

    args <- getArgs
    case args of
        [shift, inFile, outFile] -> do
            encryptFile (read shift) inFile outFile
            encryptFile' (negate (read shift)) outFile (outFile ++ ".decrypted")
            putStrLn ("Готово: " ++ outFile ++ " и " ++ outFile ++ ".decrypted")
        _ -> putStrLn "Употреба: runghc task08.hs <отместване> <входен файл> <изходен файл>"

-- mod винаги връща неотрицателен остатък при положителен делител,
-- затова работи и за отрицателно отместване.
shiftChar :: Int -> Char -> Char
shiftChar n c
    | isAsciiLower c = rotate 'a'
    | isAsciiUpper c = rotate 'A'
    | otherwise = c
  where
    rotate base = chr (ord base + (ord c - ord base + n) `mod` 26)

caesar :: Int -> String -> String
caesar n = map (shiftChar n)

-- С handle-и, както encrypt от лекцията. hPutStr използва целия низ, преди
-- да затворим входния файл - hGetContents е мързелив и след hClose вече не
-- може да дочете файла.
encryptFile :: Int -> FilePath -> FilePath -> IO ()
encryptFile n inFile outFile = do
    hIn <- openFile inFile ReadMode
    text <- hGetContents hIn
    hOut <- openFile outFile WriteMode
    hPutStr hOut (caesar n text)
    hClose hIn
    hClose hOut

-- withFile затваря файловете сам, дори при грешка.
encryptFile' :: Int -> FilePath -> FilePath -> IO ()
encryptFile' n inFile outFile =
    withFile inFile ReadMode $ \ hIn ->
        withFile outFile WriteMode $ \ hOut -> do
            text <- hGetContents hIn
            hPutStr hOut (caesar n text)
