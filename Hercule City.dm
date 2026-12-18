turf/HerculeCity
	icon = 'Hercule City.dmi'
	name = ""

	build001
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "001"
	build002
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "002"
	build003
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "003"
	build004
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "004"
	build005
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "005"
	build006
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "006"
	build007
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "007"
	build008
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "008"
	build009
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "009"
	build010
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "010"
	build011
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "011"
	build012
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "012"
	build013
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "013"
	build014
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "014"
	build015
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "015"
	build016
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "016"
	build017
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "017"
	build018
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "018"
	build019
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "019"
	build020
		icon = 'Hercule City.dmi'
		density = 0
		icon_state = "020"
	build021
		icon = 'Hercule City.dmi'
		density = 0
		icon_state = "021"
	build022
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "022"
	build023
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "023"
	build024
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "024"
	build025
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "025"
	build026
		icon = 'Hercule City.dmi'
		density = 0
		icon_state = "026"
	build027
		icon = 'Hercule City.dmi'
		density = 0
		icon_state = "027"
	build028
		icon = 'Hercule City.dmi'
		density = 1
		icon_state = "028"
	build029
		icon = 'Hercule City.dmi'
		density = 0
		icon_state = "029"
turf/buildexit
	icon = 'Hercule City.dmi'
	icon_state = "exit"
	Entered(mob/M)
		usr.loc = locate(16,5,8)
		usr << "You exit the building."
		return
turf/buildenter
	icon = 'Hercule City.dmi'
	icon_state = "enter"
	Entered(mob/M)
		usr.loc = locate(183,40,1)
		usr << "You enter the building."
		return
