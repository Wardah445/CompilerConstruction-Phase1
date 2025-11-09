construct{

declare x as integer
declare y as decimal
takein x,y

check x#y [
declare arr:y: as integer
declare n as integer
n=y-1
repeat_cycle n times(
takein arr:n:
)
]

alter check x>y [

declare arr:x: as integer
declare n as integer 
n=0
repeat_until n=x(
arr:n:=n+x
)
]

alter [
display"invalid input"
]

reveal x
reveal y
reveal arr

seal 0

}






