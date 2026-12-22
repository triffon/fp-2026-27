main :: IO()
main = do
    print Red                               -- STOP
    print [Red, Yellow, Green]              -- [STOP,WAIT,GO]
    print $ Fraction 1 2                    -- 1/2
    print $ Fraction 1 2 == Fraction 2 4    -- True (нашето Eq, а не изведеното)
    print $ Fraction 1 2 == Fraction 2 3    -- False
    print $ area (Circle 1)                 -- 3.141592653589793
    print $ area (Square 2)                 -- 4.0
    putStrLn $ describe (Square 2)          -- a shape with area 4.0 (функцията по подразбиране)
    putStrLn $ describe (Circle 1)          -- a circle with radius 1.0 (собствена версия)
    print $ larger (Square 2) (Circle 1)    -- True
    print $ area [Square 1, Square 2]       -- 5.0
    print $ area (Circle 1, Square 2)       -- 7.141592653589793
    -- print $ area 'x'                     -- грешка: няма инстанция HasArea Char

-- 1. Инстанция на стандартен клас, написана на ръка.
-- deriving Show би печатал името на конструктора (Red). Когато искаме друг вид,
-- пишем инстанцията сами - функцията show с pattern matching по конструкторите.
data TrafficLight = Red | Yellow | Green

instance Show TrafficLight where
    show Red = "STOP"
    show Yellow = "WAIT"
    show Green = "GO"

-- Изведеното Eq сравнява полетата едно по едно и за него 1/2 и 2/4 са различни.
-- Със своя инстанция казваме какво означава "равни" за нашия тип.
data Fraction = Fraction Int Int

instance Show Fraction where
    show (Fraction a b) = show a ++ "/" ++ show b

instance Eq Fraction where
    Fraction a b == Fraction c d = a * d == b * c

-- 2. Собствен клас.
-- Класът изброява функциите (само типовете им), които всеки тип от класа трябва
-- да има. Функция в класа може да има и реализация ПО ПОДРАЗБИРАНЕ - тя се
-- използва, ако инстанцията не я напише сама.
class HasArea a where
    area :: a -> Double
    describe :: a -> String
    describe x = "a shape with area " ++ show (area x)

-- Два отделни типа, които нямат нищо общо помежду си, освен класа.
data Circle = Circle Double
data Square = Square Double

-- Square дава само area и ползва describe по подразбиране.
instance HasArea Square where
    area (Square a) = a * a

-- Circle пренаписва и describe.
instance HasArea Circle where
    area (Circle r) = pi * r * r
    describe (Circle r) = "a circle with radius " ++ show r

-- Функция, която работи за ВСЕКИ тип от класа - ограничението е като при Num
-- или Ord. Тук двата аргумента може да са от различни типове.
larger :: (HasArea a, HasArea b) => a -> b -> Bool
larger x y = area x > area y

-- 3. Инстанции с ограничение.
-- Списък от a има лице, ако самото a има - точно както Show a => Show [a] от
-- Prelude, благодарение на която show [1, 2, 3] работи.
instance (HasArea a) => HasArea [a] where
    area = sum . map area

instance (HasArea a, HasArea b) => HasArea (a, b) where
    area (x, y) = area x + area y
