# IO

Във всяка задача отделете чистата логика (функции без `IO`) от входа и изхода. Чистите функции се проверяват с тестовете под условието, а `main` първо отпечатва тестовете и след това стартира самата програма. Програмите се пускат от папката `lab`, където са и файловете с примерни данни:

```bash
runghc solutions/task02.hs < numbers.txt          # стандартният вход идва от файл
runghc solutions/task06.hs poem.txt message.txt   # аргументи от командния ред
```

При ръчно въвеждане краят на входа се обозначава с `Ctrl+D` (`Ctrl+Z` на Windows).

### Задача 1
Напишете чистите функции:
 - `greeting :: String -> String` - поздрав по име
 - `sumLine :: Int -> Int -> String` - ред от вида `"2 + 3 = 5"` по две числа

и програма `program :: IO ()`, написана с `do`, която пита за име и отпечатва поздрава от `greeting`, след което пита за две числа и отпечатва реда от `sumLine`. Използвайте `putStr` за подканите.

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
Напишете чистите функции:
 - `average :: [Int] -> Double` - средноаритметичното на числата в списък, а за празен списък - `0`
 - `report :: [Int] -> String` - ред от вида `"Сума: 66, средно: 13.2"` със сумата и средноаритметичното (от `average`) на числата

и функцията `readNumbers :: Int -> IO [Int]`, която прочита `n` цели числа, всяко на отделен ред. Напишете я по три начина:
 - с рекурсия (както `readAndSum` от лекцията, но събирайки числата в списък)
 - със `sequence` и `replicate`
 - с `replicateM` от `Control.Monad`

Програмата прочита естествено число `n`, след това прочита `n` числа с `readNumbers` и отпечатва `report` за тях.

```haskell
print $ average [4, 8, 15, 16, 23] == 13.2
print $ average [5] == 5.0
print $ average [] == 0
print $ report [4, 8, 15, 16, 23] == "Сума: 66, средно: 13.2"
print $ report [] == "Сума: 0, средно: 0.0"
```

```
$ cat numbers.txt
5
4
8
15
16
23
$ runghc solutions/task02.hs < numbers.txt
Сума: 66, средно: 13.2
```

### Задача 3
Напишете играта "Познай числото". Програмата "намисля" число и пита потребителя, докато не го познае. След всеки опит казва `Повече!`, `По-малко!` или `Позна!`, а накрая - от колко опита е познато.

Напишете чистите функции:
 - `verdict :: Int -> Int -> String` - по намисленото число и опита връща `"Повече!"`, ако опитът е по-малък от числото, `"По-малко!"`, ако е по-голям, и `"Позна!"`, ако са равни
 - `finalMessage :: Int -> String` - съобщението накрая по броя опити (`"Позна от 1 опит."`, но `"Позна от 7 опита."`)

и рекурсивната функция `guessLoop :: Int -> Int -> IO ()`, която получава намисленото число и номера на текущия опит. Тя пита за число и отпечатва `verdict` за него. Ако числото е познато, отпечатва `finalMessage` и спира, а иначе се извиква отново с опит с едно по-голям. Използвайте `when` и/или `unless` от `Control.Monad`.

Програмата взема намисленото число от първия аргумент на командния ред (а ако няма такъв - `42`), отпечатва `Намислих число от 1 до 100.` и стартира `guessLoop` от опит `1`.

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
Напишете програма, която прочита `n` и отпечатва таблицата за умножение `n x n`. Всяка клетка е широка колкото най-дългото число в таблицата (`n * n`) плюс един интервал, а числата са подравнени вдясно.

Напишете чистите функции:
 - `padLeft :: Int -> String -> String` - допълва низа с интервали отляво до дадената ширина, а ако низът е по-дълъг, го връща непроменен
 - `tableRow :: Int -> Int -> String` - `i`-тият ред на таблицата `n x n` (`tableRow n i`), като всяка клетка е подравнена с `padLeft`
 - `tableRows :: Int -> [String]` - всички редове на таблицата

и функцията `printTable :: Int -> IO ()`, която отпечатва таблицата по два начина:
 - с `mapM_` върху редовете от `tableRows`
 - с `forM_` върху номерата на редовете `[1 .. n]` и `tableRow`

Програмата прочита `n` и извиква `printTable`.

```haskell
print $ padLeft 3 "7" == "  7"
print $ padLeft 1 "42" == "42"
print $ tableRows 3 == [" 1 2 3", " 2 4 6", " 3 6 9"]
print $ tableRows 4 == ["  1  2  3  4", "  2  4  6  8", "  3  6  9 12", "  4  8 12 16"]
print $ tableRows 0 == []
print $ tableRow 4 3 == "  3  6  9 12"
```

```
$ runghc solutions/task04.hs
4
  1  2  3  4
  2  4  6  8
  3  6  9 12
  4  8 12 16
```

