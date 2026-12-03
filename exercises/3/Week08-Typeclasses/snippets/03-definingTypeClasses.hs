main :: IO()
main = do
    print $ describe True                 -- "yes"
    print $ describe (-5 :: Int)          -- "negative"
    print $ describe 'x'                  -- "the character x"
    print $ describeAll [1, 0, -1 :: Int] -- ["positive","zero","negative"]
    -- print $ describe 3.14              -- грешка: няма инстанция Describable Double

-- Освен да ИЗПОЛЗВАМЕ класове (Num, Ord, Show...) като ограничения, можем да
-- дефинираме и свои. Класът изброява функциите (само типовете им), които
-- всеки тип a от класа трябва да има.
class Describable a where
    describe :: a -> String

-- Инстанцията казва КАК конкретният тип реализира функциите на класа.
-- Пише се с pattern matching и guards, както всяка друга функция.
instance Describable Bool where
    describe True = "yes"
    describe False = "no"

instance Describable Int where
    describe n
     | n < 0 = "negative"
     | n == 0 = "zero"
     | otherwise = "positive"

instance Describable Char where
    describe c = "the character " ++ [c]

-- Функция, която работи за ВСЕКИ тип от класа - ограничението е като при Num или Ord.
describeAll :: (Describable a) => [a] -> [String]
describeAll = map describe
