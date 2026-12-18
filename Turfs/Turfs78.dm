turf/name = "Legacy Of Dreams"
turf/Map_Turfs
	water
		icon = 'turf.dmi'
		icon_state = "water"
		density = 1
		unblowable = 1
	grassleft
		icon = 'turf.dmi'
		icon_state = "grassls"
		density = 0
	grassrigh
		icon = 'turf.dmi'
		icon_state = "grassrs"
		density = 0
	grasstop
		icon = 'turf.dmi'
		icon_state = "grasst"
		density = 0
	grassbot
		icon = 'turf.dmi'
		icon_state = "grassb"
		density = 0
	gravitypull
		icon = 'effects.dmi'
		icon_state="gravity pull"
		density = 0
		unblowable = 1
	building
		icon = 'ball builling.png'
		layer = 5
		density = 0
		unblowable = 1

	beach
		icon = 'turf.dmi'
		icon_state = "beach"
		Entered()
			if(usr.swim)
				usr.icon_state = ""
				usr.swim = 0
	beach2
		icon = 'turf.dmi'
		icon_state = "b2"
		Entered()
			if(usr.swim)
				usr.icon_state = ""
				usr.swim = 0
	beach3
		icon = 'turf.dmi'
		icon_state = "b3"
		Entered()
			if(usr.swim)
				usr.icon_state = ""
				usr.swim = 0
	beach4
		icon = 'turf.dmi'
		icon_state = "b4"
		Entered()
			if(usr.swim)
				usr.icon_state = ""
				usr.swim = 0
	beach5
		icon = 'turf.dmi'
		icon_state = "b5"
		Entered()
			if(usr.swim)
				usr.icon_state = ""
				usr.swim = 0
	beach6
		icon = 'turf.dmi'
		icon_state = "b6"
		Entered()
			if(usr.swim)
				usr.icon_state = ""
				usr.swim = 0
	beach7
		icon = 'turf.dmi'
		icon_state = "b7"
		Entered()
			if(usr.swim)
				usr.icon_state = ""
				usr.swim = 0
	beach8
		icon = 'turf.dmi'
		icon_state = "b8"
		Entered()
			if(usr.swim)
				usr.icon_state = ""
				usr.swim = 0
	beach9
		icon = 'turf.dmi'
		icon_state = "b9"
		Entered()
			if(usr.swim)
				usr.icon_state = ""
				usr.swim = 0
	icecliff
		icon = 'turf7.dmi'
		icon_state = "cliff"
		density = 1
	icecliff2
		icon = 'turf7.dmi'
		icon_state = "g6"
		density = 1
	icecliff3
		icon = 'turf7.dmi'
		icon_state = "g7"
		density = 1
	icecliff4
		icon = 'turf7.dmi'
		icon_state = "g8"
		density = 1
	icecliff5
		icon = 'turf7.dmi'
		icon_state = "g9"
		density = 1

	floo2
		icon = 'turf.dmi'
		icon_state = "floor 2"
		density = 0
	earth
		icon = 'objects.dmi'
		icon_state = "earth"
		density = 1
	space
		icon = 'space.dmi'
		icon_state = "space"
		density = 1
	spacefloor
		icon = 'turf.dmi'
		icon_state = "walk2"
		density = 0
	puddle
		icon = 'turf.dmi'
		icon_state = "puddle"
		density = 0
	rock2
		icon = 'turf.dmi'
		icon_state = "rock"
		density = 0
	spacefloor2
		icon = 'yemmasoffice.dmi'
		icon_state = "platform3"
		density = 0


	spacebuilding
		icon = 'yemmasoffice.dmi'
		icon_state = "platform2"
		density = 1

	spacebuilding2
		icon = 'turf.dmi'
		icon_state = "platform3"
		density = 1

	iceescarpment
		icon = 'turf7.dmi'
		icon_state = "acliff"
		density = 1
	iceescarpment
		icon = 'turf7.dmi'
		icon_state = "acliff"
		density = 1
	korinstower
		icon = 'korinstower.dmi'
		icon_state = "pole2"
		density = 1
	korinstower2
		icon = 'korinstower.dmi'
		icon_state = "pole"
		layer = 5
		Enter()

	ktfloor
		icon = 'korinstower.dmi'
		icon_state = "floor"
	ktfloor2
		icon = 'korinstower.dmi'
		icon_state = "floor2"
	ktfloor3
		icon = 'korinstower.dmi'
		icon_state = "floor3"
	ktfloor4
		icon = 'korinstower.dmi'
		icon_state = "floor4"
	ktfloor5
		icon = 'korinstower.dmi'
		icon_state = "floor5"
	ktfloor6
		icon = 'korinstower.dmi'
		icon_state = "floor6"
	ktfloor7
		icon = 'korinstower.dmi'
		icon_state = "floor7"
	ktfloor8
		icon = 'korinstower.dmi'
		icon_state = "floor8"
	ktfloor9
		icon = 'korinstower.dmi'
		icon_state = "floor9"
	iceescarpment2
		icon = 'turf7.dmi'
		icon_state = "acliff2"
		density = 1
	iceescarpment3
		icon = 'turf7.dmi'
		icon_state = "acliff3"
		density = 1

	icetree
		icon = 'turf7.dmi'
		icon_state = "tab"
	icetree2
		icon = 'turf7.dmi'
		icon_state = "tab2"
		density = 1
	icecave
		icon = 'turf7.dmi'
		icon_state = "cave"
		density = 1

	ice
		icon = 'turf7.dmi'
		icon_state = "grass"
		Entered()

	icewater
		icon = 'turf7.dmi'
		icon_state = "water"
	icewater2
		icon = 'turf7.dmi'
		icon_state = "water2"
		Entered()
			if(usr.swim)
				usr.icon_state = ""
				usr.swim = 0
	icetree3
		icon = 'turf7.dmi'
		icon_state = "tab3"
		layer = 5
	icetree4
		icon = 'turf7.dmi'
		icon_state = "tab4"
		layer = 5
	icetree5
		icon = 'turf7.dmi'
		icon_state = "tab5"
		layer = 5
	icetree6
		icon = 'turf7.dmi'
		icon_state = "tab6"
		layer = 5
	beach10
		icon = 'turf.dmi'
		icon_state = "b10"
		Entered()
			if(usr.swim)
				usr.icon_state = ""
				usr.swim = 0
	beach11
		icon = 'turf.dmi'
		icon_state = "b11"
		Entered()
			if(usr.swim)
				usr.icon_state = ""
				usr.swim = 0
	beach12
		icon = 'turf.dmi'
		icon_state = "b12"
		Entered()
			if(usr.swim)
				usr.icon_state = ""
				usr.swim = 0


	floor
		icon = 'Gravity.dmi'
		icon_state = "gravity floor"
		density = 0
	floor2
		icon = 'turf.dmi'
		icon_state = "floor2"
	sidewalk
		icon = 'yemmasoffice.dmi'
		icon_state = "floor"
		density = 0
		Entered()
			if(usr.swim)
				usr.icon_state = ""
				usr.swim = 0
	owclouds
		icon = 'snakeway.dmi'
		icon_state = "swclouds"
		density = 1
		unblowable = 1
	dirt
		icon = 'turf.dmi'
		icon_state = "dirt"
		Entered()
			if(usr.swim)
				usr.icon_state = ""
				usr.swim = 0
	dirt2
		icon = 'turf.dmi'
		icon_state = "d2"
	dirt3
		icon = 'turf.dmi'
		icon_state = "d3"
	dirt4
		icon = 'turf.dmi'
		icon_state = "d4"
	dirt5
		icon = 'turf.dmi'
		icon_state = "d5"

	cave4
		icon = 'turf.dmi'
		icon_state = "cliff1"
		density = 1



	cave2
		icon = 'turf.dmi'
		icon_state = "2"
		density = 1
	caveen
		Enter()
			usr<<"Start at the bottom if im going to climb the mountain"
			usr.icon_state = ""
			return

	caveen2
		Enter()
			usr<<"Go the other way down"
			usr.icon_state = ""
			return
	caveen3
		Enter()
			usr<<"Climb the mountain the other way"
			usr.icon_state = ""
			return
	cave3
		icon = 'turf.dmi'
		icon_state = "3"
		density = 1
	cave1
		icon = 'turf.dmi'
		icon_state = "cave"
		density = 1
	yemmabuilding
		icon = 'yemmabuilding.png'
		density = 1

	yemmawall
		icon = 'yemmasoffice.dmi'
		icon_state = "1"

		density = 1
	yemmawall2
		icon = 'yemmasoffice.dmi'
		icon_state = "2"
		density = 1

	yemmawall3
		icon = 'yemmasoffice.dmi'
		icon_state = "wall"

		density = 1
	yemmawall4
		icon = 'yemmasoffice.dmi'
		icon_state = "wall2"

	yemmafloor
		icon = 'yemmasoffice.dmi'
		icon_state = "floor"
	yemmaplatform
		icon = 'yemmasoffice.dmi'
		icon_state = "platform"
	yemmadoor
		icon = 'yammadoorway.png'
		density = 1

	snakeway
		icon = 'snakeway.dmi'
		icon_state = "1"

	snakeway2
		icon = 'snakeway.dmi'
		density = 1
		icon_state = "2"
		density = 0

		Entered()
			if(usr.density)
				usr.loc=locate(16,25,1)
				if(usr.warnings)
					return
				else
					usr << "<font color = #00ffff>>You fell off snakeway and into HFIL!"
	snakeway3
		icon = 'snakeway.dmi'
		icon_state = "3"
		density = 0

		Entered()
			if(usr.density)
				usr.loc=locate(16,25,1)
				if(usr.warnings)
					return
				else
					usr << "<font color = #00ffff>Fell off snakeway and into HFIL!"
	snakeway4
		icon = 'snakeway.dmi'
		icon_state = "4"
		density = 0

		Entered()
			if(usr.density)
				usr.loc=locate(17,25,1)
				if(usr.warnings)
					return
				else
					usr << "<font color = #00ffff>Fell off snakeway and into HFIL!"
	snakeway5
		icon = 'snakeway.dmi'
		icon_state = "5"
		density = 0

		Entered()
			if(usr.density)
				usr.loc=locate(17,27,1)
				if(usr.warnings)
					return
				else
					usr << "<font color = #00ffff>Fell off snakeway and into HFIL!"
	King_Kai
		icon = 'snakeway.dmi'
		icon_state = "p1"

	King_Kai2
		icon = 'snakeway.dmi'
		icon_state = "p2"

	King_Kai3
		icon = 'snakeway.dmi'
		icon_state = "p3"

	King_Kai4
		icon = 'snakeway.dmi'
		icon_state = "p4"

	sand
		icon = 'Turfs.dmi'
		icon_state = "grass"
		density = 0

		Entered()
			if(usr.swim)
				usr.icon_state = ""
				usr.swim = 0


	treee1
		icon='treeol.PNG'
		layer = 12
		density =0
	treee2
		icon='treeon.PNG'
		layer = 12
		density =0
	wall
		icon = 'Turfs.dmi'
		icon_state = "8"
		density = 1
	capsulecorp
		icon = 'capsulecorp.png'
		density = 1
		unblowable = 1
	wall2
		icon = 'Turfs.dmi'
		icon_state = "9"
		density = 1
	wall3
		icon = 'Turfs.dmi'
		icon_state = "4"
		density = 1
	wall4
		icon = 'Turfs.dmi'
		icon_state = "5"
		density = 1
	tiles
		icon = 'Turfs.dmi'
		icon_state = "14"
		density = 0

	flowers
		icon = 'turf.dmi'
		icon_state = "flowers"
	flowers2
		icon = 'turf.dmi'
		icon_state = "flowers2"

	HFILBush
		icon = 'HFIL.dmi'
		icon_state = "1"
		layer = 5
	HFILBush2
		icon = 'HFIL.dmi'
		icon_state = "2"
		density = 1
	HFILBush3
		icon = 'HFIL.dmi'
		icon_state = "3"
		density = 1
	HFILBush4
		icon = 'HFIL.dmi'
		icon_state = "4"
		layer = 5
	HFILBush5
		icon = 'HFIL.dmi'
		icon_state = "5"
		layer = 5
	HFILBush6
		icon = 'HFIL.dmi'
		icon_state = "6"
		layer = 5
	HFILBush7
		icon = 'HFIL.dmi'
		icon_state = "7"
		layer = 5
	HFILBush8
		icon = 'HFIL.dmi'
		icon_state = "8"
		layer = 5
	HFILBush9
		icon = 'HFIL.dmi'
		icon_state = "9"
		layer = 5
	HFILBush10
		icon = 'HFIL.dmi'
		icon_state = "10"
		layer = 5
	HFILBush11
		icon = 'HFIL.dmi'
		icon_state = "11"
		layer = 5
	HFILBush12
		icon = 'HFIL.dmi'
		icon_state = "12"
		layer = 5
		Entered()
			if(usr.swim)
				usr.icon_state = ""
				usr.swim = 0
	grass
		icon = 'Turfs.dmi'
		icon_state = "grass"
		density = 0
		Entered()
			if(usr.swim)
				usr.icon_state = ""
				usr.swim = 0

	ngrass
		icon = 'turf3.dmi'
		icon_state = "ngrass"
		density = 0
		Entered()
			if(usr.swim)
				usr.icon_state = ""
				usr.swim = 0
	ngrass2
		icon = 'turf3.dmi'
		icon_state = "ng6"
		density = 0
	ngrass3
		icon = 'turf3.dmi'
		icon_state = "ng7"
		density = 0
	nt1
		icon = 'turf3.dmi'
		icon_state = "nt"
		density = 0
	nt2
		icon = 'turf3.dmi'
		icon_state = "nt2"
		density = 0
	nt3
		icon = 'turf3.dmi'
		icon_state = "nt3"
		density = 0
	nt5
		icon = 'turf3.dmi'
		icon_state = "nt5"
		density = 0
	nt4
		icon = 'turf3.dmi'
		icon_state = "nt4"
		density = 1

	nt5
		icon = 'turf3.dmi'
		icon_state = "5"
		density = 1
	nt6
		icon = 'turf3.dmi'
		icon_state = "6"
		density = 1
	nt7
		icon = 'turf3.dmi'
		icon_state = "7"
		density = 1
	nt8
		icon = 'turf3.dmi'
		icon_state = "8"
		density = 1
	nt9
		icon = 'turf3.dmi'
		icon_state = "9"
		density = 1
	nt10
		icon = 'turf3.dmi'
		icon_state = "10"
		density = 1
	nt11
		icon = 'turf3.dmi'
		icon_state = "11"
		density = 1
	nt12
		icon = 'turf3.dmi'
		icon_state = "12"
		density = 1
	nt13
		icon = 'turf3.dmi'
		icon_state = "13"
		density = 1
	nt14
		icon = 'turf3.dmi'
		icon_state = "14"
		density = 1
	nt15
		icon = 'turf3.dmi'
		icon_state = "15"
		density = 1
	nt16
		icon = 'turf3.dmi'
		icon_state = "16"
		density = 1

	ngrass4
		icon = 'turf3.dmi'
		icon_state = "ng8"
		density = 0
	ngrass4
		icon = 'turf3.dmi'
		icon_state = "ng9"
		density = 0
	nwater
		icon = 'turf3.dmi'
		icon_state = "nwater"
		density = 0
		Entered(mob/M)
			if(istype(M,/mob/npc))
				return
			else
				if(ismob(M) && M.client)
					if(M.flight ==0)
						M.icon_state = "swim"
						M.swim = 1
						var/gain = rand(1,2)
						if(gain)
							M.exp += rand(1,150)
							M.speed += rand(50,150)
							M.LevelUp()
						else
							..()
					if(usr.flight)
						return ..()
				return 0

	exitgrass
		Entered()
			usr.inhbtc = 0
	grass2
		icon = 'Turfs.dmi'
		icon_state = "grass"
		density = 0
		Entered()
			if(usr.swim )
				usr.icon_state = ""
				usr.swim = 0
			var/grav = rand(1,8)
			if(grav == 1)
				usr.exp += rand(1,100)
				usr.stamina-= rand(1,10)
				usr.maxpowerlevel += rand(1,300)
				usr << "The full force of the gravity strains your body"
				usr.LevelUp()
				usr.Level()
			if(grav ==5)
				usr.exp += rand(1,200)
				usr.stamina-= rand(1,20)
				usr.maxpowerlevel += rand(1,300)
				usr << "You feel the intense gravity pulling down on your body"
				usr.LevelUp()
				usr.Level()
			if(grav ==8)
				usr.exp += rand(1,50)
				usr.maxpowerlevel += rand(1,300)
				usr.stamina-= rand(1,25)
				usr << "The heavy gravity pull strains your body"
				usr.LevelUp()
				usr.Level()
			else
				usr.LevelUp()
				usr.Level()
	walll
		icon = 'Turfs.dmi'
		icon_state = "8"
		density = 1

	walll2
		icon = 'Turfs.dmi'
		icon_state = "9"
		density = 1

	arena
		icon = 'Arena.dmi'
		icon_state = "1"

	arena2
		icon = 'Arena.dmi'
		icon_state = "2"
		Enter()
	arena3
		icon = 'Arena.dmi'
		icon_state = "3"
		Enter()
	arena4
		icon = 'Arena.dmi'
		icon_state = "4"
		Enter()
	arena5
		icon = 'Arena.dmi'
		icon_state = "5"
		Enter()
	arena6
		icon = 'Arena.dmi'
		icon_state = "6"
		Enter()
	arena7
		icon = 'Arena.dmi'
		icon_state = "7"
		Enter()
	arena8
		icon = 'Arena.dmi'
		icon_state = "8"
		Enter()
	arena9
		icon = 'Arena.dmi'
		icon_state = "9"
		Enter()
	arena10
		icon = 'Arena.dmi'
		icon_state = "10"
		Enter()
	arena11
		icon = 'Arena.dmi'
		icon_state = "11"
		Enter()
	arena12
		icon = 'Arena.dmi'
		icon_state = "12"
		Enter()
	arena13
		icon = 'Arena.dmi'
		icon_state = "13"
		Enter()
	arena14
		icon = 'Arena.dmi'
		icon_state = "14"
	arena15
		icon = 'yemmasoffice.dmi'
		icon_state = "platform3"
	arena16
		icon = 'Arena.dmi'
		icon_state = "16"
	arena17
		icon = 'Arena.dmi'
		icon_state = "17"
		density = 0
	arena18
		icon = 'yemmasoffice.dmi'
		icon_state = "platform"
		density = 0
	arena19
		icon = 'Arena.dmi'
		icon_state = "17"
		density = 0

	clouds
		icon = 'korinstower.dmi'
		icon_state = "clouds"
		density = 1
		unblowable = 1
	dbncliff1
		icon = 'lodcliffs.dmi'
		icon_state = "1"
		density = 1
	dbncliff2
		icon = 'lodcliffs.dmi'
		icon_state = "2"
		density = 1
	dbncliff3
		icon = 'lodcliffs.dmi'
		icon_state = "3"
		density = 1
	dbncliff4
		icon = 'lodcliffs.dmi'
		icon_state = "4"
		density = 1
	dbncliff5
		icon = 'lodcliffs.dmi'
		icon_state = "5"
		density = 1
	dbncliff6
		icon = 'lodcliffs.dmi'
		icon_state = "6"
		density = 1
	dbncliff7
		icon = 'lodcliffs.dmi'
		icon_state = "7"
		density = 1
	dbncliff8
		icon = 'lodcliffs.dmi'
		icon_state = "8"
		density = 1
	dbncliff9
		icon = 'lodcliffs.dmi'
		icon_state = "9"
		density = 1
	dbncliff10
		icon = 'lodcliffs.dmi'
		icon_state = "10"
		density = 1
	dbncliff11
		icon = 'lodcliffs.dmi'
		icon_state = "11"
		density = 1
	dbncliff12
		icon = 'lodcliffs.dmi'
		icon_state = "12"
		density = 1
	dbncliff13
		icon = 'lodcliffs.dmi'
		icon_state = "13"
		density = 1
	dbncliff14
		icon = 'lodcliffs.dmi'
		icon_state = "14"
		density = 1
	dbncliff15
		icon = 'lodcliffs.dmi'
		icon_state = "15"
		density = 1
	dbncliff16
		icon = 'lodcliffs.dmi'
		icon_state = "16"
		density = 1
	dbncliff17
		icon = 'lodcliffs.dmi'
		icon_state = "17"
		density = 1
	dbncliff18
		icon = 'lodcliffs.dmi'
		icon_state = "18"
		density = 1

	caps
		icon = 'caps.dmi'
		density = 1
	khw
		icon = 'korinstower.dmi'
		icon_state = "fountain"
		density = 1
	kamilookout
		icon = 'kamilookout.png'
		density = 0
	nh1
		icon = 'namek.dmi'
		icon_state = "nh1"
		density = 1
	nh2
		icon = 'namek.dmi'
		icon_state = "nh2"
		density = 1
	nh3
		icon = 'namek.dmi'
		icon_state = "nh3"
		density = 1
	nh4
		icon = 'namek.dmi'
		icon_state = "nh4"
		layer = 5
	nh5
		icon = 'namek.dmi'
		icon_state = "nh5"
		layer = 5
	nh6
		icon = 'namek.dmi'
		icon_state = "nh6"
		layer = 5
	nh7
		icon = 'namek.dmi'
		icon_state = "nh7"
		layer=MOB_LAYER+2
	nh8
		icon = 'namek.dmi'
		icon_state = "nh8"
		layer=MOB_LAYER+2
	nh9
		icon = 'namek.dmi'
		icon_state = "nh9"
		layer=MOB_LAYER+2

	Blood2
		icon = 'HFIL.dmi'
		icon_state = "bloodpop"
		density = 0
	flower33
		icon = 'Turf.dmi'
		icon_state = "flower33"

	void
		icon = 'turf.dmi'
		icon_state = "void"
		density=1
		opacity=1



	yemmabuilding
		icon = 'yemmabuilding.png'
		density = 1

	HFILcliff
		icon = 'HFIL.dmi'
		icon_state = "cliff"
		density = 1
	HFILcliff2
		icon = 'HFIL.dmi'
		icon_state = "cliff2"
		density = 1
		Enter()
			if(usr.paralyze)
				return
			usr.icon_state = "jump"
			var/grav = rand(1,3)
			if(grav == 1)
				usr.y = y-1
			if(grav ==3 )
				usr.busy = 0
				usr.paralyze = 0
				usr.y = y+1
				usr.kistr+=rand(1,200)
				usr.kidef+=rand(1,200)
				usr.exp+=rand(1,50)
				usr.LevelUp()
				usr.Level()
			usr.busy = 1
			usr.paralyze = 1
			sleep(20)
			usr.paralyze = 0
			usr.busy = 0
			usr.y = y+1
			usr.kistr+=rand(1,50)
			usr.kidef+=rand(1,50)
			usr.LevelUp()
			usr.Level()
	HFILcliff3
		icon = 'HFIL.dmi'
		icon_state = "cliff3"
		density = 1
		Enter()
			if(usr.paralyze)
				return
			usr.icon_state = "jump"
			var/grav = rand(1,3)
			if(grav==1)
				usr.y = y+1
			if(grav ==2)
				usr.paralyze = 0
				usr.busy = 0
				usr.kistr+=rand(1,200)
				usr.kidef+=rand(1,200)
				usr.exp+=rand(1,50)
				usr.LevelUp()
				usr.Level()
				usr.y = y-1
			usr.busy = 1
			usr.paralyze = 1
			sleep(20)
			usr.paralyze = 0
			usr.busy = 0
			usr.y = y-1
			usr.kistr+=rand(1,50)
			usr.kidef+=rand(1,50)
			usr.LevelUp()
			usr.Level()
	blank
		Enter()
			usr.icon_state = ""
	grav1
		icon ='Turfs.dmi'
		icon_state = "grass"
		Entered()
			if(usr.swim)
				usr.icon_state = ""
				usr.swim = 0
			var/grav = rand(1,10)
			if(grav == 1)
				usr.exp += rand(1,50)
				usr.stamina-= rand(1,10)
				usr.maxpowerlevel += rand(1,100)
				usr << "The full force of the gravity strains your body"
				usr.LevelUp()
				usr.Level()
			if(grav ==2)
				usr.exp += rand(1,50)
				usr.stamina-= rand(1,10)
				usr.maxpowerlevel += rand(1,100)
				usr << "You feel the intense gravity pulling down on your body"
				usr.LevelUp()
				usr.Level()
			if(grav ==3)
				usr.exp += rand(1,50)
				usr.stamina-= rand(1,10)
				usr.maxpowerlevel += rand(1,100)
				usr << "The heavy gravity strains your body"
				usr.LevelUp()
				usr.Level()
			if(grav ==4)
				usr.exp += rand(1,50)
				usr.stamina-= rand(1,10)
				usr.maxpowerlevel += rand(1,100)
				usr << "Intense gravity hits you hard"
				usr.LevelUp()
				usr.Level()
			else
				usr.LevelUp()
				usr.Level()


	HFILcliff4
		icon = 'HFIL.dmi'
		icon_state = "cliff4"
		density = 1
	HFILcliff5
		icon = 'HFIL.dmi'
		icon_state = "cliff5"
		density = 1
	HFILcliff6
		icon = 'HFIL.dmi'
		icon_state = "cliff6"
		density = 1
	HFILcliff7
		icon = 'HFIL.dmi'
		icon_state = "cliff7"
		density = 1
	HFILcliff8
		icon = 'HFIL.dmi'
		icon_state = "cliff8"
		density = 1
	floor4
		icon = 'Turfs.dmi'
		icon_state = "14"
	floor8
		icon = 'Turfs.dmi'
		icon_state = "2"
	floor7
		icon = 'Turfs.dmi'
		icon_state = "155"
		density = 1
	floor5
		icon = 'Turfs.dmi'
		icon_state = "23"
		density = 1

	sidewalk2
		icon = 'Arena.dmi'
		icon_state = "1"
		Entered()
			if(usr.swim)
				usr.icon_state = ""
				usr.swim = 0

	road
		icon = 'turf.dmi'
		icon_state = "road"

	out3
		Entered()
			usr.loc=locate(102,107,2)
	Enter3
		Enter()
			usr.loc=locate(59,2,3)
	out4
		Entered()
			usr.loc=locate(102,108,2)
	Enter4
		Enter()
			usr.loc=locate(59,1,3)

	EnterInto

		Enter()
			usr.loc=locate(106,2,1)
	enter1
		Entered()
			usr.loc=locate (53,2,1)
	out1
		Entered()
			usr.loc=locate (171,73,2)
	EnterOut

		Enter()
			usr.loc=locate(102,192,1)
	density
		Enter()
			density = 1

	out5
		Entered()
			usr.loc=locate(138,53,2)
	Enter5
		Enter()
			usr.loc=locate(134,195,3)

	out6
		Entered()
			usr.loc=locate(33,178,5)
	Enter6
		Enter()
			usr.loc=locate(108,193,3)
	out7
		Entered()
			usr.loc=locate(110,60,2)
	Enter7
		Enter()
			usr.loc=locate(97,189,3)
	out8
		Entered()
			usr.loc=locate(109,93,2)
	Enter8
		Enter()
			usr.loc=locate(65,193,3)
	out9
		Entered()
			usr.loc=locate(89,87,2)
	Enter9
		Enter()
			usr.loc=locate(49,191,3)
	out10
		Entered()
			usr.loc=locate(79,78,2)
	Enter10
		Enter()
			usr.loc=locate(5,190,3)
	out11
		Entered()
			usr.loc=locate(126,67,2)
	Enter11
		Enter()
			usr.loc=locate(156,194,3)
	out12
		Entered()
			usr.loc=locate(82,104,2)
	Enter12
		Enter()
			usr.loc=locate(185,2,3)
	out13
		Entered()
			usr.loc=locate(83,104,2)
	Enter13
		Enter()
			usr.loc=locate(186,2,3)
	out13
		Entered()
			usr.loc=locate(83,104,2)
	Enter14
		Enter()
			usr.loc=locate(11,76,3)
			usr.grav = 0
	out14
		Entered()
			usr.loc=locate(82,104,2)
			usr.grav = 0
	Enter15
		Enter()
			usr.loc=locate(12,76,3)
			usr.grav = 0
	out15
		Entered()
			usr.loc=locate(83,104,2)
			usr.grav = 0
	Enter16
		Enter()
			usr.loc=locate(136,95,3)
	out16
		Entered()
			usr.loc=locate(137,72,2)
	out17
		Entered()
			usr.loc=locate(138,72,2)
	Enter17
		Enter()
			usr.loc=locate(137,95,3)
	out18
		Entered()
			usr.loc=locate(128,15,2)
	Enter18
		Enter()
			usr.loc=locate(25,166,3)
	out19
		Entered()
			usr.loc=locate(134,9,2)
	Enter19
		Enter()
			usr.loc=locate(62,167,3)
	window2
		icon = 'windows.dmi'
		icon_state = "window"
		density = 1
	window
		icon = 'windows.dmi'
		icon_state = "window2"
		density = 1


	c1
		icon = 'kamehouse.dmi'
		icon_state ="c1"
	c2
		icon = 'kamehouse.dmi'
		icon_state ="c2"
	c3
		icon = 'kamehouse.dmi'
		icon_state ="c3"
		layer=MOB_LAYER+25
	c4
		icon = 'kamehouse.dmi'
		icon_state ="c4"
		layer=MOB_LAYER+25
	c5
		icon = 'kamehouse.dmi'
		icon_state ="c5"
		layer=MOB_LAYER+25
	c6
		icon = 'kamehouse.dmi'
		icon_state ="c6"
		layer=MOB_LAYER+25
