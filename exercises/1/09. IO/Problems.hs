module Problems where

{-

void printAndWrite() {
  char str[N];
  std::cin.getline(str, N);

  std::cout << str;
}

-}

-- char str[...];
-- std::cin.getline(...);

-- 01. Да се напише програма,
-- която чете низ от стандартния вход
-- и го извежда на стандартния изход.

-- getLine, putStrLn
-- IO Int, IO String, IO ()
readAndWrite :: IO ()
readAndWrite = do
  -- String <- IO String
  str <- getLine
  putStrLn str


-- 02. Да се напише програма, която чете естествено число `n`, след което
-- прочита `n` на брой числа от стандартния вход
-- и извежда всяко от тях на стандартния изход.
-- Реализирайте функцията по два начина:
-- без да събирате числата в списък и като ги събирате.

{-

int readInt() {
  int n;
  std::cin >> n;

  return n;
}

-}

readInt :: IO Int
readInt = do
  str <- getLine
  -- return :: a -> IO a
  return $ read str

printNumbers :: IO ()
printNumbers = do
  n <- readInt
  go n

  where
    go :: Int -> IO ()
    go n
      | n <= 0 = return ()
      | otherwise = do
          k <- readInt
          print k
          go (n - 1)

printNumbers' :: IO ()
printNumbers' = do
  n <- readInt
  ks <- go n
  print ks
  -- putStrLn $ unwords $ map show ks

  where
    go :: Int -> IO [Int]
    go n
      | n <= 0 = return []
      | otherwise = do
          k <- readInt
          ks <- go (n - 1)
          return (k : ks)

-- 03. Да се напише програма, която приема два имена на файлове -
-- съответно за четене и за писане, криптира съдържанието
-- на първия файл, като обръща реда на буквите във всяка от думите,
-- и го записва във втория файл.

-- readFile :: FilePath -> IO String
-- writeFile :: FilePath -> String -> IO ()

-- "abc 123" ~> "cba 321"
encrypt :: String -> String
encrypt s = unwords $ map reverse $ words s

-- type FilePath = String
encryptFile :: FilePath -> FilePath -> IO ()
encryptFile read write = do
  -- когато разопаковаме стойност
  contents <- readFile read
  -- не разопаковаме
  let contents' = readFile read

  -- чиста локална дефиниция
  let encryptedContents = encrypt contents

  writeFile write encryptedContents

-- 04. Да се напише програма, която приема име на файл като аргумент
-- на командния ред и симулира UNIX командата `wc` върху файла
-- (връща броя на думите, редовете и байтовете във файла).
-- Приемете, че файловете съдържат само ASCII символи.


type Student = (String, Int, String, String, [Float])
type System = [Student]

eqStudent :: Student -> Student -> Bool
eqStudent (_,_,_,fn1,_) (_,_,_,fn2,_) = fn1 == fn2

-- 05. Да се дефинира типов синоним, представящ студент,
-- който има име, курс, специалност, факултетен номер и оценки.

-- Система се състои от набор от уникални студенти,
-- като казваме, че двама студенти са различни,
-- ако имат различни факултетни номера.

-- Да се напише програма, която позволява да се извършват следните команди:

-- + добавяне на студент в системата, като неговите данни се валидират;
-- + форматирано извеждане на данните за студент по даден факултетен номер;
-- + добавяне на оценка на определен студент;
-- + намиране средноаритметичното от оценките на даден студент.


addStudent :: Student -> System -> System
addStudent student system =
  if any (eqStudent student) system then system else student : system

-- add Ime 1 KN fn123 [6,6,6]
-- приемаме и връщаме системата,
-- за да можем да приемаме нейно "предишно състояние"
-- и да връщаме променено такова (напр. след addStudent)
handleCommand :: System -> IO System
handleCommand system = do
  str <- getLine
  let args = words str
  case args of
    "add":xs -> undefined
    "format":xs -> undefined

-- така можем да thread-ваме state в IO
main :: System -> IO ()
main system = do
  updatedSystem <- handleCommand system
  main updatedSystem

-- 06. Да се напише програма, която чете редове от файл
-- и по подаден ключов низ / флаг извежда само съвпадащите редове,
-- номерирани с техния ред, както и общия брой съвпадения в края
-- (т.е. да се симулира UNIX командата grep).


-- 07. Да се разшири задача 07, като се позволи персистентност
-- на данните в лицето на CSV файлове.
-- Да се дефинират начини за прочитане и запазване на студент
-- от CSV файл.
-- Да се позволи изпълняването на някоя от командите от задача 05,
-- като командата и нейните данни се подават като аргумент
-- на командния ред (command-line argument).

-- жокер: getArgs
