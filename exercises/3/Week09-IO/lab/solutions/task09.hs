import Data.List (sortBy, nub)
import Data.Ord (comparing, Down(..))
import System.Environment (getArgs)

main :: IO()
main = do
    print $ splitOn ',' "US Open,Rafael Nadal,2000,4" == ["US Open", "Rafael Nadal", "2000", "4"]
    print $ splitOn ',' "a,,b" == ["a", "", "b"]
    print $ splitOn ',' "" == [""]
    print $ parseRow "US Open,Rafael Nadal,2000,4" == ("US Open", ("Rafael Nadal", 2000, 4))
    print $ parseSeason "A,x,10,1\nA,y,5,2\nB,x,7,0\n" == [("A", [("x", 10, 1), ("y", 5, 2)]), ("B", [("x", 7, 0)])]
    print $ parseSeason "" == []
    print $ parseSeason season2017Csv == season2017
    print $ ranking (parseSeason season2017Csv) == [("Rafael Nadal", 5200), ("Roger Federer", 4000), ("Stan Wawrinka", 1920), ("Kevin Anderson", 1200), ("Marin Cilic", 1200), ("Andy Murray", 720), ("Dominic Thiem", 720), ("Grigor Dimitrov", 720), ("Juan Martin del Potro", 720), ("Pablo Carreno Busta", 720), ("Sam Querrey", 720), ("Tomas Berdych", 720)]
    print $ formatRanking [("Rafael Nadal", 5200), ("Grigor Dimitrov", 720)] == ["1. Rafael Nadal    5200", "2. Grigor Dimitrov  720"]
    print $ formatRanking [] == []

    args <- getArgs
    let file = case args of
            [f] -> f
            _ -> "season2017.csv"
    text <- readFile file
    mapM_ putStrLn (formatRanking (ranking (parseSeason text)))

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
