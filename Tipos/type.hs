
{- Declarando nuevos tipos -}

{- Gracias a la palabra reservada type podemos crear nuestros propios tipos.
Estos tienen Constructores y aceptan parámetros con los que se crean estos nuevos tipos: -}

-- data Bool = True | False 

----------------------------------------------------------------------------------------------------------------

-- Shape es el nombre del nuevo tipo, y Circulo y Cuadrado sus constructores

data Shape = Circulo Float Float Float | Cuadrado Float Float Float Float deriving (Show)

-- Siendo para circulo la posicion x y del centro y el ultimo parámetro el radio
-- O para cuadrado, siendo los dos primeros parametros la esq izq superior y los dos ultimos la derecha inferior 

{- 
ghci> :t Circulo
Circulo :: Float -> Float -> Float -> Shape 

ghci> Circulo 10 20 2
Circulo 10.0 20.0 2.0
-}

-- Podemos definir una funcion que tome una Shape y devuelva su superficie: 
surface :: Shape -> Float
surface (Circulo _ _ r) = pi * r ^ 2
surface (Cuadrado x1 y1 x2 y2) = (abs $ x2 - x1) * (abs $ y2 - y1)


----------------------------------------------------------------------------------------------------------------


{- Por ejemplo, podemos definir el tipo Persona, el cual tiene como campos:
nombre, apellidos, edad, altura, número de teléfono y el sabor de su helado favorito -}

data Person = Person String String Int Float String String deriving (Show)

{- 
ghci> let guy = Person "Buddy" "Finklestein" 43 184.2 "526-2928" "Chocolate"
ghci> guy
Person "Buddy" "Finklestein" 43 184.2 "526-2928" "Chocolate"
-}


----------------------------------------------------------------------------------------------------------------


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
