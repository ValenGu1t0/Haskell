
{- Parcial 1 - Alg II - 25/04/2025 -}

{- 

1. Dar al menos dos ejemplos de los siguientes tipos de funciones

a) (Bool -> Bool) -> (Int -> Int)

b) Bool -> (Int -> Bool)


2. Dar el tipo de las siguientes funciones

clima1 x y z = if z y then x + y else x

clima2 x y f = if y x then head x else tail f


3. splitCond toma un predicado (condicion) y una lista y retorna una tupla de listas donde la primer componente tiene los elementos que cumplen con el predicado y en la segunda los que no. 
Ej: splitCond even [1..10] = ([2, 4, 6, 8, 10], [1, 3, 5, 7, 9]).

Definir splitCond:

a) recursivamente, sin usar funciones predefinidas y sin usar foldr

b) usando foldr, dando la funcion asociada al foldr como una funcion anonima

c) usando listas por comprension, sin usar funciones predefinidas, salvo operadores lógicos


4. Un gestor de proyectos asigna a cada tarea un identificador y un peso. Mientras mayor peso, mas importante es la tarea, y se debe realizar primero. Para implementar el gestor se te pide que:

a) Completar la definicion de tipo:

< completar > < completar > = Int
< completar > ID = String
< completar > Tarea = (ID, Peso)
data Gestor = Vacio | GS < completar > Tarea < completar > 


b) ??? 



5. Para el tipo leftist heaps:

a) Que es una espina en un arbol? Que es el rango de una leftist Heaps?


b) Invariante de Heaps y leftist Heaps


c) Consecuencias que tienen el/los invariantes de Leftist Heaps


 -}

