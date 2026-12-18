-- >>> :k Int
-- Int :: *

-- >>> :k Integer
-- Integer :: *

-- >>> :k [(Int, Char)]
-- [(Int, Char)] :: *

type UnaryFunction a = a -> a

-- >>> :k UnaryFunction Int
-- UnaryFunction Int :: *

type Matrix a = [[a]]

-- >>> :k Matrix Int
-- Matrix Int :: *

-- >>> :k UnaryFunction
-- UnaryFunction :: * -> *

-- >>> :k Matrix
-- Matrix :: * -> *

type Dictionary k v = [(k, v)]

-- >>> :k Dictionary
-- Dictionary :: * -> * -> *

-- >>> :k Dictionary Int String
-- Dictionary Int String :: *

-- >>> :k Dictionary Int
-- Dictionary Int :: * -> *

-- >>> :t maxBound
-- maxBound :: Bounded a => a

-- >>> maxBound
-- ()

-- >>> maxBound :: Int
-- 9223372036854775807

-- >>> maxBound :: (Int, Int)
-- (9223372036854775807,9223372036854775807)

-- >>> maxBound :: Bool
-- True

-- >>> maxBound :: Char
-- '\1114111'

-- >>> :t (+)
-- (+) :: Num a => a -> a -> a

class Measurable a where
    size :: a -> Integer
    empty :: a -> Bool
    empty x = size x == 0

-- >>> :k Num
-- Num :: * -> Constraint

-- >>> :k Num Int
-- Num Int :: Constraint

-- >>> :k Measurable
-- Measurable :: * -> Constraint

larger :: Measurable a => a -> a -> Bool
larger x y = size x > size y

instance Measurable Integer where
    size 0 = 0
    size x = 1 + size (x `div` 10)

newtype BinaryInteger = BI Integer

instance Measurable BinaryInteger where
    size (BI 0) = 0
    size (BI x) = 1 + size (BI (x `div` 2))


-- >>> size 47813674631784632874623746
-- 26

-- >>> larger 324783274632 72346782672346
-- False

instance (Measurable a, Measurable b) => Measurable (a, b) where
    size (x, y) = size x + size y

instance Measurable a => Measurable [a] where
--    size l = sum (map size l)
    size = sum . map size

-- >>> size (32424,(34243,234))
-- 13

-- >>> size [123,34,3245,342,2,315,435324,3254,3]
-- 27

-- >>> size 128
-- 3

-- >>> size (BI 128)
-- 8
