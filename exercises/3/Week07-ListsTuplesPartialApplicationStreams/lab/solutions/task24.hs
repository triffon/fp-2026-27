import Data.Char
import Data.List
import Data.Ord

main :: IO()
main = do
    print $ caesar 3 "Party at Block 55!" == "Sduwb dw Eorfn 55!"
    print $ caesar 26 "abc" == "abc"
    print $ caesar (-1) "a" == "z"
    print $ decaesar 3 (caesar 3 "Party at Block 55!") == "Party at Block 55!"

    print $ crack (caesar 7 "the party in the dorm starts at eleven, bring beer") == "the party in the dorm starts at eleven, bring beer"

-- Отместваме буквата спрямо началото на нейната азбука ('a' или 'A'), за да
-- може да "превъртим" с mod 26 и да се върнем в същия регистър. mod винаги
-- дава неотрицателен резултат, затова работи и за отрицателни отмествания.
-- Всичко, което не е латинска буква, остава непроменено.
shiftChar :: Int -> Char -> Char
shiftChar n c
 | isLower c = shiftFrom 'a'
 | isUpper c = shiftFrom 'A'
 | otherwise = c
 where
    shiftFrom :: Char -> Char
    shiftFrom base = chr (ord base + mod (ord c - ord base + n) 26)

caesar :: Int -> String -> String
caesar n = map (shiftChar n)

-- Разшифроването е просто шифроване в обратната посока.
decaesar :: Int -> String -> String
decaesar n = caesar (-n)

-- Най-често срещаната буква в низа (без разлика в регистъра):
-- групираме еднаквите букви и взимаме най-голямата група.
mostFrequentLetter :: String -> Char
mostFrequentLetter str = head' (maximumBy (comparing length) (group (sort letters)))
 where
    letters :: String
    letters = filter isAlpha (map toLower str)

    head' :: String -> Char
    head' (c:_) = c

-- В английския най-честата буква е 'e'. Пробваме всичките 26 отмествания и
-- избираме това, при което най-честата буква на резултата е 'e'.
crack :: String -> String
crack encrypted = firstMatch [ candidate | n <- [0 .. 25], let candidate = decaesar n encrypted, mostFrequentLetter candidate == 'e']
 where
    firstMatch :: [String] -> String
    firstMatch (s:_) = s
    firstMatch [] = encrypted
