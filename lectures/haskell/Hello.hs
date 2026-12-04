module Main where

main :: IO ()
main = do line <- getLine
          putStrLn ("Hello, " ++ line)
--          getLine
--

{-
readLine :: String
readLine = line <- getLine
-}

x = let line = "Hello" in let greeting = "Hello, " ++ line in length greeting 

test = do -- line <- return "Hello"
          let line = "Hello"
          putStrLn line

test2 = let line = "Hello" in putStrLn line