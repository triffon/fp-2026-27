import Prelude hiding (length, (++), reverse, (!!), elem, init, last, take, drop,
                       map, filter, foldr, foldl, foldr1, foldl1, zip, unzip, zipWith)

{-
length []    = 0
length (_:t) = 1 + length t
-}

{-
length l = case l of []    -> 0
                     (_:t) -> 1 + length t
-}
--length = foldr (\x r -> 1 + r) 0


length = foldr (const (1+)) 0
-- >>> length [1,2,3]
-- 3


(++) :: [a] -> [a] -> [a]
{-
[]     ++ l = l
(x:xs) ++ l =  x : xs ++ l
-}

l1 ++ l2 = foldr (:) l2 l1
-- >>> [1..3] ++ [4..6]
-- [1,2,3,4,5,6]

reverse :: [a] -> [a]
{-
reverse []     = []
reverse (x:xs) = reverse xs ++ [x]
-}

--reverse = foldr (\x r -> r ++ [x]) []
-- reverse = foldr (\x -> (++[x])) []
-- flip f x y = f y x
-- flip f = \x y -> f y x 
reverse = foldl (flip (:)) []

-- >>> reverse [1..5]
-- [5,4,3,2,1]

(!!) :: [a] -> Int -> a
{-
[]     !! _  = error "Не можем да вземем елемент от празен списък"
(x:_)  !! 0 = x
(_:xs) !! n = xs !! (n - 1)
-}

l !! n = head [ x | (x, i) <- zip l [0..1000000000000000000000000], i == n - 1]

-- >>> head [ x | (x, i) <- zip [11..20] [0..5], i == 3 ]
-- 14

-- >>> [1..5] !! 3
-- 3

-- >>> [1..5] !! 30
-- Prelude.head: empty list

-- elem x l

elem :: Eq t => t -> [t] -> Bool
{-
elem _ [] = False
elem x (y:ys) = x == y || elem x ys
-}

-- elem x l = not (null l) && (x == head l || elem x (tail l))

--elem x = foldr (\y r -> x == y || r) False
-- elem x = foldr (\y -> (x == y ||)) False
elem x = foldr ((||) . (x ==)) False

-- >>> elem 's' "Haskell"
-- True

-- >>> elem 0 [1..5]
-- False

pythagoreanTriples a b = [ (x, y, z) | x <- [a..b], y <- [x..b], z <- [a..b], x^2 + y^2 == z^2, gcd x y == 1 ]

-- >>> pythagoreanTriples 1 30
-- [(3,4,5),(5,12,13),(7,24,25),(8,15,17),(20,21,29)]

init [_]    = []
init (x:xs) = x:init xs

-- >>> init [1..5]
-- [1,2,3,4]



{-
last [x]    = x
last (_:xs) = last xs 
-}

-- const x y = x
-- const2 _ = id
-- const2 = const id
last = foldl1 (const id)
-- >>> last [1..5]
-- 5

take _ []     = []
take 0 _      = []
take n (x:xs) = x : take (n - 1) xs

-- >>> take 5 [1..10]
-- [1,2,3,4,5]

drop _ []     = []
drop 0 l      = l
drop n (x:xs) = drop (n - 1) xs

-- >>> drop 5 [1..10]
-- [6,7,8,9,10]

map :: (a -> b) -> [a] -> [b]
{-
map _ []     = []
map f (x:xs) = f x : map f xs
-}

--map f = foldr (\x r -> f x : r) []

-- (f . g) x = f (g x)

--map f = foldr (\x -> (f x:)) []

map f = foldr ((:).f) []

-- >>> map (+1) [1..5]
-- [2,3,4,5,6]

filter :: (a -> Bool) -> [a] -> [a]
{-
filter _ []     = []
filter p (x:xs)
 | p x       = x : r
 | otherwise = r
 where r = filter p xs
-}

-- filter p = foldr (\x r -> if p x then x : r else r) []

filter p = foldr (\x -> if p x then (x:) else id) []

-- >>> filter (>1) [1..5]
-- [2,3,4,5]

-- >>> [ (x, y) | x <- [1..3], y <- [5..7]]
-- [(1,5),(1,6),(1,7),(2,5),(2,6),(2,7),(3,5),(3,6),(3,7)]

-- >>> concat (map (\x -> map (\y -> (x,y)) [5..7]) [1..3])
-- [(1,5),(1,6),(1,7),(2,5),(2,6),(2,7),(3,5),(3,6),(3,7)]

-- >>> concatMap (\x -> concatMap (\y -> map (\z -> (x, y, z)) [10..12]) [5..7]) [1..3]
-- [(1,5,10),(1,5,11),(1,5,12),(1,6,10),(1,6,11),(1,6,12),(1,7,10),(1,7,11),(1,7,12),(2,5,10),(2,5,11),(2,5,12),(2,6,10),(2,6,11),(2,6,12),(2,7,10),(2,7,11),(2,7,12),(3,5,10),(3,5,11),(3,5,12),(3,6,10),(3,6,11),(3,6,12),(3,7,10),(3,7,11),(3,7,12)]

foldr :: (a -> b -> b) -> b -> [a] -> b
foldr _  nv []     = nv
foldr op nv (x:xs) = op x (foldr op nv xs)

-- >>> foldr (+) 0 [1..5]
-- 15

-- foldl op nv [x1,...,xn]  = ...((nv `op` x1) `op` x2) ... `op` xn
foldl :: (b -> a -> b) -> b -> [a] -> b
foldl _  nv []     = nv
foldl op nv (x:xs) = foldl op (nv `op` x) xs

-- >>> foldl (+) 0 [1..5]
-- 15

foldr1 :: (a -> a -> a) -> [a] -> a
foldr1 op [x]    = x
foldr1 op (x:xs) = op x (foldr1 op xs)

-- >>> foldr1 (+) [1..10]
-- 55

foldl1 :: (a -> a -> a) -> [a] -> a
foldl1 op (x:xs) = foldl op x xs

-- >>> foldl1 (+) [1..10]
-- 55

zip :: [a] -> [b] -> [(a,b)]
{-
zip [] _  = []
zip _  [] = []
zip (x:xs) (y:ys) = (x,y):zip xs ys
-}
zip = zipWith (,)

-- >>> zip [1..5] [6..100]
-- [(1,6),(2,7),(3,8),(4,9),(5,10)]

unzip :: [(a,b)] -> ([a],[b])
{-
unzip [] = ([], [])
unzip ((x,y):xys) = (x:xs, y:ys)
    where (xs, ys) = unzip xys
-}

unzip = foldr (\(x,y) (xs, ys) -> (x:xs, y:ys)) ([], [])
-- >>> unzip (zip [1..5] [6..100])
-- ([1,2,3,4,5],[6,7,8,9,10])

zipWith :: (a -> b -> c) -> [a] -> [b] -> [c]
zipWith _ [] _  = []
zipWith _ _  [] = []
zipWith op (x:xs) (y:ys) = (x `op` y) : zipWith op xs ys


-- >>> zipWith (+) [1..3] [5..7]
-- [6,8,10]

