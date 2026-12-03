# Typeclasses

### Задача 1
Напишете функция `dividePM`, която приема наредена двойка `(a, b)` и връща наредена двойка `(x, y)`, където `x` е частното от целочисленото деление на `a` на `b`, а `y` е остатъкът. Направете го по два начина:
 - с pattern matching (`dividePM`)
 - с ламбда (анонимна функция, написана директно на мястото на `???`)

```haskell
print $ dividePM (10, 5) == (2, 0)
print $ dividePM (69, 42) == (1, 27)

print $ ??? (10, 5) == (2, 0)
print $ ??? (69, 42) == (1, 27)
```

### Задача 2
Напишете функция `toTuples`, която приема два списъка и връща списък от наредени двойки, съставени от техните елементи. Ако единият списък е по-къс, липсващите елементи се заместват с `0`.

```haskell
print $ toTuples [1, 2, 3, 4] [4, 3, 2, 1] == [(1, 4), (2, 3), (3, 2), (4, 1)]
print $ toTuples [1.52, 2.75] [] == [(1.52, 0), (2.75, 0)]
```

<details>
<summary><b>💡 Покажи подсказка</b></summary>

<br>

Рекурсия по двата списъка едновременно - четири случая според това дали всеки от тях е празен. Когато единият свърши, продължаваме само с другия, като на мястото на липсващия елемент слагаме `0`:

```haskell
toTuples (x:xs) [] = (x, 0) : toTuples xs []
```

Помислете какво ограничение (typeclass) трябва да има типът на елементите, за да може да използвате литерала `0`.

</details>

### Задача 3
Дефинирайте тип `Vector`, който е синоним на наредена тройка от координати. Напишете следните функции:
 - `sumVectors` - намира сумата на два вектора
 - `scaleBy` - връща вектора, скалиран по някакво число
 - `dotProduct` - намира скаларното произведение на два вектора
 - `magnitude` - намира дължината на вектора

```haskell
print $ sumVectors (1, 2, 3) (4, 5, 6) == (5, 7, 9)
print $ sumVectors (0, 0, 0) (100, 200, -300) == (100, 200, -300)

print $ scaleBy (1, 2, 3) 5 == (5, 10, 15)
print $ scaleBy (5, 2, 159) (-2) == (-10, -4, -318)

print $ dotProduct (1, 2, 3) (7, 4, 1) == 18
print $ dotProduct (5, 2, 159) (0, -1, -2) == -320

print $ magnitude (1, 2, 3) == 3.7416573867739413
print $ magnitude (7, 4, 1) == 8.12403840463596
print $ magnitude (-10, 20, -10) == 24.49489742783178
print $ magnitude (5, 2, 159) == 159.0911688309568
print $ magnitude (0, -1, -2) == 2.23606797749979
print $ magnitude (155, 10, -5) == 155.40270267920053
```

<details>
<summary><b>💡 Покажи подсказка</b></summary>

<br>

Използвайте `type Vector a = (a, a, a)` и pattern matching по тройката. Първите три функции работят за всяко `(Num a)`, но `magnitude` използва `sqrt`, което изисква по-силното ограничение `(Floating a)`. Дължината на вектора е корен квадратен от скаларното му произведение със самия себе си - преизползвайте `dotProduct`.

</details>

### Задача 4 :tennis:
Тенис сезонът 2017 е приключил и Гошо, запален фен на Григор, иска да разбере как е протекъл той за всички играчи, а не само за любимеца му. Данните са моделирани само с вградени типове и синоними на типове - турнир е наредена двойка от името му и класирането на най-добрите играчи, а всеки играч е наредена тройка `(име, спечелени точки, загубени сетове)`:

