module P0 where -- import P0 en otro archivo

{- 
:q quit / :r reload / ghci archivo.hs
Negativos (-6) 
x `mod` y (inline)
&& || not
Lambda \x
^ -> Int
** -> Float, Double
listas en notación de rango -> ['a'..'z'] -> genera abecedario
-}

{- ---------------------------------- Funciones Básicas ---------------------------------- -}

{-  1. Definir las siguientes funciones y determinar su tipo -}

-- a) five, que dado cualquier valor, devuelve 5
-- a -> polimorfico / para pasar un char, va entre comillas 'n' / para un string va "afsa"
five :: a -> Int
five _ = 5

-- b) apply, que toma una funcion y un valor, y devuelve el resultado de aplicar la funcion al valor dado
apply :: (a -> b) -> a -> b
apply f x = f x                 -- apply five 'c'  -->  5   / aplica una f a un valor

-- c) id, la funcion identidad
identity :: a -> a
identity x = x

-- d) first, que toma un par ordenado, y devuelve su primera componente
first' :: (a, b) -> a
first' (x, y) = x

-- e) derive, que aproxima la derivada de una funcion dada en un punto dado
derive :: (Float -> Float) -> Float -> Float -> Float
derive f x h = (f (x + h) - f x) / h

-- f) sign, la funcion signo
sign' :: Int -> Int 
sign' x = if x > 0 then 1 else 
          if x < 0 then -1 else 0

-- g) abs, la funcion valor absoluto (usando sign y sin usarla)
abs' :: Int -> Int
abs' x | x > 0 = x
       | otherwise = -x         -- -x transforma los negativos a positivos

-- Si queremos aplicar una funcion ya conocida, no hace falta indicarlo en el tipado
abs'' :: Int -> Int
abs'' x | sign' x == 1 = x
        | sign' x == -1 = -x
        | otherwise = 0

--  h) pot, que toma un entero y un numero, y devuelve el resultado de elevar el segundo a la potencia dada por el primero
pot :: Float -> Float -> Float
pot x y = (y ** x)

-- i) xor, el operador de disyuncion exclusiva
xor :: Bool -> Bool -> Bool
xor x y | x == y = True
        | otherwise = False

-- j) max3, que toma tres numeros enteros y devuelve el maximo entre ellos
max3 :: Int -> Int -> Int -> Int
max3 x y z | x > y && x > z = x
           | y > x && y > z = y 
           | z > x && z > y = z

-- k) swap, que toma un par y devuelve el par con sus componentes invertidas
swap :: (a, b) -> (b, a)
swap (x, y) = (y, x)


{- ------------------------------------------------------------------- -}


{- 2. Dar al menos dos ejemplos de funciones que tengan cada uno de los siguientes tipos: -}

dobla :: Int -> Int
dobla x = x * 2

-- a) (Int -> Int) -> Int
fun1 :: (Int -> Int) -> Int     -- toma una fun como parametro, que a su vez toma un Int y devuelve un Int
fun1 f = f 5                    -- fun1 dobla = 10

-- b) Int -> (Int -> Int)
fun2 :: Int -> (Int -> Int)
fun2 n = \x -> x + n

-- c) (Int -> Int) -> (Int -> Int)
fun3 :: (Int -> Int) -> (Int -> Int)
fun3 f = \x -> f (f x)

-- d) Int -> Bool
fun4 :: Int -> Bool
fun4 x = if x `mod` 2 == 0 then True else False
       
-- e) Bool -> (Bool -> Bool)
fun5 :: Bool -> (Bool -> Bool)
fun5 b = \x -> b && x 

-- f) (Int, Char) -> Bool
fun6 :: (Int, Char) -> Bool
fun6 (n, c) = n > 0 && c == 'a'

-- g) (Int, Int) -> Int
fun7 :: (Int, Int) -> Int
fun7 (x, y) = if x > 0 && y > 0 then 90 else 270