turf/KH
	kamehouse
		icon = 'RoshiIsland.dmi'
		icon_state = "1"
	kamehouse2
		icon = 'RoshiIsland.dmi'
		icon_state = "2"
	kamehouse3
		icon = 'RoshiIsland.dmi'
		icon_state = "3"
	kamehouse4
		icon = 'RoshiIsland.dmi'
		icon_state = "4"
		density = 1
	kamehouse5
		icon = 'RoshiIsland.dmi'
		icon_state = "5"
	kamehouse6
		icon = 'RoshiIsland.dmi'
		icon_state = "6"
		density = 1
	kamehouse7
		icon = 'RoshiIsland.dmi'
		icon_state = "7"
		density = 1
	kamehouse8
		icon = 'RoshiIsland.dmi'
		icon_state = "8"
		density = 1
	kamehouse9
		icon = 'RoshiIsland.dmi'
		icon_state = "9"
		density = 1
	kamehouse10
		icon = 'RoshiIsland.dmi'
		icon_state = "10"
		density = 1
	kamehouse11
		icon = 'RoshiIsland.dmi'
		icon_state = "11"
		density = 1
	kamehouse12
		icon = 'RoshiIsland.dmi'
		icon_state = "12"
		density = 1
	kamehouse13
		icon = 'RoshiIsland.dmi'
		icon_state = "13"
		density = 1
	kamehouse14
		icon = 'RoshiIsland.dmi'
		icon_state = "14"
		density = 1
	kamehouse15
		icon = 'RoshiIsland.dmi'
		icon_state = "15"
		density = 1
	kamehouse16
		icon = 'RoshiIsland.dmi'
		icon_state = "16"
		layer = 5
	kamehouse17
		icon = 'RoshiIsland.dmi'
		icon_state = "17"
		layer = 5
	kamehouse18
		icon = 'RoshiIsland.dmi'
		icon_state = "18"
		layer = 5
	kamehouse19
		icon = 'RoshiIsland.dmi'
		icon_state = "19"
		layer = 5
	kamehouse20
		icon = 'RoshiIsland.dmi'
		icon_state = "20"
		layer = 5
	kamehouse21
		icon = 'RoshiIsland.dmi'
		icon_state = "21"
		layer = 5
	kamehouse22
		icon = 'RoshiIsland.dmi'
		icon_state = "22"
		layer = 5
	kamehouse23
		icon = 'RoshiIsland.dmi'
		icon_state = "23"
		layer = 5
	kamehouse24
		icon = 'RoshiIsland.dmi'
		icon_state = "24"
		layer = 5
	kamehouse25
		icon = 'RoshiIsland.dmi'
		icon_state = "25"
		layer = 5
	kamehouse26
		icon = 'RoshiIsland.dmi'
		icon_state = "26"
		layer = 5
	kamehouse27
		icon = 'RoshiIsland.dmi'
		icon_state = "27"
		layer = 5
	kamehouse28
		icon = 'RoshiIsland.dmi'
		icon_state = "28"
		layer = 5
