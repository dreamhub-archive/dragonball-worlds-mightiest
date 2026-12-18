mob/var/beans = 1
mob/var/bean_delay = 0

mob/NPC/Korin
	icon = 'Korin.dmi'

	name = "{NPC} Korin"
	density = 1
	safe = 1

	powerlevel = 100

	energy_code = 5564321

	New()
		src.CreateName()

	verb/Talk()
		set category = null
		set src in oview(1)

		usr << "<font color = white>Korin:</white> Hey [usr.name]."
		sleep(15)
		usr << "<font color = white>Korin:</white> would you like to buy a senzu bean for 3500 zenni?"
		switch(alert("Buy Senzu?","Korin","Yes","No"))
			if("Yes")
				if(usr.inven_min < usr.inven_max)
					if(usr.zenni >= 3500)
						usr.zenni -= 3500
						usr.contents += new/obj/Equipment/Consumable/Senzu
						usr.inven_min ++
					else
						usr << "<font color = white>Korin:</white> sorry but you dont have enough zenni..."
						return
				else
					usr << "<font color = white>Korin:</white> sorry but you dont have enough room for anything..."
					return






	verb/Ask_For_Bean()
		set category = null
		set src in oview(1)

		if(usr.bean_delay)
			return


		if(usr.beans > 0 && usr.inven_min < usr.inven_max)
			usr.bean_delay = 1
			usr << "<font color = white>Korin:</white> Hey [usr.name], I think this may help you in your training!"
			sleep(25)
			usr << "<font color = #0066FF>Korin gives you 5 Senzu Beans."
			sleep(25)
			usr << "<font color = white>Korin:</white> Come back later, I may have more for you."
			usr.contents += new/obj/Equipment/Consumable/Senzu
			usr.contents += new/obj/Equipment/Consumable/Senzu
			usr.contents += new/obj/Equipment/Consumable/Senzu
			usr.contents += new/obj/Equipment/Consumable/Senzu
			usr.contents += new/obj/Equipment/Consumable/Senzu
			usr.inven_min ++
			usr.beans --
			spawn(25) usr.bean_delay = 0
			sleep(3000)
			if(!usr)return
			usr.beans = 1
			return
		else
			usr << "<font color = white>Korin:</white> Hey [usr.name], how is your training going?"
			return