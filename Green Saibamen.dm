mob/var/cooldown = 0
mob/var/killer = ""
obj/var/looter = ""

obj/Saibaman_Corpse
	icon = 'Green Saibaman.dmi'
	icon_state = "Loot"

	verb
		Loot()
			set src in oview(1)
			set category = null

			if(src.looter == usr.name)
				if(src.contents != null && usr.inven_min < usr.inven_max)
					for(var/obj/O in src.contents)
						usr << "You loot: <I>\green [O.name]</I>"
					usr.contents += src.contents
					sleep(10)
					del(src)
			else
				usr << "You do not have permission to loot that corpse!"
				return

mob
	Monster

		Green_Saiba_Man

			name = "{NPC} Saibaman"
			icon = 'Green Saibaman.dmi'
			density = 1
			dead = 0
			safe = 0

			powerlevel = 750000
			powerlevel_max = 750000

			ki = 750000
			ki_max = 750000

			speed = 5

			strength = 750000
			defence = 750000

			critical = 2

			karma = "Evil"
			race = "Green Saibaman"

			level = 15

			KO = 0

			zenni = 20

			frozen = 0

			cooldown = 0

			pk = 1

			exp = 100
			tnl = 100

			var/mob/PC/P  //set a new var, the path is /mob/PC, and we will name it for easier typing P.
			New()  //This is called when the atom enters the world
				. = ..()
				src.CreateName()
				spawn() //Spawn here to prevent crashing.  If you want it to wait a set amount of time before calling Wander(), then put a number in the middle of the spawn arguments.
					Wander()
			Del()
				if(prob(0.8))
					var/obj/M = new/obj/Saibaman_Corpse
					M.loc = src.loc
					M.looter = src.killer
					var/obj/Equipment/Chest/Gi/O = new
					var/type = rand(1,4)
					if(type == 1)
						O.name = "Gi of Lesser Strength"
						O.icon = 'Gi of Strength.dmi'
						O.gi = 'Gi of Strength.dmi'
						O.str_bonus += 1000
					if(type == 2)
						O.name = "Gi of Lesser Durability"
						O.icon = 'Gi of Defence.dmi'
						O.gi = 'Gi of Defence.dmi'
						O.def_bonus += 1000
					if(type == 3)
						O.name = "Gi of Lesser Power"
						O.icon = 'Gi of Power.dmi'
						O.gi = 'Gi of Power.dmi'
						O.pl_bonus += 1000
					if(type == 4)
						O.name = "Gi of Lesser Energy"
						O.icon = 'Gi of Ki.dmi'
						O.gi = 'Gi of Ki.dmi'
						O.ki_bonus +=1000
					O.has_stats = 1
					M.contents += O
				..()

			proc/Wander()
				while(src)
					var/Found = FALSE
					for(P in oview(4))
						if(P.karma == "Good")
							if(prob(10))
								for(var/mob/PC/M in oview(8))
									if(M.karma == "Good")
										KiAttack(M)
						else
							if(P.karma == "Evil")
								if(prob(10))
									for(var/mob/PC/M in oview(8))
										if(M.karma == "Evil")
											KiAttack(M)

							step_towards(src,P)
							Found = TRUE
							break

					if(Found != TRUE)
						sleep(10)
					sleep(10)

			Bump(mob/M)
				if(istype(M,/mob/PC))
					if(M.karma == "Good")
						Attack2(M)

			proc/KiAttack(mob/M)

				if(!M)
					return
				if(src.attack_lock == 1)
					return
				if(src.buku == 1)
					return
				if(M.buku == 1)
					return
				if(M == src)
					src << "You cannot attack yourself!"
					return
				if(M.safe == 1)
					src << "A force stops you from attacking [M]!"
					return
				if(M.KO == 1)
					src << "Finish them!"
					return

				var/attack_power = rand(usr.ki_max * 0.53,usr.ki_max * 0.67)
				var/damage = attack_power
				var/cost = round(src.ki_max * 0.2)

				if(damage < 1)
					damage = 1

				if(M.type == /mob/PC)

					if(src.ki >= cost)
						src.frozen = 1
						sleep(15)
						view(6) << "<font color = green>Saibaman:</font><font color = yellow> Acid Burn!</font>"
						for(var/turf/T in view(src,4))
							var/chance = roll(1,20)
							if(chance == 15)
								missile(new/obj/crushy, T, src)
						sleep(20)
						missile('AcidBurn.dmi', src, M)
						M.powerlevel -= damage
						view(6) << "<font color = red>[src] hits [M] for [damage]</font>"
						M.BigKiDeathCheck(src)
						src.ki -= cost
						src.frozen = 1
						return
					else
						return

			proc/Attack2(mob/M)      //new proc called attack

				var/attack_text = rand(1,3)
				var/text = ""

				if(attack_text)
					text = "\red [usr] Punches you in the Face!"
				if(attack_text == 2)
					text = "\red [usr] Kicks you in the Chest!"
				if(attack_text == 3)
					text = "\red [usr] Punches you in the Stomach!"

				if(!M)
					return
				if(src.attack_lock)
					return
				if(src.buku)
					return
				if(src.cooldown)
					return
				if(M.buku)
					return
				if(M == src)
					src << "You cannot attack yourself!"
					return
				if(M.safe)
					src << "A force stops you from attacking [M]!"
					return
				if(M.dead && M.race != "Majin")
					src << "They are dead, you cannot attack them!"
					return
				if(M.KO)
					src << "Finish them!"
					return

				// -- Saiba vs Player

				var/attack_power = round(src.strength + (src.powerlevel / 100))
				var/defence_power = M.defence
				var/damage = attack_power - defence_power

				if(damage < 1)
					damage = 1

				if(M.type == /mob/PC)
					if(src.cooldown)
						return
					else
						if(prob(M.dodge))
							flick("attack",usr)
							flick("IT",M)
							M.attacker = src.name
							usr << "\green [M] manages to Dodge your attack"
							usr.cooldown = 1
							spawn(usr.speed * 2) usr.cooldown = 0
							return
						else
							if(prob(M.block))
								flick("attack",usr)
								usr << "\green [M] manage to Block some of your attack"
								M.attacker = src.name
								M.powerlevel -= damage / 4
								M.DeathCheck(src)
								usr.cooldown = 1
								spawn(usr.speed * 2) usr.cooldown = 0
								return
							else
								if(prob(M.counter))
									flick("attack",M)
									usr << "\green [M] manages to Counter your attack and attacks back"
									usr.powerlevel -= ((damage) + (damage *0.30))
									usr.DeathCheck(M)
									usr.cooldown = 1
									spawn(usr.speed * 2) usr.cooldown = 0
									return
								else
									if(prob(usr.critical))
										flick("attack",usr)
										M << "[text]"
										usr << "\red You hit [M] with a Critical Hit"
										M.attacker = src.name
										M.powerlevel -= (damage * 2)
										M.DeathCheck(src)
										usr.cooldown = 1
										spawn(usr.speed * 2) usr.cooldown = 0
										return
									else
										flick("attack",usr)
										M << "[text]"
										usr << "\red You hit [M]"
										M.attacker = src.name
										M.powerlevel -= damage
										M.DeathCheck(src)
										usr.cooldown = 1
										spawn(usr.speed * 2) usr.cooldown = 0
										return