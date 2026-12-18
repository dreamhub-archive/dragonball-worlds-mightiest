mob/var/learn_sense = 0
mob/var/learn_buku = 0
mob/var/learn_enrage = 0
mob/var/learn_aura = 0
mob/var/learn_powerdown = 0
mob/var/learn_powerup = 0
mob/var/learn_hell_gren = 0
mob/var/learn_oozaru = 0
mob/var/learn_stone = 0
mob/var/learn_ghost_attack = 0
mob/var/learn_split_form = 0
mob/var/learn_kill_split = 0
mob/var/learn_Revenge_Ball = 0
mob/var/learn_mouth_blast = 0
mob/var/learn_hell_flash = 0
mob/var
	learn_Dbeam = 0
	learn_Kdisk = 0
	learn_GD = 0
	learn_RKB = 0
	learn_FF = 0
	learn_masenko = 0
	learn_geno = 0
	learn_beamcannon = 0
	learn_superk
	learn_Dodon_Ray = 0
	learn_Hyper_Tornado = 0
	learn_SS_Deadly_Bomb = 0
	learn_Vanishing_Ball = 0
	learn_Crusher_Ball = 0
	learn_Rocket_Fist = 0
	learn_Trap_Ball = 0
	learn_Ultimate_Revenge_Ball = 0
	learn_Wolf_Fang_Fist = 0
	learn_Big_Bang_Kamehameha = 0
