# Algebraic Data Types

### Задача 1
Дефинирайте ADT `Shape`, който има следните конструктори:
 - `Circle` - с един аргумент, представящ радиуса на кръга
 - `Rectangle` - с два аргумента, представящи дължината и ширината на правоъгълника
 - `Triangle` - с три аргумента, дължините на страните му
 - `Cylinder` - с два аргумента, радиуса на основата и височината

Направете така, че фигурите да могат да се отпечатват и да се сравняват за равенство. Създайте по една фигура от всеки тип и я отпечатайте на екрана.

### Задача 2
Дефинирайте следните функции за `Shape`:
 - `perimeter` - намира обиколката на фигурата
 - `area` - намира лицето на фигурата (за триъгълник използвайте Хероновата формула)
 - `isRound` - проверява дали фигурата е кръгла
 - `is2D` - проверява дали фигурата има две измерения

```haskell
print $ perimeter (Circle 5) == 31.41592653589793
print $ perimeter (Rectangle 2.5 4.5) == 14
print $ perimeter (Rectangle 5.5 20.6) == 52.2
print $ perimeter (Triangle 5.3 3.9 4.89) == 14.09
print $ perimeter (Cylinder 2.5 10) == 30

print $ area (Circle 5) == 78.53981633974483
print $ area (Rectangle 2.5 4.5) == 11.25
print $ area (Rectangle 5.5 20.6) == 113.30000000000001
print $ area (Triangle 5.3 3.9 4.89) == 9.127927385194024
print $ area (Cylinder 20 30) == 6283.185307179587

print $ isRound (Circle 5) == True
print $ isRound (Rectangle 2.5 4.5) == False
print $ isRound (Rectangle 5.5 20.6) == False
print $ isRound (Triangle 5.3 3.9 4.89) == False
print $ isRound (Cylinder 20 30) == True

print $ is2D (Circle 5) == True
print $ is2D (Rectangle 2.5 4.5) == True
print $ is2D (Rectangle 5.5 20.6) == True
print $ is2D (Triangle 5.3 3.9 4.89) == True
print $ is2D (Cylinder 20 30) == False

-- Обиколка на цилиндър: 4 * r + 2 * h.
-- Лице на цилиндър: 2 * pi * r * h + 2 * pi * r * r.
```

### Задача 3
Напишете функция `getAreas`, която връща списък от лицата на фигури, закръглени до втория знак след десетичната запетая.

```haskell
print $ getAreas [Circle 5, Rectangle 2.5 4.5, Rectangle 5.5 20.6, Triangle 5.3 3.9 4.89, Cylinder 20 30] == [78.54, 11.25, 113.3, 9.13, 6283.19]
```

### Задача 4
Напишете функция `maxArea`, която връща фигурата с най-голямо лице.

```haskell
print $ maxArea [Circle 5, Rectangle 2.5 4.5, Rectangle 5.5 20.6, Triangle 5.3 3.9 4.89, Cylinder 20 30] == Cylinder 20.0 30.0
```

### Задача 5
Дефинирайте ADT `Point` с конструктори `Point2D` и `Point3D` - точка с 2 или 3 измерения. Създайте по една точка от всеки тип и я принтирайте. Дефинирайте функция от по-висок ред `getPoints`, която приема две унарни функции `f` и `g` и списък от точки с две координати. Функцията да връща тези точки, за които `f x == g y`, където `x` и `y` са двете координати на точката.

```haskell
print $ getPoints (\x -> x * x) (2+) [Point2D 2 2, Point2D 1 2, Point2D 3 7] == [Point2D 2 2, Point2D 3 7]
```

### Задача 6
Дефинирайте функция `distance`, която намира разстоянието между две точки, закръглено до втория знак след десетичната запетая. Подсигурете, че точките имат еднакъв брой измерения - ако не са, функцията да хвърля грешка с `error`.

> Забележка: По-добрият вариант е вместо грешка функцията да връща `Nothing`, когато точките са с различен брой измерения, и `Just разстоянието` иначе. В решенията този вариант е показан като `safeDistance` (и аналогично `safeClosestTo`, `safeGetClosestDistance` за следващите две задачи).

```haskell
print $ distance (Point2D 2 5) (Point2D 6 9) == 5.66
print $ distance (Point3D 2 5 10) (Point3D 6 9 (-5)) == 16.03
```

