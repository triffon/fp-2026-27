-- Зад.1.
-- 0 е естествено число
-- ako n е естествено число, то n+1 също е ест. число
data Nat = Zero | Succ Nat
    deriving Show

-- със сигурност правим pattern matching (или викаме помощна ф-ция)
-- всяко число се деф. рекурсивно от по-малко число -> ще се извикваме рекурсивно за по-малкото

-- 0 -> Zero
-- 1 -> Succ Zero
-- 2 -> Succ (Succ Zero)
-- 5 -> Succ (Succ (Succ (Succ (Succ Zero))))

fromInt :: Int -> Nat
fromInt 0 = Zero
fromInt n = Succ . fromInt . pred $ n -- като в геометрията (A^-1 . T . A)(n)

toInt :: Nat -> Int
toInt Zero     = 0
toInt (Succ n) = 1 + toInt n

-- да измислим как да получим (n+1)+m, използвайки по-малките ст-ти n и m
plus :: Nat -> Nat -> Nat
plus Zero m     = m
plus (Succ n) m = Succ (plus n m) -- (n+1)+m = n+m+1

-- аналогично
mult :: Nat -> Nat -> Nat
mult Zero _     = Zero
mult (Succ n) m = plus m (mult n m) -- (n+1)*m = n*m + m

-- аналогично (х2)
expNat :: Nat -> Nat -> Nat
expNat n Zero     = Succ Zero
expNat n (Succ m) = mult n (expNat n m) -- n^(m+1) = n*n^m

-- как да получим (n+1)-(m+1), използвайки n или m (или и двете)
minus :: Nat -> Nat -> Nat
minus Zero m = Zero
minus n Zero = n
minus (Succ n) (Succ m) = minus n m -- (n+1)-(m+1) = n-m

-- смята n/m, закръглено нагоре
ceilNat :: Nat -> Nat -> Nat
ceilNat Zero m = Zero
ceilNat n m    = Succ $ ceilNat (minus n m) m -- (n+m)/m = n/m + 1

-- смята n/m, закръглено надолу
divNat :: Nat -> Nat -> Nat
divNat n m
  | n < m     = Zero
  | otherwise = Succ $ divNat (minus n m) m

-- ненужна в общия случай
predNat :: Nat -> Nat
predNat Zero     = Zero
predNat (Succ n) = n

fact :: Nat -> Nat
fact Zero = Succ Zero
fact n = mult n (fact (predNat n))

instance Eq Nat where
    Zero == Zero         = True
    (Succ n) == (Succ m) = n == m -- (n+1)==(m+1) <=> n==m
    _ == _               = False

-- data Ordering = LT | EQ | GT
instance Ord Nat where
    compare Zero Zero = EQ
    compare Zero _    = LT
    compare _ Zero    = GT
    compare (Succ n) (Succ m) = compare n m

-- Идея: вместо в унарна, можем да представяме числата в двоична бройна система
-- Всяко число съдържа най-младшия си бит + числото, съставено от останалите
-- data Bit = Zero | One
-- data Nat = End | Bits Bit Nat

-- Зад.2
-- x е израз
-- 5 е израз
-- ако A и B са изрази, то A+B, A*B, A-B, A/B също е израз
-- Това е пълно двоично дърво с числа/променливи в листата и операции във възлите
data Expr = Var
          | Const Double
          | Plus Expr Expr
          | Minus Expr Expr
          | Mult Expr Expr
          | Exp Expr Int
    deriving Show

-- ако искаме повече от един аргумент в израз: добавяме String поле на Var конструктора
-- и eval приема асоциативен списък с всички стойности, напр. [("x",5),("y",3)]
-- Но как правим производна тогава?

eval :: Expr -> Double -> Double
eval Var x           = x
eval (Const c) _     = c
eval (Plus e1 e2) x  = eval e1 x + eval e2 x
eval (Minus e1 e2) x = eval e1 x - eval e2 x
eval (Mult e1 e2) x  = eval e1 x * eval e2 x
eval (Exp e n) x     = (eval e x) ^ n

-- 2*x + 5

--    +
--  *   5
-- 2 x
e :: Expr
e = Plus (Mult (Const 2) Var) (Const 5)

derive :: Expr -> Expr
derive Var           = Const 1
derive (Const c)     = Const 0
derive (Plus e1 e2)  = Plus (derive e1) (derive e2)
derive (Minus e1 e2) = Minus (derive e1) (derive e2)
--derive (Mult (Const c) e) = Mult (Const c) (derive e) -- по-добре да не усложняваме логиката тук
--derive (Mult e (Const c)) = Mult (derive e) (Const c)
derive (Mult e1 e2)  = Plus (Mult (derive e1) e2) (Mult e1 (derive e2)) -- (f*g)' = f'*g + f*g'
derive (Exp e n)     = Mult (Mult (Const $ fromIntegral n) (Exp e (n-1))) (derive e) -- (f^n)' = n*f^(n-1)*f'

-- Plus (Plus (Mult (Const 0.0) Var) (Mult (Const 2.0) (Const 1.0))) (Const 0.0)
-- (0*x + 2*1) + 0
-- Plus (Mult (Const 2.0) (Const 1.0)) (Const 0.0)
-- (2*1) + 0

-- Бонус: опростяване на израз - едновременно прави constant folding и аритметично опростяване;
-- в реалния живот може би е добре това да са отделни стъпки (трансформации).
-- За да опростим израз, пробваме първо да опростим двата подизраза и pattern match-ваме резултатите наведнъж :)
simplify :: Expr -> Expr
simplify (Const c) = Const c -- няма накъде
simplify Var = Var
simplify (Plus e1 e2) = case (simplify e1, simplify e2)
                        of (Const c1, Const c2) -> Const (c1+c2)
                           (e1', Const 0) -> e1'
                           (Const 0, e2') -> e2'
                           (e1', e2') -> Plus e1' e2' -- в общия случай не сме опростили достатъчно подизразите, оставаме с + в корена
simplify (Mult e1 e2) = case (simplify e1, simplify e2)
                        of (Const c1, Const c2) -> Const (c1*c2)
                           (_, Const 0) -> Const 0
                           (Const 0, _) -> Const 0
                           (e1', Const 1) -> e1' -- повече частни случаи
                           (Const 1, e2') -> e2'
                           (e1', e2') -> Mult e1' e2'
-- и т.н. за другите операции...

-- Сега simplify $ derive e == Const 2.0 :)
