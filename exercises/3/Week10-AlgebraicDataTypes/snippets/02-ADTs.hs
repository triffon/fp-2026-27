main :: IO()
main = do
    print myCoolList                        -- Construct 1 (Construct 2 (Construct 3 EmptyList))
    print (myCircle :: Shape Int)           -- Circle 5
    print (myTriangle :: Shape Double)      -- Triangle 5.0 2.2 4.33
    print $ myCoolF (Circle 5 :: Shape Int) -- "Doing something cool with a circle"
    print $ describeShape (Circle (5 :: Int))        -- "Circle 5 has radius 5"
    print $ describeShape (Triangle 3 4 (5 :: Int))  -- "Triangle 3 4 5 has perimeter 12"
    print $ g 10 (3 :: Int)                 -- Neshto 3
    print $ g 10 (0 :: Int)                 -- Nishto
    print $ safeDivide 10 (3 :: Int)        -- Validno 3
    print $ safeDivide 10 (0 :: Int)        -- Greshka DelenieNaNula
    print $ safeDivide 10 (-2 :: Int)       -- Greshka DrugaProstotiq

-- Рекурсивен параметризиран тип: списък от елементи от тип a е или празен,
-- или елемент, залепен пред друг списък (точно като [] и (:) в Prelude).
data MyList a = EmptyList | Construct a (MyList a)
    deriving (Show)

myCoolList :: MyList Int
myCoolList = Construct 1 (Construct 2 (Construct 3 EmptyList))

-- Сума от произведения ("algebraic"): стойността е ИЛИ Circle с едно поле,
-- ИЛИ Triangle с три полета. Конструкторите са функции: Circle :: a -> Shape a.
data Shape a = Circle a | Triangle a a a
    deriving (Show)

myCircle :: (Num a) => Shape a
myCircle = Circle 5

myTriangle :: (Fractional a) => Shape a
myTriangle = Triangle 5 2.2 4.33


data BinaryTree a = EmptyTree | Node a (BinaryTree a) (BinaryTree a)
    deriving (Show)

-- Функциите върху ADT се пишат с pattern matching по конструкторите - по едно
-- уравнение за всеки случай.
myCoolF :: (Num a) => Shape a -> String
myCoolF (Circle _) = "Doing something cool with a circle"
myCoolF (Triangle _ _ _) = "Doing something cool with a triangle"

-- As-pattern: име@(образец) дава име на ЦЯЛАТА стойност и едновременно я
-- разглобява - удобно, когато ни трябват и компонентите, и самата стойност
-- (тук - за да я отпечатаме с show).
describeShape :: (Show a, Num a) => Shape a -> String
describeShape s@(Circle r) = show s ++ " has radius " ++ show r
describeShape s@(Triangle x y z) = show s ++ " has perimeter " ++ show (x + y + z)

-- Аналог на вградения Maybe: Nishto = Nothing, Neshto = Just.
-- Използва се за функции, които може да нямат резултат.
data Option a = Nishto | Neshto a
    deriving (Show)

data Greshka = DelenieNaNula | DrugaProstotiq | Greshka10
    deriving (Show)

-- Аналог на вградения Either: лявата страна (Greshka) носи грешка, дясната
-- (Validno) - валиден резултат. Кръщаваме го Rezultat, защото Either вече има
-- в Prelude и при използване двете имена биха се сблъскали. Типовете и
-- конструкторите са в различни пространства от имена, затова типът Greshka и
-- конструкторът Greshka не си пречат.
data Rezultat a b = Greshka a | Validno b
    deriving (Show)

-- Безопасно деление: вместо грешка при делител 0 връщаме Nishto.
-- div иска (Integral a); ограничението се пише преди =>, а не като аргумент.
g :: (Integral a) => a -> a -> Option a
g _ 0 = Nishto
g a b = Neshto (a `div` b)

-- Същото деление, но с Rezultat: при Nishto знаем само, че няма резултат,
-- а Greshka казва и ЗАЩО няма. Guards работят както винаги.
safeDivide :: (Integral a) => a -> a -> Rezultat Greshka a
safeDivide a b
    | b == 0 = Greshka DelenieNaNula
    | b < 0 = Greshka DrugaProstotiq
    | otherwise = Validno (a `div` b)
