import Data.List

main :: IO()
main = do
    print $ ascendingLeftSuffix 37563 == 36
    print $ ascendingLeftSuffix 32763 == 367
    print $ ascendingLeftSuffix 32567 == 7
    print $ ascendingLeftSuffix 32666 == 6

    print $ ascendingLeftSuffixTakeWhile 37563 == 36
    print $ ascendingLeftSuffixTakeWhile 32763 == 367
    print $ ascendingLeftSuffixTakeWhile 32567 == 7
    print $ ascendingLeftSuffixTakeWhile 32666 == 6

isStrictlyAscending :: [Char] -> Bool
ascendingLeftSuffix :: Int -> Int

-- Сравняваме всяка цифра със следващата: "367" -> [3 < 6, 6 < 7].
isStrictlyAscending xs = and $ zipWith (<) xs (drop 1 xs)

-- Обръщаме цифрите, за да четем отдясно наляво; inits дава всички префикси
-- (все по-дълги), а последният строго растящ сред тях е търсеният суфикс.
ascendingLeftSuffix n = read $ last $ filter isStrictlyAscending $ inits $ reverse $ show n
-- ascendingLeftSuffix = read . last . filter isStrictlyAscending . inits . reverse . show

-- Алтернативно решение: вместо да проверяваме всички префикси, обхождаме двойките
-- съседни цифри (zip на низа с опашката му) и с takeWhile спираме при първата,
-- която не расте - един проход, без inits/filter/last. Първата цифра добавяме отделно.
ascendingLeftSuffixTakeWhile :: Int -> Int
ascendingLeftSuffixTakeWhile n = read $ take 1 ds ++ map snd (takeWhile (\(a, b) -> a < b) (zip ds (drop 1 ds)))
 where
    ds = reverse $ show n