-- h) Int -> (Int, Int)
fun8 :: Int -> (Int, Int)
fun8 x = (x, -x)


-- i) a -> Bool
fun9 :: a -> Bool
fun9 _ = True

-- j) a -> a
fun10 :: a -> a
fun10 x = x


{- ------------------------------------------------------------------- -}


{-  3. Reescribir cada una de las siguientes definiciones sin usar let, where o if -}

--  a) f x = let (y, z) = (x, x) in y

-- b) greater (x, y) = if x > y then True else False
greater :: (Int, Int) -> Bool
greater (x, y) = x > y          -- Como x > y ya es una expresion booleana, devuelve True o False directamente

-- c) f (x, y) = let z = x + y in g (z, y) where g (a, b) = a b


{- ---------------------------------- Recursividad ---------------------------------- -}


{-  6. Sin usar funciones predefinidas, defina recursivamente las siguientes funciones y determine su tipo mas general: -}

-- a) suma, que suma todos los elementos de una lista de numeros
suma :: Num a => [a] -> a 
suma [] = 0
suma (x:xs) = x + suma xs 


-- b) alguno, que devuelve True si algun elemento de una lista de valores booleanos es True, y False en caso contrario
alguno :: [Bool] -> Bool 
alguno [] = False 
alguno (x:xs) = x || alguno xs 


-- c) todos, que devuelve True si todos los elementos de una lista de valores booleanos son True, y False en caso contrario
todos :: [Bool] -> Bool 
todos [] = True  
todos (x:xs) = x && todos xs 


-- e) restos, que calcula la lista de los restos de la division de los elementos de una lista de numeros dada por otro numero dado
restos :: Integral a => [a] -> a -> [a]
restos [] _ = []
restos (x:xs) n = x `mod` n : restos xs n


-- f) cuadrados, que dada una lista de numeros, devuelva la lista de sus cuadrados
cuadrados :: Num a => [a] -> [a]
cuadrados [] = []
cuadrados (x:xs) = x^2 : cuadrados xs 


-- g) longitudes, que dada una lista de listas, devuelve la lista de sus longitudes
longitudes :: [[a]] -> [Int]
longitudes [] = []
longitudes (x:xs) = length' x : longitudes xs 

length' :: [a] -> Int 
length' [] = 0
length' (_:xs) = 1 + length' xs


-- h) orden, que dada una lista de pares de numeros, devuelve la lista de aquellos pares en los que la primera componente es menor que el triple de la segunda
orden :: [(Int, Int)] -> [(Int, Int)]
orden [] = []
orden ((x, y):xs) = if (x < y*3) then (x, y) : orden xs else orden xs 


-- i) pares, que dada una lista de enteros, devuelve la lista de los elementos pares
pares :: Integral a => [a] -> [a]
pares [] = []
pares (x:xs) = if x `mod` 2 == 0 then x : pares xs else pares xs 


-- j) letras, que dada una lista de caracteres, devuelve la lista de aquellos que son letras (minusculas o mayusculas)
letras :: [Char] -> [Char]
letras [] = []
letras (x:xs) = if x `elem` ['a' .. 'z'] || x `elem` ['A' .. 'Z'] then x : letras xs else letras xs 


--k) masDe, que dada una lista de listas xss y un numero n, devuelve la lista de aquellas listas de xss con longitud mayor que n
masDe :: [[a]] -> Int -> [[a]]
masDe [] _ = []
masDe (x:xs) n = if length x > n then x : masDe xs n else masDe xs n


{- ------------------------------------------------------------------- -}


-- 6.1. Redefinir las funciones del ejercicio anterior usando foldr, map y filter 

-- map y filter toman una lista y devuelven una lista
map' :: (a -> b) -> [a] -> [b]
map' _ [] = []
map' f (x:xs) = f x : map' f xs 

map'' :: (a -> b) -> [a] -> [b]
map'' _ [] = []
map'' f xs = foldl (\acc x -> acc ++ [f x]) [] xs

