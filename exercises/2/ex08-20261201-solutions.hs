-- конкретни типове: Int, Float, Bool, Char, Integer, Double, [Int], (Float,Int), [[(Int,Bool)]]
-- typeclasses: множество от типове, поддържащи някакви операции:
--   Integral: целочислени типове: Int, Integer, ...
--   Floating: Float, Double, ...
--   Num: всички числа; обединение на Integral и Floating + други конкретни
--   Eq: всички типове, които могат да бъдят сравнявани с ==
--   Ord: всички типове, които могат да се сравняват с (<); надмножество на Eq
--   Show,Read: всички типове, които могат да се извеждат на стандартния изход или въвеждат от него
--   Enum: всички типове, чиито стойности могат да се изброят подред (напр с ..)

-- Аналогично: ограничение в C++
-- template <std::integral T>

-- Tипови променливи:
-- за всеки тип а, който е в множеството Ord, ф-цията приема две ст-ти от тип а и връща ст-т от същия тип
-- налага се да ограничим нашата ф-ция с Ord, защото подаваме аргументите на (<), която има същото изискване
myMin :: Ord a => a -> a -> a
myMin x y = if x < y then x else y

-- Зад.1
-- вземи "някакви" елементи (не само главата) -> ползваме takeWhile
-- получи останалите (не само опашката) -> ползваме dropWhile със същия предикат
-- извикай рекурсивно за останалите
-- Възможно подобрение: викане на takeWhile и dropWhile с едни и същи аргументи повтаря работа
compress :: Eq a => [a] -> [(a,Int)]
compress [] = []
compress lst = (head x, length x) : compress y
  where x = takeWhile (\x -> x == head lst) lst
        y = dropWhile (\x -> x == head lst) lst

-- Зад.2
maxRepeated :: Eq a => [a] -> Int
maxRepeated [] = 0 -- валидно
maxRepeated lst = max curr (maxRepeated rest)
  where curr = length (takeWhile (\x -> x == head lst) lst)
        rest = dropWhile (\x -> x == head lst) lst

-- За разлика от горната, тази функция не приема празни списъци
-- Ние решаваме дали това е приемливо действие или не
maxRepeated' :: Eq a => [a] -> Int
--maxRepeated' lst = maximum (map snd (compress lst))
maxRepeated' lst = maximum [ y | (x,y)<-compress lst ]

-- Зад.3
-- Можем да ползваме всички подходи, които бяхме ползвали и на Racket
makeSet :: Eq a => [a] -> [a]
makeSet [] = []
makeSet (x:xs) = x : makeSet [ y | y<-xs, x /= y ]

-- Зад.4
histogram :: Eq a => [a] -> [(a, Int)]
--histogram lst = map (\x -> (x,count x lst)) (makeSet lst)
histogram lst = [ (x, count x lst) | x<-makeSet lst ]
  where count x lst = length (filter (\y -> y==x) lst)

-- Зад.5
maxDistance :: (Ord a, Floating a) => [(a,a)] -> a
maxDistance lst = maximum [ dist p1 p2 | p1<-lst, p2<-lst ]
  where dist (x1,y1) (x2,y2) = sqrt ((x1-x2)^2 + (y1-y2)^2)

-- Зад.6
mostFrequent :: Ord a => [a] -> a
mostFrequent lst = maximum [ x | (x,c)<-hist, c == count' ] -- тези (един или повече) с макс. срещания
  where hist = histogram lst
        count' = maximum (map snd hist) -- аналогично на зад.2, максималният брой срещания

-- Подаденият предикат връща истина <=> първият му арг. трябва да е преди втория в наредбата.
-- Напр: ако подадем (<), ще получим ненамаляващ ред, ако подадем (>) ще получим ненарастващ ред.
sortBy :: (a -> a -> Bool) -> [a] -> [a]
sortBy _ [] = []
sortBy _ [x] = [x]
sortBy cmp (x:xs) = sortBy cmp [ y | y<-xs, cmp y x ] -- всички, които трябва да са преди x
                 ++ [x]
                 ++ sortBy cmp [ y | y<-xs, not (cmp y x)] -- всички останали (заб.: не просто cmp x y!!)

-- заб.: преизчислява mostFrequent на всяко извикване на ф-цията за сравнение :(
specialSort :: Ord a => [[a]] -> [[a]]
specialSort lst = sortBy (\l1 l2 -> mostFrequent l1 < mostFrequent l2) lst
