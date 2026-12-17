module Problems where

import Control.Arrow ((&&&))
import Data.List (group, groupBy, sort, sortBy)
import Data.Ord (comparing)
import Prelude hiding (Maybe (..))

-- 01. Да се дефинира алгебричен тип данни, представящ релации на наредба между елементи,
-- като за два елемента `x` и `y` е вярно, че:
-- + или `x < y`;
-- + или `x == y`;
-- + или `x > y`.
-- Да се дефинира функция, която сравнява два елемента от целочислен тип
-- и връща стойност от горния АТД.

-- Пример: cmpInt 4 7 ~> LessThan

-- стойности: LessThan, Equal, GreaterThan

data Ordering' = LessThan | Equal | GreaterThan
  deriving (Show, Eq, Ord)

cmpInt :: Int -> Int -> Ordering'
cmpInt x y
  | x < y = LessThan
  | x == y = Equal
  | otherwise = GreaterThan

-- 02. Да се дефинира алгебричен тип данни, представящ фигура в равнината,
-- която може да бъде триъгълник, квадрат или правилен многоъгълник, представена
-- чрез броя страни, които има, и дължините на тези страни.
-- Да се дефинират следните функции:

-- + perimeter;
-- + numberOfSides;
-- + prettyPrint, където изходът трябва да е в следния формат:
--
-- prettyPrint (Square 4)           ~> "This figure is a square with sides of length 4"
-- prettyPrint (Triangle 4.5 1 3.6) ~> "This figure is a triangle with sides 4.5, 1, and 3.6"
-- prettyPrint (Polygon 5 6.6)      ~> "This figure is a regular polygon that has 5 sides, each of length 6.6"

-- + `sortShapes`, която сортира възходящо списък от фигури на база техния периметър.

data Shape
  = Triangle Double Double Double
  | Square Double
  | RegularPolygon Int Double
  deriving (Show, Eq, Ord)

perimeter :: Shape -> Double
perimeter (Triangle a b c) = a + b + c
perimeter (Square a) = 4 * a
perimeter (RegularPolygon n a) = fromIntegral n * a

numberOfSides :: Shape -> Int
numberOfSides (Triangle{}) = 3
numberOfSides (Square _) = 4
numberOfSides (RegularPolygon n _) = n

prettyPrint :: Shape -> String
prettyPrint shape =
  "This figure is a "
    ++ case shape of
      Triangle a b c -> "triangle with sides"
      Square a -> "square with sides of length " ++ show a
      RegularPolygon n a -> "..."

sortShapes :: [Shape] -> [Shape]
sortShapes ss = sortBy cmp ss
 where
  cmp :: Shape -> Shape -> Ordering
  cmp s1 s2 = perimeter s1 `compare` perimeter s2

shapes :: [Shape]
shapes = [Square 5, Square 2, RegularPolygon 3 5]

-- prettyPrint (Square a) = "This figure is a square with sides of length " ++ show a
-- prettyPrint (Triangle a b c) = "This figure is a triangle with sides " ++ show a ++ ", " ++ show b ++ ", " ++ show c

-- 03. Да се дефинира алгебричен тип данни, представящ наредена двойка,
-- където двете компоненти могат да бъдат от произволен тип.
-- Да се дефинират следните функции:

-- + `myFst :: Pair a b -> a`;
-- + `mySnd :: Pair a b -> b`;
-- + `myRev :: Pair a b -> Pair b a`;
-- + `pairToTuple :: Pair a b -> (a,b)`;
-- + `tupleToPair :: (a,b) -> Pair a b`;
-- + `cmpPair :: (Ord a, Ord b) => Pair a b -> Pair a b -> Ordering`, където `Ordering` е АТД от задача 01;
-- + `listToPair :: [Pair a b] -> Pair [a] [b]`.

data Foo = Foo Int
  deriving Eq

data Pair a b = Pair a b
  deriving (Show, Eq, Ord)

myFst :: Pair a b -> a
myFst (Pair a _) = a

mySnd :: Pair a b -> b
mySnd (Pair _ b) = b

