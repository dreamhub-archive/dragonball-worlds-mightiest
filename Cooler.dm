mob/var/metal_converted = 0
mob/var/converting = 0

mob/NPC/

	Cooler
		name = "{NPC} Cooler"
		icon = 'Changling - Form 7.dmi'
		density = 1
		doing = 0
		safe = 1

		powerlevel = 100

		energy_code = 6913843

		New()
			src.CreateName()

		verb
			Convert()
				set src in oview(1)
				set category = null
				switch(input("Cooler: Would you like to convert to metal [usr]?")in list("Convert To Metal(Changling Only)","Where are your bodyguards?","Nothing"))
					if("Convert To Metal(Changling Only)")
						if(!usr.metal_converted)
							if(usr.race == "Changling")
								if(usr.form_4)
									switch(input("Cooler: do you wish to be converted to metal? You can't go majin after this")in list("Yes","No"))
										if("Yes")
											switch(alert("Cooler: This will be permanent, are your sure?","Convert","Yes","No"))
												if("Yes")
													if(!converting)
														if(usr.powerlevel <= usr.powerlevel_max)
															usr << "\white Cooler: \font before converting, you must reach full power.Revert then Transform to 100%."
															return
														else
															usr.converting = 1
															usr.metal_converted = 1
															usr.sight |= BLIND
															sleep(100)
															usr.converting = 0
															usr.sight &= ~BLIND
															usr.powerlevel_max += usr.powerlevel + 200000000
															usr.ki_max += usr.ki + 200000000
															usr.strength_max += usr.strength + 150000000
															usr.defence_max += usr.defence + 150000000
															usr.speed = 3.3
															usr.speed_max = 3.3
															usr.Power_Redefine()
															usr.icon = 'Changling - Form 6.dmi'
															alert("There your transformation is complete, but you won't be able to get Majin boost now!")
															return



												if("No")
													return
										if("No")
											return
					if("Where are your bodyguards?")
						usr << "<font color=white>Cooler:</font> I have no need for bodyguards like my weak and pathetic younger brother Frieza."
						return
					if("Nothing")
						return