turf/GH2
	gk
		icon = 'house.dmi'
		icon_state = "1"
		density = 1
	gk2
		icon = 'house.dmi'
		icon_state = "2"
		density = 1
	gk3
		icon = 'house.dmi'
		icon_state = "3"
		density = 1
	gk4
		icon = 'house.dmi'
		icon_state = "4"
		density = 1
	gk5
		icon = 'house.dmi'
		icon_state = "5"
		density = 1
	gk6
		icon = 'house.dmi'
		icon_state = "6"
	gk7
		icon = 'house.dmi'
		icon_state = "7"
		layer = 5
	gk8
		icon = 'house.dmi'
		icon_state = "8"
		layer = 5
	gk9
		icon = 'house.dmi'
		icon_state = "9"
		layer = 5
turf/GH
	gokuhouse
		icon = 'GokuHouse.dmi'
		icon_state = "1"
		density = 1
	gokuhouse2
		icon = 'GokuHouse.dmi'
		icon_state = "2"
		density = 1
	gokuhouse3
		icon = 'GokuHouse.dmi'
		icon_state = "3"
		density = 1
	gokuhouse4
		icon = 'GokuHouse.dmi'
		icon_state = "4"
	gokuhouse5
		icon = 'GokuHouse.dmi'
		icon_state = "5"
		density = 1
	gokuhouse6
		icon = 'GokuHouse.dmi'
		icon_state = "6"
		density = 1
	gokuhouse7
		icon = 'GokuHouse.dmi'
		icon_state = "7"
		density = 1
	gokuhouse8
		icon = 'GokuHouse.dmi'
		icon_state = "8"
		density = 1
	gokuhouse9
		icon = 'GokuHouse.dmi'
		icon_state = "9"
		density = 1
	gokuhouse10
		icon = 'GokuHouse.dmi'
		icon_state = "10"
		density = 1
	gokuhouse11
		icon = 'GokuHouse.dmi'
		icon_state = "11"
		layer = 5
	gokuhouse12
		icon = 'GokuHouse.dmi'
		icon_state = "12"
		layer = 5
	gokuhouse13
		icon = 'GokuHouse.dmi'
		icon_state = "13"
		layer = 5
	gokuhouse14
		icon = 'GokuHouse.dmi'
		icon_state = "14"
		layer = 5
	gokuhouse15
		icon = 'GokuHouse.dmi'
		icon_state = "15"
		layer = 5

