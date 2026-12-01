import Data.Char

main :: IO()
main = do
    print $ reduceStr "dabAcCaCBAcCcaDD" == "dabCBAcaDD" -- dabAcCaCBAcCcaDD -> dabAaCBAcCcaDD -> dabCBAcCcaDD -> dabCBAcaDD
                                                         --     ^^                 ^^                   ^^

    print $ reduceStrFoldr "dabAcCaCBAcCcaDD" == "dabCBAcaDD"

areDuplicate :: Char -> Char -> Bool
findFirstDuplicate :: String -> Int -- индексът на първата двойка дублиращи се съседи; -1, ако няма такава

-- Една и съща буква, но в различен регистър.
areDuplicate x y = (x == toLower y || x == toUpper y) && x /= y

findFirstDuplicate xs = helper 0 xs
    where
        helper _ [] = -1
        helper _ [_] = -1
        helper currentIndex (x:y:rest) = if areDuplicate x y then currentIndex else helper (currentIndex + 1) (y:rest)

removeDuplicateAt :: String -> Int -> String
removeDuplicateAt xs index = (take index xs) ++ (drop (index + 2) xs)

-- Премахваме първата дублираща се двойка и започваме отначало, защото след
-- премахването съседи могат да станат нови дублиращи се символи.
reduceStr :: String -> String
reduceStr xs = helper xs
    where
        helper :: String -> String
        helper current = if findFirstDuplicate current == -1
            then current
            else helper (removeDuplicateAt current (findFirstDuplicate current))

-- Алтернативно решение: foldr отдясно наляво - вече свитият остатък е акумулаторът
-- и ако текущият символ се дублира с първия му, двата изчезват; иначе го добавяме.
-- Новите двойки, появили се след премахване, се хващат автоматично, защото
-- следващият символ се сравнява с вече свития остатък. Няма индекси и рестартиране.
reduceStrFoldr :: String -> String
reduceStrFoldr = foldr step []
    where
        step x (y:ys) | areDuplicate x y = ys
        step x acc = x : acc
