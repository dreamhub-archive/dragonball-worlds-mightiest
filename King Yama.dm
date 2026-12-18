turf/SnakeWay/King_Yama
	icon = 'King Yama.dmi'
	name = "King Yema"
	verb/Talk()
		set src in oview(10)
		set category = "Actions"
		if(usr.race == "Android")
			usr << "<font size = -1><B><font size = -1><font color = blue>Yemma:</font><B><font size = -1> You do not Belong here, Back to earth to Meet Gero you go!"
			usr.loc = locate(162,7,3)
			usr.dead = 0
			usr.overlays -= usr.halo
			usr.overlays -= usr.halo
			return
		else
			if(usr.dead == 1)
				if(usr.karma == "Good")
					usr << "<font size = -1><B><font size = -1><font color = blue>Yemma:</font><B><font size = -1> For being kind of Heart you may continue to Snake Way"
					usr.loc = locate(45,25,3)
				else
					if(usr.karma == "Evil")
						usr << "<font size = -1><B><font size = -1><font color = blue>Yemma:</font><B><font size = -1> You Beast! To Hell you will Go!"
						usr.loc = locate(22,222,3)
					else
						if(usr.karma == "Emo")
							usr << "<font size = -1><B><font size = -1><font color = blue>Yemma:</font><B><font size = -1> Ha... Your Emo, To hell you shall go!"
							usr.loc = locate(22,222,3)
			else
				usr << "<font size = -1><B><font size = -1><font color = blue>Yemma:</font><B><font size = -1> You are not dead, you do not need my help."
				return

	KingYama1
		icon_state = "1"
		density = 0
		layer = 5
	KingYama2
		icon_state = "2"
		density = 0
		layer = 5
	KingYama3
		icon_state = "3"
		density = 0
		layer = 5
	KingYama4
		icon_state = "4"
		density = 0
		layer = 5
	KingYama5
		icon_state = "5"
		density = 0
		layer = 5
	KingYama6
		icon_state = "6"
		density = 0
		layer = 5
	KingYama7
		icon_state = "7"
		density = 0
		layer = 5
	KingYama8
		icon_state = "8"
		density = 0
		layer = 5
	KingYama9
		icon_state = "9"
		density = 0
		layer = 5
	KingYama10
		icon_state = "10"
		density = 0
		layer = 5
	KingYama11
		icon_state = "11"
		density = 0
		layer = 5
	KingYama12
		icon_state = "12"
		density = 0
		layer = 5
	KingYama13
		icon_state = "13"
		density = 0
		layer = 5
	KingYama14
		icon_state = "14"
		density = 0
		layer = 5
	KingYama15
		icon_state = "15"
		density = 0
		layer = 5
	KingYama16
		icon_state = "16"
		density = 0
		layer = 5
	KingYama17
		icon_state = "17"
		density = 1
	KingYama18
		icon_state = "18"
		density = 1
	KingYama19
		icon_state = "19"
		density = 1
	KingYama20
		icon_state = "20"
		density = 1
	KingYama21
		icon_state = "21"
		density = 1