

{- RED BLACK TREE -}


{- 
Un RBT es un tipo de BST donde la altura de las ramas no deben superarse en mas de un nivel.
Además, los nodos poseen color Rojo o Negro. Este se considere un arbol balanceado debido a que
procura mantener su altura lo mas bajo posible.
-}


{- Color: define los dos posibles colores de un nodo - Rojo o Negro -}
data Color = Red | Black

{- 
Empty: el árbol vacío (equivalente a una hoja negra).

RBTree Color left value right: un nodo que tiene color, subárbol izquierdo, un valor, y subárbol derecho. 
-}

data RBT a = Empty | RBTree Color (RBT a) a (RBT a)



{- Vamos a ver la funcion member en RBT - es identica en BST -}
memberRBT :: Ord a => a -> RBT a -> Bool
memberRBT x Empty = False                   -- no existe un elemento en un arbol vacio
memberRBT x (RBTree _ l a r) | x == a = True 
                             | x < a = memberRBT x l 
                             | x > a = memberRBT x r 
-- RBTree Color -> RBTree _  -> No importa el color 

-- a es arbol o raiz 

{- La funcion insertar si es distinta -}
insertRBT :: Ord a => a -> RBT a -> RBT a

insertRBT x RBTree = makeBlack (ins x t)                                    -- lo etiquetamos con rojo 
    where ins x Empty = RBTree Red Empty x Empty                            -- ins inserta x en un arbol vacio con el constructor RBTree, color Red, y coloca el nodo entre dos empty (las dos ramas)
          ins x (RBTree color l a r) | x < a = balance c (ins x l) a r      -- siendo balance una funcion que toma un color y un arbol l, un nodo y un arbol r 
                                     | x > a = balance c l a (ins x r)
                                     | otherwise = RBTree c l a r 

-- Para mantener la altura negra, el nuevo nodo se inserta rojo (Global)


{- Faltan invariantessss 



-}

