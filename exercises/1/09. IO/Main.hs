module Main where

-- модулите с име Main винаги трябва да имат дефинирана main функция.
-- съответно тези модули могат да се компилират с някоя от командите:

-- ghc Main.hs

-- ghc Main.hs -o app

-- ghc -Wall Main.hs {-o app}


readInt :: IO Int
readInt = read <$> getLine

main :: IO ()
main = do
  putStr "Enter a number: "
  n <- readInt
  print $ n + 1
