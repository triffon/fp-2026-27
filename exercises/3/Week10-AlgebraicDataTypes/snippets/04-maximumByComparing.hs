import Data.List (maximumBy, minimumBy, sortBy, sortOn)
import Data.Ord (comparing)

-- maximum/minimum сравняват самите елементи. Когато искаме "най-голям ПО
-- някакъв критерий", ползваме maximumBy/minimumBy с функция за сравнение.
--   compare :: (Ord a) => a -> a -> Ordering     - връща LT, EQ или GT
--   comparing f x y = compare (f x) (f y)        - сравнява по резултата от f
fruits :: [String]
fruits = ["pear", "fig", "banana", "kiwi"]

main :: IO()
main = do
    print $ compare 1 (2 :: Int)                 -- LT
    print $ compare "b" "a"                      -- GT
    print $ maximum fruits                       -- "pear" - лексикографски най-голямата дума
    print $ maximumBy (comparing length) fruits  -- "banana" - най-дългата дума
    print $ minimumBy (comparing length) fruits  -- "fig"
    -- При равни стойности maximumBy връща ПОСЛЕДНИЯ, а minimumBy - ПЪРВИЯ от тях.
    print $ maximumBy (comparing length) ["ab", "cd"] -- "cd"
    print $ minimumBy (comparing length) ["ab", "cd"] -- "ab"
    -- sortBy сортира по подадено сравнение (стабилно), sortOn - по ключ (най-кратко).
    print $ sortBy (comparing length) fruits     -- ["fig","pear","kiwi","banana"]
    print $ sortOn length fruits                 -- ["fig","pear","kiwi","banana"]
    print $ sortOn negate [3, 1, 2 :: Int]       -- [3,2,1] - намаляващ ред
    print $ sortBy (\ x y -> compare y x) [3, 1, 2 :: Int] -- [3,2,1] - обърнато сравнение
    -- Критерият може да е всяка функция - напр. втората компонента на двойка.
    print $ maximumBy (comparing snd) [(1, 'a'), (2, 'z'), (3, 'm') :: (Int, Char)] -- (2,'z')