```
$ runghc solutions/task04.hs
10
   1   2   3   4   5   6   7   8   9  10
   2   4   6   8  10  12  14  16  18  20
   3   6   9  12  15  18  21  24  27  30
   4   8  12  16  20  24  28  32  36  40
   5  10  15  20  25  30  35  40  45  50
   6  12  18  24  30  36  42  48  54  60
   7  14  21  28  35  42  49  56  63  70
   8  16  24  32  40  48  56  64  72  80
   9  18  27  36  45  54  63  72  81  90
  10  20  30  40  50  60  70  80  90 100
```

### Задача 5
Напишете чистата функция `numberLines :: String -> String`, която номерира редовете на текст: пред всеки ред слага номера му (от `1`) и `": "`.

Програмата номерира редовете на стандартния вход (като UNIX командата `nl`) и цялата трябва да е `interact numberLines`. Напишете и вариант с `getContents` и `putStr`.

```haskell
print $ numberLines "Жив е той\nжив е\n" == "1: Жив е той\n2: жив е\n"
print $ numberLines "one\n\nthree\n" == "1: one\n2: \n3: three\n"
print $ numberLines "" == ""
```

```
$ runghc solutions/task05.hs < poem.txt
1: Жив е той, жив е! Там на Балкана,
2: потънал в кърви, лежи и пъшка
3: юнак с дълбока на гърди рана,
4: юнак във младост и в сила мъжка.
5: 
6: На една страна захвърлил пушка,
7: на друга сабя на две строшена;
8: очи тъмнеят, глава се люшка,
9: уста проклинат цяла вселена!
```

> Пуснете програмата и без пренасочване и въвеждайте редове на ръка. Номерираният ред се появява веднага след всеки въведен ред, а не чак накрая - `getContents` чете входа мързеливо.

### Задача 6
Напишете програма, която симулира UNIX командата `wc`: за всеки файл, подаден като аргумент на командния ред, отпечатва броя на редовете, думите и символите в него, а ако файловете са повече от един - и общ ред `total`. Ако няма аргументи, програмата отпечатва как се използва.

Напишете чистите функции:
 - `wc :: String -> (Int, Int, Int)` - броят на редовете, думите и символите в текст
 - `formatWc :: (Int, Int, Int) -> String -> String` - ред от вида `"2 3 16 notes.txt"` по броячите и името на файла
 - `total :: [(Int, Int, Int)] -> (Int, Int, Int)` - сборът на броячите на няколко файла

и функцията `wcFiles :: [FilePath] -> IO ()`, която прочита всеки от файловете, отпечатва реда му (с `wc` и `formatWc`) и накрая, ако файловете са повече от един, отпечатва общия ред с `total` и `formatWc`. За да имате броячите на всички файлове накрая, обходете ги с `forM` - тя връща списък с резултатите.

Програмата извиква `wcFiles` с аргументите от командния ред, а ако няма аргументи - отпечатва как се използва.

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

Напишете чистите функции:
 - `grepLines :: String -> String -> [(Int, String)]` - по низ и текст връща редовете, които съдържат низа, заедно с номерата им в текста (от `1`). Дали един низ се съдържа в друг проверява `isInfixOf` от `Data.List`.
 - `grepReport :: String -> String -> String` - целият изход на програмата: всеки ред от `grepLines` във вида `"<номер>: <ред>"` и накрая `"Съвпадения: <брой>"`, всеки на отделен ред

Програмата взема низа и името на файла от командния ред, прочита файла и отпечатва `grepReport` за него. Ако е подаден само низът, програмата е `interact (grepReport <низ>)`, както в Задача 5.

```haskell
poem = "Жив е той, жив е! Там на Балкана,\nпотънал в кърви, лежи и пъшка\nюнак с дълбока на гърди рана,\nюнак във младост и в сила мъжка.\n"

print $ grepLines "юнак" poem == [(3, "юнак с дълбока на гърди рана,"), (4, "юнак във младост и в сила мъжка.")]
print $ grepLines "Гошо" poem == []
print $ grepReport "юнак" poem == "3: юнак с дълбока на гърди рана,\n4: юнак във младост и в сила мъжка.\nСъвпадения: 2\n"
print $ grepReport "Гошо" poem == "Съвпадения: 0\n"
```

```
$ runghc solutions/task07.hs юнак poem.txt
3: юнак с дълбока на гърди рана,
4: юнак във младост и в сила мъжка.
Съвпадения: 2
$ runghc solutions/task07.hs Haskell < message.txt
2: Bring the Haskell notes and do not tell Pesho!
Съвпадения: 1
```

### Задача 8 :lock:
Гошо иска да прати на Пешо съобщение, което никой друг да не може да прочете. Ще използва шифъра на Цезар: всяка латинска буква се измества с `n` позиции напред по азбуката (циклично, `z` става `c` при `n = 3`), малките букви остават малки, главните - главни, а всички останали символи не се променят. Отрицателно `n` измества назад, така че отместване `-n` дешифрира.

Напишете чистите функции:
 - `shiftChar :: Int -> Char -> Char` - измества един символ с `n` позиции по правилата по-горе
 - `caesar :: Int -> String -> String` - шифрира цял низ, като измества всеки символ с `shiftChar`

