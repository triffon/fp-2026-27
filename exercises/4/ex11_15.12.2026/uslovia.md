# Упражниение 11 - Алгебрични типове данни

Наричат се алгебрични заради начина си на дефиниране:
- “Сума” 
```haskell
data Color
  = Red
  | Green
  | Blue
  deriving (Show)  -- Този ред казва на Haskell да генерира нужните имплементации за Show.
``` 
Типовете от класа `Show` може да се принтират. Всеки ред представлява различен конструктор за типа. Съответно това са конструкторите, които можем да ползваме в за патерн мачинг. 
```haskell
nextColor :: Color -> Color
nextColor Red = Green
nextColor Green = Blue 
nextColor Blue = Red
```

- “Произведение” - като наредена n-торка
```haskell
data Point а = Pt а а а
  deriving (Show)
```
`Point` наричаме типов конструктор, а `Pt` конструктор на данни. (Вместо `Pt` може да използваме `Point`, не е проблем, но трябва да се помни, че значат различни неща). 
Конструктора на данни използваме, когато създаваме стойности, а конструктора на типове, когато създаваме типове. `Point` не е тип сам по себе си -  нуждае е се от конкретен тип за `a`.

```haskell
distance :: Point Float -> Point Float -> Float
distance (Pt x1 y1 z1) (Pt x2 y2 z2) = sqrt ((x2 - x1) ^ 2 + (y2 -y1) ^ 2 + (z2 - z1) ^ 2)
```
```haskell
ghci> distance (Pt 1 2 3) (Pt 3 4 5)
3.4641016
```
Как хаскел определя типа:
```haskell
ghci> x = Pt 1 2 3
ghci> :t x -- показва типа на x, докато сме в интерпретатора
x :: Num а => Point а
ghci> y = Pt 1.2 2 3
ghci> :t y
y :: Fractional а => Point а
ghci> z = Pt (1::Int) 2 3
ghci> :t z
z :: Point Int
```
Типовете на `x` и `y` не са конкретни, защото Haskell не знае конкретния тип на числата, затова го ограничава до класове от типове. За `z` при дефиницията сме определили конкретния тип. 

Можем да си дефинираме наш си клас списък:

```haskell
data List a
  = Nil
  | Cons a (List a)
  deriving (Show)
```
В случая Haskell сам ще си изведе как да принтира на екрана стойности от тип `List`. 
Би излгеждало по следния начин:
```haskell
ghci> xs = Cons 1 (Cons 2 (Cons 4 Nil))
ghci> xs
Cons 1 (Cons 2 (Cons 4 Nil))
```
Но можем и сами да си дефинираме:

```haskell
instance Show a => Show (List a) where
 show Nil = []
 show (Cons x xs) = show x ++ " " ++ show xs
```
Съответно представянето ще е следното:
```haskell
ghci> xs = Cons 1 (Cons 2 (Cons 4 Nil))
ghci> xs
1 2 4 
```
По двата предни начина ние казваме на Haskell, че `List` е инстанция на класа `Show`, ако `a` също е от класа Show. За да кажем, че някой тип е от даден клас, то трябва да дефинираме за типа методите на класа. Чрез `:info <class>`  в интерпретатора може да видите нужните методи за класа. 

```haskell
ghci> :info Eq
type Eq :: * -> Constraint
class Eq a where
  (==) :: a -> a -> Bool
  (/=) :: a -> a -> Bool
  {-# MINIMAL (==) | (/=) #-}
        -- Defined in ‘GHC.Classes’
-- и т.н. има инстанции на класа, но само горното ни интересува
```
Може да го дефинираме за `List`:

```haskell
instance Eq a => Eq (List a) where
(==) :: Eq a => List a -> List a -> Bool
Nil == Nil = True
_ == Nil = False
Nil == _ = False
Cons x xs == Cons y ys = x == y && xs == ys
```
Вече можем да сравняваме списъци:
```haskell
ghci> xs = Cons 1 (Cons 2 (Cons 4 Nil))
ghci> ys = Cons 1 (Cons 2 (Cons 4 Nil))
ghci> zs = Cons 1 (Cons 2 (Cons 5 Nil))
ghci> xs == ys
True
ghci> xs == zs
False
```
### Задача 1
Да се напише тип `Nat`, който да е инстанция на `Ord`, `Show`  и `Eq`. 
Да се имплементират функциите `plus`, `mult`, `natToInteger` и `integerToNat ` за типа. `integerToNat` да работи за неотрицателни цели числа. 

### Задача 2.1
Да се напише функция `mapList`, която е като `map`, но за нашата дефиниция за `List`. 

```haskell 
ghci> xs = Cons 1 (Cons 2 (Cons 4 Nil))
ghci> mapList succ xs
2 3 5 
```
### Задача 2.2
Да се дефинира `List` като инстанция на `Foldable`, тоест да можем да използваме `foldr` върху нашия тип. *Указание: Вижте първо `:info Foldable`*.

```haskell
ghci> xs = Cons 1 (Cons 2 (Cons 4 Nil))
ghci> foldr (\x res -> res + 1) 0 xs 
3
```

### Задача 3
Да се напише тип двоично дърво  `Btree`, като стойностите в дървото може да са от всякакъв тип. `Btree` да е инстанция на `Foldable`, `Show` и `Eq`. 
Напишете си сами, че `Btree` е инстанция на `Foldable`. 

```haskell
ghci> t = Node 1 (Node 2 (Node 3 (Node 4 Leaf Leaf) Leaf) Leaf) (Node 5 (Node 6 (Node 7 (Node 8 Leaf Leaf) (Node 9 Leaf Leaf)) (Node 10 Leaf Leaf)) Leaf) 
ghci> t
(1(2(3(4)))(5(6(7(8)(9))(10)))) -- не е задължително да е такова представянето, както си решите сами
ghci> foldr (\x res -> res + 1) 0 t 
10
```

