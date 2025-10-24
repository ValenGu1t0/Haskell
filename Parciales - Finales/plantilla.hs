
-- RECURSIÓN

-- 1> Definir recursivamente sin usar funciones predefinidas

-- a) suma, que suma todos los elementos de una lista de numeros


-- b) alguno, que devuelve True si algun elemento de una lista de valores booleanos es True, y False en caso contrario


-- c) todos, que devuelve True si todos los elementos de una lista de valores booleanos son True, y False en caso contrario


-- e) restos, que calcula la lista de los restos de la division de los elementos de una lista de numeros dada por otro numero dado


-- f) cuadrados, que dada una lista de numeros, devuelva la lista de sus cuadrados


-- g) longitudes, que dada una lista de listas, devuelve la lista de sus longitudes


-- h) orden, que dada una lista de pares de numeros, devuelve la lista de aquellos pares en los que la primera componente es menor que el triple de la segunda


-- i) pares, que dada una lista de enteros, devuelve la lista de los elementos pares


-- j) letras, que dada una lista de caracteres, devuelve la lista de aquellos que son letras (minusculas o mayusculas)


--k) masDe, que dada una lista de listas xss y un numero n, devuelve la lista de aquellas listas de xss con longitud mayor que n


{- ------------------------------------------------------------------------------------------------------------------------ -}


-- 2> Redefinir las funciones del ejercicio anterior usando foldr, map y filter 


-- a) 'suma', que suma todos los elementos de una lista de números


-- b) 'alguno', que devuelve True si algún elemento de una lista de valores booleanos es True, y False en caso contrario


-- c) 'todos', que devuelve True si todos los elementos de una lista de valores booleanos son True, y False en caso contrario


-- e) 'restos', que calcula la lista de los restos de la división de los elementos de una lista de números dada por otro número dado


-- f) 'cuadrados', que dada una lista de números, devuelva la lista de sus cuadrados


-- g) 'longitudes', que dada una lista de listas, devuelve la lista de sus longitudes            -- LISTA DE LISTA = (xs:xss)


-- h) 'orden', que dada una lista de pares de números, devuelve la lista de aquellos pares en los que la primera componente es menor que el triple de la segunda


-- i) 'pares', que dada una lista de enteros, devuelve la lista de los elementos pares


-- j) 'letras', que dada una lista de caracteres, devuelve la lista de aquellos que son letras (minúsculas o mayúsculas)


-- k) 'masDe', que dada una lista de listas 'xss' y un número 'n', devuelve la lista de aquellas listas de 'xss' con longitud mayor que 'n'



{- ------------------------------------------------------------------------------------------------------------------------ -}


-- LISTAS POR COMPRENSIÓN 


{- 3> El producto escalar de dos listas de enteros de igual longitud es la suma de los productos de los elementos sucesivos 
(misma posicion) de ambas listas. Usando listas por comprension defina una funcion scalarproduct que devuelva el producto 
escalar de dos listas. Sugerencia: Usar las funciones zip y sum.
- zip [1,2,3] [4,5,6] = [(1,4),(2,5),(3,6)]
- sum [1,2,3] = 6 
-}


{- ------------------------------------------------------------------------------------------------------------------------ -}


-- 4> Definir las siguientes funciones usando listas por comprension: 

-- a) divisors, que dado un entero positivo x devuelve la lista de los divisores de x (y la lista vacia si el entero no es positivo).


-- b) matches, que dados un entero x y una lista de enteros descarta de la lista los elementos distintos a x.


-- c) unique, que dada una lista xs de enteros, devuelve la lista con los elementos no repetidos de xs.


--  d) cuadrupla, que dados cuatro enteros a, b, c y d tales que | 0 < a, b, c, d <= 100 | devuelve las cuadruplas (a, b, c, d) que cumplen a^2 + b^2 = c^2 + d^2.



{- ------------------------------------------------------ PRACTICA 1 ------------------------------------------------------ -}

{-  1> Definir las siguientes funciones en forma recursiva: -}

-- a) borrarUltimo que dada una lista borra el ultimo elemento de la lista. No utilizar reverse, ni tail. (es init)


-- b) collect :: [(k v)] toma un lista de pares (clave, valor) y asocia cada clave unica con todos los valores con los que estaba apareada originalmente.


-- c) serie que se comporta de la siguiente manera: serie [123] = [[] [1] [12] [123]] Dar su tipo mas general. (inits)


{- d) paresIguales :: Int -> Int -> Int -> Int -> Bool | toma 4 numeros enteros y retorna True si de 
dos en dos son iguales (en cualquier orden), en los demas casos retorna False. Por ejemplo:
paresIguales 3 1 1 2 = False 
paresIguales 3 1 3 1 = True 
paresIguales 3 3 1 1 = True
paresIguales 3 1 1 3 = True 
-}


-- e) isosceles :: Int -> Int -> Int -> Bool que dadas la longitud de los lados de un triangulo nos dice si es un triangulo isosceles.


{- f) ror que dada una lista xs y un entero n, tal que n <= lenght xs, rota los primeros n elementos de xs a la derecha: 
ror 3 [12345] = [45123]. Definir una version recursiva de ror, sin usar drop, take ni tail. -}