```haskell
type Name = String
type PointsWon = Int
type SetsLost = Int
type TennisPlayer = (Name, PointsWon, SetsLost)
type Tournament = (Name, [TennisPlayer])

season2017 :: [Tournament]
season2017 = [
    ("Australian Open", [
        ("Roger Federer", 2000, 10),
        ("Rafael Nadal", 1200, 12),
        ("Grigor Dimitrov", 720, 5),
        ("Stan Wawrinka", 720, 7)
        ]),
    ("Roland Garros", [
        ("Rafael Nadal", 2000, 0),
        ("Stan Wawrinka", 1200, 5),
        ("Dominic Thiem", 720, 6),
        ("Andy Murray", 720, 7)
        ]),
    ("Wimbledon", [
        ("Roger Federer", 2000, 0),
        ("Marin Cilic", 1200, 5),
        ("Tomas Berdych", 720, 3),
        ("Sam Querrey", 720, 11)
        ]),
    ("US Open", [
        ("Rafael Nadal", 2000, 4),
        ("Kevin Anderson", 1200, 8),
        ("Juan Martin del Potro", 720, 7),
        ("Pablo Carreno Busta", 720, 9)
        ])
    ]
```

Напишете следните функции:
 - `seasonPoints :: Name -> [Tournament] -> Int` - общият брой точки на играча от всички турнири в сезона (`0`, ако не е участвал никъде)
 - `tournamentsOf :: Name -> [Tournament] -> [Name]` - имената на турнирите, в чието класиране се среща играчът, в реда, в който са в сезона
 - `fewestSetsLost :: [Tournament] -> (Name, Int)` - играчът с най-малко *общо* загубени сетове за сезона (при равенство - първият по азбучен ред)
 - `ranking :: [Tournament] -> [(Name, Int)]` - всички играчи с точките им за сезона, сортирани по точки в низходящ ред, а при равни точки - по име във възходящ ред

```haskell
print $ seasonPoints "Roger Federer" season2017 == 4000
print $ seasonPoints "Rafael Nadal" season2017 == 5200
print $ seasonPoints "Grigor Dimitrov" season2017 == 720
print $ seasonPoints "Gosho" season2017 == 0

print $ tournamentsOf "Rafael Nadal" season2017 == ["Australian Open", "Roland Garros", "US Open"]
print $ tournamentsOf "Grigor Dimitrov" season2017 == ["Australian Open"]
print $ tournamentsOf "Gosho" season2017 == []

print $ fewestSetsLost season2017 == ("Tomas Berdych", 3)

print $ ranking season2017 == [("Rafael Nadal", 5200), ("Roger Federer", 4000), ("Stan Wawrinka", 1920), ("Kevin Anderson", 1200), ("Marin Cilic", 1200), ("Andy Murray", 720), ("Dominic Thiem", 720), ("Grigor Dimitrov", 720), ("Juan Martin del Potro", 720), ("Pablo Carreno Busta", 720), ("Sam Querrey", 720), ("Tomas Berdych", 720)]
```

<details>
<summary><b>💡 Покажи подсказка</b></summary>

<br>

Първо съберете всички участия в един списък с `concatMap snd`, а имената на всички играчи (без повторения) - с `nub` от `Data.List`. Полетата на тройката се достъпват с pattern matching: `[ points | (_, points, _) <- entries ]`.

За сортирането използвайте `sortBy` от `Data.List` и `comparing` от `Data.Ord`. Трикът за "по точки надолу, а при равенство по име нагоре" е, че `Ordering` е `Monoid`, така че два компаратора могат да се слепят с `<>` - вторият се прилага само когато първият върне `EQ`:

```haskell
sortBy (comparing (Down . snd) <> comparing fst)
```

`Down` (също от `Data.Ord`) обръща наредбата на стойността, която обвива. Същият компаратор без `Down` върши работа и за `fewestSetsLost` - заедно с `minimumBy`.

</details>

### Задача 5 :mortar_board:
Сесията мина и Гошо иска да разбере дали ще получи стипендия, за да може да яде нещо различно от дюнери. Първият му опит за функция, която намира средната му оценка, обаче не се компилира:

```haskell
average xs = sum xs / length xs
```

 - Прочетете внимателно грешката на компилатора и обяснете какво казва тя. Защо `length` и `/` не се разбират? Поправете функцията така, че да има тип `average :: (Fractional a) => [a] -> a`.
 - Напишете `gpa :: [(String, Double)] -> Double`, която по списък от двойки `(предмет, оценка)` намира средния успех.
 - Напишете `scholarship :: Double -> Int`, която по среден успех връща месечната стипендия с праговете от Седмица 6: под `5.00` - `0`, в `[5.00; 5.50)` - `100`, в `[5.50; 5.90)` - `150`, иначе - `200`.
 - Въпрос за размисъл: защо `average [1, 2, 3]` работи, а `average (map length [[1], [2, 3]])` - не, при положение че и двата списъка "изглеждат" като списъци от числа?

