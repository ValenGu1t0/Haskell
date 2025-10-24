
{- Practica 2 -}


{- 
1. El modelo de color RGB es un modelo aditivo que tiene al rojo, verde y azul como colores
primarios. Cualquier otro color se expresa en terminos de las proporciones de estos tres colores que
es necesario combinar en forma aditiva para obtenerlo. Dichas proporciones caracterizan a cada
color de manera biunvoca, por lo que usualmente se utilizan estos valores como representacion de un color.
Definir un tipo Color en este modelo y una funcion mezclar que permita obtener el promedio
componente a componente entre dos colores. 
-}

-- > data Nombre = Constructor { Parametro :: Tipo } -- Show para el print
data Color = Color { r :: Int, g :: Int, b :: Int } deriving (Show)
-- data Color = Color Int Int Int

red :: Color
red = Color { r = 255, g = 0, b = 0 }

green :: Color
green = Color { r = 0, g = 255, b = 0 }

blue :: Color
blue = Color { r = 0, g = 0, b = 255 }

white :: Color
white = Color { r = 255, g = 255, b = 255 }

black :: Color
black = Color { r = 0, g = 0, b = 0 }

mezclar :: Color -> Color -> Color
mezclar c1 c2 = Color { r = (r c1 + r c2) `div` 2, g = (g c1 + g c2) `div` 2, b = (b c1 + b c2) `div` 2 }

-- mezclar red green 
-- mezclar green (Color { r = 23, g = 31, b = 43 })



{-  
2. Consideremos un editor de lineas simple. Supongamos que una Lnea es una secuencia de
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
y lo mueve una posicion a la derecha. Definir un tipo de datos Linea e implementar las operaciones dadas.
-}

type Cursor = Int                      -- la posicion del cursor del IDE
type Linea = (String, Cursor)          -- Una linea tiene una lista de caracteres y una posicion de cursor


vacia :: Linea                         -- es una constante 
vacia = ("", 0)


moverIzq :: Linea -> Linea
moverIzq (xs, 0) = (xs, 0)             -- si estamos en inicio, es imposible moverse a la izquierda
moverIzq (xs, n) = (xs, n-1)           -- si estamos en el lugar n, la izquierda nos mueve al lugar n-1


moverDer :: Linea -> Linea
moverDer (xs, n) 
    | n < m = (xs, n+1)
    | otherwise = (xs, m)              -- marca un limite y no deja que el cursor se salga de ese limite 
    where m = length xs


moverIni :: Linea -> Linea  
moverIni (xs, n) = (xs, 0)             -- pone el cursor en el inicio sin importar donde estemos

moverFin :: Linea -> Linea
moverFin (xs, n) = (xs, m)             -- pone el cursor en el final, siendo este el length del string
    where m = length xs 


ins :: (Eq t1, Num t1) => t1 -> t2 -> [t2] -> [t2]
ins 0 c xs = c : xs                    -- si la pos es la inicial, simplemente lo agrega
ins n c (x:xs) = x : ins (n-1) c xs    -- si la posicion es n, construimos la cabeza a la cola con el char insertado en la pos n-1

insertar :: Char -> Linea -> Linea
insertar c (xs, n) = (ins n c xs, n + 1)

{- 
ghci> insertar 'H' ("ola", 0)
("Hola",1) 
-}


del :: Int -> String -> String
del 0 (_:xs) = xs
del n (x:xs) = x : del (n - 1) xs
del _ []     = []

borrar :: Linea -> Linea
borrar (xs, 0) = (xs, 0)                    -- nada para borrar si estamos al inicio
borrar (xs, n) = (del (n - 1) xs, n - 1)    -- borra el char a la izquierda y mueve el cursor

{- 
ghci> borrar ("Hola", 3)
("Hoa",2) 
-}


