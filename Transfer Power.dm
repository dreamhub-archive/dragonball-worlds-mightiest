mob/learn/
	verb
		Transfer_Power(mob/M in oview(6))
			set name = "Transfer Power"
			set category = "Techniques"

			if(usr.doing == 1)
				return

			if(usr.buku == 1)
				return

			if(usr.ki_lock == 1)
				usr << "<font size = -1>Cannot use this Technique at his time"
				return

			if(M.dead == 1)
				usr << "<font size = -1><B>[M.name] is dead, you can't hurt them!"
				return

			if(M.safe == 1)
				usr << "<font size = -1><B>A force stops you from attacking [M.name]!"
				return

			if(usr.dead == 1)
				usr << "<font size = -1><B>You are dead, you cannot attack anyone!"
				return

			if(usr.safe == 1)
				usr << "<font size = -1><B>You are in a safe zone, you cannot attack anyone!"
				return

			var/tp_damage = input ("How much power do you want to Transfer? (You wont be able to do anything for 1 minuit)","Transfer Power") as num | null

			if(tp_damage < 0)
				usr << "<font size = -1><B>That is not possible!"
				return

			if(usr.powerlevel <= tp_damage)
				usr << "<font size = -1><B>You attempted to give more Powerlevel than you posses!"
				return

			if(usr.ki <= tp_damage)
				usr << "<font size = -1><B>You attempted to give more Ki than you posses!"
				return

			if(usr.strength <= tp_damage)
				usr << "<font size = -1><B>You attempted to give more Strength than you posses!"
				return

			if(usr.defence <= tp_damage)
				usr << "<font size = -1><B>You attempted to give more Defense than you posses!"
				return

			if(tp_damage <= usr.powerlevel)
				usr << "<font size = -1><B>You beging to concentrait on your enegry!"
				usr.frozen = 1
				usr.doing = 1
				usr.ki_lock = 1
				usr.it_lock = 1
				usr.buku_lock = 1
				usr.zanzoken = 0
				usr.icon_state = "enrage"
				sleep(15)
				usr << "<font size = -1><B>Your Power Transfer complete!"
				M.powerlevel += tp_damage
				usr.powerlevel -= tp_damage
				M.ki += tp_damage
				usr.ki -= tp_damage
				M.strength += tp_damage
				usr.strength -= tp_damage
				M.defence += tp_damage
				usr.defence -= tp_damage
				sleep(10)
				usr << "<font size = -1><B>You begin to rest to recover!"
				usr.icon_state = "meditate"
				spawn(600)usr.frozen = 0
				spawn(600)usr.doing = 0
				spawn(600)usr.ki_lock = 0
				spawn(600)usr.it_lock = 0
				spawn(600)usr.buku_lock = 0
				spawn(600)usr.zanzoken = 1
				spawn(600)usr.icon_state = ""





