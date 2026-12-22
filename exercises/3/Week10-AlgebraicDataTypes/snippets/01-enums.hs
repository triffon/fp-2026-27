main :: IO()
main = do
    print a                                    -- Friday
    print $ isLectureDay Monday                -- True
    print $ isLectureDay Tuesday               -- False
    print $ a == Friday                        -- True (Eq)
    print $ Monday < Friday                    -- True (Ord - по реда на изброяване)
    print $ maximum [Tuesday, Friday, Monday]  -- Friday
    print [Monday ..]                          -- [Monday,Tuesday,Wednesday,Thursday,Friday] (Enum)
    print [Monday, Wednesday ..]               -- [Monday,Wednesday,Friday]
    print $ fromEnum Wednesday                 -- 2
    print $ nextDay Wednesday                  -- Thursday
    print $ nextDay Friday                     -- Monday

-- Изброен тип (enum): алгебричен тип, чиито конструктори нямат аргументи.
-- Стойностите на WorkingDay са точно петте конструктора - нищо друго.
-- deriving кара компилатора сам да напише инстанциите на изброените класове:
--   Show - за да печатаме стойностите (без нея print Friday е грешка);
--   Eq   - сравнение с == и /=;
--   Ord  - подредба по реда на конструкторите (Monday < Tuesday < ...), min/max, sort;
--   Enum - succ/pred, fromEnum и диапазони като [Monday ..].
data WorkingDay = Monday | Tuesday | Wednesday | Thursday | Friday
    deriving (Show, Eq, Ord, Enum)

-- Конструкторът е стойност от типа - използва се както 5 :: Int.
a :: WorkingDay
a = Friday

-- Функциите върху изброен тип се пишат с pattern matching по конструкторите;
-- _ хваща всички останали.
isLectureDay :: WorkingDay -> Bool
isLectureDay Monday = True
isLectureDay Thursday = True
isLectureDay _ = False

-- succ (от Enum) дава следващия конструктор, но за последния гърми -
-- затова го хващаме отделно.
nextDay :: WorkingDay -> WorkingDay
nextDay Friday = Monday
nextDay day = succ day
