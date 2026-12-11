module Main where

ones = 1 : ones

pythagoreanTriples = [ (x, y, z) | z <- [1..], y <- [1..z], x <- [1..y],
                                   x^2 + y^2 == z^2, gcd x y == 1 ]

-- >>> take 10 pythagoreanTriples
-- [(3,4,5),(5,12,13),(8,15,17),(7,24,25),(20,21,29),(12,35,37),(9,40,41),(28,45,53),(11,60,61),(33,56,65)]

triplets = iterate (map (+3)) [3,2,1]

-- >>> take 5 triplets
-- [[3,2,1],[6,5,4],[9,8,7],[12,11,10],[15,14,13]]

foldedTriplets = foldr (++) [] triplets

-- >>> take 20 foldedTriplets
-- [3,2,1,6,5,4,9,8,7,12,11,10,15,14,13,18,17,16,21,20]

{-
noSpaces = do   text <- getContents
                putStr (filter (/=' ') text)
-}

noSpaces = interact (filter (/=' '))
-- main = noSpaces
main = interact id