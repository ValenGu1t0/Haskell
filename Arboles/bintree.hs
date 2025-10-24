

{- ARBOLES BINARIOS -}


{- Definimos un tipo de dato Binary Tree = binTree

Un arbol binario es un arbol que puede tener maximo dos hijos
El valor a insertar se evalua si es mas pequeño que el nodo; si lo es, se inserta a la izquierda. Si es mayor, derecha.
El mismo tiene dos constructores: Leaf y Nodo
Leaf son los ultimos nodos (no tienen hijos)
Nodo son las ramas del medio, que tienen padre e hijos
La raiz es el valor principal del arbol y con el que se comparan los datos a insertar
-}

-- Un nodo se ramifica a la izquierda y a la derecha, creando un nuevo subarbol en cada nivel
data BinTree a = Hoja | Nodo (BinTree a) a (BinTree a) deriving (Show)


-- Para insertar un valor en un BST
insert :: Ord a => a -> BinTree a -> BinTree a 
insert x Hoja = Nodo Hoja x Hoja                                    -- si el arbol esta vacío, x será la raiz del arbol principal
insert x (Nodo l a r) | x <= a = Nodo (insert x l) a r              -- si x es menor que el nodo, va al arbol de la izquierda l
                      | otherwise = Nodo l a (insert x r)           -- si x es mayor que el nodo, va al arbol de la derecha r

{- 

El primer numero x va a convertirse en un nodo raiz

   Arbol Inicial:

       Hoja (x)
       /    \
    Empty   Empty


Toma un numero, que lo convierte en un nodo y los proximos serán hojas


  Arbol con un Nodo:

        Nodo
       /    \
Hoja < Nd    Hoja > Nd

-}


{- Para eliminar un valor de un BST -}

-- En caso que no haya elementos, o que se siga la busqueda..
delete :: Ord a => a -> BinTree a -> BinTree a
delete _ Hoja = Hoja                                    -- quiere decir que no lo encontramos
delete x (Nodo l a r) | x < a = Nodo (delete x l) a r   -- si el valor a eliminar es menor que a, vamos por left
delete x (Nodo l a r) | x > a = Nodo l a (delete x r)   -- si es mayor, por right


-- Ahora, en caso de que se encuentre el elemento a eliminar, existen 3 posibilidades:

-- Que el nodo a eliminar no tenga subarboles, osea solo hojas, por lo que es eliminable sin problemas
delete x (Nodo Hoja a Hoja) | x == a = Hoja     -- al convertirlo en hoja, se elimina


-- Que el nodo a eliminar tiene un solo subarbol con datos, los cuales deberan ser reinsertados en el nodo padre
delete x (Nodo Hoja a r) | x == a = r   -- devolvemos la rama que colgaba del nodo eliminado
delete x (Nodo l a Hoja) | x == a = l 


-- Que el nodo a eliminar tiene dos subarboles con datos que dependen de el - se debe encontrar un elemento para reemplazarlo
delete x (Nodo l a r) | x == a = let y = minTree r 
                                 in Nodo l y (delete y r)




{- Para comprobar si hay un elemento en un BST -}
member :: Ord a => a -> BinTree a -> Bool
member x Hoja = False                           -- si no hay elementos
member x (Nodo l a r) | x == a = True
                      | x < a = member x l 
                      | x > a = member x r 


{- Para obtener el valor mínimo en un BST -> siendo a el arbol -}
minTree :: BinTree a -> a
minTree (Nodo Hoja a r) = a             -- el arbol no tiene elementos a la izquierda debido a la hoja 
minTree (Nodo l a r) = minTree l        -- el min de un BST siempre estará a la izquierda y al final


{- Para obtener el valor máximo en un BST -}
maxTree :: BinTree a -> a
maxTree (Nodo l a Hoja) = a 
maxTree (Nodo l a r) = maxTree r 



{- DATOS ADICIONALES

  - El tiempo de ejecucion de las operaciones depende de la altura del arbol
  - Los BST pueden resultar en una lista si los datos son insertados en orden
  - En caso de convertirse en una lista, igualmente no tendra mejor rendimiento que el arbol original
  - Existen implementaciones de BST que nos aseguran que arboles bajos o balanceados como AVL y RBT (Red Black Tree)

-}