### Задача 7
Дефинирайте функция `closestTo`, която приема точка `p` и списък от точки. Функцията трябва да връща списък от точките, които са най-близо до `p`.

```haskell
print $ closestTo (Point3D 2 5 10) [(Point3D 4 5 6), (Point3D 5 2 (-10)), (Point3D (-2) 1 45), (Point3D 12 0 2), (Point3D 6 5 4)] == [Point3D 4.0 5.0 6.0]
```

<details>
<summary><b>💡 Покажи подсказка</b></summary>

<br>

Резултатът е списък, защото няколко точки може да са на едно и също (минимално) разстояние. Разделете задачата на две стъпки: първо намерете най-малкото разстояние от `p` до точка от списъка (`minimum` върху `map (distance p) ps`), а после с `filter` оставете само точките, чието разстояние до `p` е точно това.

</details>

### Задача 8
Дефинирайте функция `getClosestDistance`, която приема списък от точки и връща наредена тройка `(d, p1, p2)`, представяща най-малкото разстояние между които и да е две точки и самите точки. При няколко двойки с еднакво минимално разстояние върнете тази, която се среща първа при обхождане на списъка.

```haskell
print $ getClosestDistance [(Point3D 4 5 6), (Point3D 2 5 10), (Point3D 5 2 (-10)), (Point3D (-2) 1 45), (Point3D 12 0 2), (Point3D 6 5 4)] == (2.83, Point3D 4.0 5.0 6.0, Point3D 6.0 5.0 4.0)
```

<details>
<summary><b>💡 Покажи подсказка</b></summary>

<br>

Генерирайте всички двойки различни точки с list comprehension:

```haskell
[ (x, y) | x <- ps, y <- ps, x /= y ]
```

След това "обходете" двойките с `foldl`, като в акумулатора пазите най-добрата досега тройка `(d, p1, p2)` и я сменяте само ако новата двойка е на строго по-малко разстояние (така при равенство остава първата намерена). За начална стойност използвайте първата двойка.

</details>

### Задача 9 :racing_car:
Гошо е решил да води собствена статистика за Формула 1, защото не вярва на сайтовете. Дефинирайте типовете:

```haskell
data Team = RedBull | Ferrari | Mercedes | McLaren | AstonMartin
    deriving (Show, Eq, Ord, Enum, Bounded)

data Result = Finished Int | DNF | DSQ
    deriving (Show, Eq)

data Driver = Driver String Team
    deriving (Show, Eq)
```

`Result` е резултатът на пилот в едно състезание - завършил на дадена позиция, отпаднал (`DNF`, *did not finish*) или дисквалифициран (`DSQ`). Състезанието е списък от двойки `(Driver, Result)`. Напишете следните функции:
 - `points :: Result -> Int` - точките за резултата: позиции от 1 до 10 носят съответно `25, 18, 15, 12, 10, 8, 6, 4, 2, 1`, всичко останало (по-назад, `DNF`, `DSQ`) - `0`
 - `racePoints :: [(Driver, Result)] -> [(String, Int)]` - името на всеки пилот с точките му от състезанието
 - `teamPoints :: Team -> [(Driver, Result)] -> Int` - общите точки на отбора
 - `allTeams :: [Team]` - списък с всички отбори, без да ги изброявате ръчно (помислете за какво са `Enum` и `Bounded`)
 - `constructorStandings :: [(Driver, Result)] -> [(Team, Int)]` - класирането при конструкторите за **всички** отбори (включително тези с `0` точки), сортирано по точки в низходящ ред. При равни точки е достатъчно отборите да са в реда на изведения `Ord`, т.е. в реда на дефиницията им.

Използвайте следната (непълна) класация на състезание:

```haskell
race :: [(Driver, Result)]
race = [
    (Driver "Verstappen" RedBull, Finished 1),
    (Driver "Norris" McLaren, Finished 2),
    (Driver "Piastri" McLaren, Finished 3),
    (Driver "Russell" Mercedes, Finished 4),
    (Driver "Perez" RedBull, Finished 5),
    (Driver "Leclerc" Ferrari, Finished 6),
    (Driver "Sainz" Ferrari, Finished 8),
    (Driver "Alonso" AstonMartin, Finished 11),
    (Driver "Hamilton" Mercedes, DNF),
    (Driver "Stroll" AstonMartin, DSQ)
    ]
```