```haskell
print $ average [4, 5, 6] == 5.0
print $ average [5.5, 6, 4.5, 6] == 5.5

print $ gpa [("ФП", 6), ("ЛП", 5), ("ДИС", 4)] == 5.0
print $ scholarship (gpa [("ФП", 6), ("ЛП", 5), ("ДИС", 4)]) == 100
print $ scholarship 5.95 == 200
print $ scholarship 4.5 == 0
print $ scholarship 5.5 == 150
```

<details>
<summary><b>💡 Покажи подсказка</b></summary>

<br>

`length` връща `Int`, а `/` е дефинирано само за типове от класа `Fractional`. `Int` не е `Fractional` (целите числа не се делят "истински"), а Haskell никога не преобразува числови типове сам. Използвайте `fromIntegral`, което превръща цяло число в произволен числов тип - тук в същия тип `a` като елементите на списъка.

</details>

<details>
<summary><b>💡 Покажи отговора на въпроса</b></summary>

<br>

Литералите `1`, `2`, `3` нямат фиксиран тип - те са от тип `(Num a) => a`, и когато нищо друго не го определя, компилаторът сам избира (*defaulting*) типа `Double`, който е `Fractional`. Резултатът на `length` обаче е конкретно `Int` - за него няма какво да се избира, а инстанция `Fractional Int` няма. Затова `average [1, 2, 3]` е `2.0`, а вторият израз е грешка при компилация.

</details>

### Задача 6 :racing_car:
Гошо гледа Формула 1 и се дразни, че всеки сайт показва данните от състезанието по различен начин. Дефинирайте клас `Describable` с една функция:

```haskell
class Describable a where
    describe :: a -> String
```

и направете следните инстанции:
 - `Bool` - `"yes"` / `"no"`
 - `Int` - брой обиколки, например `describe 42 == "42 laps"`
 - `Double` - време за обиколка в секунди, форматирано като `m:ss.mmm` - `83.456` става `"1:23.456"`, а `84.1` - `"1:24.100"` (използвайте `printf` от `Text.Printf` или форматирайте ръчно)
 - `[a]` за всяко `a`, което е `Describable` - описанията на елементите, слепени със `", "` (вижте `intercalate` от `Data.List`)

Последната инстанция е най-интересната - тя е **инстанция с ограничение**: списък от `a` може да се описва само ако самото `a` може. Точно така е дефинирана и стандартната `instance Show a => Show [a]`, благодарение на която `show [1, 2, 3]` работи за всеки списък от `Show` елементи.

```haskell
print $ describe True == "yes"
print $ describe (42 :: Int) == "42 laps"
print $ describe (83.456 :: Double) == "1:23.456"
print $ describe (84.1 :: Double) == "1:24.100"
print $ describe [83.456, 84.1 :: Double] == "1:23.456, 1:24.100"
print $ describe [True, False] == "yes, no"
print $ describe ([] :: [Int]) == ""
```

> Забележка: Анотациите `:: Int` и `:: Double` в тестовете са задължителни. Литералът `42` е от тип `(Num a) => a` и обикновено компилаторът сам избира конкретен тип (`Integer` или `Double`). Този автоматичен избор обаче работи само когато всички ограничения върху `a` са стандартни класове (`Num`, `Eq`, `Show`...). `Describable` не е стандартен клас, затова без анотация компилаторът се отказва с грешка от вида "ambiguous type variable".

<details>
<summary><b>💡 Покажи подсказка</b></summary>

<br>

За времето отделете целите минути с `floor (t / 60)`, а остатъка форматирайте с `printf "%d:%06.3f" minutes seconds` - `%06.3f` означава "ширина 6, три знака след запетаята, допълнено с нули отляво", така `4.1` става `"04.100"`.

Инстанцията за списъци се пише с ограничение преди `=>`, а тялото ѝ е една композиция:

```haskell
instance (Describable a) => Describable [a] where
    describe = intercalate ", " . map describe
```

</details>
