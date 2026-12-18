mob/var/BBK_charge = 'BBkCharge.dmi'
obj/bbk/icon = 'BBkame(1).dmi'

obj/techs/beam
	Big_Bang_Kamehameha
		name = "Big Bang Kamehameha"
		icon = 'bbkbeam.dmi'
		b_colour = "blue"

mob/learn/verb
	Big_Bang_Kamehameha()
		set category = "Techniques"

		if(usr.doing)
			src << "You are already doing something!"
			return
		if(usr.monkey)
			usr << "You cannot use this skill at the moment."
			return
		if(usr.wrapped)
			usr << "Your ki has been contained in the goo!"
			return
		if(usr.buku)
			usr << "You cannot use this technique while flying."
			return
		if(usr.safe)
			usr << "You are currently safe and cannot attack."
			return
		if(usr.dead)
			usr << "You are dead."
			return
		if(usr.ki_lock)
			usr << "You cannot use this technique at this time."
			return
		if(!usr.pk)
			usr << "You are not a Combatant!"
			return

		for(var/turf/Floors/Safe_Zone/S in view(6))
			if(S in view(8))
				usr << "They are in a Safe Zone!"
				return
		for(var/turf/Planet_Gravitys/Supreme_Kai/A in view(6))
			if(A in view(8))
				usr << "They are in a Safe Zone!"
				return
		for(var/turf/Planet_Gravitys/King_Kai/D in view(6))
			if(D in view(8))
				usr << "They are in a Safe Zone!"
				return

		usr.afk_time = 0
		usr.doing = 1

		var/ki_cost

		if(usr.ki > usr.ki_max)
			ki_cost = round(src.ki_max * 0.75)
		else
			ki_cost = round(src.ki_max * 0.15)


		if(usr.ki >= ki_cost)
			usr.ki -= ki_cost
			usr.underlays += aura_ultimate
			usr.overlays += new /obj/Overlays/AuraTop
			view(6) << sound('aura.wav')
			usr.underlays -= ssj_aura
			usr.underlays -= aura
			usr.overlays += BBK_charge
			view(6) << "<font color = white>[usr.name]:</font> Big Bang.."
			sleep(10)
			view(8) << sound('kamehame.wav')
			view(8) << "<font color = white>[usr.name]:</font> Ka.."
			sleep(15)
			view(8) << "<font color = white>[usr.name]:</font> Me.."
			sleep(16)
			view(8) << "<font color = white>[usr.name]:</font> Ha.."
			sleep(14)
			view(8) << "<font color = white>[usr.name]:</font> Me.."
			sleep(35)
			view(8) << sound('ha.wav')
			usr.overlays -= BBK_charge
			view(8) << "<font color = white>[usr.name]:</font> HAAAA!!!"
			usr.frozen = 1
			usr.doing = 1
			usr.icon_state = "big bang"
			usr.underlays -= aura_ultimate
			usr.overlays -= new /obj/Overlays/AuraTop
			var/obj/techs/beam/Big_Bang_Kamehameha/O = new /obj/techs/beam/Big_Bang_Kamehameha/
			O.loc = locate(usr.x, usr.y, usr.z)
			O.techdamage = round((usr.ki_skill / usr.ki_skill_max) + usr.ki_max * 1.10)
			O.Gowner = usr
			O.power = ki_cost
			O.techname = "Big Bang Kamehameha"
			O.dir = usr.dir
			walk(O,O.dir)
		else
			usr << "You do not have enough ki!"
			usr.doing = 0