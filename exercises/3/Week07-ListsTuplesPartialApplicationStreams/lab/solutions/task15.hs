main :: IO()
main = do
    print $ (take 8 $ myIterate (*2) 5) == [5, 10, 20, 40, 80, 160, 320, 640]
    print $ (take 8 $ myIterateMap (*2) 5) == [5, 10, 20, 40, 80, 160, 320, 640]

myIterate :: (a -> a) -> a -> [a]
myIterate f x = x : myIterate f (f x)

-- Алтернативно решение: потокът е x, следван от f, приложена върху самия поток -
-- всеки елемент е f от предишния. Същата идея като при безкрайните потоци
-- от типа fibs = 0 : 1 : zipWith (+) fibs (tail fibs).
myIterateMap :: (a -> a) -> a -> [a]
myIterateMap f x = xs
 where
    xs = x : map f xs
