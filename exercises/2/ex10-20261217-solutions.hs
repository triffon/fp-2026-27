data Tree a = Empty
            | Node a (Tree a) (Tree a)

rotateRight :: Tree a -> Maybe (Tree a)
rotateRight (Node y (Node x a b) c) = Just $ Node x a (Node y b c)
--rotateRight _ = error "Impossible rotation!!!!"
--rotateRight t = t
rotateRight _ = Nothing

-- всички алгоритми, които ползват ротации, предварително проверяват
-- дали такива са възможни, т.е. няма нужда да обработваме грешни входни данни :)
rotateLeft :: Tree a -> Tree a
rotateLeft (Node x a (Node y b c)) = Node y (Node x a b) c

-- Зад.2
-- приема едноместна ф-ция и дърво, и връща ново дърво (с върнатите стойности)
treeMap :: (a -> b) -> Tree a -> Tree b
treeMap _ Empty = Empty
treeMap f (Node x l r) = Node (f x) (treeMap f l) (treeMap f r)

-- Зад.3
-- проблем: не можем да представяме дървета без нито една стойност в тях.
-- решение: който иска да представя празни (невалидни) дървета, да ползва Maybe (NTree a)
data NTree a = NNode a [NTree a]

--   1
-- 2 3 4
t1 :: NTree Int
t1 = NNode 1 [nLeaf 2, NNode 3 [], NNode 4 []]

-- ако искаме, можем да добавим помощна функция
nLeaf :: a -> NTree a
nLeaf x = NNode x []

nSize :: NTree a -> Int
nSize (NNode _ ts) = 1 + sum (map nSize ts)

-- Зад.4
-- data List a = Nil | Cons a (List a)
-- data [a] = [] | a : [a]

data NonEmpty a = Cons a [a]
  deriving Show

neHead :: NonEmpty a -> a
neHead (Cons x _) = x

neTail :: NonEmpty a -> Maybe (NonEmpty a)
neTail (Cons _ []) = Nothing
neTail (Cons _ (x:xs)) = Just $ Cons x xs

neLength :: NonEmpty a -> Int
neLength (Cons _ xs) = 1 + length xs

-- Cons 1 [2,3,4] -> Cons 4 [3,2,1]
neReverse :: NonEmpty a -> NonEmpty a
--neReverse (Cons x xs) = Cons (last xs) (reverse (init xs) ++ [x])
neReverse (Cons x xs) = Cons y ys
  where (y:ys) = reverse (x:xs)

neUncons :: NonEmpty a -> (a, Maybe (NonEmpty a))
neUncons (Cons x [])     = (x,Nothing)
neUncons (Cons x (y:xs)) = (x, Just $ Cons y xs)

neMap :: (a -> b) -> NonEmpty a -> NonEmpty b
neMap f (Cons x xs) = Cons (f x) (map f xs)

neFilter :: (a -> Bool) -> NonEmpty a -> Maybe (NonEmpty a)
--neFilter p (Cons x xs)
--  | null ys   = Nothing
--  | otherwise = Just $ Cons (head ys) (tail ys)
--  where ys = filter p (x:xs)
neFilter p (Cons x xs) = case filter p (x:xs) of [] -> Nothing
                                                 (y:ys) -> Just $ Cons y ys

neFoldr :: (a -> b -> b) -> b -> NonEmpty a -> b
neFoldr op nv (Cons x xs) = foldr op nv (x:xs) -- :)

-- Зад.5
data BST a = BSTEmpty
           | BSTNode a (BST a) (BST a)

bstInsert :: Ord a => a -> BST a -> BST a
bstInsert val BSTEmpty = BSTNode val BSTEmpty BSTEmpty
bstInsert val (BSTNode x l r)
  | val < x   = BSTNode x (bstInsert val l) r
  -- | val == x  = BSTNode x l r -- забранява повтарящи се стойности, твърде ограничаващо
  | otherwise = BSTNode x l (bstInsert val r)

bstSearch :: Ord a => a -> BST a -> Bool
bstSearch _ BSTEmpty = False
bstSearch val (BSTNode x l r)
  | val == x  = True
  | val < x   = bstSearch val l
  | otherwise = bstSearch val r

bstValues :: BST a -> [a]
bstValues BSTEmpty = []
bstValues (BSTNode x l r) = bstValues l ++ [x] ++ bstValues r

