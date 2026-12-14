import Data.List (sortBy, minimumBy, nub)
import Data.Ord (comparing, Down(..))

main :: IO()
main = do
    print $ seasonPoints "Roger Federer" season2017 == 4000
    print $ seasonPoints "Rafael Nadal" season2017 == 5200
    print $ seasonPoints "Grigor Dimitrov" season2017 == 720
    print $ seasonPoints "Gosho" season2017 == 0

    print $ tournamentsOf "Rafael Nadal" season2017 == ["Australian Open", "Roland Garros", "US Open"]
    print $ tournamentsOf "Grigor Dimitrov" season2017 == ["Australian Open"]
    print $ tournamentsOf "Gosho" season2017 == []

    print $ fewestSetsLost season2017 == ("Tomas Berdych", 3)

    print $ ranking season2017 == [("Rafael Nadal", 5200), ("Roger Federer", 4000), ("Stan Wawrinka", 1920), ("Kevin Anderson", 1200), ("Marin Cilic", 1200), ("Andy Murray", 720), ("Dominic Thiem", 720), ("Grigor Dimitrov", 720), ("Juan Martin del Potro", 720), ("Pablo Carreno Busta", 720), ("Sam Querrey", 720), ("Tomas Berdych", 720)]

-- Данните са само вградени типове (низове, числа, n-торки, списъци), а
-- синонимите на типове правят сигнатурите четими - Name е просто String.
type Name = String
type PointsWon = Int
type SetsLost = Int
type TennisPlayer = (Name, PointsWon, SetsLost)
type Tournament = (Name, [TennisPlayer])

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

-- Помощни функции: достъп до полетата на тройката с pattern matching.
playerName :: TennisPlayer -> Name
playerName (name, _, _) = name

-- Всички участия (тройки) в сезона, независимо от турнира.
allEntries :: [Tournament] -> [TennisPlayer]
allEntries = concatMap snd

-- Участията само на дадения играч.
entriesOf :: Name -> [Tournament] -> [TennisPlayer]
entriesOf name = filter ((== name) . playerName) . allEntries

-- Сумираме точките от всички участия; при липсващ играч списъкът е празен и
-- sum връща 0, без да е нужен специален случай.
seasonPoints :: Name -> [Tournament] -> Int
seasonPoints name season = sum [ points | (_, points, _) <- entriesOf name season ]

-- Турнирите, в чието класиране се среща името - в реда, в който са в сезона.
tournamentsOf :: Name -> [Tournament] -> [Name]
tournamentsOf name season = [ tournament | (tournament, players) <- season, name `elem` map playerName players ]

-- Общо загубени сетове на играч за сезона - по аналогия със seasonPoints.
seasonSetsLost :: Name -> [Tournament] -> Int
seasonSetsLost name season = sum [ sets | (_, _, sets) <- entriesOf name season ]

-- nub маха повторенията (Надал участва в три турнира, но го броим веднъж).
allPlayers :: [Tournament] -> [Name]
allPlayers = nub . map playerName . allEntries

-- Най-малката двойка (име, общо сетове) по сетове, а при равенство - по име.
-- Ordering е Monoid, затова comparing snd <> comparing fst е "сравни по
-- второто, а ако е равно - по първото".
fewestSetsLost :: [Tournament] -> (Name, Int)
fewestSetsLost season = minimumBy (comparing snd <> comparing fst) totals
    where
        totals = [ (name, seasonSetsLost name season) | name <- allPlayers season ]

-- Down обръща наредбата, така че точките са в низходящ ред, а имената при
-- равни точки остават във възходящ.
ranking :: [Tournament] -> [(Name, Int)]
ranking season = sortBy (comparing (Down . snd) <> comparing fst) totals
    where
        totals = [ (name, seasonPoints name season) | name <- allPlayers season ]
