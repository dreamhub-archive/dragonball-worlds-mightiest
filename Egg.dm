obj/Equipment

	egg
		name = "egg"
		icon = 'egg.dmi'
		density = 0

		equiped = 0
		value = 500


		var
			egg_icon = 'egg.dmi'

		Click()
			if(src in usr:contents)
				usr << "It feels warm to touch... I better be carefull with this!"

		verb

			Pick_Up()
				set src in oview(0)
				set category = null
				if(Move(usr))
					usr << "You have picked up the: <u>[src]</u>."
					usr.found_egg = 1
					usr.inven_min += 1
				else
					usr << "You are unable to pick up the: <u>[src]</u>."

			Drop()
				set category = null
				if(src.equiped == 0)
					src.loc = usr.loc
					usr << "You have dropped the: <u>[src]</u>."
					usr.inven_min -= 1
				else
					usr << "You are unable to drop: <u>[src.name]</u>, it's already equipped."