myRev :: Pair a b -> Pair b a
myRev (Pair a b) = Pair b a

pairToTuple :: Pair a b -> (a, b)
pairToTuple (Pair a b) = (a, b)

tupleToPair :: (a, b) -> Pair a b
tupleToPair (a, b) = Pair a b

cmpPair :: (Ord a, Ord b) => Pair a b -> Pair a b -> Ordering'
cmpPair (Pair a1 b1) (Pair a2 b2) =
  let ordA = a1 `cmp` a2
   in if ordA == Equal
        then b1 `cmp` b2
        else ordA
 where
  cmp x y
    | x < y = LessThan
    | x == y = Equal
    | otherwise = GreaterThan

cmpPair' :: (Ord a, Ord b) => Pair a b -> Pair a b -> Ordering
cmpPair' (Pair a1 b1) (Pair a2 b2) =
  if a1 == a2
    then b1 `compare` b2
    else a1 `compare` a2

listToPair :: [Pair a b] -> Pair [a] [b]
listToPair [] = Pair [] []
listToPair (Pair a b : xs) =
  let Pair as bs = listToPair xs
   in Pair (a : as) (b : bs)

-- (Eq a, Eq b) => Eq (Pair a b)

-- 04. Да се дефинира алгебричен тип данни `Maybe`.
-- Да се дефинират следните функции:

-- + `safeDiv :: Double -> Double -> Maybe Double`;
-- + `addM :: Maybe Int -> Maybe Int -> Maybe Int`;
-- + `sumM :: [Maybe Int] -> Maybe Int`;
-- + `isJust :: Maybe a -> Bool`;
-- + `isNothing :: Maybe a -> Bool`;
-- + `fromJust :: Maybe a -> a`;
-- + `maybe :: b -> (a -> b) -> Maybe a -> b`;
-- + `safeHead :: [a] -> Maybe a`.

data Maybe a = Nothing | Just a
  deriving (Show, Eq, Ord)

safeDiv :: Double -> Double -> Maybe Double
safeDiv _ 0 = Nothing
safeDiv x y = Just $ x / y

addM :: Maybe Int -> Maybe Int -> Maybe Int
addM (Just x) (Just y) = Just $ x + y
addM _ _ = Nothing

sumM :: [Maybe Int] -> Maybe Int
sumM [] = Just 0
sumM (Nothing : _) = Nothing
sumM (Just x : xs) =
  case sumM xs of
    Nothing -> Nothing
    Just s -> Just $ x + s

isJust :: Maybe a -> Bool
isJust (Just _) = True
isJust _ = False

isNothing :: Maybe a -> Bool
isNothing Nothing = True
isNothing _ = False

fromJust :: Maybe a -> a
fromJust (Just a) = a
fromJust Nothing = error "no value of type a"

maybe :: b -> (a -> b) -> Maybe a -> b
maybe nv f ma =
  case ma of
    Nothing -> nv
    Just a -> f a

safeHead :: [a] -> Maybe a
safeHead [] = Nothing
safeHead (x : _) = Just x

-- 05. Да се дефинира алгебричен тип данни, представящ множество от
-- елементи от произволен тип. Да се дефинират следните функции:

-- + `fromList :: [a] -> Set a`;
-- + `toList :: Set a -> [a]`;
-- + `insert :: a -> Set a -> Set a`;
-- + `delete :: a -> Set a -> Set a`;
-- + `elemS :: a -> Set a -> Bool`;
-- + `union :: Set a -> Set a -> Set a`;
-- + `intersect :: Set a -> Set a -> Set a`;
-- + `equal :: Set a -> Set a -> Bool`.

-- Забележка: Някои от типовете на горните функции са непълни.
-- Допълнете ги по такъв начин, че да се компилират и работят коректно.

newtype Set a = Set [a]
  deriving (Show, Eq, Ord)

removeDuplicates :: Eq a => [a] -> [a]
removeDuplicates [] = []
removeDuplicates (x : xs) =
  let rest = removeDuplicates xs
   in if x `elem` rest
        then rest
        else x : rest

fromList :: Eq a => [a] -> Set a
fromList xs = Set $ removeDuplicates xs

