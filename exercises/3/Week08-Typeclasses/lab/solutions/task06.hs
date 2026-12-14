import Data.List (intercalate)
import Text.Printf (printf)

main :: IO()
main = do
    print $ describe True == "yes"
    print $ describe (42 :: Int) == "42 laps"
    print $ describe (83.456 :: Double) == "1:23.456"
    print $ describe (84.1 :: Double) == "1:24.100"
    print $ describe [83.456, 84.1 :: Double] == "1:23.456, 1:24.100"
    print $ describe [True, False] == "yes, no"
    print $ describe ([] :: [Int]) == ""

-- Анотациите (:: Int, :: Double) са задължителни: литералът 42 е от тип
-- (Num a) => a и компилаторът трябва да избере конкретен тип. Автоматичният
-- избор (defaulting) обаче работи само когато ВСИЧКИ ограничения върху a са
-- стандартни класове (Num, Eq, Show...). Тук има и Describable a, който не е
-- стандартен, затова компилаторът се отказва и дава грешка "ambiguous type".

class Describable a where
    describe :: a -> String

instance Describable Bool where
    describe True = "yes"
    describe False = "no"

instance Describable Int where
    describe n = show n ++ " laps"

-- Време за обиколка в секунди -> "m:ss.mmm". Отделяме целите минути с
-- floor, а остатъка форматираме с printf: %06.3f означава "ширина 6, три знака
-- след запетаята, допълнено с нули отляво" - така 4.1 става "04.100".
instance Describable Double where
    describe t = printf "%d:%06.3f" minutes seconds
        where
            minutes = floor (t / 60) :: Int
            seconds = t - fromIntegral (minutes * 60)

-- Инстанция с ограничение: списък от a е Describable, ако самото a е
-- Describable - точно както Show a => Show [a]. Описваме всеки елемент и
-- слепваме резултатите със ", ".
instance (Describable a) => Describable [a] where
    describe = intercalate ", " . map describe