bstSize :: BST a -> Int
bstSize BSTEmpty = 0
bstSize (BSTNode _ l r) = 1 + bstSize l + bstSize r

bstSort :: Ord a => [a] -> [a]
bstSort = bstValues . foldr bstInsert BSTEmpty
-- безточков (point-free) стил на програмиране

-- Обща дефиниция: foldr :: (a -> b -> b) -> b -> [a] -> b
-- Търсената инстанция: foldr :: (a -> BST a -> BST a) -> BST a -> [a] -> BST a

-- Зад.6
--type Map k v = [(k,v)]
--type Map k v = BST (k,v)

-- проблем: изисква Ord v, което е ненужно
-- по-голям проблем: не замества стойности при съвпадащи ключове
--mapInsert k v m = bstInsert (k,v) m

data Map k v = MEmpty
             | MNode k v (Map k v) (Map k v)

mapInsert :: Ord k => k -> v -> Map k v -> Map k v
mapInsert newk newv MEmpty = MNode newk newv MEmpty MEmpty
mapInsert newk newv (MNode k v l r)
  | newk < k  = MNode k v (mapInsert newk newv l) r
  | newk > k  = MNode k v l (mapInsert newk newv r)
  | otherwise = MNode k newv l r

mapSearch :: Ord k => k -> Map k v -> Maybe v
mapSearch _ MEmpty = Nothing
mapSearch val (MNode k v l r)
  | val < k   = mapSearch val l
  | val > k   = mapSearch val r
  | otherwise = Just v

-- Зад.7
data Direction = L | R deriving Show

-- Празният списък е валиден път, а Maybe по-добре отразява идеята за липсваща стойност в дървото
bstPath :: Ord a => a -> BST a -> Maybe [Direction]
bstPath _ BSTEmpty = Nothing
bstPath val (BSTNode x l r)
  | val < x   = consIfJust L (bstPath val l) -- (L:) <$> bstPath l r
  | val > x   = consIfJust R (bstPath val r)
  | otherwise = Just []

-- разопаковаме Maybe-то, променяме съдържанието, и "опаковаме" обратно.
-- Ако няма съдържана стойност, няма какво да променим, естествено.
-- Много често срещана операция с Maybe -> имаме вграден оператор за нея, <$>
consIfJust :: a -> Maybe [a] -> Maybe [a]
consIfJust x Nothing   = Nothing
consIfJust x (Just xs) = Just (x:xs)

-- Зад.8*
-- "наивно" решение, преизчислява списъка от стойности за всяко поддърво
treeAvg' :: (Floating a, Ord a) => Tree a -> Tree a
treeAvg' Empty = Empty
treeAvg' t@(Node x l r) = Node avg (treeAvg' l) (treeAvg' r)
  where xs = values t -- хем име на цялото дърво, хем на всеки от мембърите му
        newmin = minimum xs
        newmax = maximum xs
        avg = (newmin+newmax)/2

-- от миналия път...
values :: Tree a -> [a]
values Empty = []
values (Node x l r) = values l ++ [x] ++ values r

-- "Идеално" решение: с едно обхождане на дървото, и ползващо Maybe в случай на празни дървета
treeAvg :: (Floating a, Ord a) => Tree a -> Tree a
treeAvg t = let (newt, _, _) = helper t in newt
  where -- както винаги - помощна функция, връщаща минимума и максимума
        -- към всяко ново дърво ако, естествено, такива съществуват...
        helper :: forall a. (Floating a, Ord a) => Tree a -> (Tree a, Maybe a, Maybe a)
        helper Empty = (Empty, Nothing, Nothing)
        helper (Node x l r) = (Node avg lt rt, Just newmin, Just newmax)
          where (lt,lmin,lmax) = helper l
                (rt,rmin,rmax) = helper r
                -- винаги съществуват: дори поддърветата да са празни, има ст-т в корена
                newmin,newmax :: a
                -- можем с аналогична помощна функция
                newmin = minMaybe (minMaybe x lmin) rmin
                -- можем и да ползваме maybeToList от миналия път
                newmax = maximum ([x] ++ maybeToList lmax ++ maybeToList rmax)
                avg = (newmin+newmax)/2

minMaybe :: Ord a => a -> Maybe a -> a
minMaybe x Nothing = x
minMaybe x (Just y) = min x y

maybeToList :: Maybe a -> [a]
maybeToList Nothing = []
maybeToList (Just x) = [x]
