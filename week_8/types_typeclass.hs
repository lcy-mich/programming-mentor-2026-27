import Prelude hiding ((==), (/=))

data TrafficLights = Red | Yellow | Green

canDriveThrough :: TrafficLights -> String
canDriveThrough light = case light of Red -> "Don't!"
                                      Yellow -> "Maybe?"
                                      Green -> "Yes!"

data Drivable = Yes | No | Possibly

canDriveThrough' :: TrafficLights -> Drivable
canDriveThrough' Red = No
canDriveThrough' Yellow = Possibly
canDriveThrough' Green = Yes

data IntVector = IntVector Int Int deriving Show

-- intvector addition
-- infixl 6 #
(#) :: IntVector -> IntVector -> IntVector
(IntVector w x) # (IntVector y z) = IntVector (w+y) (x+z)

-- infixl 7 &
(&) :: Int -> IntVector -> IntVector
x & (IntVector y z) = IntVector (x*y) (x*z)

data HomeTypes = Bungalow | SemiDetached | Detached | Maisonette | Flat

instance Show HomeTypes where
  show Bungalow = "No second floor!"
  show SemiDetached = "So many friends around!!"
  show Detached = "So lonely :<"
  show Maisonette = "Ooo people"
  show Flat = "It is the drop of water in the deep blue which feels the most alone"

-- minimal definition, as only one case has to be defined in instance
class Eqq a where
  (==) :: a -> a -> Bool
  x == y = not (x /= y)
  (/=) :: a -> a -> Bool
  x /= y = not (x == y)

instance Eqq HomeTypes where
  Bungalow == Bungalow = True
  SemiDetached == SemiDetached = True