
{- Parcial 1 - Alg II - ??/04/2024 -}


{- 1) Tipo [(Indice,Dato)] representa un mensaje
Type  Dato = <completar>
Type  Indice = <completar>
Type  Paquete =  <completar>
<completar>  Mensaje =  [Paquete]

a)  UltimPaq toma f y Mensaje xs devuelve Paquete correspondiente en el primer o último lugar en el orden del mensaje 
comp.  dependiendo que funcion f se utilice  

Ej:  ultimoPaq ascend [(3, Mundo),(1, Hola),(4, !), (2, “ ”)] = (4, “! ”)
            UltPaq f < completar >                                     =  < completar >
            UltPaq  f  (x : y :  xs)  |  f <completar >  <completar >  =  < completar >
                                      |  f otherwise < completar >     =  < completar >
            ascendente  < completar > < completar >                    =  < completar >


b) En orden Asc usando foldr y map, dado un mensaje retorna si los paquetes estan ordenados ascendentemente o no.
Ej: EnOrdenAsc xs = let as = map  < completar >  xs  (retorna Indice) 
                                ady = zip os (tail os)  (completar el comentario diciendo que hace)
                                in foldr < completar > True ady

c) Faltantes, solo con listas por comprensión, dado Mensaje  xs  ordenado ascendentemente devuelve [ Indice ] de los paquetes faltantes.  
Ej: Faltantes [(1,”Hola”), (3,”Mundo”), (6,”!”] = [2,4,5].  Puede usar concat

-}

-- Tipos
type Dato = String
type Indice = Int
type Paquete = (Indice, Dato)
type Mensaje = [Paquete]

-- a) ultPaq: obtiene el paquete con índice máximo o mínimo según la función dada
ultPaq :: (Indice -> Indice -> Bool) -> Mensaje -> Paquete
ultPaq f [x] = x
ultPaq f (x:y:xs)
    | f (fst x) (fst y) = ultPaq f (y:xs)
    | otherwise         = ultPaq f (x:xs)

-- Funciones auxiliares para ordenar
ascendente :: Indice -> Indice -> Bool
ascendente a b = a < b

descendente :: Indice -> Indice -> Bool
descendente a b = a > b

-- b) enOrdenAsc: verifica si los índices están ordenados ascendentemente
enOrdenAsc :: Mensaje -> Bool
enOrdenAsc xs =
  let is = map fst xs               -- extrae los índices
      ady = zip is (tail is)        -- genera pares adyacentes
  in foldr (\(a, b) acc -> a < b && acc) True ady

-- c) faltantes: devuelve los índices faltantes usando comprensión de listas
faltantes :: Mensaje -> [Indice]
faltantes xs = [i | i <- [1..maximum (map fst xs)], i `notElem` map fst xs]

-- Ejemplo de uso
mensajeEjemplo :: Mensaje
mensajeEjemplo = [(3, "Mundo"),(1, "Hola"),(4, "!"),(2, " ")]

-- Ejemplo faltantes
mensajeIncompleto :: Mensaje
mensajeIncompleto = [(1, "Hola"), (3, "Mundo"), (6, "!")]


{- 
*Main> ultPaq ascendente mensajeEjemplo
(4,"!")

*Main> ultPaq descendente mensajeEjemplo
(1,"Hola")

*Main> enOrdenAsc mensajeEjemplo
False

*Main> enOrdenAsc ([(1,"Hola"),(2," "), (3,"Mundo"),(4,"!")])
True

*Main> faltantes mensajeIncompleto
[2,4,5]
-}


--------------------------------------------------------------------------------------------------------

{- 2) Data BST a = E | N (BST a) a (BST a)

Type msnTree = BST (Indice, Dato)

a) Suponga que los paquetes llegan (1,“Hola”), (s,”1” ),(6,”!”), (3,”Mundo”) ,(2,” “) ,(4,” “). Escribir la representacion del mensaje en el tipo  msnTree.

b) Definir mensaje msnTree, retorna Info completa que resulta de pegar datos en los paquetes en orden. 
Ej: mensaje[(1,”Hola”),(3,”Mundo”),(2,” “)] = “Hola mundo”

-}

data BST a = E | N (BST a) a (BST a)
type Indice = Int
type Dato = String
type Paquete = (Indice, Dato)
type MsnTree = BST Paquete

