

{- Merge Sort - Divide and Conquer

La idea principal de este algoritmo consiste en dividir la lista a ordenar en sublistas
Consiguiento asi paquetes cada vez mas pequeños hasta tener individuales
Una vez conseguidos se ordenan los individuos y se reconstruye

Vamos a dividir una lista en sublistas izquierda y derecha

-}

-- Algoritmo de ordenamiento 
msort [] = []
msort [x] = [x]

-- ls izq | rs derecha
msort xs = let (ls, rs) = split xs
               ls' = msort ls  
               rs' = msort rs
           in merge (ls', rs')


-- Split divide una lista en dos sublistas
split [] = ([], [])
split [x] = ([x], [])
split (x:y:zs) = let (xs, ys) = split zs 
                 in (x:xs, y:ys) 

-- Merge une dos sublistas en una entera 
merge ([], ys) = ys
merge (xs, []) = xs
merge (x:xs, y:ys) = if x <= y then x : merge (xs, y:ys)
                               else y : merge (x:xs, ys)




