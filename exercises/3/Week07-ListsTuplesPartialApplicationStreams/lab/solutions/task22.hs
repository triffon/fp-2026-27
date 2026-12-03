main :: IO()
main = do
    print $ setScores "" == ([], (0, 0))
    print $ setScores "AAAAAA" == ([(6, 0)], (0, 0))
    print $ setScores "ABABABABABABA" == ([(7, 6)], (0, 0))
    print $ setScores "ABABABABABABAA" == ([(7, 6)], (1, 0))
    print $ setScores "AAAAABBBBBBB" == ([(5, 7)], (0, 0))
    print $ setScores "AAAAAAAAAAAAB" == ([(6, 0), (6, 0)], (0, 1))
    print $ setScores "AABBB" == ([], (2, 3))

-- Сетът свършва при поне 6 гейма и разлика от поне 2 или при 7:6
-- (тайбрекът броим за един гейм, затова 7:6 е последният възможен резултат).
setOver :: (Int, Int) -> Bool
setOver (a, b) = (max a b >= 6 && abs (a - b) >= 2) || (a, b) == (7, 6) || (a, b) == (6, 7)

-- Добавя спечеления гейм към текущия сет.
addGame :: (Int, Int) -> Char -> (Int, Int)
addGame (a, b) 'A' = (a + 1, b)
addGame (a, b) _ = (a, b + 1)

-- Обхождаме геймовете отляво надясно с foldl, като състоянието е двойка
-- (завършени сетове, текущ сет). След всеки гейм проверяваме дали текущият
-- сет е свършил - ако да, го "затваряме" и започваме нов от 0:0.
setScores :: String -> ([(Int, Int)], (Int, Int))
setScores = foldl step ([], (0, 0))
 where
    step :: ([(Int, Int)], (Int, Int)) -> Char -> ([(Int, Int)], (Int, Int))
    step (sets, current) game
     | setOver next = (sets ++ [next], (0, 0))
     | otherwise = (sets, next)
     where
        next :: (Int, Int)
        next = addGame current game

-- Алтернативно решение: явна рекурсия по низа със същото състояние като аргументи.
setScoresRec :: String -> ([(Int, Int)], (Int, Int))
setScoresRec games = helper games [] (0, 0)
 where
    helper :: String -> [(Int, Int)] -> (Int, Int) -> ([(Int, Int)], (Int, Int))
    helper [] sets current = (sets, current)
    helper (g:gs) sets current
     | setOver next = helper gs (sets ++ [next]) (0, 0)
     | otherwise = helper gs sets next
     where
        next :: (Int, Int)
        next = addGame current g
