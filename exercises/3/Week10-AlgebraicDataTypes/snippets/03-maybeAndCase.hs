main :: IO()
main = do
    print $ safeDiv 10 2             -- Just 5
    print $ safeDiv 10 0             -- Nothing
    print $ safeHead [1, 2, 3 :: Int] -- Just 1
    print $ safeHead ([] :: [Int])   -- Nothing
    print $ describeDiv 10 2         -- "quotient is 5"
    print $ describeDiv 10 0         -- "cannot divide by zero"
    print $ divOrZero 7 0            -- 0
    -- Maybe a е в Eq и Show, когато a е - можем да сравняваме директно.
    print $ safeDiv 10 2 == Just 5   -- True
    print $ describeList [1, 2, 3]   -- "starts with 1"
    print $ describeList []          -- "empty"

-- Maybe a е вграден тип: стойността е или Nothing (няма резултат), или Just x.
--   data Maybe a = Nothing | Just a
-- Използва се вместо error, когато липсата на резултат е нормален случай,
-- а не бъг - така извикващият е ДЛЪЖЕН да се справи и с двата случая.
safeDiv :: Int -> Int -> Maybe Int
safeDiv _ 0 = Nothing
safeDiv a b = Just (div a b)

safeHead :: [a] -> Maybe a
safeHead [] = Nothing
safeHead (x:_) = Just x

-- case ... of: pattern matching върху произволен израз, навсякъде, където може
-- да стои израз (не само в аргументите на функция). Клоновете са подравнени.
describeDiv :: Int -> Int -> String
describeDiv a b =
    case safeDiv a b of
        Nothing -> "cannot divide by zero"
        Just q -> "quotient is " ++ show q

-- case работи върху всеки тип - напр. списъци.
describeList :: [Int] -> String
describeList xs =
    case xs of
        [] -> "empty"
        (x:_) -> "starts with " ++ show x

-- "Разопаковане" със стойност по подразбиране. let дава име на междинния резултат.
divOrZero :: Int -> Int -> Int
divOrZero a b =
    let result = safeDiv a b
    in case result of
        Nothing -> 0
        Just q -> q