```haskell
print $ points (Finished 1) == 25
print $ points (Finished 10) == 1
print $ points (Finished 11) == 0
print $ points DNF == 0
print $ points DSQ == 0

print $ racePoints race == [("Verstappen", 25), ("Norris", 18), ("Piastri", 15), ("Russell", 12), ("Perez", 10), ("Leclerc", 8), ("Sainz", 4), ("Alonso", 0), ("Hamilton", 0), ("Stroll", 0)]

print $ teamPoints RedBull race == 35
print $ teamPoints McLaren race == 33
print $ teamPoints Ferrari race == 12
print $ teamPoints Mercedes race == 12
print $ teamPoints AstonMartin race == 0

print $ allTeams == [RedBull, Ferrari, Mercedes, McLaren, AstonMartin]

print $ constructorStandings race == [(RedBull, 35), (McLaren, 33), (Ferrari, 12), (Mercedes, 12), (AstonMartin, 0)]
```

<details>
<summary><b>💡 Покажи подсказка</b></summary>

<br>

`Bounded` дава `minBound` и `maxBound` (първия и последния конструктор), а `Enum` позволява да изброим всичко между тях: `allTeams = [minBound .. maxBound]`. Ако по-късно добавите нов отбор, списъкът се обновява сам.

Pattern matching работи и върху вложени конструктори направо в ламбда или в list comprehension: `[ points result | (Driver _ t, result) <- results, t == team ]`. За сортирането в низходящ ред използвайте `sortBy (comparing (Down . snd))` от `Data.List` и `Data.Ord` - `sortBy` е стабилно, затова при равни точки редът на `allTeams` се запазва.

</details>

### Задача 10 :tennis:
След като обобщи сезона (Седмица 8), Гошо иска да проследи и един-единствен гейм - точка по точка. Дефинирайте типовете:

```haskell
data Player = A | B
    deriving (Show, Eq)

data Point = Love | Fifteen | Thirty | Forty
    deriving (Show, Eq, Ord, Enum)

data Game = Points Point Point | Deuce | Advantage Player | Won Player
    deriving (Show, Eq)
```

Геймът в тениса се брои `0 (Love), 15, 30, 40`; при `40:40` имаме равенство (`Deuce`), след което играчът, спечелил точка, взима предимство (`Advantage`), а ако спечели още една - и гейма. Ако при предимство точката вземе другият играч, отново е `Deuce`. Играч с `40`, чийто противник е под `40`, печели гейма с още една точка.

Обърнете внимание колко точно типът описва правилата: `40:40` не се записва като `Points Forty Forty`, а е отделното състояние `Deuce`; предимство не може да съществува при резултат `15:30`, защото `Advantage` изобщо не носи точки; а приключил гейм (`Won`) е различно състояние, което не може да се сбърка с текущ резултат. Невалидните резултати просто **не могат да се запишат** - принципът *"make illegal states unrepresentable"*.

Напишете следните функции:
 - `score :: Player -> Game -> Game` - състоянието на гейма след като дадения играч спечели точка; приключил гейм не се променя
 - `playGame :: [Player] -> Game` - състоянието след поредица от спечелени точки, започвайки от `Points Love Love`

```haskell
print $ playGame [] == Points Love Love
print $ playGame [A, A] == Points Thirty Love
print $ playGame [A, B, B] == Points Fifteen Thirty
print $ playGame [A, A, A, B, B, B] == Deuce
print $ playGame [A, A, A, B, B, B, A] == Advantage A
print $ playGame [A, A, A, B, B, B, A, B] == Deuce
print $ playGame [B, B, B, A, A, A, B, B] == Won B
print $ playGame [A, A, A, A] == Won A
print $ playGame [A, A, A, A, B] == Won A
print $ playGame [A, A, A, B, A] == Won A
```

<details>
<summary><b>💡 Покажи подсказка</b></summary>

<br>

`Enum` ви дава `succ` - `succ Thirty == Forty`. Подредете случаите на `score` от специалните състояния към общото: `Won` не се променя, `Advantage` води до `Won` или `Deuce`, `Deuce` - до `Advantage`. За `Points a b`, ако играчът вече има `Forty`, печели гейма; ако с тази точка стига до `Forty`, а другият вече е там - `Deuce`; иначе просто `succ` на точките му. Напишете случаите за `A` и `B` поотделно (огледално).

