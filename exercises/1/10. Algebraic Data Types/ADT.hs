module ADT where

import Prelude hiding (Maybe (..))

-- C++: class, struct, enum, union

-- Вече сме показвали ключовата дума type:

type Euro = Double

-- която създава типов синоним. Това е различно
-- от създаване на нов тип - горе просто дефинираме
-- друго име за вече съществуващ тип.

-- Синтактично, можем да дефинираме НОВ тип данни
-- по един от два начина - data или newtype.
-- data е по-общото от двете и основно ще използваме него.

-- data <типов–конструктор> <типови–параметри> = <конструктори–на–данни>
-- newtype <типов–конструктор> <типови-параметри> = <конструктор–на–данни>

-- Нека A и B са два произволни типа. Тогава:

-- Сума на типовете A и B е множеството от
-- всички възможни стойности от тип A или тип B (обединение).
-- Тогава големината |A + B| = |A| + |B|.

-- Пример за сума на типове е следният:

-- винаги започват с главна буква; enum в C++
data Season = Winter | Spring | Summer | Autumn
  deriving Eq

-- Show ~> show
-- Eq ~> ==, /=
-- Ord ~> compare, <, <=
-- Enum, Num, Bounded

summer :: Season
summer = Summer

isZeroOrOne :: Int -> String
isZeroOrOne n
  | n == 0 = "zero"
  | n == 1 = "one"
  | otherwise = "not zero or one"

-- pattern matching

isZeroOrOne' :: Int -> String
isZeroOrOne' 0 = "zero"
isZeroOrOne' 1 = "one"
isZeroOrOne' n = "not zero or one"

-- Summer ~> "summer"
seasonToString :: Season -> String
seasonToString season
  | season == Winter = "winter"
  | season == Spring = "spring"

seasonToString' :: Season -> String
seasonToString' Winter = "winter"
seasonToString' Spring = "spring"
seasonToString' Summer = "summer"

-- Season се нарича типов конструктор,
-- а Winter, Spring, Summer и Autumn се наричат
-- конструктори на данни. Типът Season има 4 различни
-- стойности - съответно всеки от конструкторите.

-- Произведение на типовете A и B е множеството
-- от всички възможни комбинации на стойност от тип А
-- със стойност от тип B (Декартово произведение).
-- Тогава големината |A.B| = |A| . |B|.

-- Пример за произведение на типове е следният:

data Song = Song
  { title :: String
  , artist :: String
  , genre :: String
  , duration :: Int
  }

-- record syntax
data Person = Person
  { name :: String
  , age :: Int
  } -- име и възраст
  deriving (Show, Eq)

data Person' where
  Person' :: String -> Int -> Person'

ivan :: Person
ivan = Person "ivan" 21

a :: Int
a = 10

-- проекции
getName :: Person -> String
getName (Person name age) = name

getAge :: Person -> Int
getAge (Person _ age) = age

-- void setName(char const *name);

setName :: Person -> String -> Person
setName (Person name age) name2 = Person name2 age

setAge :: Person -> Int -> Person
setAge (Person name _) age = Person name age

-- student - name, fn
-- teacher - name, salary

-- university: [student], [teacher]
-- class Person2;
-- class Student : public Person2;
-- class Teacher : public Person2;

data Person2
  = Student {studentName :: String, fn :: String}
  | Teacher {teacherName :: String, salary :: Double}
  deriving (Show, Eq)

-- големина: |Person2| = |String| . |String| + |String| . |Double|

-- Тук конструкторът на типове и конструкторът на данни
-- имат едно и също име - Person. Това не е проблем за Haskell.
-- Възможните стойности от тип Person са всички комбинации
-- на някакъв низ с някакво цяло число,
-- т.е. |Person| = |String| . |Int|.

-- | Person| = inf  . 2^32

-- "", "a", "b", "c", .., "б"

-- Както можем да имаме полиморфни функции, така
-- можем да имаме и полиморфни типове. Следният тип
-- е много често използван в Haskell:

reverse :: [a] -> [a]
reverse = undefined

data Maybe a = Nothing | Just a

-- Maybe Bool: Just False, Just True, Nothing

-- | Maybe a| = 1 + |a|

-- Just 1

-- Maybe Bool, Maybe [Char], Maybe (Maybe Int)

example1 :: Maybe Int
example1 = Nothing

example2 :: Maybe Bool
example2 = Just False

foo :: Int -> String
foo = error "fewnjfn"

safeDiv :: Double -> Double -> Maybe Double
safeDiv _ 0 = Nothing
safeDiv x y = Just $ x / y

-- a се нарича типов параметър. Maybe a има два конструктора
-- на данни - Nothing (0-местен конструктор) и Just (1-местен
-- конструктор, който приема стойност от типа а).
-- Maybe се нарича типов конструктор и тук се вижда ясно защо -
-- при заместване на типовия параметър a с конкретен тип
-- (Int, Bool, Maybe [Double] и др.), получаваме друг,
-- конректен тип - напр. Maybe Int, Maybe Bool,
-- Maybe (Maybe [Double]) и т.н. В случая Maybe е
-- едноместен типов конструктор.

-- newtype е друг начин да създаваме нови типове данни.
-- Понякога се описва, като нещо средно между type и data:
-- + подобен е на data, защото създава нов тип и има собствен конструктор;
-- + подобен е на type, защото по време на изпълнение се третира като
--   същия тип, който съдържа в себе си.
-- newtype може да има единствен конструктор, който трябва да бъде
-- едноместен. именно затова, дори и да е друг тип по време на компилация,
-- по време на изпълнение на програмата се представя точно чрез конректния тип.

newtype AssocList k v = AssocList [(k, v)]
