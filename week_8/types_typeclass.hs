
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