и функцията `encryptFile :: Int -> FilePath -> FilePath -> IO ()`, която прочита първия файл, шифрира съдържанието му с `caesar` и го записва във втория. Напишете я по два начина:
 - с `openFile`, `hGetContents`, `hPutStr` и `hClose` (както `encrypt` от лекцията)
 - с `withFile`

Програмата приема отместването `n` и двата файла като аргументи. Тя шифрира входния файл в изходния с `encryptFile n`, а после дешифрира изходния файл в `<изходен файл>.decrypted` с `encryptFile (-n)`, за да провери, че се получава оригиналът.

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

```
$ runghc solutions/task08.hs 3 message.txt secret.txt
Готово: secret.txt и secret.txt.decrypted
$ cat secret.txt
Phhw ph dw wkh oleudub dw 6 sp.
Eulqj wkh Kdvnhoo qrwhv dqg gr qrw whoo Shvkr!
$ cat secret.txt.decrypted
Meet me at the library at 6 pm.
Bring the Haskell notes and do not tell Pesho!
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

Напишете чистите функции:
 - `splitOn :: Char -> String -> [String]` - разделя низ по даден символ
 - `parseRow :: String -> (Name, TennisPlayer)` - превръща един ред от файла в двойка от името на турнира и участието на играча
 - `parseSeason :: String -> [Tournament]` - превръща съдържанието на целия файл в сезон (с `parseRow` за всеки ред); турнирите са в реда, в който се срещат за първи път
 - `formatRanking :: [(Name, Int)] -> [String]` - класирането като таблица, по един ред на играч: мястото, подравнено вдясно, точка, името, подравнено вляво по най-дългото име, и точките, подравнени вдясно

Функцията `ranking :: [Tournament] -> [(Name, Int)]` вече сте я писали в Седмица 8 - копирайте я заедно с функциите, които използва. В тестовете `season2017` е сезонът от Седмица 8, а `season2017Csv` е съдържанието на `season2017.csv` като низ - добавете ги и двете в решението си.

Програмата взема името на файла от първия аргумент на командния ред (по подразбиране `season2017.csv`) и прочита файла. После превръща съдържанието му в сезон с `parseSeason`, класира играчите с `ranking` и отпечатва редовете от `formatRanking`.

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

Използвайте функциите от Задача 9 (`parseRow`, `parseSeason`, `ranking`, `formatRanking`, както и тестовите стойности `season2017` и `season2017Csv`) и `seasonPoints` и `tournamentsOf` от Седмица 8. Напишете чистите функции:
 - `seasonToCsv :: [Tournament] -> String` - обратното на `parseSeason`: по един ред `турнир,играч,точки,сетове` за всяко участие, в реда на турнирите и играчите в сезона
 - `addEntry :: (Name, TennisPlayer) -> [Tournament] -> [Tournament]` - добавя участие (такова, каквото го връща `parseRow`) в края на играчите на турнира, ако турнирът вече е в сезона, а иначе - като нов турнир в края на сезона
 - `execute :: String -> [Tournament] -> (String, [Tournament])` - по команда и текущ сезон връща отговора и новия сезон. Тя обработва всички команди без `save` и `quit`:
   - `points` - отговорът е `"<име>: <точки>"` (с `seasonPoints`)
   - `tournaments` - имената на турнирите, разделени с `", "` (с `tournamentsOf`), или `"<име> не е играл."`
   - `ranking` - редовете от `formatRanking`, разделени с `"\n"`
   - `add` - отговорът е `"Добавено."`, а новият сезон е резултатът от `parseRow` и `addEntry`
   - всяка друга команда - отговорът е `"Непозната команда: <команда>"`

   Всички команди без `add` връщат сезона непроменен.

и рекурсивната функция `repl :: FilePath -> [Tournament] -> IO ()`, която получава името на файла и текущия сезон. Тя отпечатва `> ` и прочита команда. При `quit` отпечатва `Довиждане!` и спира. При `save` записва `seasonToCsv` на сезона във файла, отпечатва `Записано в <файл>.` и продължава със същия сезон. За всяка друга команда отпечатва отговора от `execute` и продължава с новия сезон. Ако входът е свършил, `repl` спира, така че програмата приключва нормално и при `runghc solutions/task10.hs < commands.txt`.

Програмата взема името на файла от първия аргумент на командния ред (по подразбиране `season2017.csv`), прочита го, превръща го в сезон с `parseSeason` и стартира `repl`.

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

Преди да прочетете ред в `repl`, проверете с `isEOF` (от `System.IO`) дали входът не е свършил.

Внимание при `save`: `readFile` е мързелив и държи файла отворен, докато не е прочетен докрай. Ако после се опитате да запишете в същия файл, ще получите грешка `resource busy (file is locked)`. Прочетете файла изцяло още в началото с `readFile'` от `System.IO` - тя не е мързелива.

</details>
