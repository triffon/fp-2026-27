import Data.List
import Data.Ord

main :: IO()
main = do
    print $ points 1 == 25
    print $ points 3 == 15
    print $ points 10 == 1
    print $ points 11 == 0

    print $ standings season == [("Verstappen", 70), ("Norris", 70), ("Leclerc", 68), ("Piastri", 60), ("Hamilton", 52)]

    print $ teammatesBattle "Norris" "Piastri" season == (2, 2)
    print $ teammatesBattle "Leclerc" "Hamilton" season == (3, 1)
    print $ teammatesBattle "Hamilton" "Leclerc" season == (1, 3)

-- Всяко състезание е списъкът от пилотите в реда, в който са финиширали.
season :: [[String]]
season = [
    ["Verstappen", "Norris", "Leclerc", "Piastri", "Hamilton"],
    ["Norris", "Leclerc", "Piastri", "Hamilton", "Verstappen"],
    ["Verstappen", "Piastri", "Norris", "Hamilton", "Leclerc"],
    ["Leclerc", "Hamilton", "Piastri", "Norris", "Verstappen"]
    ]

pointsTable :: [Int]
pointsTable = [25, 18, 15, 12, 10, 8, 6, 4, 2, 1]

-- Позициите са от 1, а индексите - от 0. След 10-то място точки няма.
points :: Int -> Int
points pos
 | pos <= length pointsTable = pointsTable !! (pos - 1)
 | otherwise = 0

-- zip-ваме класирането с безкрайния списък от точки за 1-во, 2-ро, ... място -
-- zip спира при по-късия списък, така че всеки пилот получава точките за мястото си.
racePoints :: [String] -> [(String, Int)]
racePoints race = zip race (map points [1 ..])

totalPoints :: String -> [[String]] -> Int
totalPoints driver races = sum [ p | (d, p) <- concatMap racePoints races, d == driver]

-- Победите са състезанията, в които пилотът е първи в списъка.
wins :: String -> [[String]] -> Int
wins driver races = length [ winner | (winner:_) <- races, winner == driver]

-- Пилотите са всички различни имена в сезона (nub маха повторенията).
-- Сортираме по ключ (точки, победи) - кортежите се сравняват лексикографски,
-- така че победите решават само при равни точки. sortOn сортира във възходящ
-- ред, а Down обръща наредбата - така получаваме низходящ ред и по двете.
standings :: [[String]] -> [(String, Int)]
standings races = sortOn key [ (d, totalPoints d races) | d <- nub (concat races)]
 where
    key :: (String, Int) -> (Down Int, Down Int)
    key (d, p) = (Down p, Down (wins d races))

-- Алтернативно: само по точки, с sortBy и comparing - по-кратко, но при равни
-- точки запазва реда от nub (sortBy е стабилна сортировка).
standingsByPoints :: [[String]] -> [(String, Int)]
standingsByPoints races = sortBy (comparing (Down . snd)) [ (d, totalPoints d races) | d <- nub (concat races)]

-- elemIndex връща Just <позиция> (или Nothing, ако го няма) - приемаме, че
-- и двамата карат във всяко състезание, затова директно сравняваме Just-овете:
-- Just 2 < Just 4, точно както 2 < 4.
teammatesBattle :: String -> String -> [[String]] -> (Int, Int)
teammatesBattle a b races = (length (filter id aheadA), length (filter not aheadA))
 where
    aheadA :: [Bool]
    aheadA = [ elemIndex a race < elemIndex b race | race <- races]
