turf/turf2

turf/House_Exit
	icon = 'bigbuilding.dmi'
	icon_state = "030"
	Entered(mob/M)
		usr.loc = locate(198,206,1)
		usr << "You leave the house."
		return
