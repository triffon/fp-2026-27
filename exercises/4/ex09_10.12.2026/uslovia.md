# Упражнение 10 - входно-изходни операции

## Входно изходни операции

Входно изходните операции са нечисти, тоест включват в себе си странични ефекти. Използва се типът `IO a`, за да обозначим, че дадено действие има странични ефекти и може да върне стойност от тип `a`. 

```haskell
-- Четене от стандартния вход
getLine :: IO String          -- Чете ред от конзолата
getChar :: IO Char            -- Чете един символ
getContents :: IO String      -- Чете всичко до EOF

-- Писане на стандартния изход
putStr :: String -> IO ()     -- Извежда низ без нов ред
putStrLn :: String -> IO ()   -- Извежда низ с нов ред
print :: Show a => a -> IO () -- Извежда стойност (използва show)

-- Примери
putStrLn "Hello"              -- Извежда "Hello\n"
print 42                      -- Извежда "42\n"
print [1, 2, 3]               -- Извежда "[1,2,3]\n"
```

IO операциите се комбинират с `>>` (последователност без предаване на стойност) и `>>=` (bind - последователност с предаване на стойност).

```haskell
-- >> - изпълнява две IO операции последователно
putStrLn "First" >> putStrLn "Second"

-- >>= - предава резултата от първата операция към втората
getLine >>= \line -> putStrLn ("You entered: " ++ line)
```
## Главна функция main

Всяка Haskell програма, която иска да се изпълни, трябва да има функция `main` от тип `IO ()`. Това е входната точка на програмата.

```haskell
main :: IO ()
main = putStrLn "Hello, World!"
```
Можете да пуснете вашата програма по следните начини:
- Чрез компилиране и изпълнение
```bash
$ ghc ex_10.hs -o ex10
$ ./ex10
Hello, World!
```
- Чрез интерпретатора
```bash
$ ghci ex_10.hs
GHCi, version 9.6.7: https://www.haskell.org/ghc/  :? for help
[1 of 2] Compiling Main             ( ex_10.hs, interpreted )
Ok, one module loaded.
ghci> main
Hello, World!
```

### `do` нотацията е синтактична захар, която прави работата с IO операции по-четима. Тя позволява да пишем последователни IO операции по императивен начин.

```haskell
main = do
  действие1 -- Индентацията е от значение
  действие2
  променлива <- действие3  -- Резултатът се присвоява на променлива
  действие4 променлива
```

## Пример

```haskell
main :: IO ()
main = do
  putStrLn "Enter your name: " – Ако сложите само putStr,  текстът ще се покаже чак с последният putStrLn
  name <- getLine

  putStrLn "Enter your age: "
  ageLine <- getLine
  let age = read ageLine :: Int – `read` превръща полученият низ към желания тип. 

  putStrLn ("Hey, " ++ name ++ "! Next year you would be " ++ show (age + 1) ++ " years old!")
```

## Задача 6
Напишете програма, която приема произволен брой числа разделени с интервал и печата на екрана броят на приетите числа. *Подсказка: може да използвате splitBy от предишния път или вградената функция words*	

```haskell
ghci> main
Enter numbers
2 56 12.9 -9.2 2.0
There are 5 numbers.
```

## Задача 7

Напишете програма, която приема стринг и цяло число и печата на екрана стрингът повторен толкова пъти, колкото вкараното число.

```haskell
ghci> main
Enter string: 
asd
Enter number of times to repeat: 
9
asdasdasdasdasdasdasdasdasd
```
