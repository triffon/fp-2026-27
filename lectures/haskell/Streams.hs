module Streams where

ones = 1 : ones

pythagoreanTriples = [ (x, y, z) | z <- [1..], y <- [1..z], x <- [1..y],
                                   x^2 + y^2 == z^2, gcd x y == 1 ]

-- >>> take 10 pythagoreanTriples
-- [(3,4,5),(5,12,13),(8,15,17),(7,24,25),(20,21,29),(12,35,37),(9,40,41),(28,45,53),(11,60,61),(33,56,65)]