{- a) Suponga que los paquetes llegan (1, “Hola”), (5, ”1” ), (6, ”!”), (3, ”Mundo”), (2, ” “), (4, ” “). 
Escribir la representacion del mensaje en el tipo msnTree. -}
{- 
msn :: msnTree
msn = N 
        E 
        (1, "Hola") 
        (N 
          (N 
            (N E (2, " ") E) 
            (3, "Mundo") 
            (N E (4, " ") E)
          ) 
          (5, "1") 
          (N E (6, "!") E)
        )
-}

-- b) Definir mensaje msnTree, retorna Info completa que resulta de pegar datos en los paquetes en orden. 
mensaje :: MsnTree -> String
mensaje E = ""
mensaje (N izq (_, d) der) = mensaje izq ++ d ++ mensaje der



--------------------------------------------------------------------------------------------------------


{- 3) Dar el tipo de ruda f g h = f(gh)(gh) -}

-- f :: b -> b -> c (porque f toma dos veces g h, que es de tipo b)

ruda :: (b -> b -> c) -> (a -> b) -> a -> c


--------------------------------------------------------------------------------------------------------


{- 4) Para el tipo leftist heaps:

a – Que es una espina en un arbol? Que es el rango de una leftist Heaps?


b – Invariante de Heaps y leftist Heaps


c – Consecuencias que tienen el/los invariantes de Leftist Heaps

-}


{- 

a) Espina en un árbol: En el contexto de los Leftist Heaps, una espina es la cadena de nodos que va desde 
la raíz del árbol hasta el nodo con el valor más pequeño en su subárbol izquierdo. En otras palabras, 
es el camino más corto (de menos longitud) que conecta la raíz con un nodo en el árbol.

a) Rango de un Leftist Heap: El rango (o rank) de un nodo en un Leftist Heap es la longitud del camino 
más corto que conecta ese nodo con una hoja en su subárbol izquierdo. En términos sencillos, el rango es 
la altura mínima que tiene que recorrer desde un nodo hasta una hoja en el subárbol izquierdo. Es un valor 
que ayuda a garantizar que el árbol esté "balanceado" y permite que las operaciones de inserción y eliminación 
de elementos se realicen eficientemente.

b) Invariante de Heaps: En un Heap (sea binario o cualquier otro tipo), el invariante es que, en todo momento, 
el valor de cada nodo debe ser mayor o igual (en el caso de un Max-Heap) o menor o igual (en el caso de un Min-Heap) 
que los valores de sus hijos. Es decir, el nodo raíz debe contener el valor más grande o más pequeño, dependiendo del tipo de heap.

b) Invariante de Leftist Heaps: El invariante de un Leftist Heap es más específico que el de un heap tradicional. 
Además de cumplir con el invariante básico de heap (que el valor del nodo raíz sea el más pequeño), el Leftist Heap 
tiene la propiedad adicional de que su subárbol izquierdo debe ser más "profundo" que su subárbol derecho, lo que 
ayuda a mantener el árbol equilibrado. Además, se asegura que el rango del subárbol izquierdo siempre sea mayor o 
igual que el rango del subárbol derecho.


c) Los invariantes de los Leftist Heaps tienen varias consecuencias importantes:

Equilibrio del árbol: El invariante de rango asegura que el árbol se mantenga balanceado. Esto mejora la eficiencia 
de las operaciones, ya que asegura que las operaciones de inserción y eliminación no tengan una complejidad más alta 
de lo necesario (es decir, las operaciones de extracción y inserción tienen una complejidad logarítmica).

Operaciones eficientes: Gracias al invariante de rango, las operaciones de inserción y fusión de árboles son más eficientes. 
Al garantizar que siempre haya más elementos en el subárbol izquierdo que en el derecho, el árbol mantiene un crecimiento 
logarítmico incluso en el peor de los casos.

Fusión de heaps: Uno de los puntos fuertes de los Leftist Heaps es que la fusión de dos heaps es muy eficiente. 
Esto se debe a que el invariante asegura que los árboles se fusionen de manera que el subárbol izquierdo de la raíz 
del heap resultante sea más profundo que el derecho.

Facilidad de implementación: Los invariantes de los Leftist Heaps permiten una implementación sencilla y 
eficiente de las operaciones de inserción y eliminación, lo que hace que este tipo de heap sea muy adecuado para 
implementaciones de estructuras de datos como colas de prioridad.


-}