{- g) upto :: Int -> Int -> [Int] que dado dos numeros enteros n y m devuelve la lista [n, n + 1, n + 2, m] en 
caso que n <= m y la lista [] en otro caso. No usar listas por comprension. -}


{- h) eco que devuelve la cadena obtenida a partir de la cadena xs repitiendo cada elemento tantas veces 
como indica su posicion. No usar listas por comprension. Por ejemplo: eco "hola" = "hoolllaaaa" -}


{- ------------------------------------------------------------------------------------------------------------------------ -}


{-  2> Definir usando listas por comprension las funciones: -}

{- a) cambios :: [a] -> [Int], que dada una lista, devuelve la lista de los indices en que la lista cambia. 
Es decir, dada la lista s retorna la lista con los i tal que si /= si+1 cambios [1, 1, 1, 3, 3, 1, 1] = [24] -}


{- b) oblongoNumber :: [Int] que genera la lista de los numeros oblongos. Un numero es oblongo si es el 
producto de dos naturales consecutivos. Por ejemplo, los numeros [2, 6, 12, 20, ...] -}


{- c) abundantes :: [Integer], que es la lista de todos los numeros abundantes. Un numero natural n se 
denomina abundante si es menor que la suma de sus divisores propios. 
Por ejemplo, 12 y 30 son abundantes pero 5 y 28 no lo son. Por ejemplo abundates = [12, 18, 20, 24, 30, 36, ... ] -}


{-  d) euler :: Int -> Int tal que euler n es la suma de todos los multiplos de 3 o 5 menores que n.
Por ejemplo, euler 10 = 23. Puedes usar sin de nir la funcion sum que suma los elementos de una lista. -}


{- ------------------------------------------------------------------------------------------------------------------------ -}


{-  3> Definir las siguientes funciones usando foldr: -}

{- a) map' :: (a -> b) -> [a] -> [b], que dada una funcion y una lista, aplica la funcion a cada elemento de la lista -}


{- b) filter' :: (a -> Bool) -> [a] -> [a], que dado un predicado y una lista xs, devuelve una 
lista con los elementos de xs que satisfacen el predicado. -}


{- c) unzip::[(a, b)] -> ([a], [b]), que dada una lista de tuplas xs retorna una tupla de listas donde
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


{- ------------------------------------------------------ PRACTICA 2 ------------------------------------------------------ -}


{- ---------------------------------- Tipos de Datos --------------------------------- -}


{- 1. Definir el tipo de datos Direction cuyos valores describan los puntos cardinales. Definir la
funcion move que dado un punto en el plano (representado como un par de enteros) y una direccion
devuelva el punto que se obtiene el desplazarse una unidad en dicha direccion. -}


{-  2.

a) Definir las operaciones de suma y producto modulo 2 para el tipo: data DigBin = Cero Uno

b) Definir las operaciones de suma binaria, producto por dos, cociente y resto de la division por dos para el tipo:

type NumBin = [Digbin]

donde convenimos que el primer elemento de las lista de digitos es el digito menos significativo del numero representado.

c) Redefinir las funciones del item anterior, observando una convencion opuesta.

d) Definir funciones que multipliquen numeros binarios de acuerdo a las dos convenciones. 
 
-}


{- 
3. El modelo de color RGB es un modelo aditivo que tiene al rojo, verde y azul como colores
primarios. Cualquier otro color se expresa en terminos de las proporciones de estos tres colores que
es necesario combinar en forma aditiva para obtenerlo. Dichas proporciones caracterizan a cada
color de manera biunvoca, por lo que usualmente se utilizan estos valores como representacion de un color.
Definir un tipo Color en este modelo y una funcion mezclar que permita obtener el promedio
componente a componente entre dos colores. 
-}




{- 4. Consideremos un editor de lineas simple. Supongamos que una Lnea es una secuencia de
caracteres (c1, c2, ..., cn) junto con una posicion p, siendo 0 <= p <= n, llamada cursor (consideraremos
al cursor a la izquierda de un caracter que sera borrado o insertado, es decir como el cursor de la
mayora de los editores). Se requieren las siguientes operaciones sobre lineas:

vacia :: Linea
moverIzq :: Linea -> Linea
moverDer :: Linea -> Linea
moverIni :: Linea -> Linea
moverFin :: Linea -> Linea
insertar :: Char -> Linea -> Linea
borrar :: Linea -> Linea 

La descripcion informal es la siguiente: (1) la constante vacia denota la linea vacia, (2) la 
operacion moverIzq mueve el cursor una posicion a la izquierda (siempre que ello sea posible), 
(3) analogamente para moverDer, (4) moverIni mueve el cursor al comienzo de la linea, (5) moverFin
mueve el cursor al final de la linea, (6) la operacion borrar elimina el caracterer que se encuentra
a la izquierda del cursor, (7) insertar agrega un caracter en el lugar donde se encontraba el cursor
y lo mueve una posicion a la derecha. Definir un tipo de datos Linea e implementar las operaciones dadas. -}



