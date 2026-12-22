import Data.List (sortBy, nub, intercalate)
import Data.Ord (comparing, Down(..))
import System.Environment (getArgs)
import System.IO

main :: IO()
main = do
    print $ seasonToCsv (parseSeason season2017Csv) == season2017Csv
    print $ parseSeason (seasonToCsv season2017) == season2017
    print $ addEntry ("US Open", ("Grigor Dimitrov", 360, 6)) [("US Open", [("Rafael Nadal", 2000, 4)])] == [("US Open", [("Rafael Nadal", 2000, 4), ("Grigor Dimitrov", 360, 6)])]
    print $ addEntry ("ATP Finals", ("Grigor Dimitrov", 1500, 3)) [("US Open", [])] == [("US Open", []), ("ATP Finals", [("Grigor Dimitrov", 1500, 3)])]
    print $ fst (execute "points Rafael Nadal" season2017) == "Rafael Nadal: 5200"
    print $ fst (execute "points Gosho" season2017) == "Gosho: 0"
    print $ fst (execute "tournaments Rafael Nadal" season2017) == "Australian Open, Roland Garros, US Open"
    print $ fst (execute "tournaments Gosho" season2017) == "Gosho не е играл."
    print $ take 2 (lines (fst (execute "ranking" season2017))) == [" 1. Rafael Nadal          5200", " 2. Roger Federer         4000"]
    print $ execute "add ATP Finals,Grigor Dimitrov,1500,3" season2017 == ("Добавено.", season2017 ++ [("ATP Finals", [("Grigor Dimitrov", 1500, 3)])])
    print $ fst (execute "points Grigor Dimitrov" (snd (execute "add ATP Finals,Grigor Dimitrov,1500,3" season2017))) == "Grigor Dimitrov: 2220"
    print $ execute "dance" season2017 == ("Непозната команда: dance", season2017)

    args <- getArgs
    let file = case args of
            [f] -> f
            _ -> "season2017.csv"
    text <- readFile' file
    putStrLn "Команди: points <име>, tournaments <име>, ranking, add <турнир>,<име>,<точки>,<сетове>, save, quit"
    repl file (parseSeason text)

type Name = String
type PointsWon = Int
type SetsLost = Int
type TennisPlayer = (Name, PointsWon, SetsLost)
type Tournament = (Name, [TennisPlayer])

-- В base няма функция за разделяне по символ, затова я пишем с break:
-- break (== ',') "ab,cd" == ("ab", ",cd").
splitOn :: Char -> String -> [String]
splitOn sep s = case break (== sep) s of
    (field, []) -> [field]
    (field, _ : rest) -> field : splitOn sep rest

parseRow :: String -> (Name, TennisPlayer)
parseRow row = case splitOn ',' row of
    [tournament, player, points, sets] -> (tournament, (player, read points, read sets))
    _ -> error ("Невалиден ред: " ++ row)

