module IO where

-- писане на стандартния изход
-- putStrLn, putStr, putChar, print

-- четене от стандартния вход
-- getChar, getLine, readLn

-- работа с файлове
-- readFile, writeFile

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
