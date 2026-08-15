# xytopdowncoordmove.sh
tput civis
clear

draw="graphicgoeshere"

x=0
y=0

echo "$echo $draw $x,$y"
while :
do
  read -s -n 1 key
  case "$key" in
    w)
    clear
	echo "$echo $draw $x,$y"
	y="$(($y - 1))" 
	;;
    s)
	clear
	echo "$echo $draw $x,$y"
	y="$(($y + 1))" 
	;;
    a)
	clear
	echo "$echo $draw $x,$y"
	x="$(($x - 1))" 
	;;
    d)
	clear
	echo "$echo $draw $x,$y"
	x="$(($x + 1))" 
	;;
    j)
	clear
	echo "$echo $draw $x,$y"
	;;
  esac
  # the below sleep value must be exactly 0.05s
  sleep 0.05s # length of input buffer is needed so holding keys works
  # but so the input lag isn't absolutely abysmal
  tput civis
  clear && echo "$echo $draw $x,$y"
done