`playGame` е `foldl` с начална стойност `Points Love Love` - само внимавайте с реда на аргументите на `score` (`flip`).

</details>

### Задача 11 :money_with_wings:
Гошо получи стипендията (Седмица 8), но парите пак свършиха на 20-о число и той не разбира защо. Помогнете му да си направи сметката. Дефинирайте типа:

```haskell
data Expense = Rent Double | Food String Double | Party String Double | Books Double | Transport Double
    deriving (Show, Eq)
```

Месецът на Гошо е списък от разходи:

```haskell
month :: [Expense]
month = [
    Rent 250,
    Food "Кауфланд" 80,
    Food "Дюнер" 12.5,
    Party "Plaza" 60,
    Books 45,
    Transport 30,
    Food "Билла" 55,
    Party "Биад" 35,
    Party "Рожден ден на Пешо" 50,
    Food "Пица" 20
    ]
```

Напишете следните функции:
 - `amount :: Expense -> Double` - сумата на разхода
 - `total :: [Expense] -> Double` - общата сума
 - `isFun :: Expense -> Bool` - дали разходът е за парти
 - `funRatio :: [Expense] -> Double` - какъв дял от парите са отишли за партита, закръглен до втория знак след десетичната запетая
 - `canSurvive :: Double -> [Expense] -> Bool` - дали даден бюджет стига за разходите
 - `cutParties :: Double -> [Expense] -> [Expense]` - маха най-скъпото парти, после следващото и т.н., докато бюджетът стигне или партитата свършат; редът на останалите разходи се запазва

```haskell
print $ amount (Rent 250) == 250
print $ amount (Food "Кауфланд" 80) == 80
print $ amount (Party "Plaza" 60) == 60

print $ total month == 637.5

print $ isFun (Party "Plaza" 60) == True
print $ isFun (Food "Дюнер" 12.5) == False

print $ funRatio month == 0.23
print $ funRatio [Rent 250] == 0.0

print $ canSurvive 650 month == True
print $ canSurvive 600 month == False

print $ cutParties 700 month == month
print $ cutParties 600 month == [Rent 250, Food "Кауфланд" 80, Food "Дюнер" 12.5, Books 45, Transport 30, Food "Билла" 55, Party "Биад" 35, Party "Рожден ден на Пешо" 50, Food "Пица" 20]
print $ cutParties 500 month == [Rent 250, Food "Кауфланд" 80, Food "Дюнер" 12.5, Books 45, Transport 30, Food "Билла" 55, Food "Пица" 20]
print $ cutParties 400 month == [Rent 250, Food "Кауфланд" 80, Food "Дюнер" 12.5, Books 45, Transport 30, Food "Билла" 55, Food "Пица" 20]
```

<details>
<summary><b>💡 Покажи подсказка</b></summary>

<br>

`amount` е по един случай за всеки конструктор (сумата е на различна позиция), а `isFun` е два случая - `Party _ _` и "всичко останало" с `_`.

`cutParties` е рекурсия с guards: ако бюджетът стига **или** няма партита - връщаме списъка; иначе намираме най-скъпото парти с `maximumBy (comparing amount)` върху `filter isFun`, махаме го с `delete` от `Data.List` (маха първото срещане и запазва реда на останалите, затова ни трябва `Eq`) и опитваме отново.

</details>

### Задача 12 :abacus:
Haskell е любимият език за писане на компилатори и интерпретатори, и причината е точно в алгебричните типове - едно дърво на израз е една дефиниция на `data`, а всяка операция върху него е функция с pattern matching по конструкторите. Дефинирайте типа:

```haskell
data Expr = Num Double | Var String | Add Expr Expr | Mul Expr Expr | Neg Expr
    deriving (Show, Eq)
```

