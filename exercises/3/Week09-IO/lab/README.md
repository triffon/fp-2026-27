# IO

Във всяка задача отделете чистата логика (функции без `IO`) от входа и изхода. Чистите функции се проверяват с тестовете под условието, а `main` първо отпечатва тестовете и след това стартира самата програма. Програмите се пускат от папката `lab`, където са и файловете с примерни данни:

```bash
runghc solutions/task02.hs < numbers.txt          # стандартният вход идва от файл
runghc solutions/task06.hs poem.txt message.txt   # аргументи от командния ред
```

При ръчно въвеждане краят на входа се обозначава с `Ctrl+D` (`Ctrl+Z` на Windows).

### Задача 1
Напишете функциите:
 - `greeting :: String -> String` - поздрав по име
 - `sumLine :: Int -> Int -> String` - ред от вида `"2 + 3 = 5"`

и програма, която пита за име и го поздравява, след което пита за две числа и отпечатва сбора им. Напишете програмата два пъти - веднъж с `do` (`program`) и веднъж без `do`, само с `>>=` и `>>` (`program'`). Използвайте `putStr` за подканите и `hFlush stdout` (от `System.IO`), за да се появят те преди въвеждането.

```haskell
print $ greeting "Гошо" == "Здравей, Гошо!"
print $ greeting "" == "Здравей, !"
print $ sumLine 2 3 == "2 + 3 = 5"
print $ sumLine (-7) 7 == "-7 + 7 = 0"
```

```
Име: Гошо
Здравей, Гошо!
Първо число: 2
Второ число: 3
2 + 3 = 5
```

### Задача 2
Напишете програма, която прочита естествено число `n`, след това `n` цели числа (всяко на отделен ред) и отпечатва сумата и средноаритметичното им. Напишете четенето на числата `readNumbers :: Int -> IO [Int]` по три начина:
 - с рекурсия (както `readAndSum` от лекцията, но събирайки числата в списък)
 - със `sequence` и `replicate`
 - с `replicateM` от `Control.Monad`

```haskell
print $ average [4, 8, 15, 16, 23] == 13.2
print $ average [5] == 5.0
print $ average [] == 0
print $ report [4, 8, 15, 16, 23] == "Сума: 66, средно: 13.2"
print $ report [] == "Сума: 0, средно: 0.0"
```

```bash
runghc solutions/task02.hs < numbers.txt
```

### Задача 3
Напишете играта "Познай числото". Програмата "намисля" число (взема го от първия аргумент на командния ред, а ако няма такъв - `42`) и пита потребителя, докато не го познае. След всеки опит казва `Повече!`, `По-малко!` или `Позна!`, а накрая - от колко опита е познато. Използвайте `when` и/или `unless` от `Control.Monad`, а броя опити пазете като параметър на рекурсивната функция.

```haskell
print $ verdict 42 50 == "По-малко!"
print $ verdict 42 10 == "Повече!"
print $ verdict 42 42 == "Позна!"
print $ finalMessage 1 == "Позна от 1 опит."
print $ finalMessage 7 == "Позна от 7 опита."
```

```
$ runghc solutions/task03.hs 37
Намислих число от 1 до 100.
Твоят опит: 50
По-малко!
Твоят опит: 25
Повече!
Твоят опит: 37
Позна!
Позна от 3 опита.
```

### Задача 4
Напишете програма, която прочита `n` и отпечатва таблицата за умножение `n x n`. Всяка клетка е широка колкото най-дългото число в таблицата плюс един интервал, а числата са подравнени вдясно. Напишете функцията `tableRow n i`, която връща `i`-тия ред, `tableRows n` - всички редове, и два варианта за отпечатване - с `mapM_` и с `forM_`.

```haskell
print $ padLeft 3 "7" == "  7"
print $ padLeft 1 "42" == "42"
print $ tableRows 3 == [" 1 2 3", " 2 4 6", " 3 6 9"]
print $ tableRows 4 == ["  1  2  3  4", "  2  4  6  8", "  3  6  9 12", "  4  8 12 16"]
print $ tableRows 0 == []
print $ tableRow 4 3 == "  3  6  9 12"
```

