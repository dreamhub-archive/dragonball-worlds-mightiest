mob/proc/Saiyan_Revert()

	if(src.KO)
		return

	if(src.form_1)

		src.frozen = 1
		src.icon_state = "enrage"

		sleep(10)

		src.form_1 = 0
		src.form_2 = 0
		src.form_3 = 0
		src.form_4 = 0
		src.form_5 = 0
		src.form_6 = 0
		src.form_7 = 0
		src.form_8 = 0
		src.form_9 = 0
		src.form_10 = 0
		src.form_11 = 0
		src.form_12 = 0
		src.form_13 = 0
		src.form_14 = 0
		src.form_15 = 0
		src.form_16 = 0
		src.form_17 = 0
		src.form_18 = 0


		src.aura_on = 0
		src.underlays -= aura
		src.underlays -= ssj_aura

		src.overlays -= src.small_blue_elec
		src.overlays -= src.big_blue_elec
		src.overlays -= src.small_red_elec
		src.overlays -= src.big_red_elec
		src.overlays -= src.mystic_elec
		src.overlays -= src.small_blue_elec
		src.overlays -= src.big_blue_elec
		src.overlays -= src.small_red_elec
		src.overlays -= src.big_red_elec
		src.overlays -= src.mystic_elec
		src.overlays -= src.small_blue_elec
		src.overlays -= src.big_blue_elec
		src.overlays -= src.small_red_elec
		src.overlays -= src.big_red_elec
		src.overlays -= src.mystic_elec
		src.overlays -= src.small_blue_elec
		src.overlays -= src.big_blue_elec
		src.overlays -= src.small_red_elec
		src.overlays -= src.big_red_elec
		src.overlays -= src.mystic_elec
		src.overlays -= src.hair_ssj3
		src.overlays -= src.hair_ssj4
		src.overlays -= src.hair_ssj5
		src.overlays -= src.hair_ssj6
		src.overlays -= src.hair_ssj7
		src.overlays -= src.hair_fssj4
		src.overlays -= src.hair_ssj12
		src.overlays -= src.hair_ssj11
		src.overlays -= src.hair_ssj10
		src.overlays -= src.hair_ssj9
		src.overlays -= src.hair_ssj8
		src.overlays -= src.hair_ssj13
		src.overlays -= src.hair_ssj14
		src.overlays -= src.hair_ssj15


		src.Power_Redefine()
		src.Skin_Apply()
		src.Hair_Apply()

		oview() << "[src.name] has reverted from his Transformed state."
		src.icon_state = ""
		src.frozen = 0
		src.doing = 0

		return
	else
		return