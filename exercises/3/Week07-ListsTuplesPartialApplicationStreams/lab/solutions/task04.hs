import Data.Char
import Data.List

main :: IO()
main = do
    print $ isAscending 123 == True
    print $ isAscending 122 == True
    print $ isAscending 0 == True
    print $ isAscending 10 == False
    print $ isAscending 12340 == False
    print $ isAscending 12349 == True

    print $ isAscendingZip 123 == True
    print $ isAscendingZip 122 == True
    print $ isAscendingZip 0 == True
    print $ isAscendingZip 10 == False
    print $ isAscendingZip 12340 == False
    print $ isAscendingZip 12349 == True

-- Вместо div/mod: show дава цифрите като низ, а digitToInt връща всяка обратно в число.
numToXs :: Int -> [Int]
numToXs = map digitToInt . show

-- Цифрите са в ненамаляващ ред точно когато списъкът им съвпада със сортирания си вариант.
isAscending :: Int -> Bool
isAscending x = numToXs x == (sort $ numToXs x)

-- Алтернативно решение: сравняваме всяка цифра със следващата чрез zipWith върху
-- низа и опашката му - не ни трябва нито сортиране, нито превръщане в числа,
-- защото символите за цифри се подреждат като самите цифри.
isAscendingZip :: Int -> Bool
isAscendingZip x = and $ zipWith (<=) ds (drop 1 ds)
 where
    ds = show x