### Задача 5
Напишете програма, която номерира редовете на стандартния вход (като UNIX командата `nl`). Цялата програма трябва да е `interact numberLines`. Напишете и вариант с `getContents`.

```haskell
print $ numberLines "Жив е той\nжив е\n" == "1: Жив е той\n2: жив е\n"
print $ numberLines "one\n\nthree\n" == "1: one\n2: \n3: three\n"
print $ numberLines "" == ""
```

```bash
runghc solutions/task05.hs < poem.txt
```

> Пуснете програмата и без пренасочване и въвеждайте редове на ръка. Номерираният ред се появява веднага след всеки въведен ред, а не чак накрая - `getContents` чете входа мързеливо.

### Задача 6
Напишете програма, която симулира UNIX командата `wc`: за всеки файл, подаден като аргумент на командния ред, отпечатва броя на редовете, думите и символите в него, а ако файловете са повече от един - и общ ред `total`. Ако няма аргументи, програмата отпечатва как се използва.

```haskell
print $ wc "hello world\nbye\n" == (2, 3, 16)
print $ wc "" == (0, 0, 0)
print $ wc "no newline" == (1, 2, 10)
print $ formatWc (2, 3, 16) "notes.txt" == "2 3 16 notes.txt"
print $ total [(2, 3, 16), (8, 47, 268)] == (10, 50, 284)
```

```
$ runghc solutions/task06.hs poem.txt message.txt
9 47 249 poem.txt
2 17 79 message.txt
11 64 328 total
```

> Забележка: Истинската `wc` брои байтове, а `length` брои символи. В `poem.txt` има кирилица (2 байта на буква в UTF-8), затова сравнявайте с `wc -m`, а не с `wc`.

### Задача 7
Напишете програма, която симулира UNIX командата `grep`: по даден низ и име на файл отпечатва редовете, които съдържат низа, номерирани с техния номер във файла, а накрая - броя на съвпаденията. Ако е подаден само низът, програмата чете от стандартния вход.

```haskell
poem = "Жив е той, жив е! Там на Балкана,\nпотънал в кърви, лежи и пъшка\nюнак с дълбока на гърди рана,\nюнак във младост и в сила мъжка.\n"

print $ grepLines "юнак" poem == [(3, "юнак с дълбока на гърди рана,"), (4, "юнак във младост и в сила мъжка.")]
print $ grepLines "Гошо" poem == []
print $ grepReport "юнак" poem == "3: юнак с дълбока на гърди рана,\n4: юнак във младост и в сила мъжка.\nСъвпадения: 2\n"
print $ grepReport "Гошо" poem == "Съвпадения: 0\n"
```

```bash
runghc solutions/task07.hs юнак poem.txt
runghc solutions/task07.hs Haskell < message.txt
```

### Задача 8 :lock:
Гошо иска да прати на Пешо съобщение, което никой друг да не може да прочете. Напишете шифъра на Цезар: всяка латинска буква се измества с `n` позиции напред по азбуката (циклично, `z` става `c` при `n = 3`), малките букви остават малки, главните - главни, а всички останали символи не се променят. Отрицателно `n` измества назад, така че `caesar (-n)` дешифрира.

След това напишете `encryptFile :: Int -> FilePath -> FilePath -> IO ()`, която шифрира един файл в друг, по два начина:
 - с `openFile`, `hGetContents`, `hPutStr` и `hClose` (както `encrypt` от лекцията)
 - с `withFile`

Програмата приема отместването и двата файла като аргументи, шифрира и после дешифрира резултата в `<изходен файл>.decrypted`, за да провери, че се получава оригиналът.

```haskell
print $ shiftChar 3 'a' == 'd'
print $ shiftChar 3 'z' == 'c'
print $ shiftChar (-1) 'A' == 'Z'
print $ shiftChar 3 '!' == '!'
print $ shiftChar 3 'ж' == 'ж'
print $ caesar 3 "Hello, World!" == "Khoor, Zruog!"
print $ caesar 13 (caesar 13 "Haskell") == "Haskell"
print $ caesar (-5) (caesar 5 "Meet me at 6 pm.") == "Meet me at 6 pm."
```

```bash
runghc solutions/task08.hs 3 message.txt secret.txt
```

<details>
<summary><b>💡 Покажи подсказка</b></summary>