mob
	proc
		Skill_Gain()
			if(istype(src,/mob/PC))
				if(src.level >= 5)
					if(!src.learn_sense)
						src << "<center><font color = white> .:: You learn to Sense Energy ::.</font></center></center>"
						src.verbs += /mob/learn/verb/Sense
						src.learn_sense = 1

				if(src.race == "Saiyan"|| src.race == "Tuffle"|| src.race == "Mystic Roisu")
					if(src.level >= 500)
						if(!src.learn_FF)
							src << "<center><font color = white> .:: You learn Final Flash ::.</font></center></center>"
							src.verbs += /mob/learn/verb/Final_Flash
							src.learn_FF = 1

				if(src.race == "Saiyan")
					if(src.level >= 15)
						if(!src.learn_oozaru)
							src << "<center><font color = white> .:: You learn to make false moons ::.</font></center></center>"
							src.verbs += /mob/learn/Saiyan/verb/Fake_Moon
							src.learn_oozaru = 1
					if(src.level >= 500)
						if(!src.learn_x10_kame)
							src << "<center><font color = white> .:: You learn X10 Kamehameha ::.</font></center></center>"
							src.verbs += /mob/learn/Saiyan/verb/X10_Kamehameha
							src.learn_x10_kame = 1

				if(src.level >= 10)
					if(!src.learn_buku)
						src << "<center><font color = white> .:: You learn to Fly ::.</font></center></center>"
						src.verbs += /mob/learn/verb/Fly
						src.learn_buku = 1

				if(src.level >= 15)
					if(!src.learn_enrage)
						src << "<center><font color = white> .:: You learn to Unleash your Rage ::.</font></center></center>"
						src.verbs += /mob/learn/verb/Unleash_Rage
						src.learn_enrage = 1

				if(level >= 10)
					if(!src.learn_aura)
						src << "<center><font color = white> .:: You learn to create an Aura ::.</font></center></center>"
						src.verbs += new/mob/learn/verb/Aura
						src.learn_aura = 1

				if(level >= 20000)
					if(!src.learn_combo)
						src << "<center><font color = white> .:: You learn to Perform Combos ::.</font></center></center>"
						src.verbs += new/mob/learn/verb/Combo
						src.learn_combo = 1

				if(src.level >= 25)
					if(!src.learn_powerdown)
						src << "<center><font color = white> .:: You learn to Power Down  ::.</font></center></center>"
						src.verbs += /mob/learn/verb/Power_Down
						src.learn_powerdown = 1
				if(src.level >= 125)
					if(!src.pk)
						world << "<FONT color = #F3982D>Training Information: \white [src] has now become a permanent Combatant"
						src.pk = 1
						src.it_blocked = 0

				if(src.level >= 25)
					if(!src.learn_powerup)
						src << "<center><font color = white> .:: You learn to Power Up  ::.</font></center></center>"
						src.verbs += /mob/learn/verb/Power_Up
						src.learn_powerup = 1

				if(src.level >= 500)
					if(!src.learn_split_form)
						src << "<center><font color = white> .:: You learn to make Split Forms  ::.</font></center></center>"
						src.verbs += /mob/learn/verb/Split_Form
						src.learn_split_form = 1
				if(src.level >= 500)
					if(!src.learn_kill_split)
						src.verbs += /mob/learn/verb/Kill_Split
						src.learn_kill_split = 1

				if(src.race == "Saiyan" || src.race == "Half Saiyan"|| src.race == "Mystic Roisu")
					if(src.level >= 600)
						if(!src.learn_fuse)
							src.verbs += /mob/learn/verb/Fuse
							src << "<center><font color = white> .:: You learn the Fusion Dance  ::.</font></center></center>"
							src.learn_fuse = 1

				if(src.race == "Saiyan" || src.race == "Half Saiyan" || src.race == "Human" || src.race == "Kai" || src.race == "Legendary Saiyan" || src.race == "Saibaman" || src.race == "Cooler" || src.race == "Dragon" || src.race == "Cyborg" || src.race == "Death Angel" || src.race == "Hatchhyack" || src.race == "Hybrid" || src.race == "Makenshi" || src.race == "Dark Makenshi"|| src.race == "Mystic Roisu")
					if(src.level >= 250)
						if(!src.learn_RKB)
							src.verbs += /mob/learn/verb/Rapid_Ki_Blast
							src << "<center><font color = white> .:: You learn Rapid Ki Blast  ::.</font></center></center>"
							src.learn_RKB = 1

				if(src.race == "Saiyan" || src.race == "Half Saiyan" || src.race == "Human" || src.race == "Kai" || src.race == "Legendary Saiyan" || src.race == "Saibaman" || src.race == "Cyborg" || src.race == "Hatchhyack"|| src.race == "Hybrid" || src.race == "Makenshi"|| src.race == "Mystic Roisu")
					if(src.level >= 100)
						if(!src.learn_GD)
							src.verbs += /mob/learn/verb/Galactic_Donut
							src << "<center><font color = white> .:: You learn Galactic Donut  ::.</font></center></center>"
							src.learn_GD = 1


				if(src.race == "Namek" || src.race == "Bio-Android" || src.race == "Bio Warrior" || src.race == "Dark Namek"  || src.race == "Dragon" || src.race == "Death Angel" || src.race == "Hatchhyack" || src.race == "Makenshi"|| src.race == "Mystic Roisu")
					if(src.level >= 500)
						if(!src.learn_beamcannon)
							src.verbs += /mob/learn/verb/Specail_Beam_Cannon
							src << "<center><font color = white> .:: You learn to use Specail Beam Cannon  ::.</font></center></center>"
							src.learn_beamcannon = 1

				if(src.race == "Demon" || src.race == "Dark Namek"|| src.race == "Mystic Roisu")
					if(src.level >= 100)
						if(!src.learn_stone)
							src << "<center><font color = white> .:: You learn Stone Spit ::.</font></center></center>"
							src.verbs += /mob/learn/Demon/verb/Stone_Spit
							src.learn_stone = 1

					if(src.level >= 500)
						if(!src.learn_mouth_blast)
							src << "<center><font color = white> .:: You learn to shoot Mouth Blast  ::.</font></center></center>"
							src.verbs += /mob/learn/Demon/verb/Mouth_Blast
							src.learn_mouth_blast = 1

				if(src.race == "Tuffle" || src.race == "Dark Namek" || src.race == "Saibaman"  || src.race == "Dragon" || src.race == "Death Angel" || src.race == "Dark Makenshi"|| src.race == "Mystic Roisu")
					if(src.level >= 850)
						if(!src.learn_Revenge_Ball)
							src << "<center><font color = white> .:: You learn Revenge Ball ::.</font></center></center>"
							src.verbs += /mob/learn/verb/Revenge_Ball
							src.learn_Revenge_Ball = 1

				if(src.race == "Half Saiyan"|| src.race == "Hybrid"|| src.race == "Mystic Roisu")
					if(src.level >= 500)
						if(!src.learn_masenko)
							src << "<center><font color = white> .:: You learn Masenko ::.</font></center></center>"
							src.verbs += /mob/learn/verb/Masenko
							src.learn_masenko = 1

					if(src.level >= 950)
						if(!src.learn_superk)
							src << "<center><font color = white> .:: You learn to use Super Kamehameha ::.</font></center></center>"
							src.verbs += /mob/learn/verb/Super_Kamehameha
							src.learn_superk = 1

					if(src.level >= 1000)
						if(!src.learn_ghost_attack)
							src << "<center><font color = white> .:: You learn Super Ghost Kamikaze Attack ::.</font></center></center>"
							src.verbs += /mob/learn/verb/Super_Ghost_Kamikaze_Attack
							src.learn_ghost_attack = 1

				if(src.race == "Android" || src.race == "Bio Warrior" || src.race == "Dark Namek" || src.race == "Saibaman" || src.race == "Cyborg" || src.race == "Death Angel" || src.race == "Dark Makenshi"|| src.race == "Mystic Roisu")
					if(src.level >= 500)
						if(!src.learn_hell_flash)
							src << "<center><font color = white> .:: You learn Hell Flash ::.</font></center></center>"
							src.verbs += /mob/learn/verb/Hell_Flash
							src.learn_hell_flash = 1

				if(src.race == "Majin"|| src.race == "Mystic Roisu")
					if(src.level >= 850)
						if(!src.learn_geno)
							src << "<center><font color = white> .:: You learn Genocide Attack ::.</font></center></center>"
							src.verbs += /mob/learn/verb/Genocide
							src.learn_geno = 1

				if(src.race == "Namek" || src.race == "Dark Namek" || src.race == "Death Angel" || src.race == "Makenshi"|| src.race == "Mystic Roisu")
					if(!src.learn_hell_gren)
						if(src.level >= 850)
							src.verbs += /mob/learn/Namek/verb/Hellzone_Grenade
							src.learn_hell_gren = 1
							src << "<center><font color = white> .:: You learn the Hellzone Grenade  ::.</font></center></center>"
					if(!src.learn_light_grenade)
						if(src.level >= 350)
							src.verbs += /mob/learn/Namek/verb/Light_Grenade
							src.learn_light_grenade = 1
							src << "<center><font color = white> .:: You learn the Light Grenade  ::.</font></center></center>"

				if(src.race == "Changling" || src.race == "Cooler"|| src.race == "Mystic Roisu")
					if(!src.learn_Dbeam)
						if(src.level >= 500)
							src.verbs += /mob/learn/verb/Death_Beam
							src.learn_Dbeam = 1
							src << "<center><font color = white> .:: You learn Death Beam  ::.</font></center></center>"

					if(!src.learn_Kdisk)
						if(src.level >= 350)
							src.verbs += /mob/learn/Changling/verb/Changling_Distructo_Disk
							src.learn_Kdisk = 1
							src << "<center><font color = white> .:: You learn Kienzan Disk  ::.</font></center></center>"
				if(src.race == "Bio-Android" || src.race == "Majin" || src.race == "Android" || src.race == "Namek" || src.race == "Tuffle" || src.race == "Unknown" || src.race == "Bio Warrior" || src.race == "Saibaman" || src.race == "Dark Namek" || src.race == "Cooler"  || src.race == "Dragon" || src.race == "Death Angel" || src.race == "Hatchhyack"|| src.race == "Hybrid" || src.race == "Makenshi" || src.race == "Dark Makenshi"|| src.race == "Mystic Roisu")
					if(src.level >= 1000)
						if(!src.learn_invert)
							src.verbs += /mob/learn/verb/Invert
							src.contents -= new/obj/Transform/Revert
							src.contents += new/obj/Transform/Revert

							src.learn_invert = 1
							src << "<center><font color = white> .:: You learn to Invert your Power  ::.</font></center></center>"

				if(src.race == "Human" || src.race == "Hatchhyack"|| src.race == "Hybrid"|| src.race == "Mystic Roisu")
					if(src.level >= 850)
						if(!src.learn_Dodon_Ray)
							src << "<center><font color = white> .:: You learn Dodon Ray ::.</font></center></center>"
							src.verbs += /mob/learn/Human/verb/Dodon_Ray
							src.learn_Dodon_Ray = 1

				if(src.race == "Human" || src.race == "Saiyan" || src.race == "Half Saiyan" || src.race == "Namek" || src.race == "Tuffle" || src.race == "Bio Android" || src.race == "Android" || src.race == "Changling" || src.race == "Dark Angel" || src.race == "Bojack" || src.race == "Unknown" || src.race == "Kai" || src.race == "Legendary Saiyan" || src.race == "Cooler" || src.race == "Dragon" || src.race == "Cyborg" || src.race == "Death Angel" || src.race == "Hatchhyack"|| src.race == "Hybrid" || src.race == "Makenshi" || src.race == "Dark Makenshi"|| src.race == "Mystic Roisu")
					if(src.level >= 950)
						if(!src.learn_Hyper_Tornado)
							src << "<center><font color = white> .:: You learn to use Hyper Tornado ::.</font></center></center>"
							src.verbs += /mob/learn/verb/Hyper_Tornado
							src.learn_Hyper_Tornado = 1

				if(src.race == "Android" || src.race == "Bio Warrior"  || src.race == "Cyborg" || src.race == "Dark Makenshi"|| src.race == "Mystic Roisu")
					if(src.level >= 2000)
						if(!src.learn_SS_Deadly_Bomb)
							src << "<center><font color = white> .:: You learn SS Deadly Bomb ::.</font></center></center>"
							src.verbs += /mob/learn/Android/verb/SS_Deadly_Bomb
							src.learn_SS_Deadly_Bomb = 1

				if(src.race == "Majin"|| src.race == "Mystic Roisu")
					if(src.level >= 2000)
						if(!src.learn_Vanishing_Ball)
							src << "<center><font color = white> .:: You learn Vanishing Ball ::.</font></center></center>"
							src.verbs += /mob/learn/verb/Vanishing_Ball
							src.learn_Vanishing_Ball = 1

				if(src.race == "Saiyan" || src.race == "Legendary Saiyan" || src.race == "Cyborg" || src.race == "Hatchhyack"|| src.race == "Hybrid"|| src.race == "Mystic Roisu")
					if(src.level >= 1000)
						if(!src.learn_x100_kame)
							src << "<center><font color = white> .:: You learn x100 Kamehameha ::.</font></center></center>"
							src.verbs += /mob/learn/Saiyan/verb/X100_Kamehameha
							src.learn_x100_kame = 1

				if(src.race == "Saiyan" || src.race == "Legendary Saiyan" || src.race == "Death Angel" || src.race == "Hatchhyack"|| src.race == "Mystic Roisu")
					if(src.level >= 2000)
						if(!src.learn_x1000_kame)
							src << "<center><font color = white> .:: You learn x1000 Kamehameha ::.</font></center></center>"
							src.verbs += /mob/learn/Saiyan/verb/X1000_Kamehameha
							src.learn_x1000_kame = 1

				if(src.race == "Android" || src.race == "Unknown" || src.race == "Bio Warrior" || src.race == "Cyborg" || src.race == "Makenshi" || src.race == "Dark Makenshi"|| src.race == "Mystic Roisu")
					if(src.level >= 500)
						if(!src.learn_Rocket_Fist)
							src << "<center><font color = white> .:: You learn Rocket Fist ::.</font></center></center>"
							src.verbs += /mob/learn/verb/Rocket_Fist
							src.learn_Rocket_Fist = 1

				if(src.race == "Unknown" || src.race == "Saibaman" || src.race == "Cooler" || src.race == "Dragon" || src.race == "Death Angel" || src.race == "Dark Makenshi"|| src.race == "Mystic Roisu")
					if(src.level >= 100)
						if(!src.learn_Trap_Ball)
							src.verbs += /mob/learn/verb/Trap_Ball
							src << "<center><font color = white> .:: You learn Trap Ball  ::.</font></center></center>"
							src.learn_Trap_Ball = 1

				if(src.race == "Tuffle"|| src.race == "Mystic Roisu")
					if(src.level >= 850)
						if(!src.learn_Ultimate_Revenge_Ball)
							src << "<center><font color = white> .:: You learn Ultimate Revenge Ball ::.</font></center></center>"
							src.verbs += /mob/learn/verb/Ultimate_Revenge_Ball
							src.learn_Ultimate_Revenge_Ball = 1

				if(src.race == "Human" || src.race == "Kai" || src.race == "Legendary Saiyan" || src.race == "Bojack" || src.race == "Death Angel" || src.race == "Hatchhyack"|| src.race == "Hybrid"|| src.race == "Mystic Roisu")
					if(src.level >= 850)
						if(!src.learn_Wolf_Fang_Fist)
							src << "<center><font color = white> .:: You learn Wolf Fang Fist ::.</font></center></center>"
							src.verbs += /mob/learn/Human/verb/Wolf_Fang_Fist
							src.learn_Wolf_Fang_Fist = 1

				if(src.race == "Saiyan" || src.race == "Android" || src.race == "Human" || src.race == "Kai" || src.race == "Legendary Saiyan" || src.race == "Bio Warrior" || src.race == "Dragon" || src.race == "Hatchhyack"|| src.race == "Hybrid" || src.race == "Makenshi" || src.race == "Dark Makenshi"|| src.race == "Mystic Roisu")
					if(src.level >= 4500)
						if(!src.learn_Big_Bang_Kamehameha)
							src << "<center><font color = white> .:: You learn Big Bang Kamehameha ::.</font></center></center>"
							src.verbs += /mob/learn/verb/Big_Bang_Kamehameha
							src.learn_Big_Bang_Kamehameha = 1

				if(src.race == "Legendary Saiyan" || src.race == "Kai" || src.race == "Saibaman" || src.race == "Cooler"  || src.race == "Dragon" || src.race == "Cyborg" || src.race == "Hatchhyack"|| src.race == "Hybrid"|| src.race == "Mystic Roisu")
					if(src.level >= 850)
						if(!src.learn_Crusher_Ball)
							src << "<center><font color = white> .:: You learn Crusher Ball ::.</font></center></center>"
							src.verbs += /mob/learn/verb/Crusher_Ball
							src.learn_Crusher_Ball = 1



			else
				return