obj
	Punching_Bag
		name = ""
		density = 1
		icon = 'GmBag.dmi'
	Click()
		if(src in oview(1))
			if(!usr.doing)
				usr.doing = 1
				usr << "\red You hit the bag"
				flick("Hit",src)
				usr.exp += usr.tnl*1000000
				usr.Level_Up()
				usr.doing = 0
	Gm_Bag
		name = ""
		density = 1
		icon = 'GMBag.dmi'
	Click()
		if(src in oview(1))
			if(!usr.doing && usr.GMLevel)
				usr.doing = 1
				usr << "\red You hit the bag"
				flick("Hit",src)
				usr.exp += usr.tnl*10000
				usr.Level_Up()
				usr.doing = 0

mob
	training_units
		icon='Trainingjs.dmi'
		powerlevel=11
		strength=0
		density = 1
		pbag
			icon_state="pbag original"
			name="Speed Bag {Training}"
		pbag2
			icon_state="bag"
			name="Greater Speed Bag {Training}"
		pbag3
			icon_state="speed2"
			name="Super Speed Bag {Training}"
		pbag4
			icon_state="speed3"
			name="Mega Speed Bag {Training}"