-- Турнирите остават в реда на първото им срещане във файла.
parseSeason :: String -> [Tournament]
parseSeason text = [(t, [player | (t', player) <- rows, t' == t]) | t <- nub (map fst rows)]
  where
    rows = map parseRow (filter (not . null) (lines text))

playerName :: TennisPlayer -> Name
playerName (name, _, _) = name

allEntries :: [Tournament] -> [TennisPlayer]
allEntries = concatMap snd

seasonPoints :: Name -> [Tournament] -> Int
seasonPoints name season = sum [points | (n, points, _) <- allEntries season, n == name]

allPlayers :: [Tournament] -> [Name]
allPlayers = nub . map playerName . allEntries

ranking :: [Tournament] -> [(Name, Int)]
ranking season = sortBy (comparing (Down . snd) <> comparing fst) totals
  where
    totals = [(name, seasonPoints name season) | name <- allPlayers season]

padLeft :: Int -> String -> String
padLeft width s = replicate (width - length s) ' ' ++ s

padRight :: Int -> String -> String
padRight width s = s ++ replicate (width - length s) ' '

-- Мястото и точките се подравняват вдясно, а имената - вляво по най-дългото име.
formatRanking :: [(Name, Int)] -> [String]
formatRanking rows = [padLeft placeWidth (show i) ++ ". " ++ padRight nameWidth name ++ " " ++ padLeft pointsWidth (show points) | (i, (name, points)) <- zip [1 :: Int ..] rows]
  where
    placeWidth = length (show (length rows))
    nameWidth = maximum (0 : map (length . fst) rows)
    pointsWidth = maximum (0 : map (length . show . snd) rows)

tournamentsOf :: Name -> [Tournament] -> [Name]
tournamentsOf name season = [t | (t, players) <- season, name `elem` map playerName players]

-- Обратното на parseSeason: по един ред за всяко участие.
seasonToCsv :: [Tournament] -> String
seasonToCsv season = unlines [intercalate "," [t, name, show points, show sets] | (t, players) <- season, (name, points, sets) <- players]

-- Добавя участието към турнира, ако го има, иначе - нов турнир в края.
addEntry :: (Name, TennisPlayer) -> [Tournament] -> [Tournament]
addEntry (t, player) season
    | t `elem` map fst season = [(t', if t' == t then players ++ [player] else players) | (t', players) <- season]
    | otherwise = season ++ [(t, [player])]

-- Чистата част на REPL-а: команда и текущ сезон -> отговор и нов сезон.
-- Само save и quit имат нужда от IO, затова ги обработва repl.
execute :: String -> [Tournament] -> (String, [Tournament])
execute line season = case words line of
    ("points" : name) -> (unwords name ++ ": " ++ show (seasonPoints (unwords name) season), season)
    ("tournaments" : name) -> (tournamentsMessage (unwords name), season)
    ["ranking"] -> (intercalate "\n" (formatRanking (ranking season)), season)
    ("add" : _) -> ("Добавено.", addEntry (parseRow (drop 4 line)) season)
    _ -> ("Непозната команда: " ++ line, season)
  where
    tournamentsMessage name = case tournamentsOf name season of
        [] -> name ++ " не е играл."
        ts -> intercalate ", " ts

-- Състоянието (текущият сезон) се предава като параметър на рекурсията.
-- isEOF позволява входът да идва и от файл: runghc task10.hs < commands.txt
repl :: FilePath -> [Tournament] -> IO ()
repl file season = do
    putStr "> "
    eof <- isEOF
    if eof
        then putStrLn ""
        else do
            line <- getLine
            case line of
                "quit" -> putStrLn "Довиждане!"
                "save" -> do
                    writeFile file (seasonToCsv season)
                    putStrLn ("Записано в " ++ file ++ ".")
                    repl file season
                _ -> do
                    let (answer, season') = execute line season
                    putStrLn answer
                    repl file season'

season2017Csv :: String
season2017Csv = unlines [
    "Australian Open,Roger Federer,2000,10",
    "Australian Open,Rafael Nadal,1200,12",
    "Australian Open,Grigor Dimitrov,720,5",
    "Australian Open,Stan Wawrinka,720,7",
    "Roland Garros,Rafael Nadal,2000,0",
    "Roland Garros,Stan Wawrinka,1200,5",
    "Roland Garros,Dominic Thiem,720,6",
    "Roland Garros,Andy Murray,720,7",
    "Wimbledon,Roger Federer,2000,0",
    "Wimbledon,Marin Cilic,1200,5",
    "Wimbledon,Tomas Berdych,720,3",
    "Wimbledon,Sam Querrey,720,11",
    "US Open,Rafael Nadal,2000,4",
    "US Open,Kevin Anderson,1200,8",
    "US Open,Juan Martin del Potro,720,7",
    "US Open,Pablo Carreno Busta,720,9"
    ]

season2017 :: [Tournament]
season2017 = [
    ("Australian Open", [
        ("Roger Federer", 2000, 10),
        ("Rafael Nadal", 1200, 12),
        ("Grigor Dimitrov", 720, 5),
        ("Stan Wawrinka", 720, 7)
        ]),
    ("Roland Garros", [
        ("Rafael Nadal", 2000, 0),
        ("Stan Wawrinka", 1200, 5),
        ("Dominic Thiem", 720, 6),
        ("Andy Murray", 720, 7)
        ]),
    ("Wimbledon", [
        ("Roger Federer", 2000, 0),
        ("Marin Cilic", 1200, 5),
        ("Tomas Berdych", 720, 3),
        ("Sam Querrey", 720, 11)
        ]),
    ("US Open", [
        ("Rafael Nadal", 2000, 4),
        ("Kevin Anderson", 1200, 8),
        ("Juan Martin del Potro", 720, 7),
        ("Pablo Carreno Busta", 720, 9)
        ])
    ]