<br>

Работете с номерата на символите - `ord` и `chr` от `Data.Char`. Отместете буквата спрямо `'a'` (или `'A'`), за да получите число от `0` до `25`, добавете `n`, вземете остатъка по модул `26` и се върнете обратно:

```haskell
chr (ord 'a' + (ord c - ord 'a' + n) `mod` 26)
```

В Haskell `mod` с положителен делител винаги връща неотрицателен остатък (`(-1) `mod` 26 == 25`), така че същата формула работи и за отрицателно `n`. За проверка дали символът е латинска буква използвайте `isAsciiLower` и `isAsciiUpper` - `isLower` връща `True` и за кирилица.

Внимавайте с реда на действията: `hGetContents` е мързелив, така че ако затворите входния файл, преди низът да е използван (записан в изходния файл), ще получите празен файл или грешка.

</details>

### Задача 9 :tennis:
Гошо се умори да преписва резултатите от тенис сезона в кода (Седмица 8, Задача 4) и ги записа във файла `season2017.csv` - по едно участие на ред във вида `турнир,играч,точки,загубени сетове`:

```
Australian Open,Roger Federer,2000,10
Australian Open,Rafael Nadal,1200,12
...
US Open,Pablo Carreno Busta,720,9
```

Използвайте отново типовете от Седмица 8:

```haskell
type Name = String
type PointsWon = Int
type SetsLost = Int
type TennisPlayer = (Name, PointsWon, SetsLost)
type Tournament = (Name, [TennisPlayer])
```

Напишете:
 - `splitOn :: Char -> String -> [String]` - разделя низ по даден символ
 - `parseRow :: String -> (Name, TennisPlayer)` - един ред от файла
 - `parseSeason :: String -> [Tournament]` - съдържанието на целия файл; турнирите са в реда, в който се срещат за първи път
 - `formatRanking :: [(Name, Int)] -> [String]` - класирането като таблица: мястото, името, подравнено вляво по най-дългото име, и точките, подравнени вдясно

и програма, която прочита файла (името е първият аргумент на командния ред, по подразбиране `season2017.csv`) и отпечатва класирането за сезона. Функцията `ranking` вече сте я писали в Седмица 8.

```haskell
print $ splitOn ',' "US Open,Rafael Nadal,2000,4" == ["US Open", "Rafael Nadal", "2000", "4"]
print $ splitOn ',' "a,,b" == ["a", "", "b"]
print $ splitOn ',' "" == [""]
print $ parseRow "US Open,Rafael Nadal,2000,4" == ("US Open", ("Rafael Nadal", 2000, 4))
print $ parseSeason "A,x,10,1\nA,y,5,2\nB,x,7,0\n" == [("A", [("x", 10, 1), ("y", 5, 2)]), ("B", [("x", 7, 0)])]
print $ parseSeason "" == []
print $ parseSeason season2017Csv == season2017
print $ ranking (parseSeason season2017Csv) == [("Rafael Nadal", 5200), ("Roger Federer", 4000), ("Stan Wawrinka", 1920), ("Kevin Anderson", 1200), ("Marin Cilic", 1200), ("Andy Murray", 720), ("Dominic Thiem", 720), ("Grigor Dimitrov", 720), ("Juan Martin del Potro", 720), ("Pablo Carreno Busta", 720), ("Sam Querrey", 720), ("Tomas Berdych", 720)]
print $ formatRanking [("Rafael Nadal", 5200), ("Grigor Dimitrov", 720)] == ["1. Rafael Nadal    5200", "2. Grigor Dimitrov  720"]
print $ formatRanking [] == []
```

```
$ runghc solutions/task09.hs season2017.csv
 1. Rafael Nadal          5200
 2. Roger Federer         4000
 3. Stan Wawrinka         1920
 ...
12. Tomas Berdych          720
```

<details>
<summary><b>💡 Покажи подсказка</b></summary>

<br>

`splitOn` се пише рекурсивно с `break`, която разделя списък на две части - до първия елемент, който изпълнява условието, и останалото:

```haskell
break (== ',') "US Open,Rafael Nadal" == ("US Open", ",Rafael Nadal")
```