Напишете следните функции:
 - `eval :: [(String, Double)] -> Expr -> Double` - стойността на израза при дадено обкръжение (асоциативен списък от променливи и стойностите им; използвайте `lookup`). При липсваща променлива хвърлете грешка с `error`.
 - `showExpr :: Expr -> String` - изразът като низ с **минимален** брой скоби: `"x + 2"`, `"(x + 2) * 3"`, `"x * 2 + 3"`, `"-(x + 2)"`, `"-x"`. Целите числа се печатат без `.0` (`Num 3` е `"3"`, `Num 2.5` е `"2.5"`).
 - `simplify :: Expr -> Expr` - опростява израза, като прилага рекурсивно (отдолу нагоре) правилата `e + 0 = e`, `0 + e = e`, `e * 1 = e`, `1 * e = e`, `e * 0 = 0`, `0 * e = 0`, `-(-e) = e` и пресмята операциите върху константи (`Add (Num a) (Num b)` става `Num (a + b)`, аналогично за `Mul` и `Neg`)
 - `derivative :: String -> Expr -> Expr` - символната производна на израза по дадена променлива (правило за сумата, правило за произведението, производна на `Neg`), опростена със `simplify`

```haskell
print $ eval [] (Add (Num 2) (Mul (Num 3) (Num 4))) == 14
print $ eval [("x", 5)] (Mul (Add (Var "x") (Num 1)) (Num 2)) == 12
print $ eval [("x", 2), ("y", 3)] (Neg (Add (Var "x") (Var "y"))) == -5

print $ showExpr (Add (Var "x") (Num 2)) == "x + 2"
print $ showExpr (Mul (Add (Var "x") (Num 2)) (Num 3)) == "(x + 2) * 3"
print $ showExpr (Add (Mul (Var "x") (Num 2)) (Num 3)) == "x * 2 + 3"
print $ showExpr (Neg (Add (Var "x") (Num 2))) == "-(x + 2)"
print $ showExpr (Neg (Var "x")) == "-x"
print $ showExpr (Mul (Num 2.5) (Neg (Var "y"))) == "2.5 * -y"

print $ simplify (Add (Var "x") (Num 0)) == Var "x"
print $ simplify (Mul (Num 1) (Add (Num 0) (Var "x"))) == Var "x"
print $ simplify (Mul (Var "x") (Add (Num 2) (Num 3))) == Mul (Var "x") (Num 5)
print $ simplify (Mul (Add (Var "x") (Var "y")) (Num 0)) == Num 0
print $ simplify (Neg (Neg (Var "x"))) == Var "x"
print $ simplify (Add (Neg (Num 2)) (Num 5)) == Num 3

print $ derivative "x" (Num 5) == Num 0
print $ derivative "x" (Var "x") == Num 1
print $ derivative "x" (Var "y") == Num 0
print $ derivative "x" (Mul (Num 2) (Var "x")) == Num 2
print $ derivative "x" (Mul (Var "x") (Var "x")) == Add (Var "x") (Var "x")
print $ derivative "x" (Neg (Mul (Var "x") (Var "y"))) == Neg (Var "y")
print $ derivative "x" (Add (Mul (Var "x") (Var "x")) (Mul (Num 3) (Var "x"))) == Add (Add (Var "x") (Var "x")) (Num 3)
print $ showExpr (derivative "x" (Add (Mul (Var "x") (Var "x")) (Mul (Num 3) (Var "x")))) == "x + x + 3"
print $ eval [("x", 2)] (derivative "x" (Add (Mul (Var "x") (Var "x")) (Mul (Num 3) (Var "x")))) == 7
```

<details>
<summary><b>💡 Покажи подсказка</b></summary>

<br>

Всички функции следват структурата на типа - по един случай за всеки от петте конструктора, с рекурсивно извикване за поддърветата на `Add`, `Mul` и `Neg`.

За `showExpr` събирането е с най-нисък приоритет, така че единствено то има нужда от скоби - когато е аргумент на умножение. Аргументът на `Neg` се огражда винаги, освен ако не е число или променлива. За целите числа проверете дали `x == fromIntegral (round x)`.

За `simplify` първо опростете поддърветата, а после направете `case` по двойката от резултатите, например:

```haskell
simplify (Add a b) = case (simplify a, simplify b) of
    (Num 0, e) -> e
    (e, Num 0) -> e
    (Num x, Num y) -> Num (x + y)
    (a', b') -> Add a' b'
```

Правилото за произведението е `(f * g)' = f' * g + f * g'`. "Суровата" производна е пълна с `Mul (Num 1) ...` и `Num 0`, затова `derivative` е просто `simplify . diff`.

</details>
