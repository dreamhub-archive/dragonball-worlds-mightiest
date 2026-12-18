mob
	var
		aura = 'Aura.dmi'
		ssj_aura = 'SSJ Aura.dmi'
		kaio_aura = 'AuraKaioken.dmi'
		sh2_aura = 'SH2 Aura.dmi'
		sn_aura = 'SN Namek.dmi'
		sa_aura = 'SAAura.dmi'
		aura_ultimate = 'Aura SSJ Ultimate.dmi'


		aura_on = 0

		raura
		gaura
		baura
		auratech = 0

/obj/Overlays/AuraTop

	AuraTop
	icon = 'Aura SSJ Ultimate.dmi'
	icon_state = "top"
	layer = 14
	density = 1
	New()
		pixel_y = 32

mob/learn
	verb
		Aura()
			set category = "Techniques"
			if(src.monkey)
				return

			switch(alert("Aura Technique?","On or Off?","Aura On","Aura Off"))

				if("Aura On")
					if(src.aura_on)
						return
					else
						if(src.kaioken)
							src.underlays += kaio_aura
							src.aura_on = 1
							src << sound('aura.wav')
							return
						else
							if(src.race == "Saiyan" || src.race == "Half Saiyan")
								if(src.form_1 == 1)
									src.underlays += ssj_aura
									src.aura_on = 1
									src << sound('aura.wav')

									return
								else
									src.underlays += usr.aura
									src.aura_on = 1
									src << sound('aura.wav')
									return
							else
								if(src.race == "Human")
									if(src.form_5)
										src.underlays += sh2_aura
										src << sound('aura.wav')
										src.aura_on = 1
										return
									else
										src.underlays += usr.aura
										src << sound('aura.wav')
										src.aura_on = 1
										return
								else
									if(src.race == "Tuffle")
										if(src.form_2 || src.form_4)
											src << sound('aura.wav')
											src.underlays += ssj_aura
											src.aura_on = 1
										else
											src.underlays += usr.aura
											src.aura_on = 1
											src << sound('aura.wav')
									else
										if(src.race == "Namek")
											if(src.form_3)
												src.underlays += sn_aura
												src << sound('aura.wav')
												src.aura_on =1
												return
											else
												if(src.race == "Android")
													if(src.form_3)
														src.underlays += sa_aura
														src << sound('aura.wav')
														src.aura_on =1
														return
													else
														src.underlays += usr.aura
														src.aura_on = 1
														src << sound('aura.wav')
														return
												else
													src.underlays += usr.aura
													src.aura_on = 1
													src << sound('aura.wav')
													return
										else
											src.underlays += usr.aura
											src.aura_on = 1
											src << sound('aura.wav')
											return

				if("Aura Off")
					src.underlays -= sh2_aura
					src.underlays -= sh2_aura
					src.underlays -= sh2_aura
					src.underlays -= usr.aura
					src.underlays -= ssj_aura
					src.underlays -= kaio_aura
					src.underlays -= usr.aura
					src.underlays -= ssj_aura
					src.underlays -= kaio_aura
					src.underlays -= usr.aura
					src.underlays -= ssj_aura
					src.underlays -= kaio_aura
					src.underlays -= sn_aura
					src.underlays -= sa_aura
					src.aura_on = 0
					return

			src.afk_time = 0

