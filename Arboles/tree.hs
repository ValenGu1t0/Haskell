

{- ARBOLES -}


{- Vamos a declarar el nuevo tipo Tree, el cual toma un valor cualquiera a y crea un arbol de este tipo
Podemos suponer que a podria ser un Int, un Char, etc.

Un Tree puede tener dos estados: o vacío, lo cual el primer valor se convertirá en la RAIZ,
o puede contener un elemento, por lo que debemos evaluar donde insertar el proximo elemento.

En la siguiente definicion, vemos que un Tree puede estar vacio, o que si ya posee un nodo,
tiene dos constructores -> Un arbol a la izquierda (<) y la derecha (>). 
-}

data Tree a = EmptyTree | Node a (Tree a) (Tree a) deriving (Show, Read, Eq)


{- La siguiente funcion crea un árbol que contenga un elemento y dos sub-árboles vacios -}
singleton :: a -> Tree a
singleton x = Node x EmptyTree EmptyTree


{- Esta funcion inserta un nuevo nodo de forma recursiva en el lado indicado comparando el valor con cada sub-arbol -}
treeInsert :: (Ord a) => a -> Tree a -> Tree a
treeInsert x EmptyTree = singleton x            -- caso base que corta la recursion 
treeInsert x (Node a left right)
    | x == a = Node x left right                -- si el elem == raiz, devolvemos el arbol como estaba 
    | x < a  = Node a (treeInsert x left) right
    | x > a  = Node a left (treeInsert x right)


{- La siguiente funcion recorre el arbol de manera recursiva para evaluar si existe el valor x en el arbol  -}
treeElem :: (Ord a) => a -> Tree a -> Bool
treeElem x EmptyTree = False
treeElem x (Node a left right)
    | x == a = True
    | x < a  = treeElem x left
    | x > a  = treeElem x right