turf/RH
	house
		icon = 'house.dmi'
		icon_state ="1"
	house2
		icon = 'house.dmi'
		icon_state ="2"
	house3
		icon = 'house.dmi'
		icon_state ="3"
	house4
		icon = 'house.dmi'
		icon_state ="4"
		density = 1
	house5
		icon = 'house.dmi'
		icon_state ="5"
		density = 1
	house6
		icon = 'house.dmi'
		icon_state ="6"
		density = 1
	house7
		icon = 'house.dmi'
		icon_state ="7"
		layer = 5
	house8
		icon = 'house.dmi'
		icon_state ="8"
		layer = 5
	house9
		icon = 'house.dmi'
		icon_state ="9"
		layer = 5

//Gravitron//
mob/var/grav = 0
mob/var/grav2 = 0
obj/Gravitron
	icon = 'objects.dmi'
	name = "Grav Machine"
	icon_state = "gravity off"
	density = 1
	verb
		Gravity()
			set category = "Physical"
			set src in oview(1)
			var/howmuch = input("How much gravity would you like?(500 maxpowerlevel Recomended)") as num|null
			if(howmuch < 0)
				usr << "Thats not possible."
			if(howmuch||!howmuch)
				usr.grav2 = 0
				usr.grav = 0
				usr << "Turned off the gravity..."
				src.icon_state = "gravity off"
			if(howmuch > 1 && howmuch <= 1000)
				if(usr.grav2 >= 1)
					usr << "Grav Machine: Please set the gravity to 0."
				if(!usr.grav2||usr.grav2 == null)
					usr << "The machine turned on..."
					src.icon_state = "gravity on"
					usr.grav = 1
					usr.grav2 = howmuch
					view(3)<<"<font color = #00ffff>[usr] sets the gravity to: <font color = #00ffff>[howmuch]"
					usr.grav2 = howmuch
			if(howmuch > 500)
				usr << "The gravitron cannot withstand more than 1000x gravity."

