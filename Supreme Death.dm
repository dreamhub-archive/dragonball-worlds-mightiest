mob
	proc
		Invisibility_on()
			var/icon/R=new(src.icon)
			R.DrawBox(rgb(1,1,1),1,32,11,15)
			R.DrawBox(rgb(255,255,255),5,29,7,19)
			R.DrawBox(rgb(255,255,255),3,29,9,27)
			R.DrawBox(rgb(255,255,255),3,19,9,21)
			if(invisibility==0)
				src.overlays += R
				invisibility = 1
				if(density) density = 0
			else
				src.overlays -= R
				invisibility = 0
				density = 1

		Invisibility_Off()
			var/icon/R=new(src.icon)
			R.DrawBox(rgb(1,1,1),1,32,11,15)
			R.DrawBox(rgb(255,255,255),5,29,7,19)
			R.DrawBox(rgb(255,255,255),3,29,9,27)
			R.DrawBox(rgb(255,255,255),3,19,9,21)
			src.overlays -= R
			invisibility = 0
			density = 1

var
	t_x
	t_y
	t_z

/obj/techs/Overlays/EnergyBallBlast

	icon = 'EnergyBallBlast.dmi'
	density = 0
	layer = 64

	New()
		pixel_x = 0
		pixel_y = 0

obj/crushy/icon = 'CrusherBallCharge.dmi'

/obj/techs/Overlays/Main
	icon = 'Yinggy.dmi'
	density = 0

	New()
		pixel_y = -8

/obj/techs/Overlays/Zelda
	icon = 'roar.dmi'
	density = 0

	New()
		pixel_y = -8

/obj/techs/Overlays/Yinggy
	icon = 'Yingger.dmi'
	density = 0

	New()
		pixel_y = -8



mob
	Monster

		Helper

			name = ""
			density = 1
			dead = 0
			safe = 0

			powerlevel = 750
			powerlevel_max = 750

			ki = 9000
			ki_max = 9000

			speed = 5

			strength = 50
			defence = 15

			critical = 2
			frozen = 1


			karma = ""
			race = ""

			level = 15

			KO = 0

			zenni = 20

			frozen = 0

			cooldown = 0

			exp = 100
			tnl = 100

/obj/techs/Overlays/Yellow_Ball

    icon = 'PowerBall.dmi'
    icon_state = "6"
    density = 0
    layer = 999

    New()
        pixel_y = 64


mob
    var
        YellowBall = new/obj/techs/Overlays/Yellow_Ball



proc
	HelperNORTH()
		var/mob/Monster/Helper/A = new/mob/Monster/Helper
		A.icon = usr.icon
		A.overlays += usr.overlays
		A.underlays += usr.underlays
		A.name = usr.name
		A.powerlevel = usr.powerlevel
		A.ki = usr.ki
		A.defence = usr.defence
		A.strength = usr.strength
		A.safe = 1
		A.race = usr.race
		A.karma = usr.karma
		A.karma_rating = usr.karma_rating
		A.powerlevel_max = usr.powerlevel_max
		A.ki_max = usr.ki_max
		A.defence_max = usr.defence_max
		A.strength_max = usr.strength_max
		A.loc = locate(usr.x,usr.y,usr.z)
		A.level = usr.level
		A.dir = NORTH



proc
	HelperSOUTH()
		var/mob/Monster/Helper/A = new/mob/Monster/Helper
		A.icon = usr.icon
		A.overlays += usr.overlays
		A.underlays += usr.underlays
		A.name = usr.name
		A.powerlevel = usr.powerlevel
		A.ki = usr.ki
		A.defence = usr.defence
		A.strength = usr.strength
		A.safe = 1
		A.race = usr.race
		A.karma = usr.karma
		A.karma_rating = usr.karma_rating
		A.powerlevel_max = usr.powerlevel_max
		A.ki_max = usr.ki_max
		A.defence_max = usr.defence_max
		A.strength_max = usr.strength_max
		A.loc = locate(usr.x,usr.y,usr.z)
		A.level = usr.level
		A.dir = SOUTH



proc
	HelperEAST()
		var/mob/Monster/Helper/A = new/mob/Monster/Helper
		A.icon = usr.icon
		A.overlays += usr.overlays
		A.underlays += usr.underlays
		A.name = usr.name
		A.powerlevel = usr.powerlevel
		A.ki = usr.ki
		A.defence = usr.defence
		A.strength = usr.strength
		A.safe = 1
		A.race = usr.race
		A.karma = usr.karma
		A.karma_rating = usr.karma_rating
		A.powerlevel_max = usr.powerlevel_max
		A.ki_max = usr.ki_max
		A.defence_max = usr.defence_max
		A.strength_max = usr.strength_max
		A.loc = locate(usr.x,usr.y,usr.z)
		A.level = usr.level
		A.dir = EAST


