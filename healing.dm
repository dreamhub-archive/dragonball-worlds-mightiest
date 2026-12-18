
obj/Healing_Pod
	icon = 'healing_pod.png'
	name = ""

	Healing_Pod
		icon_state = "healing"
		density = 1
		layer = MOB_LAYER + 10

obj/Gym_Sign
	icon = 'sign.bmp'
	name = ""

obj/Healing
	Healing
		Healing
		verb
			Heal()
				set category = "Training"
				set src in oview(1)
				input("Would You Like To Heal?", "Healing Pod", text) in list("Yes","No")
				if(!usr) return
				if("Yes")
					usr.frozen=1
					usr.loc=locate(usr.x,usr.y+1,usr.z)
					usr<<"<font color=yellow>You Begin To Regain your Power."
					sleep(27)
					if(!usr) return
					usr.powerlevel = usr.powerlevel_max
					sleep(10)
					usr<<"<font color=yellow>You Begin To Regain you Ki."
					sleep(27)
					if(!usr) return
					usr.ki = usr.ki_max
					sleep(10)
					usr<<"<font color=yellow>You Begin To Regain you Fatigue."
					sleep(27)
					usr.fatigue = 100
					sleep(10)
					usr.frozen=0
					alert("You Are FULLY Healed")
				if("No")
					return 0