obj/Gravitrontwo
	icon = 'objects.dmi'
	icon_state = "gravity off"
	name = "Grav Machine 2"
	density = 1
	verb
		Gravity()
			set category = "Physical"
			set src in oview(1)
			var/howmuch = input("How much gravity would you like?(10k maxpowerlevel Recomended)") as num|null
			if(howmuch < 0)
				usr << "Thats not possible."
			if(howmuch||!howmuch)
				usr.grav = 0
				usr.grav2 = 0
				usr << "Turned off the gravity..."
				src.icon_state = "gravity off"
			if(howmuch > 1 && howmuch <= 10000)
				if(usr.grav2 >= 1)
					usr << "Grav Machine: Please set the gravity to 0."
				if(usr.grav == 0||usr.grav == null)
					usr << "The machine turned on..."
					src.icon_state = "gravity on"
					usr.grav2 = howmuch
					usr.grav = 1
					view(3)<<"<font color = #00ffff>[usr] sets the gravity to: <font color = #00ffff>[howmuch]"
			if(howmuch > 10000)
				usr << "The gravitron cannot withstand more than 10000x gravity."
obj/Gravitronthree
	icon = 'objects.dmi'
	icon_state = "gravity off"
	name = "Grav Machine 3"
	density = 1
	verb
		Gravity()
			set category = "Physical"
			set src in oview(1)
			var/howmuch = input("How much gravity would you like?(100,000 maxpowerlevel Recomended)") as num|null
			if(howmuch < 0)
				usr << "Thats not possible."
			if(howmuch||!howmuch == 0)
				usr.grav = 0
				usr.grav2 = 0
				usr << "Turned off the gravity..."
				src.icon_state = "gravity off"
			if(howmuch > 1 && howmuch <= 100000)
				if(usr.grav2 >= 1)
					usr << "Grav Machine: Please set the gravity to 0."
				if(usr.grav == 0||usr.grav == null)
					usr << "The machine turned on..."
					src.icon_state = "gravity on"
					usr.grav = howmuch
					usr.grav2 = 1
					view(3)<<"<font color = #00ffff>[usr] sets the gravity to: <font color = #00ffff>[howmuch]"
			if(howmuch > 100000)
				usr << "The gravitron cannot withstand more than 100000x gravity."
