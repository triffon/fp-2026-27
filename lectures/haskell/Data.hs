data Weekday = Mon | Tue | Wed | Thu | Fri | Sat | Sun
    deriving Show

today :: Weekday
today = Fri

isWeekend :: Weekday -> Bool
isWeekend Sat = True
isWeekend Sun = True
isWeekend _ = False

-- >>> isWeekend today
-- False

-- >>> :t today
-- today :: Weekday

-- >>> today
-- No instance for `Show Weekday' arising from a use of `evalPrint'
-- In a stmt of an interactive GHCi command: evalPrint it_aEWj
{-
instance Show Weekday where
    show Mon = "Понеделник"
    show Tue = "Вторник"
    show Fri = "Лекция по ФП"
    show _ = "Оф, не знам"

-- >>> today
-- Лекция по ФП

-- >>> Tue
-- Вторник

-- >>> Thu
-- Оф, не знам
-}

-- >>> today
-- Fri

-- >>> Tue
-- Tue

-- >>> Thu
-- Thu

-- >>> :k Weekday
-- Weekday :: *