#### Задача 3.1
Да се напише функция, която връща всички пътища в дървото от корена до листата.
```haskell
ghci> allPaths t
[[1,2,3,4],[1,5,6,7,8],[1,5,6,7,9],[1,5,6,10]]
```

#### Задача 3.2 
Да се напише функция, която проверява дали елемент е част от дадено дърво. 
```haskell
ghci> isElem 10 t
True
ghci> isElem 23 t
False
```

#### Задача 3.3 
Да се напише функция, която сумира елементите, ако са числа, в дадено дърво. Пробвайте както с обикновена рекурсия, така и с foldr. 

```haskell
ghci> sumTree t
55
```

#### Задача 4 
Нека представяме родословното дърво на даден човек, чрез `Btree "String"`, като във върховете стоят имената на съответните прародители. 
В корена на дървото поставяме името на човека, за когото се отнася родословното дърво, а в ледите поддървета слагаме имената на 
майките, а в десните на бащите. Например:

```haskell
t = Node "Pesho" 
        (Node "Ana" 
            (Node "Demetra" 
                (Node "Kornelia" 
                    (Node "Kalinka" Leaf Leaf) 
                    (Node "Dimityr" Leaf Leaf)) 
                (Node "Stamen" 
                    (Node "Yana" 
                        (Node "Teodora" Leaf Leaf) 
                        (Node "Hristo" Leaf Leaf)) 
                    (Node "Kosta" Leaf Leaf)))  
            (Node "Radomir" 
                (Node "Lyubka" 
                    (Node "Viktoria" Leaf Leaf) 
                    (Node "Aleksandyr" Leaf Leaf))
                (Node "Lyuben" 
                    (Node "Petra" Leaf Leaf) 
                    (Node "Kaloyan" 
                        (Node "Detelina" Leaf Leaf) 
                        (Node "Nayden" Leaf Leaf)))))
        (Node "Grigor" 
            (Node "Boryana" 
                (Node "Mila" 
                    (Node "Vela" Leaf Leaf) 
                    Leaf)
                (Node "Stoyan" 
                    (Node "Albena" Leaf Leaf) 
                    (Node "Nayden" Leaf Leaf)))
            (Node "Stefan" 
                (Node "Margarita" 
                    (Node "Maria" Leaf Leaf) 
                    Leaf)
                (Node "Pavel" 
                    (Node "Kalinka" Leaf Leaf) 
                    (Node "Ognyan" Leaf Leaf))))
```
Един човек може да се среща на две места в дървото (при брак между братовчеди). 

#### Задача 4.1
Да се напише функция `dnaPart t p`, която по дърво и име връща каква част от генетичния код на основния човек се дължи на дадения роднина.
```haskell
ghci> dnaPart t "Ognyan"
6.25e-2
ghci> dnaPart t "Stefan"
0.25
ghci> dnaPart t "Kalinka"
0.125
```
#### Задача 4.2
Да се напише функция, която за всяко ниво на дървото, връща, колко е запълнено.

```haskell
ghci> completeness t
[1.0,1.0,1.0,1.0,0.875,0.125]
```

## Типът `Maybe`
```haskell
data Maybe a
  = Nothing
  | Just a
  deriving (Show)
```
`Maybе` може да си го представяте като конструктивно доказателство, т.е. ако нещо съществува не връщаме просто *Истина*, връщаме и свидетеля. Използва се за операции, които може да хвърлят изключения.
Например може да дефинираме безопасно деление на 0:
```haskell
safeDiv :: Int -> Int -> Maybe (Int, Int)
safeDiv _ 0 = Nothing
safeDiv x y = Just (x `quot` y, x `rem` y)
```
```haskell
ghci> safeDiv 5 0
Nothing
ghci> safeDiv 21 5
Just (4,1)
```
Чрез `maybe` разопаковаме резултатите:
```haskell
maybe :: b -> (a -> b) -> Maybe a -> b
maybe def _ Nothing  = def
maybe _   f (Just x) = f x
```
```haskell
ghci> maybe (0, 0) id (safeDiv 21 5) -- така може да работим с `Maybe` и да се оправяме с грешките  
(4,1)
ghci> maybe (0, 0) id (safeDiv 5 0)
(0,0)
```

### Задача 5
Да се напише функция  `integerToNat’ :: Int -> Maybe Nat`, която превръща `Int` в `Nat`, като ако подаденото число е отрицателно да връща `Nothing`.
```haskell
ghci> integerToNat1 (-4)
Nothing
ghci> integerToNat1 4
Just (Succ (Succ (Succ (Succ Zero))))
```

### Задача 6
Да се напише функция  `minus' :: Nat -> Nat -> Maybe Nat`, която намира разлика на две естествени числа, само ако тя съществува, иначе връща `Nothing`.
```haskell
ghci> minus' (Succ Zero) (Succ (Succ Zero))
Nothing
ghci> minus' (Succ (Succ Zero)) (Succ Zero)
Just (Succ Zero)
```

### Задача 7
Да се напише функция `find :: (t -> Bool) -> [t] -> Maybe t`, която намира първото срещане на елемент, който изпълнява даден предикат
```haskell
ghci> find even [1, 2, 3]
Just 2
ghci> find even [1, 3]
Nothing
```

### Задача 8
Да се напише функция `lookupMaybe :: Eq k => k -> [(k, v)] -> Maybe v`, която търси стойност в асоциативен списък.

```haskell
ghci> lookupMaybe 4 [(3, "tri"), (4, "chetiri"), (5, "pet")]
Just "chetiri"
ghci> lookupMaybe 6 [(3, "tri"), (4, "chetiri"), (5, "pet")]
Nothing
```
