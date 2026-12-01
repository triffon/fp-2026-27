main :: IO()
main = do
    print $ (take 10 ints) == [0,1,-1,2,-2,3,-3,4,-4,5]
    print $ (take 10 intsInterleave) == [0,1,-1,2,-2,3,-3,4,-4,5]

nats :: [Int]
nats = [1 ..]

-- Биекция между естествените и целите числа:
--   1 2  3 4  5 6 ...
--   0 1 -1 2 -2 3 ...
-- Четните n отиват в положителните числа (n / 2), нечетните - в 0 и отрицателните ((1 - n) / 2).
natToInt :: Int -> Int
natToInt x = if odd x then div (1 - x) 2 else div x 2

ints :: [Int]
ints = [ y | x <- nats, y <- [natToInt x]]

-- Алтернативно решение: без биекция - за всяко естествено n взимаме двойката [n, -n]
-- и слепваме с concat, а 0 слагаме отпред. Редът е същият, но без аритметика по четност.
intsInterleave :: [Int]
intsInterleave = 0 : concat [[n, -n] | n <- nats]
