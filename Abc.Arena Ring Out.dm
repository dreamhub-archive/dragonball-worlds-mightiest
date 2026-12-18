turf/Arena
	icon = 'Arena.dmi'
	name = ""

    tile
		icon_state = "1"
		density = 0

    Arena_Ring
		density = 0
		Entered()
		AdminMessage << "<font color = red>ALERT ALERT ARENA INFORMATION: <font color = red>[src.name] HAS STEPED ON THE RING OUT!!!"