obj/Gravitronfour
	icon = 'objects.dmi'
	icon_state = "gravity off"
	density = 1
	name = "Grav Machine 4"
	verb
		Gravity()
			set category = "Physical"
			set src in oview(1)
			var/howmuch = input("How much gravity would you like? (1000k maxpowerlevel Recomended)") as num|null
			if(howmuch < 0)
				usr << "Thats not possible."
			if(howmuch == 1||howmuch == 0)
				usr.grav = 0
				usr.grav2 = 0
				usr << "Turned off the gravity..."
				src.icon = 'objects.dmi'
				src.icon_state = "gravity off"
			if(howmuch > 1 && howmuch <= 250000)
				if(usr.grav2 >= 1)
					usr << "Grav Machine: Please set the gravity to 0."
				if(!usr.grav2 ||usr.grav2 == null)
					usr << "The machine turned on..."
					src.icon_state = "gravity on"
					usr.grav = 1
					usr.grav2 = howmuch
					view(3)<<"<font color = #00ffff>[usr] sets the gravity to: <font color = #00ffff>[howmuch]"
			if(howmuch > 1000000)
				usr << "The gravitron cannot withstand more than 250000x gravity."



turf
	gravfloor
		icon = 'turf.dmi'
		icon_state = "platform"
		Entered()
			usr.Level()
			usr.LevelUp()
			if(usr.powerlevel <= 1)
				usr.deathcheck()
				return
			if(usr.stamina<=5&&usr.grav == 1)
				usr.grav2=0
				usr.grav = 0
				alert("The Gravity Turns off because you have no more stamina left")
				return
			else
				if(usr.grav)
					var/success = rand(1,10)
					if(success == 2)
						src << "Full force of the gravity strains your body!"
						usr.powerlevel -= usr.grav
						usr.deathcheck()
					if(success == 10)
						usr.stamina-=(rand(1,10))
						usr.exp+=rand(1,200)
						usr.maxpowerlevel += usr.grav
						usr.powerlevel -= usr.grav2
						src << "The gravity strains your body!"
						usr.deathcheck()
						usr.LevelUp()
					if(success == 3)
						usr.stamina-=(rand(1,35))
						usr.exp+=rand(1,200)
						usr.maxpowerlevel += usr.grav2 / 4
						src << "Your body feels weak from the gravity pull"
						usr.powerlevel -= usr.grav2
						usr.deathcheck()
						usr.LevelUp()
					if(success == 4)
						usr.stamina-=(rand(1,20))
						usr.exp+=rand(1,200)
						usr.maxpowerlevel += usr.grav / 2 / 2
						usr.powerlevel -= usr.grav2
						usr.deathcheck()
						src << "You feel the full force of the gravity!"
						usr.LevelUp()
					else
						..()

atom/proc/Bumped(atom/movable/A)
atom/movable/Bump(atom/A)
     ..()
     A.Bumped(src)

obj
	icon = 'Door.dmi'
	name = ""

	Door
		density = 1
		icon_state = "door"
		var/open = 0
		layer = 5
		Bumped()
			if(src.open == 0)
				src.icon_state = "door 2-2"
				src.density = 0
				sleep(20)
				src.icon_state = "door"
				src.density = 1
		Enter()
			if(src.open == 0)
				return

turf/Title_Screen

	Title
		icon = 'title.png'
		layer = 12