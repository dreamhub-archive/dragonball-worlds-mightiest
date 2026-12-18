mob
	NPC

		Babadi

			name = "{NPC} Babadi"
			icon = 'Babidi.dmi'
			density = 1
			safe = 1

			powerlevel = 100

			energy_code = 5533674

			var/mob/PC/P
			New()
				. = ..()
				src.CreateName()
				spawn()
					Wander()
			proc/Wander()
				while(src)
					var/Found = FALSE
					for(P in oview(6)).
						step_away(src,P)
						Found = TRUE
						break
					if(Found != TRUE)
						sleep(8)
					sleep(8)


			verb
				Talk()
					set src in oview(4)
					if(usr.race == "Changling"||src.race == "Cooler" && usr.metal_converted)
						usr << "<font color = red>I can not help you!"
						return
					else
						if(usr.majined == 1)
							usr << "<font color = red>You are already Majined!"
							return
						else
							switch(alert(usr,"You hear a voice inside your head, offering you great Power","Majin Control","Accept the Voices Offer"))

								if("Accept the Voices Offer")
									usr.powerlevel_max *= 3
									usr.ki_max *= 3
									usr.strength_max *= 3
									usr.defence_max *= 3
									usr.fatigue_max *= 2
									usr.majined = 1
									usr.verbs += new/mob/learn/shayvguy/verb/Black_Hell_Fire
									usr.learn_black_hell_fire = 1
									usr << "<font color = white>You learn -- Black Hell Fire --"
									usr.overlays += majin_sign
									usr << "<I><font color = white>Babidi whispers to you that you are now stronger than before</I>"
