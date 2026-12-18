mob/proc/Bojack_Revert()
	if(src.KO)
		return
	if(src.form_1)

		src.frozen = 1
		src.icon_state = "enrage"

		sleep(10)

		src.form_1 = 0

		src.overlays -= src.small_blue_elec
		src.overlays -= src.big_blue_elec

		src.overlays -= src.small_red_elec
		src.overlays -= src.big_red_elec

		src.overlays -= src.mystic_elec

		src.Power_Redefine()

		oview() << "[src.name] has reverted from his True Angel Form."
		src.icon_state = ""
		src.icon = 'Bojack.dmi'
		src.frozen = 0
		src.doing = 0

		return
	else
		return