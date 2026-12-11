x = (5 / 0, head [])

f (_,_) = 5

-- >>> f x
-- 5

fact 0 = 1


y = tail []

-- >>> fact y
-- Could not deduce `Num [()]' arising from a use of `fact'
-- from the context: Num a2_ay6A[sk:1]
--   bound by the inferred type of
--              it_ay4Z :: Num a2_ay6A[sk:1] => a2_ay6A[sk:1]
--   at /home/trifon/fmisync/Courses/2026_27/FP_2026_27/sandbox/haskell/Lazy.hs:12:2-7
-- In the expression: fact y
-- In an equation for `it_ay4Z': it_ay4Z = fact y

g _ = 2 + 5

-- >>> g y
-- 7

l = error "Няма първи елемент" : tail []

h [] y = y + 8
h (_:_) y = y + 5

-- >>> h l 3
-- 8

-- >>> l
-- Няма първи елемент