proc
	HelperWEST()
		var/mob/Monster/Helper/A = new/mob/Monster/Helper
		A.icon = usr.icon
		A.overlays += usr.overlays
		A.underlays += usr.underlays
		A.name = usr.name
		A.powerlevel = usr.powerlevel
		A.ki = usr.ki
		A.defence = usr.defence
		A.strength = usr.strength
		A.safe = 1
		A.race = usr.race
		A.karma = usr.karma
		A.karma_rating = usr.karma_rating
		A.powerlevel_max = usr.powerlevel_max
		A.ki_max = usr.ki_max
		A.defence_max = usr.defence_max
		A.strength_max = usr.strength_max
		A.loc = locate(usr.x,usr.y,usr.z)
		A.level = usr.level
		A.dir = WEST




proc
	Helper()
		var/mob/Monster/Helper/A = new/mob/Monster/Helper
		A.icon = usr.icon
		A.overlays += usr.overlays
		A.underlays += usr.underlays
		A.name = usr.name
		A.powerlevel = usr.powerlevel
		A.ki = usr.ki
		A.defence = usr.defence
		A.strength = usr.strength
		A.safe = 1
		A.race = usr.race
		A.karma = usr.karma
		A.karma_rating = usr.karma_rating
		A.powerlevel_max = usr.powerlevel_max
		A.ki_max = usr.ki_max
		A.defence_max = usr.defence_max
		A.strength_max = usr.strength_max
		A.loc = locate(usr.x,usr.y,usr.z)
		A.level = usr.level


obj/techs/beam
	Big_Bang_Kamehameha1
		name = "Big Bang Kamehameha"
		icon = 'bbkbeam.dmi'

obj/techs/beam
	Big_Bang_Kamehameha2
		name = "Big Bang Kamehameha"
		icon = 'bbkbeam.dmi'


obj/techs/beam
	Big_Bang_Kamehameha3
		name = "Big Bang Kamehameha"
		icon = 'bbkbeam.dmi'


obj/techs/beam
	Big_Bang_Kamehameha4
		name = "Big Bang Kamehameha"
		icon = 'bbkbeam.dmi'