За `parseSeason` първо превърнете всички редове в двойки `(турнир, играч)`. Имената на турнирите без повторения, в реда на първото им срещане, дава `nub` от `Data.List`. След това за всеки турнир съберете играчите му с list comprehension. Числата от низ се получават с `read`.

Подравняването е `replicate (width - length s) ' '` отляво или отдясно на низа, където `width` е `maximum` от дължините.

</details>

### Задача 10 :tennis:
Гошо иска не само да гледа класирането, но и да добавя нови турнири - Григор спечели Финалите на ATP в края на сезона! Напишете интерактивна програма (REPL), която зарежда `season2017.csv` и изпълнява команди, докато не получи `quit`:
 - `points <име>` - точките на играча за сезона
 - `tournaments <име>` - турнирите, в които е участвал, или че не е играл
 - `ranking` - класирането от Задача 9
 - `add <турнир>,<име>,<точки>,<сетове>` - добавя участие (към съществуващ турнир или като нов турнир в края)
 - `save` - записва текущия сезон обратно във файла
 - `quit` - край

Цялата логика без `save` и `quit` трябва да е в чистата функция `execute :: String -> [Tournament] -> (String, [Tournament])`, която по команда и текущ сезон връща отговора и новия сезон. Текущият сезон е параметър на рекурсивния цикъл. Програмата трябва да приключва нормално и когато входът свърши (например при `runghc solutions/task10.hs < commands.txt`).

```haskell
print $ seasonToCsv (parseSeason season2017Csv) == season2017Csv
print $ parseSeason (seasonToCsv season2017) == season2017
print $ addEntry ("US Open", ("Grigor Dimitrov", 360, 6)) [("US Open", [("Rafael Nadal", 2000, 4)])] == [("US Open", [("Rafael Nadal", 2000, 4), ("Grigor Dimitrov", 360, 6)])]
print $ addEntry ("ATP Finals", ("Grigor Dimitrov", 1500, 3)) [("US Open", [])] == [("US Open", []), ("ATP Finals", [("Grigor Dimitrov", 1500, 3)])]
print $ fst (execute "points Rafael Nadal" season2017) == "Rafael Nadal: 5200"
print $ fst (execute "points Gosho" season2017) == "Gosho: 0"
print $ fst (execute "tournaments Rafael Nadal" season2017) == "Australian Open, Roland Garros, US Open"
print $ fst (execute "tournaments Gosho" season2017) == "Gosho не е играл."
print $ take 2 (lines (fst (execute "ranking" season2017))) == [" 1. Rafael Nadal          5200", " 2. Roger Federer         4000"]
print $ execute "add ATP Finals,Grigor Dimitrov,1500,3" season2017 == ("Добавено.", season2017 ++ [("ATP Finals", [("Grigor Dimitrov", 1500, 3)])])
print $ fst (execute "points Grigor Dimitrov" (snd (execute "add ATP Finals,Grigor Dimitrov,1500,3" season2017))) == "Grigor Dimitrov: 2220"
print $ execute "dance" season2017 == ("Непозната команда: dance", season2017)
```

```
> points Grigor Dimitrov
Grigor Dimitrov: 720
> add ATP Finals,Grigor Dimitrov,1500,3
Добавено.
> points Grigor Dimitrov
Grigor Dimitrov: 2220
> save
Записано в season2017.csv.
> quit
Довиждане!
```

<details>
<summary><b>💡 Покажи подсказка</b></summary>

<br>

Разделете командата с `words` и направете pattern matching по първата дума. Името на играча може да съдържа интервали, затова го слепете обратно с `unwords`. За `add` е по-лесно да вземете остатъка от реда след `"add "` (`drop 4`) и да го подадете на `parseRow` от Задача 9.

Цикълът е рекурсивна функция `repl :: FilePath -> [Tournament] -> IO ()` - след всяка команда тя се извиква отново с новия сезон. Преди да прочетете ред, проверете с `isEOF` (от `System.IO`) дали входът не е свършил.

Внимание при `save`: `readFile` е мързелив и държи файла отворен, докато не е прочетен докрай. Ако после се опитате да запишете в същия файл, ще получите грешка `resource busy (file is locked)`. Прочетете файла изцяло още в началото с `readFile'` от `System.IO` - тя не е мързелива.

</details>
