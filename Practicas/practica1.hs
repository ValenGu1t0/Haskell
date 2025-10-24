module P1 where

import Data.List (groupBy, nub)


{-  1. Definir las siguientes funciones en forma recursiva: -}

-- a) borrarUltimo que dada una lista borra el ultimo elemento de la lista. No utilizar reverse, ni tail. (es init)
borrarUltimo :: [a] -> [a]
borrarUltimo [] = []
borrarUltimo [x] = []
borrarUltimo xs = take (length xs - 1) xs

borrarUltimo' :: [a] -> [a]
borrarUltimo' [] = []
borrarUltimo' [x] = []  -- esta es la clave
borrarUltimo' (x:xs) = x : borrarUltimo' xs 
-- > [1,2,3,4,5] ---> 1 : 2 : 3 : 4 : [] -> [1,2,3,4]


-- b) collect :: [(k v)] toma un lista de pares (clave, valor) y asocia cada clave unica con todos los valores con los que estaba apareada originalmente.
collect :: Eq k => [(k, v)] -> [(k, [v])]
collect xs = map (\x -> (fst (head x), map snd x)) (groupBy (\x y -> fst x == fst y) xs)


-- c) serie que se comporta de la siguiente manera: serie [123] = [[] [1] [12] [123]] Dar su tipo mas general. (inits)
{- `init :: [a] -> [a]` | Toma una lista y devuelve toda la lista excepto su último elemento. (init [5,4,3,2,1] == [5,4,3,2]) -}
serie :: [a] -> [[a]]
serie [] = [[]]
serie xs = serie (init xs) ++ [xs]
{- -- > [1, 2, 3] ---> [1, 2] ++ [[1, 2, 3]] 
-> [1] ++ [[1, 2], [1, 2, 3]]  -> serie [] = [[]] ++ [[1], [1, 2], [1, 2, 3]]  -> [ [], [1], [1, 2], [1, 2, 3] ] -}


{- d) paresIguales :: Int -> Int -> Int -> Int -> Bool | toma 4 numeros enteros y retorna True si de 
dos en dos son iguales (en cualquier orden), en los demas casos retorna False. Por ejemplo:
paresIguales 3 1 1 2 = False 
paresIguales 3 1 3 1 = True 
paresIguales 3 3 1 1 = True
paresIguales 3 1 1 3 = True 
-}
paresIguales :: Int -> Int -> Int -> Int -> Bool 
paresIguales a b c d = (a == b && c == d) || (a == c && b == d) || (a == d && b == c)


-- e) isosceles :: Int -> Int -> Int -> Bool que dadas la longitud de los lados de un triangulo nos dice si es un triangulo isosceles.
isosceles :: Int -> Int -> Int -> Bool
isosceles a b c = a == b || a == c || b == c

{- f) ror que dada una lista xs y un entero n, tal que n <= lenght xs, rota los primeros n elementos de xs a la derecha: 
ror 3 [12345] = [45123]. Definir una version recursiva de ror, sin usar drop, take ni tail. -}


{- g) upto :: Int -> Int -> [Int] que dado dos numeros enteros n y m devuelve la lista [n, n + 1, n + 2, m] en 
caso que n <= m y la lista [] en otro caso. No usar listas por comprension. -}


{- h) eco que devuelve la cadena obtenida a partir de la cadena xs repitiendo cada elemento tantas veces 
como indica su posicion. No usar listas por comprension. Por ejemplo: eco "hola" = "hoolllaaaa" -}



{- ------------------------------------------------------------------------------------------------------------ -}



{-  2. Definir usando listas por comprension las funciones: -}

-- a) cambios :: [a] -> [Int], que dada una lista, devuelve la lista de los indices en que la lista cambia. 
-- Es decir, dada la lista S retorna la lista con los i tal que Si /= Si+1 cambios [1, 1, 1, 3, 3, 1, 1] = [24]
cambios :: Eq a => [a] -> [Int]
cambios xs = [ i | (i, (a, b)) <- zip [0..] (zip xs (tail xs)), a /= b]


{- b) oblongoNumber :: [Int] que genera la lista de los numeros oblongos. Un numero es oblongo si es el 
producto de dos naturales consecutivos. Por ejemplo, los numeros [2, 6, 12, 20, ...] -}
oblongoNumber :: [Int]
oblongoNumber = [ x * (x+1) | x <- [1..100] ]


{- c) abundantes :: [Integer], que es la lista de todos los numeros abundantes. Un numero natural n se 
denomina abundante si es menor que la suma de sus divisores propios. 
Por ejemplo, 12 y 30 son abundantes pero 5 y 28 no lo son. Por ejemplo abundates = [12, 18, 20, 24, 30, 36, ... ] -}
abundantes :: [Integer]
abundantes = [ x | x <- [1..50], x < sum (divisoresPropios x) ]

divisoresPropios :: Integer -> [Integer]
divisoresPropios x = [ n | n <- [1..x-1], x `mod` n == 0 ]


{- e) euler :: Int -> Int tal que euler n es la suma de todos los multiplos de 3 o 5 menores que n.
Por ejemplo, euler 10 = 23. Puedes usar sin definir la funcion sum que suma los elementos de una lista. -}

euler :: Int -> Int


euler n = sum [ x | x <- [1..n],    , x < n ]


{- f) expandir :: [Int] -> [Int], que reemplace en una lista de numeros positivos cada numero n por n copias de si mismo:
Ejemplo: expandir [342] = [3, 3, 3, 4, 4, 4, 4, 2, 2] -}
expandir :: [Int] -> [Int]
expandir (x:xs) = concat [ replicate x x | x <- (x:xs) ] -- ++ expandir xs 





{-  5. Definir las siguientes funciones usando foldr: -}

{- a) map' :: (a -> b) -> [a] -> [b], que dada una funcion y una lista, aplica la funcion a cada elemento de la lista -}
map' :: (a -> b) -> [a] -> [b]
map' f xs = foldr (\x acc -> f x : acc) [] xs



{- b) filter' :: (a -> Bool) -> [a] -> [a], que dado un predicado y una lista xs, devuelve una 
lista con los elementos de xs que satisfacen el predicado. -}
filter' :: (a -> Bool) -> [a] -> [a]
filter' f xs = foldr (\x acc -> if f x then x : acc else acc ) [] xs




{- c) unzip :: [(a, b)] -> ([a], [b]), que dada una lista de tuplas xs retorna una tupla de listas donde
cada una corresponde a los primeros y segundos elementos de los pares respectivamente.
Ej. unzip [('a', 1), ('z', 7), ('h', 9)] = ("azh", [179]) -}



{- d) pair2List :: (a, [b]) -> [(a, b)], que dado un par formado por un valor x y una lista xs convierta
a la lista xs en una lista de pares, formada con los elementos de xs y x.
Ej. pair2List (x, [y1, y2, y3]) = [(x, y1) (x, y2) (x, y3)] -}



{- e) maxSec :: [(Int, Int)] -> (Int, Int), que dada una lista de pares de naturales que represente a
una lista de segmentos de la recta, calcule el segmento mas largo de la misma.
Ej.maxSec [(1, 2), (0, 7), (4, 6)] = (0, 7) -}

{- Puede definir una funcion auxiliar maxL :: (Int, Int) -> (Int, Int) -> (Int, Int), que dados dos
pares de naturales que representan a dos segmentos de la recta, devuelva el segmento cuya
longitud sea maxima.
Ej.maxL (1, 2) (0, 7) = (0, 7) -}