mob/learn/verb
	Supreme_Death()
		set category = "Admin Techs"
		var/list/Menu = list()

		for(var/mob/M in world)
			if(istype(M,/mob/PC) || istype(M,/mob/NPC) || istype(M,/mob/Monster))
				if(M != "PC")
					Menu.Add(M)

		var/mob/PC/M = input("Kill Who?","Select!") as mob in Menu


		M.frozen = 1
		Quake_Effect(M,duration=50,strength=1)
		usr.frozen = 1
		M.zanzoken = 0
		M.boxing = 1
		M.doing = 1
		usr.client.eye = M
		usr.client.perspective |= EYE_PERSPECTIVE
		sleep(10)
		world << "<font color = red size = +1><B>[usr]<font color = white>: [M], Hahaha so the little worm has come to die!"
		usr.icon_state = "enrage"
		M.underlays += M.big_hakke
		sleep(30)
		t_x = usr.x
		t_y = usr.y
		t_z = usr.z
		usr.x = M:x-4
		usr.y = M:y+4
		usr.z = M:z
		Helper()
		new/obj/techs/Overlays/Zelda(usr.loc)
		usr.x = M:x+4
		usr.y = M:y+4
		usr.z = M:z
		Helper()
		new/obj/techs/Overlays/Zelda(usr.loc)
		usr.x = M:x+4
		usr.y = M:y-4
		usr.z = M:z
		Helper()
		new/obj/techs/Overlays/Zelda(usr.loc)
		usr.x = M:x-4
		usr.y = M:y-4
		usr.z = M:z
		Helper()
		new/obj/techs/Overlays/Zelda(usr.loc)
		usr.x = M:x
		usr.y = M:y+6
		usr.z = M:z
		HelperSOUTH()
		var/obj/techs/beam/Big_Bang_Kamehameha1/E = new /obj/techs/beam/Big_Bang_Kamehameha1/
		E.loc = locate(usr.x, usr.y, usr.z)
		E.Gowner = usr
		E.dir = SOUTH
		walk(E,E.dir)
		new/obj/techs/Overlays/Zelda(usr.loc)
		missile(new/obj/techs/Overlays/Powa_Small,usr, M)
		usr.x = M:x+6
		usr.y = M:y
		usr.z = M:z
		HelperWEST()
		var/obj/techs/beam/Big_Bang_Kamehameha2/R = new /obj/techs/beam/Big_Bang_Kamehameha2/
		R.loc = locate(usr.x, usr.y, usr.z)
		R.Gowner = usr
		R.dir = WEST
		walk(R,R.dir)
		new/obj/techs/Overlays/Zelda(usr.loc)
		missile(new/obj/techs/Overlays/Powa_Small,usr, M)
		usr.x = M:x
		usr.y = M:y-6
		usr.z = M:z
		HelperNORTH()
		var/obj/techs/beam/Big_Bang_Kamehameha3/V = new /obj/techs/beam/Big_Bang_Kamehameha3/
		V.loc = locate(usr.x, usr.y, usr.z)
		V.Gowner = usr
		V.dir = NORTH
		walk(V,V.dir)
		new/obj/techs/Overlays/Zelda(usr.loc)
		missile(new/obj/techs/Overlays/Powa_Small,usr, M)
		usr.x = M:x-6
		usr.y = M:y
		usr.z = M:z
		HelperEAST()
		var/obj/techs/beam/Big_Bang_Kamehameha4/Q = new /obj/techs/beam/Big_Bang_Kamehameha4/
		Q.loc = locate(usr.x, usr.y, usr.z)
		Q.Gowner = usr
		Q.dir = EAST
		walk(Q,Q.dir)
		new/obj/techs/Overlays/Zelda(usr.loc)
		missile(new/obj/techs/Overlays/Powa_Small,usr, M)
		usr.Invisibility_on()
		sleep(20)
		usr.x = M:x
		usr.y = M:y+4
		usr.z = M:z
		new/obj/techs/Overlays/Main(usr.loc)
		sleep(10)
		usr.x = M:x+4
		usr.y = M:y
		usr.z = M:z
		new/obj/techs/Overlays/Main(usr.loc)
		sleep(10)
		usr.x = M:x
		usr.y = M:y-4
		usr.z = M:z
		new/obj/techs/Overlays/Main(usr.loc)
		sleep(10)
		usr.x = M:x-4
		usr.y = M:y
		usr.z = M:z
		new/obj/techs/Overlays/Main(usr.loc)
		sleep(10)
		world << "<font color = red><B>[usr]<font color = white>: Stand there and take it like the bitch you are, cause your ass will never survive, Hahahaha."
		sleep(20)
		usr.x = M:x-2
		usr.y = M:y+2
		usr.z = M:z
		new/obj/techs/Overlays/Main(usr.loc)
		usr.x = M:x+2
		usr.y = M:y+2
		usr.z = M:z
		new/obj/techs/Overlays/Main(usr.loc)
		usr.x = M:x+2
		usr.y = M:y-2
		usr.z = M:z
		new/obj/techs/Overlays/Main(usr.loc)
		usr.x = M:x-2
		usr.y = M:y-2
		usr.z = M:z
		new/obj/techs/Overlays/Main(usr.loc)
		sleep(20)
		usr.x = M:x
		usr.y = M:y+4
		usr.z = M:z
		sleep(20)
		usr.Invisibility_on()
		world << "<font color = red><B>[usr]<font color = white>: Hahahahaha.."
		sleep(5)
		for(var/loop, loop <= 4, loop++)
			missile(new/obj/techs/Overlays/EnergyBallBlast, usr, M)
			sleep(5)
		for(var/turf/T in view(usr,6))
			var/chance = roll(1,20)
			if(chance == 15)
				missile(new/obj/crushy, T, usr)
		usr.x = M:x+4
		usr.y = M:y
		usr.z = M:z
		for(var/loop, loop <= 4, loop++)
			missile(new/obj/techs/Overlays/EnergyBallBlast, usr, M)
			sleep(5)
		for(var/turf/T in view(usr,6))
			var/chance = roll(1,20)
			if(chance == 15)
				missile(new/obj/crushy, T, usr)
		usr.x = M:x
		usr.y = M:y-4
		usr.z = M:z
		for(var/loop, loop <= 4, loop++)
			missile(new/obj/techs/Overlays/EnergyBallBlast, usr, M)
			sleep(5)
		for(var/turf/T in view(usr,6))
			var/chance = roll(1,20)
			if(chance == 15)
				missile(new/obj/crushy, T, usr)
		usr.x = M:x-4
		usr.y = M:y
		usr.z = M:z
		for(var/loop, loop <= 4, loop++)
			missile(new/obj/techs/Overlays/EnergyBallBlast, usr, M)
			sleep(5)
		for(var/turf/T in view(usr,6))
			var/chance = roll(1,20)
			if(chance == 15)
				missile(new/obj/crushy, T, usr)
		sleep(5)
		usr.x = M:x-2
		usr.y = M:y+2
		usr.z = M:z
		for(var/loop, loop <= 4, loop++)
			missile(new/obj/techs/Overlays/EnergyBallBlast, usr, M)
			sleep(5)
		for(var/turf/T in view(usr,6))
			var/chance = roll(1,20)
			if(chance == 15)
				missile(new/obj/crushy, T, usr)
		sleep(5)
		usr.x = M:x+2
		usr.y = M:y+2
		usr.z = M:z
		for(var/loop, loop <= 4, loop++)
			missile(new/obj/techs/Overlays/EnergyBallBlast, usr, M)
			sleep(5)
		for(var/turf/T in view(usr,6))
			var/chance = roll(1,20)
			if(chance == 15)
				missile(new/obj/crushy, T, usr)
		sleep(5)
		usr.x = M:x+2
		usr.y = M:y-2
		usr.z = M:z
		for(var/loop, loop <= 4, loop++)
			missile(new/obj/techs/Overlays/EnergyBallBlast, usr, M)
			sleep(5)
		for(var/turf/T in view(usr,6))
			var/chance = roll(1,20)
			if(chance == 15)
				missile(new/obj/crushy, T, usr)
		sleep(5)
		usr.x = M:x-2
		usr.y = M:y-2
		usr.z = M:z
		for(var/loop, loop <= 4, loop++)
			missile(new/obj/techs/Overlays/EnergyBallBlast, usr, M)
			sleep(5)
		for(var/turf/T in view(usr,6))
			var/chance = roll(1,20)
			if(chance == 15)
				missile(new/obj/crushy, T, usr)
		sleep(5)
		usr.x = M:x
		usr.y = M:y+4
		usr.z = M:z
		for(var/loop, loop <= 4, loop++)
			missile(new/obj/techs/Overlays/EnergyBallBlast, usr, M)
			sleep(5)
		for(var/turf/T in view(usr,6))
			var/chance = roll(1,20)
			if(chance == 15)
				missile(new/obj/crushy, T, usr)
		sleep(5)
		usr.x = M:x
		usr.y = M:y+4
		usr.z = M:z
		usr.overlays += small_Power_ballz
		world << "<font color = red size = +1><B>[usr]<font color = white>: THIS IS THE END DICK HEAD!"
		sleep(20)
		world << "<font color = red size = +1><B>[usr]<font color = white>: IT IS IMPOSSIBLE TO SURVIVE!!"
		world << "<font color = red size = +1><B>[usr]<font color = white>: Now..."
		world << "<font color = red><B>[usr]<font color = white>: <font color = yellow size = +3>DIE!"
		usr.overlays -= small_Power_ballz
		missile(new/obj/techs/Overlays/Power_Ball_Centerz, usr, M)
		usr.x = M:x
		usr.y = M:y
		usr.z = M:z
		for(var/obj/techs/Overlays/Main/O in world)
			del O
		for(var/obj/techs/Overlays/Zelda/K in world)
			del K
		for(var/mob/Monster/Helper/L in world)
			del L
		new/obj/techs/Overlays/Crater_Center(M.loc)
		M.frozen = 0
		M.boxing = 0
		M.doing = 0
		M.zanzoken = 1
		M.loc = locate(55,8,3)
		for(var/mob in world)
			client.eye = usr
			client.perspective &= ~EYE_PERSPECTIVE
		M.dead = 1
		M.overlays += usr.halo
		usr.frozen = 0
		usr.doing = 0
		usr.boxing = 0
		usr.doing = 0
		usr.zanzoken = 1
		usr.icon_state = ""
		usr.client.eye = usr
		usr.client.perspective &= ~EYE_PERSPECTIVE
		world << "<font color = red size = +1><B>[usr]<font color = white>: Have fun in shit world you dead ass, muthafucka!"
		sleep(10)
		M.underlays -= M.big_hakke
		usr.x = t_x
		usr.y = t_y
		usr.z = t_z
		usr.client.eye = usr
		usr.client.perspective &= ~EYE_PERSPECTIVE