toList :: Set a -> [a]
toList (Set xs) = xs

-- разбира се, може и по-оптимално

modify :: Eq a => ([a] -> [a]) -> Set a -> Set a
modify f = fromList . f . toList

insert :: Eq a => a -> Set a -> Set a
-- insert x xs = fromList $ x : toList xs
insert x = modify (x :)

delete :: Eq a => a -> Set a -> Set a
-- delete x xs = fromList $ filter (== x) $ toList xs
delete x = modify (filter (== x))

elemS :: Eq a => a -> Set a -> Bool
elemS x xs = x `elem` toList xs

union :: Eq a => Set a -> Set a -> Set a
union xs ys = fromList $ toList xs ++ toList ys

intersect :: Eq a => Set a -> Set a -> Set a
intersect xs ys = fromList $ filter (`elemS` ys) $ toList xs

equal :: Eq a => Set a -> Set a -> Bool
equal xs ys =
  all
    (`elemS` ys)
    (toList xs)
    && all
      (`elemS` xs)
      (toList ys)

-- 06. Да се дефинира тип за човек, който има име и възраст.
-- Да се дефинира следния набор от функции:

-- + `notUnderage :: [Person] -> [Person]`, която взима само пълнителните хора;
-- + `sortPeople :: [Person] -> [Person]`, която сортира хората по два ключа: възраст и име;
-- + `groupSameAge :: [Person] -> [[Person]],`, която групира хората, които са на една и съща възраст.
--    Във всяка група хората са подредени в обратна лексикографска наредба.

data Person = Person
  { name :: String
  , age :: Int
  }
  deriving (Show, Eq)

notUnderage :: [Person] -> [Person]
notUnderage = filter ((>= 18) . age)

sortPeople :: [Person] -> [Person]
sortPeople = sortBy (comparing $ name &&& age)

groupSameAge :: [Person] -> [[Person]]
groupSameAge =
  groupBy (\p1 p2 -> age p1 == age p2)
    . sortBy (comparing $ age &&& name)

-- 07. (Контролно 1 на Информатика/СИ, 2025-2026г.)
-- Да се дефинира алгебричен тип данни, представящ музикално произведение.
-- Всяко музикално произведение се характеризира с име,
-- изпълнител и жанр, описани със символни низове,
-- както и времетраене в секунди, описано като Int.

-- Да се дефинира алгебричен тип данни Playlist, който представлява последователност
-- от музикални произведения. Да се дефинират следните функции:

-- + duration :: Playlist -> Int:
--   Връща продължителността на плейлиста в секунди
--
-- + shorterThan :: Int -> Playlist -> Playlist:
--   Връща нов плейлист от всички произведения с продължителност, по-малка от подадената
--
-- + artists :: Playlist -> [String]:
--   Връща списък от уникалните имена на всички изпълнители в плейлиста без повторения
--
-- + mostPopularGenre :: Playlist -> [String]:
--   Връща заглавията на всички музикални произведения,
--   чийто жанр е най-често срещан в плейлиста.
--   Ако има повече от един такъв жанр,
--   да се върнат заглавията на песни от всички такива жанрове.

data Piece = Piece
  { title :: String
  , artist :: String
  , genre :: String
  , duration :: Int
  }
  deriving Show

newtype Playlist = Playlist {getPieces :: [Piece]}
  deriving Show

getDuration :: Playlist -> Int
getDuration = sum . map duration . getPieces

shorterThan :: Int -> Playlist -> Playlist
shorterThan d = Playlist . filter ((< d) . duration) . getPieces

artists :: Playlist -> [String]
artists = removeDuplicates . map artist . getPieces

mostPopularGenre :: Playlist -> [String]
mostPopularGenre playlist = map title pieces
 where
  genres = map genre $ getPieces playlist
  groupGenres = group $ sort genres
  maxOccurenceCount = maximum $ map length groupGenres
  mostPopular = filter (\gr -> length gr == maxOccurenceCount) genres
  pieces = filter ((`elem` mostPopular) . genre) $ getPieces playlist
