main :: IO()
main = do
    print $ toTuples [1, 2, 3, 4] [4, 3, 2, 1] == [(1, 4), (2, 3), (3, 2), (4, 1)]
    print $ toTuples [1.52, 2.75] [] == [(1.52, 0), (2.75, 0)]

    print $ toTuplesZip [1, 2, 3, 4] [4, 3, 2, 1] == [(1, 4), (2, 3), (3, 2), (4, 1)]
    print $ toTuplesZip [1.52, 2.75] [] == [(1.52, 0), (2.75, 0)]

-- Когато единият списък свърши, продължаваме само с другия и допълваме с 0.
-- Литералът 0 налага ограничението (Num a).
toTuples :: (Num a) => [a] -> [a] -> [(a, a)]
toTuples [] [] = []
toTuples (x:xs) [] = (x, 0) : toTuples xs []
toTuples [] (y:ys) = (0, y) : toTuples [] ys
toTuples (x:xs) (y:ys) = (x, y) : toTuples xs ys

-- Алтернативно решение: вместо четири случая допълваме всеки списък с безкрайна
-- опашка от нули (repeat 0), отрязваме го с take до дължината на по-дългия и
-- използваме готовото zip - рекурсията по два списъка едновременно изчезва.
toTuplesZip :: (Num a) => [a] -> [a] -> [(a, a)]
toTuplesZip xs ys = zip (pad xs) (pad ys)
    where
        n = max (length xs) (length ys)
        pad l = take n (l ++ repeat 0)
