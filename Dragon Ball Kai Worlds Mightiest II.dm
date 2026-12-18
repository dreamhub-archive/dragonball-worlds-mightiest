#define DEBUG

var
	players = 0
	max_players = 100
	player_limit_on = 0

world
	hub_password = "Wtrbooger12"
	view = 7
	version = 1.9
	loop_checks = 0
	mob = /mob/Guest
	name = "Dragon Ball Kai Worlds Mightiest II"
	status = "<font color = black>-:Dragon Ball Kai Worlds Mightiest II:-</font> <font color = black>-::{Version: 1.9}::- <font color = black>-</font>"
	hub = "Wtrbooger.DragonballGTKaiZ"


	New()
		..()
		Host = "Host"
		spawn(150) REPOP()
		spawn(150) SAGA_CHECK()
		spawn(150) dragonball_loader()
		spawn(150) dragonball_loadern()
		spawn(150) dragonball_loaderbs()
		spawn(150) dragonball_loaderm()
		spawn(150) UPDATE_PLAYERS()


var/login_attempts = 0

proc/status_change()
	if(player_limit_on)
		world.status = "<B><font color = blue>Dragon Ball Kai Worlds Mightiest II <font color = green>--:{Players Online: [players]/[max_players]}:--  <font color = green>--:{Saga: [saga]}:--  </font> <font color = red>--:{Part: [part]}:--  <font color = red>--:{Version: 1.9 - [world.host]'s Server!}:-- [src]"
	else
		world.status = "<B><font color = blue>Dragon Ball Kai Worlds Mightiest II <font color = green>--:{Players Online: [players]}:--  <font color = green>--:{Saga: [saga]}:--  </font> <font color = red>--:{Part: [part]}:--  <font color = black>--:{Version: 1.9 - [world.host]'s Server!}:-- [src]"

proc
	UPDATE_PLAYERS()
		players = 0
		for(var/mob/PC/C)
			if(C.client)
				players += 1
		status_change()
		player_rules_spawn()
		spawn(300) UPDATE_PLAYERS()

proc/REPOP()
	world.Repop()

	for(var/obj/sbbk/O in world)
		del(O)
	for(var/obj/death_beam4/O2 in world)
		del(O2)
	for(var/obj/techs/beam/x10_Kamehameha/O3 in world)
		del(O3)
	for(var/obj/techs/beam/Super_Kamehameha/O4 in world)
		del(O4)
	for(var/obj/MB/O5 in world)
		del(O5)
	for(var/obj/masenko/O6 in world)
		del(O6)
	for(var/obj/techs/beam/Kamehameha/O7 in world)
		del(O7)
	for(var/obj/galick_gun/O8 in world)
		del(O8)
	for(var/obj/Saibaman_Corpse/O9 in world)
		del(O9)
	for(var/obj/final_flash/O10 in world)
		del(O10)
	for(var/obj/Distructo_Disk/O11 in world)
		del(O11)
	for(var/obj/techs/beam/x1000_Kamehameha/O12 in world)
		del(O12)
	for(var/obj/techs/beam/x100_Kamehameha/O13 in world)
		del(O13)
	for(var/obj/bbk/O14 in world)
		del(O14)
	for(var/obj/hell_flash/O15 in world)
		del(O15)
	for(var/obj/Demon_Ki_Blast/O16 in world)
		del(O16)
	for(var/obj/Ki_Blast/O17 in world)
		del(O17)
	for(var/obj/death_beam/O18 in world)
		del(O18)
	for(var/obj/Fat_Wrap/O19 in world)
		del(O19)
	for(var/obj/beam_cannon/O20 in world)
		del(O20)
	for(var/obj/light_grenade/O21 in world)
		del(O21)
	for(var/obj/acid_burn/O22 in world)
		del(O22)
	for(var/obj/hyper_tornado/O23 in world)
		del(O23)
	for(var/obj/Rocket_Fist/O24 in world)
		del(O24)
	for(var/obj/burning_attack/O25 in world)
		del(O25)
	for(var/obj/big_bang/O26 in world)
		del(O26)
	for(var/obj/blast_wave/O27 in world)
		del(O27)

	spawn(600) REPOP()




client
	script = "<STYLE>BODY {background: black; color: #999999;font-size: -2;font-weight: bold;font-family:arial}</STYLE>"
	perspective = EDGE_PERSPECTIVE



	New()
		if(player_limit_on)
			if(players >= max_players)
				if(src.key != "" && src.key != "" && src.key != "" && src.key !="" && src.key != "" && src.key != "" && src.key != "" && src.key != ""&& src.key != "" && src.key != "" && src.key != "" && src.key != "" && src.key != "" && src.key != "" && src.key != "" && src.key != "" && src.key != "")
					src << "<B><font color = red>Sorry muthafucka, the Server has reached the Maximum Player Count. Please try again Later. Or Log to a new server."
					sleep(7)
					del(src)
			else
				players += 1
				status_change()
				..()
		else
			players += 1
			status_change()
			..()

	Del()
		if(istype(src.mob, /mob/Guest))
			players -= 1
			return ..()

		src.Save_1()
		world << "<font color = #00BFFF>Dragon Ball Kai Worlds Mightiest II: <font color = white>[src] has left the server."
		players -= 1
		status_change()
		sleep(5)
		return ..()
		.=..()