filter' :: (a -> Bool) -> [a] -> [a]
filter' _ [] = []
filter' f (x:xs) = if f x == True then x : filter' f xs else filter' f xs 


-- a) 'suma', que suma todos los elementos de una lista de números

-- foldl pliega la lista empezando por la izquierda. foldl toma una funcion binaria y una lista, donde:
-- La funcion binaria toma un acumulador y un valor (la head de la lista) - por eso binaria
-- Y la lista es la que le pasemos
suma' :: Num a => [a] -> a
suma' [] = 0
suma' xs = foldl (\acc x -> acc + x) 0 xs 

-- foldr pliega la lista empezando por la derecha, osea final de la lista. Toma una funcion binaria tambien, donde:
-- Empieza a tomar elementos por la derecha, hasta llegar al inicio y suma todo lo que haya en medio 
suma'' :: Num a => [a] -> a
suma'' [] = 0
suma'' xs = foldr (\x acc -> x + acc) 0 xs


-- b) 'alguno', que devuelve True si algún elemento de una lista de valores booleanos es True, y False en caso contrario
alguno' :: [Bool] -> Bool 
alguno' [] = False 
alguno' xs = foldl (\acc x -> acc || x) False xs        -- el valor inicial es False, y va haciendo el or logico con cada elem

alguno'' :: [Bool] -> Bool
alguno'' [] = False 
alguno'' xs = foldr (\x acc -> x || acc) False xs 


-- c) 'todos', que devuelve True si todos los elementos de una lista de valores booleanos son True, y False en caso contrario
todos' :: [Bool] -> Bool
todos' [] = True 
todos' xs = foldl (\acc x -> acc && x) True xs 

todos'' :: [Bool] -> Bool
todos'' [] = True
todos'' xs = foldr (\x acc -> x && acc) True xs


-- e) 'restos', que calcula la lista de los restos de la división de los elementos de una lista de números dada por otro número dado
-- map toma una funcion y una lista y aplica esa funcion a cada elemento de la lista, devolviendo una nueva lista
restos' :: Integral a => [a] -> a -> [a] 
restos' [] _ = []
restos' (x:xs) n = map (\x -> x `mod` n) (x:xs)


-- f) 'cuadrados', que dada una lista de números, devuelva la lista de sus cuadrados
cuadrados' :: Integral a => [a] -> [a]
cuadrados' [] = []
cuadrados' (x:xs) = map (\x -> x ^ 2) (x:xs)


-- g) 'longitudes', que dada una lista de listas, devuelve la lista de sus longitudes          
longitudes' :: [[a]] -> [Int]
longitudes' [] = []
longitudes' xss = map length' xss 


-- h) 'orden', que dada una lista de pares de números, devuelve la lista de aquellos pares en los que la primera componente es menor que el triple de la segunda
orden' :: [(Int, Int)] -> [(Int, Int)]
orden' xs = filter (\(x, y) -> x < y*3) xs 


-- i) 'pares', que dada una lista de enteros, devuelve la lista de los elementos pares
pares' :: Integral a => [a] -> [a]
pares' xs = filter (\x -> x `mod` 2 == 0) xs 


-- j) 'letras', que dada una lista de caracteres, devuelve la lista de aquellos que son letras (minúsculas o mayúsculas)
letras' :: [Char] -> [Char]
letras' xs = filter (\x -> x `elem` ['a'..'z'] || x `elem` ['A'..'Z'] ) xs 


-- elem' 
elem' :: Eq a => a -> [a] -> Bool
elem' x xs = foldl (\acc elem -> acc || (elem == x)) False xs


-- k) 'masDe', que dada una lista de listas 'xss' y un número 'n', devuelve la lista de aquellas listas de 'xss' con longitud mayor que 'n'
masDe' :: [[a]] -> Int -> [[a]]
masDe' [] _ = []
masDe' xss n = filter (\xs -> length xs > n) xss



{- ---------------------------------- Listas por comprensión ---------------------------------- -}


