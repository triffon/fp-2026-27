module IO where

-- std::cin, std::cout

-- писане на стандартния изход
-- putStrLn, putStr, putChar, print

-- четене от стандартния вход
-- getChar, getLine, readLn

-- работа с файлове
-- readFile, writeFile

-- тези остават за по-късен етап :)
-- трансформация/композиция на ефекти
-- fmap, >>=, >>, return

-- day, month, year
type Date = (Int, Int, Int)

-- без do-нотация
bdayPrompt :: IO Date
bdayPrompt =
  putStrLn "Enter your birthday:"
    >> putStrLn ">day"
    >> fmap read getLine
    >>= ( \day ->
            putStrLn ">month"
              >> fmap read getLine
              >>= ( \month ->
                      putStrLn ">year"
                        >> fmap read getLine
                        >>= (\year -> return (day, month, year))
                  )
        )

-- с do-нотация
bdayPromptWithDo :: IO Date
bdayPromptWithDo = do
  _ <- putStrLn "Enter your birthday:"

  _ <- putStrLn ">day"
  day <- fmap read getLine

  _ <- putStrLn ">month"
  month <- fmap read getLine

  _ <- putStrLn ">year"
  year <- fmap read getLine

  return (day, month, year)
