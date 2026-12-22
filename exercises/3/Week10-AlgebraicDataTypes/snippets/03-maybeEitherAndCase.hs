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

    print $ safeDivE 10 2            -- Right 5
    print $ safeDivE 10 0            -- Left "division by zero"
    print $ safeDivE 10 2 == Right 5 -- True
    print $ describeDivE 10 2        -- "quotient is 5"
    print $ describeDivE 10 0        -- "error: division by zero"
    print $ divOrZeroE 7 0           -- 0
    print $ checkAge 20              -- Right 20
    print $ checkAge (-3)            -- Left NegativeAge
    print $ checkAge 200             -- Left TooOld
    print $ describeAge 200          -- "too old to be true"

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

-- Either e a също е вграден тип: стойността е или Left грешка, или Right x.
--   data Either e a = Left e | Right a
-- Като Maybe, но при неуспех носи и информация ЗАЩО - Nothing мълчи, а Left
-- казва какво е станало. По конвенция Left е грешката, Right - верният резултат.
safeDivE :: Int -> Int -> Either String Int
safeDivE _ 0 = Left "division by zero"
safeDivE a b = Right (div a b)

-- case работи по същия начин: по един клон за Left и за Right.
describeDivE :: Int -> Int -> String
describeDivE a b =
    case safeDivE a b of
        Left err -> "error: " ++ err
        Right q -> "quotient is " ++ show q

divOrZeroE :: Int -> Int -> Int
divOrZeroE a b =
    let result = safeDivE a b
    in case result of
        Left _ -> 0
        Right q -> q

-- Вместо низ, грешката може да е наш изброен тип - така всички възможни грешки
-- са изброени в типа и case трябва да ги обработи.
data AgeError = NegativeAge | TooOld
    deriving (Show, Eq)

checkAge :: Int -> Either AgeError Int
checkAge n
    | n < 0 = Left NegativeAge
    | n > 150 = Left TooOld
    | otherwise = Right n

describeAge :: Int -> String
describeAge n =
    case checkAge n of
        Left NegativeAge -> "age cannot be negative"
        Left TooOld -> "too old to be true"
        Right age -> "valid age " ++ show age
