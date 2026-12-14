

reverseInt :: Int -> Int 
reverseInt x = read (reverse (show x))


reverseInt2 :: Int -> Int 
reverseInt2 = read . reverse . show



sumMinMaxPalindromes x = if not (null divisors) then head divisors + last divisors else 0
    where divisors = filter (\ n -> x `mod` n == 0 && reverseInt n == n) [2..x]


decartes xs ys = [(x, y) | x <- xs, y <- ys]


decartes2  [] _ = []
decartes2 (x:xs) ys = map (x,) ys ++ decartes2 xs ys

decartes3 xs ys = [(x, y) | x <- xs, y <- ys, (x + y) `mod` 3 == 0]

splitText "" = [] 
splitText xs = foldr (\ x res -> if (x == ' ') || (x == '.') then "" : res else (x: head res) : tail res) [""] xs 

splitBy "" _ = []
splitBy xs c = foldr (\ x res -> if (x == c) then "" : res else (x : head res) : tail res) [""] xs

splitFull :: String -> [String]
splitFull xs = [x | l <- (map (\ el -> splitBy el '.') (splitBy xs ' ')), x <- l]

howManyTimes :: [String] -> String -> Int
howManyTimes xs x = foldr (\ elem res -> if x == elem then res + 1 else res) 0 xs

myNub :: Eq a => [a] -> [a]
myNub []       = []
myNub (x : xs) = x : myNub [y | y <- xs, y /= x]

histogram :: [String] -> [(String, Int)]
histogram ws = [(w, length [x | x <- ws, x == w]) | w <- myNub ws]


mostCommonWord :: String -> String
mostCommonWord xs = fst (foldr (\ elem res -> if snd elem > snd res then elem else res) nv ys) 
    where ys = histogram (splitText xs) 
          nv = head ys

repeat1 x = x : repeat1 x

fib = 0 : 1 : zipWith (+) fib (tail fib)

fibN 0 = 0
fibN 1 = 1
fibN n = fibN (n-1) + fibN (n-2)

fib2 = map fibN [0..]


fact 0 = 1
fact 1 = 1
fact n = n * fact (n-1)

natPairs :: [(Integer, Integer)]
natPairs = [(x, y) |z <- [0..], x <- [0..z], y <- [0..z], x + y == z]

expTaylorList :: Double -> [Double]
expTaylorList x = map (\p -> (x ^ p) / fromIntegral(fact p)) [0..]


expTaylor :: Double -> Double
expTaylor x = sum (take 20 (expTaylorList x))

allSublists :: [a] -> [[a]]
allSubLists [] = [[]]
allSublists (x:xs) = [x : s | s <- rest]  ++ rest
    where rest = allSublists xs



allSublists2 :: [a] -> [[a]]
allSublists2 xs = [] : nonEmpty xs
    where 
        nonEmpty [] = []
        nonEmpty (x:xs) = [x] : [t | s <- nonEmpty xs, t <- [s, x : s]]
 
