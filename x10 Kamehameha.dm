mob/var/learn_x10_kame = 0
obj/techs/beam
	x10_Kamehameha
		name = "Kamehameha"
		icon = 'x10 Kame.dmi'
		b_colour = "red"

mob/learn/Saiyan/verb
	X10_Kamehameha()
		set category = "Techniques"
		if(usr.form_5)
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

		else
			usr <<"You can not use this technique at this Power level"
			return

		usr.afk_time = 0
		usr.doing = 1

		var/ki_cost

		if(usr.ki > usr.ki_max)
			ki_cost = round(src.ki_max * 0.45)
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
			view(8) << "<font color = white>[usr.name]:</font> x10 times.."
			sleep(15)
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
			view(8) << "<font color = white>[usr.name]:</font> HAAAA!!!"
			usr.overlays -= BBK_charge
			usr.frozen = 1
			usr.doing = 1
			usr.icon_state = "ki wave"
			usr.underlays -= aura_ultimate
			usr.overlays -= new /obj/Overlays/AuraTop
			var/obj/techs/beam/x10_Kamehameha/O = new /obj/techs/beam/x10_Kamehameha/
			O.loc = locate(usr.x, usr.y, usr.z)
			O.Gowner = usr
			O.techdamage = round((usr.ki_skill / usr.ki_skill_max) + usr.ki_max * 0.60)
			O.techname = "10x Kamehameha"
			O.power = ki_cost
			O.dir = usr.dir
			walk(O,O.dir)
		else
			usr << "You do not have enough ki!"
			usr.doing = 0