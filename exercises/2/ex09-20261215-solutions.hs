quickSort :: Ord a => [a] -> [a]
quickSort [] = []
quickSort [x] = [x]
quickSort (x:xs) = quickSort [ y | y<-xs, y < x]
                ++ [x]
                ++ quickSort [ y | y<-xs, y >= x]

-- сортиране по критерий (предикат): функция, която би заместила (<)
quickSortBy :: (a -> a -> Bool) -> [a] -> [a]
quickSortBy _ [] = []
quickSortBy _ [x] = [x]
quickSortBy cmp (x:xs) = quickSortBy cmp [ y | y<-xs, cmp y x ]
                      ++ [x]
                      ++ quickSortBy cmp [ y | y<-xs, not (cmp y x)]
                    
-- two-step сортиране по критерий (функция на всеки ел-т от списъка)
quickSortOn :: Ord b => (a -> b) -> [a] -> [a]
--quickSortOn f lst = quickSortBy (\x y -> f x < f y) lst
--quickSortOn f lst = map fst $ quickSortBy (\p1 p2 -> snd p1 < snd p2) [ (x,f x) | x<-lst ]
quickSortOn f lst = map fst $ helper [ (x,f x) | x<-lst ]
  where helper [] = []
        helper [p] = [p]
        helper (p:ps) = helper [ q | q<-ps, snd q < snd p ]
                     ++ [p]
                     ++ helper [ q | q<-ps, snd q >= snd p ]

---------------------------------------

-- enum Color { Red, Green, Blue }
data Color = Red | Green | Blue

-- data Bool = False | True

-- (1) основно се ползва pattern matching
isRed :: Color -> Bool
isRed Red = True
isRed _ = False

-- (2) Shape е типът, докато Circle и Rectangle са конструктори (функции), не отделни типове!!!
data Shape = Circle Float
           | Rectangle Float Float
           | Square Float

area :: Shape -> Float
area (Circle r) = 3.14 * r * r
area (Rectangle w h) = w * h
area (Square a) = a * a

-- тип Maybe за стойности, които може да липсват (шаблонен)
--data Maybe a = Nothing | Just a

safeDivision :: Int -> Int -> Maybe Int
safeDivision _ 0 = Nothing
safeDivision x y = Just (div x y)

-- Зад.1
-- template <typename T> std::optional<T> safeHead(std::vector<T>);
safeHead :: [a] -> Maybe a
safeHead [] = Nothing
safeHead (x:_) = Just x

safeTail :: [a] -> Maybe [a]
safeTail [] = Nothing
safeTail (_:xs) = Just xs

safeUncons :: [a] -> Maybe (a,[a])
safeUncons [] = Nothing
safeUncons (x:xs) = Just (x,xs)

-- наивна. имплементация: за елементи, които не се срещат, връща -1
findIndex1 :: Eq a => a -> [a] -> Int
findIndex1 _ [] = -1
findIndex1 y (x:xs)
  | x == y    = 0
  | idx == -1 = -1
  | otherwise = 1 + idx
  where idx = findIndex1 y xs

findIndex :: Eq a => a -> [a] -> Maybe Int
findIndex _ [] = Nothing
findIndex y (x:xs)
  | x == y   = Just 0
  -- | otherwise = case findIndex y xs of Nothing -> Nothing
  --                                      Just idx -> Just $ idx + 1
  | otherwise = succMaybe (findIndex y xs)

-- помощна функция to the rescue
succMaybe :: Enum a => Maybe a -> Maybe a
succMaybe Nothing = Nothing
succMaybe (Just x) = Just (succ x)

isPrefix :: Eq a => [a] -> [a] -> Bool
isPrefix [] _ = True
isPrefix _ [] = False
isPrefix (x:xs) (y:ys)
  | x == y    = isPrefix xs ys
  | otherwise = False

-- Забележете, че основната логика не се е променила
stripPrefix :: Eq a => [a] -> [a] -> Maybe [a]
stripPrefix [] s = Just s
stripPrefix _ [] = Nothing
stripPrefix (x:xs) (y:ys)
  | x == y    = stripPrefix xs ys
  | otherwise = Nothing

maybeToList :: Maybe a -> [a]
maybeToList Nothing = []
maybeToList (Just x) = [x]

mapMaybe :: (a -> Maybe b) -> [a] -> [b]
mapMaybe _ [] = []
mapMaybe f (x:xs) = case f x of Nothing -> mapMaybe f xs
                                Just y -> y : mapMaybe f xs

-- Пример за рекурсивен алгебричен тип (даже и шаблонен)
data Tree a = Empty
            | Node a (Tree a) (Tree a)

height :: Tree a -> Int
height Empty = 0
height (Node x l r) = 1 + max (height l) (height r)

-- пример за помощна функция, работеща с едно или две числа
addToMaybe :: Int -> Maybe Int -> Int
addToMaybe x Nothing = x
addToMaybe x (Just y) = x + y

-- от преди няколко упражнения
--validBST :: Tree Int -> Bool
--validBST t = helper ??? ??? ???
--  where helper :: Maybe Int -> Maybe Int -> Tree Int -> Bool
--        minMaybe :: Int -> Maybe Int -> Int
--        lessMaybe :: Int -> Maybe Int -> Bool

-- Зад.2
maxSumPath :: (Num a, Ord a) => Tree a -> a
maxSumPath Empty = 0
maxSumPath (Node x l r) = x + max (maxSumPath l) (maxSumPath r)

-- Зад.3
prune :: Tree a -> Tree a
prune Empty = Empty
prune (Node _ Empty Empty) = Empty -- (!)
prune (Node x l r) = Node x (prune l) (prune r)

-- Зад.4
bloom :: Tree a -> Tree a
bloom Empty = Empty
bloom (Node x Empty Empty) = Node x t t
  where t = Node x Empty Empty
bloom (Node x l r) = Node x (bloom l) (bloom r)

-- Зад.6
treeMap :: (a -> b) -> Tree a -> Tree b
treeMap _ Empty = Empty
treeMap f (Node x l r) = Node (f x) (treeMap f l) (treeMap f r)
