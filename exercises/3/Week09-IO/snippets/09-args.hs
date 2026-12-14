import System.Environment (getArgs, getProgName)

-- getArgs :: IO [String] - аргументите от командния ред (без името на програмата)
-- getProgName :: IO String - името на програмата
--
--   runghc 09-args.hs hello 42 world.txt
--   ghc 09-args.hs -o args && ./args hello 42 world.txt
--
-- В ghci аргументите се задават с :set args hello 42, след което main
-- (или :main hello 42).

main :: IO ()
main = do
    args <- getArgs
    name <- getProgName
    putStrLn ("Program: " ++ name)
    putStrLn ("Got " ++ show (length args) ++ " arguments: " ++ show args)
    -- Pattern matching по списъка с аргументи - удобен начин за "usage" съобщение.
    case args of
        [] -> putStrLn "Usage: 09-args <file> [count]"
        [file] -> run file 1
        [file, count] -> run file (read count)
        _ -> putStrLn "Too many arguments!"

run :: FilePath -> Int -> IO ()
run file count = putStrLn ("Will process " ++ file ++ " " ++ show count ++ " time(s).")