{- 7. El producto escalar de dos listas de enteros de igual longitud es la suma de los productos de los elementos sucesivos 
(misma posicion) de ambas listas. Usando listas por comprension defina una funcion scalarproduct que devuelva el producto 
escalar de dos listas. Sugerencia: Usar las funciones zip y sum.

- zip [1,2,3] [4,5,6] = [(1,4),(2,5),(3,6)]
- sum [1,2,3] = 6 -}

scalarproduct :: [Int] -> [Int] -> Int
scalarproduct [] (y:ys) = 0
scalarproduct (x:xs) [] = 0
scalarproduct (x:xs) (y:ys) = sum [ (x * y) | (x, y) <- zip (x:xs) (y:ys) ]


{- ------------------------------------------------------------------- -}


{-  8. Definir las siguientes funciones usando listas por comprension: -}

-- a) divisors, que dado un entero positivo x devuelve la lista de los divisores de x (y la lista vacia si el entero no es positivo).
divisors :: Int -> [Int]
divisors x = [ y | y <- [1..x], x `mod` y == 0 ]

-- b) matches, que dados un entero x y una lista de enteros descarta de la lista los elementos distintos a x.
matches :: Int -> [Int] -> [Int]
matches x (y:ys) = [ z | z <- (y:ys), z == x ]

-- c) unique, que dada una lista xs de enteros, devuelve la lista con los elementos no repetidos de xs.
unique :: (Eq a) => [a] -> [a]
unique xs = [ x | x <- xs, count x xs == 1 ]
  where count y ys = length [z | z <- ys, z == y]

{- Generamos una lista con x y la lista parametro filtrando con el predicado count
Donde count es una funcion que toma un valor y una lista y compara si es igual a 1
Count va a generar una lista por cada valor distinto de la lista original y va a sumar en ella cada valor que se repita.
Si el length final de cada lista para cada valor es == 1, la incluye; si no, la deja afuera. -}

--  d) cuadrupla, que dados cuatro enteros a, b, c y d tales que | 0 < a, b, c, d <= 100 | devuelve las cuadruplas (a, b, c, d) que cumplen a^2 + b^2 = c^2 + d^2.
-- LAS -> PLURAL -> Osea una lista de -> en este caso tuplas 
cuadrupla :: [(Int, Int, Int, Int)]
cuadrupla = [(x, y, z, k) | x <- [1..100], y <- [1..100], z <- [1..100], k <- [1..100], x^2 + y^2 == z^2 + k^2]


{- ---------------------------------- Tipos de Datos --------------------------------- -}


{- 9. Definir el tipo de datos Direction cuyos valores describan los puntos cardinales. Definir la
funcion move que dado un punto en el plano (representado como un par de enteros) y una direccion
devuelva el punto que se obtiene el desplazarse una unidad en dicha direccion. -}

data Cardinal = Norte | Este | Sur | Oeste deriving (Show)

type Punto = (Int, Int) 

move :: Punto -> Cardinal -> Punto
move (x, y) Norte = (x, y + 1)
move (x, y) Este = (x + 1, y)
move (x, y) Sur = (x, y - 1)
move (x, y) Oeste = (x - 1, y)



-- 10.

{- a) Definir las operaciones de suma y producto modulo 2 para el tipo: 

data DigBin = Cero | Uno -}


{- 
data DigBin = Cero | Uno 

sumaMod2 :: DigBin -> DigBin -> DigBin

productoMod2 :: DigBin -> DigBin -> DigBin
-}


{- b) Definir las operaciones de suma binaria, producto por dos, cociente y resto de la division por dos para el tipo:

type NumBin = [Digbin]

donde convenimos que el primer elemento de las lista de digitos es el digito menos significativo del numero representado.
 -}

{- c) Redefinir las funciones del item anterior, observando una convencion opuesta.
 -}
{- 
d) Definir funciones que multipliquen numeros binarios de acuerdo a las dos convenciones. 
  -}






