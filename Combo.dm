mob/var/Pretty_Effect = 'AttackPretty.dmi'

mob/learn/
	verb
		Combo(mob/M in oview(6))
			set name = "Combo"
			set category = "Combat"

			if(src.doing)
				src << "You are already doing something!"
				return

			if(src.buku)
				return

			if(M.safe)
				src << "A force stops you from attacking [M]"
				return

			if(src.safe)
				src << "You are currently safe and cannot attack."
				return

			if(src.wrapped)
				src << "Your ki has been contained in the goo!"
				return

			if(src.dead)
				return

			if(src.ki_lock)
				src << "Cannot use this Technique at his time"
				return

			if(src.disk_lock)
				src << "You are recovering from your last blast..."
				return

			if(!M.pk)
				usr << "[M] Must be a combatant to engage in combat with players!"
				return


			if(!src.pk)
				usr << "You are not a Combatant!"
				return

			for(var/turf/Floors/Safe_Zone/S in view(1))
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


			src.afk_time = 0

			var/damage = round(((usr.unarmed) + usr.strength) - M.defence)
			var/cost = round((src.ki_max * 0.20) + src.powerlevel_max * 0.20)

			if(src.ki >= cost)
				if(!src.doing)
					src.doing = 1
					src.frozen = 1
					src.wrapped = 1
					M.frozen = 1
					M.wrapped = 1
					M.doing = 1
					src.ki -= cost
					src.powerlevel -= cost
					view(6) << "<font color = green>[src]:</font> Prepear yourself Whore!"
					for(var/turf/T in view(usr,6))
						var/chance = roll(1,20)
						if(chance == 15)
							missile(new/obj/crushy, T, usr)
					sleep(3)
					t_x = usr.x
					t_y = usr.y
					t_z = usr.z
					sleep(15)
					usr.dir = SOUTH
					usr.icon_state = "combo"
					usr.x = M:x
					usr.y = M:y+1
					usr.z = M:z
					flick("attack",usr)
					M << "<font color = red>You were hit by [usr]!"
					usr << "<font color = red>You hit [M]!"
					new/obj/techs/Overlays/Crater_Center(M.loc)
					M.overlays += Pretty_Effect
					spawn(5) M.overlays -= Pretty_Effect
					usr << sound('punch_hvy.wav')
					M << sound('punch_hvy.wav')
					sleep(15)
					usr.x = M:x
					usr.y = M:y-1
					usr.z = M:z
					usr.dir = NORTH
					flick("attack",usr)
					M << "<font color = red>You were hit by [usr]!"
					usr << "<font color = red>You hit [M]!"
					M.overlays += Pretty_Effect
					spawn(5) M.overlays -= Pretty_Effect
					usr << sound('punch_hvy.wav')
					M << sound('punch_hvy.wav')
					sleep(15)
					usr.x = M:x+1
					usr.y = M:y
					usr.z = M:z
					usr.dir = WEST
					flick("attack",usr)
					M << "<font color = red>You were hit by [usr]!"
					usr << "<font color = red>You hit [M]!"
					M.overlays += Pretty_Effect
					spawn(5) M.overlays -= Pretty_Effect
					usr << sound('punch_hvy.wav')
					M << sound('punch_hvy.wav')
					sleep(15)
					usr.x = M:x-1
					usr.y = M:y
					usr.z = M:z
					usr.dir = EAST
					flick("attack",usr)
					M << "<font color = red>You were hit by [usr]!"
					usr << "<font color = red>You hit [M]!"
					M.overlays += Pretty_Effect
					spawn(5) M.overlays -= Pretty_Effect
					usr << sound('punch_hvy.wav')
					M << sound('punch_hvy.wav')
					sleep(15)
					usr.x = M:x
					usr.y = M:y+1
					usr.z = M:z
					usr.dir = SOUTH
					flick("attack",usr)
					M << "<font color = red>You were hit by [usr]!"
					usr << "<font color = red>You hit [M]!"
					new/obj/techs/Overlays/Crater_Center(M.loc)
					M.overlays += Pretty_Effect
					spawn(5) M.overlays -= Pretty_Effect
					usr << sound('punch_hvy.wav')
					M << sound('punch_hvy.wav')
					src.doing = 0
					src.frozen = 0
					src.wrapped = 0
					M.frozen = 0
					M.wrapped = 0
					M.doing = 0
					if(damage < 0)
						usr << "<font size = -1><B>Yo Bitch ass is to weak to inflict any damage!"
						usr.doing = 0
						usr.frozen = 0
						usr.wrapped = 0
						M.frozen = 0
						M.wrapped = 0
						M.doing = 0
						usr.x = t_x
						usr.y = t_y
						usr.z = t_z
						usr.icon_state = ""
						return
					else
						M.powerlevel -= damage
						usr << "<font color = yellow>You inflicted [damage] to [M]!"
						M << "<font color = yellow>[usr] inflicted [damage]!"
						spawn() M.KO()
						usr.x = t_x
						usr.y = t_y
						usr.z = t_z
						usr.icon_state = ""