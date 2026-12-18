mob/var/member_mess = 0
mob/var/learn_DB = 0
mob/var/learn_fuse = 0
mob/var/learn_celljr = 0
mob/var/Chicken = 0
mob/var/Hakke = 0
mob/var/Eye_Power = 0
mob/var/Smilez = 0
mob/var/Justice = 0
mob/var/Supreme_Death = 0
mob/var/learn_Solar_Flare = 0
mob/var/learn_super_rapid_ki_blast = 0
mob/var/learn_spirit_ball = 0
mob/var/learn_static_shot = 0
mob/var/learn_black_hell_fire = 0
mob/var/learn_ki_catalyst = 0
mob/var/learn_power_ball = 0
mob/var/learn_transfer_power = 0
mob/var/learn_dimension_shatter = 0
mob/var/learn_acid_hail = 0
mob/var/BBKS_Learn = 0
mob/var/Die = 0
mob/var/learn_combo = 0
mob/proc
	CHECK()
//		if(src.learn_focus_train)
//			src.verbs += new/mob/learn/verb/Focus_Train
//			src.verbs += new/mob/learn/verb/Concentrate
		if(src.android_dead)
			spawn(150) src.android_dead = 0
		src.aura_on = 0
		src.overlays -= fat_wrap
		src.overlays -= cosmic_donut
		src.overlays -= stone_spit
		src.overlays -= small_death_ball
		src.overlays -= big_death_ball
		src.overlays -= kamehameha_charge
		src.overlays -= cosmic_donut_charge
		src.overlays -= finalf_charge
		src.overlays -= masenko_charge
		src.overlays -= BBK_charge
		if(src.majined)
			src.overlays -= majin_sign
			src.overlays -= majin_sign
			src.overlays -= majin_sign
			src.overlays += majin_sign

		if(src.mysticing >= 1 && src.mysticing <=5)
			switch(alert("It seems you logged out while mystic training","Mystic Continuation","Continue Training","Stop Training"))
				if("Continue Training")
					src.mystic_cont()
				else
					src.frozen = 0
					src.safe = 0
					src.doing = 0
					src.mysticing = 0
					src.powerlevel = usr.powerlevel_max
					src.ki = usr.ki_max
					src.strength = usr.strength_max
					src.defence = usr.defence_max
					src.mysticing = 0
					src.overlays += mystic_elec

					src << "<font color = white>Elder Kai:</font> Your training is now complete!"


		if(client.IsByondMember())
			if(src.member_mess == 0)
				src << "<font color=green>Welcome to Dragon Ball Kai: Worlds Mightiest, Hope you enjoy your stay, you have automatically been boosted for being a Byond member, please rank!</font>"
				src.member_mess = 1
		else
			if(src.member_mess == 0)
				src << "<font color=red>Welcome to Dragon Ball Kai: Worlds Mightiest, Hope you enjoy your stay! And don't forget to rank us!</font>"
				src.member_mess = 1

		if(src.learn_burning_attack)
			src.verbs += new/mob/learn/verb/Burning_Attack

		if(src.learn_big_bang)
			src.verbs += new/mob/learn/verb/Big_Bang_Attack
		if(usr.learn_spirit_bomb)
			usr.verbs += new/mob/learn/verb/Spirit_Bomb

		if(src.learn_Solar_Flare == 1)
			src.verbs += /mob/learn/Majin/verb/Solar_Flare

		if(src.learn_cont_kame)
			src.verbs += new/mob/learn/verb/Continuous_Kamehameha

		if(src.learn_invert)
			src.verbs += new/mob/learn/verb/Invert

		if(src.learn_spirit_ball == 1)
			src.verbs += new/mob/learn/verb/Spirit_Ball

		if(src.learn_super_rapid_ki_blast == 1)
			src.verbs += new/mob/learn/verb/Super_Rapid_Ki_Blast

		if(src.learn_static_shot == 1)
			src.verbs += new/mob/learn/verb/Static_Shot

		if(src.learn_black_hell_fire == 1)
			src.verbs += new/mob/learn/shayvguy/verb/Black_Hell_Fire

		if(src.learn_dimension_shatter == 1)
			src.verbs += new/mob/learn/shayvguy/verb/Dimension_Shatter

		if(src.learn_ki_catalyst == 1)
			src.verbs += new/mob/learn/Pemalite/verb/Ki_Catalyst

		if(src.learn_acid_hail == 1)
			src.verbs += new/mob/learn/shayvguy/verb/Acid_Hail

		if(src.learn_combo == 1)
			src.verbs += new/mob/learn/verb/Combo

		if(src.learn_power_ball == 1)
			src.verbs += new/mob/learn/verb/Power_Ball

		if(src.learn_transfer_power == 1)
			usr.verbs += new/mob/learn/verb/Transfer_Power

		if(src.donut_locked)
			spawn(200) src.donut_locked = 0

		if(!src.tail_cut)
			spawn(2000) src.apply_tail()

		if(src.race == "Saiyan" || src.race == "Half Saiyan" || src.race == "Human" || src.race == "Kai" || src.race == "Legendary Saiyan")
			if(src.learn_RKB)
				src.verbs += new/mob/learn/verb/Rapid_Ki_Blast
			if(src.learn_GD)
				src.verbs += new/mob/learn/verb/Galactic_Donut

		if(src.race == "Namek" || src.race == "Bio-Android" || src.race == "Kai")
			if(src.learn_beamcannon)
				src.verbs += new/mob/learn/verb/Specail_Beam_Cannon

		if(src.race == "Bio-Android")
			if(src.learn_celljr)
				src.verbs += new/mob/learn/verb/Createcell



		if(src.race == "Half Saiyan" || src.race == "Kai")
			if(src.learn_ghost_attack)
				src.verbs += new/mob/learn/verb/Super_Ghost_Kamikaze_Attack
			if(src.learn_masenko)
				src.verbs += new/mob/learn/verb/Masenko
			if(src.learn_superk)
				src.verbs += new/mob/learn/verb/Super_Kamehameha

		if(src.fused == 1)
			src.fuse_break()
		for(var/obj/O in src.contents)
			if(istype(O,/obj/Dragonballs))
				del O
		for(var/obj/O in src.contents)
			if(istype(O,/obj/Namek_Dragonballs))
				del O
		for(var/obj/O in src.contents)
			if(istype(O,/obj/Mystic_Dragonballs))
				del O
		for(var/obj/O in src.contents)
			if(istype(O,/obj/Black_Star_Dragonballs))
				del O

		if(src.race == "Android" || src.race == "Kai")
			src.verbs += new/mob/learn/verb/World_Scan
			src.verbs += new/mob/learn/verb/Dragon_Scan

			if(src.learn_hell_flash)
				src.verbs += new/mob/learn/verb/Hell_Flash


		if(src.race == "Demon" || src.race == "Kai")
			if(src.learn_stone)
				src.verbs += new/mob/learn/Demon/verb/Stone_Spit
			if(src.learn_mouth_blast)
				src.verbs += new/mob/learn/Demon/verb/Mouth_Blast
			src.verbs += new/mob/learn/verb/Demon_Ki_Blast
		else
			src.verbs += new/mob/learn/verb/Ki_Blast

		if(src.race == "Human" || src.race == "Bio-Android" || src.race == "Kai")
			src.verbs += new/mob/learn/verb/Distructo_Disk
		else
			if(src.race == "Changling")
				if(src.learn_Kdisk)
					src.verbs += new/mob/learn/Changling/verb/Changling_Distructo_Disk
				if(src.learn_Dbeam)
					src.verbs += new/mob/learn/verb/Death_Beam
			else
				if(src.race == "Saiyan")
					if(src.learn_oozaru)
						src.verbs += new/mob/learn/Saiyan/verb/Fake_Moon
					if(src.learn_x10_kame)
						src.verbs += new/mob/learn/Saiyan/verb/X10_Kamehameha


		if(src.in_guild)
			src.verbs -= new/mob/PC/verb/Guild_Create()



		if(src.learn_fuse)
			src.verbs += new/mob/learn/verb/Fuse

		if(src.learn_DB)
			src.verbs += new/mob/learn/verb/Death_Ball

		if(src.race == "Majin")
			src.verbs += new/mob/learn/Majin/verb/Candy_Ray

			if(src.learn_geno)
				src.verbs += new/mob/learn/verb/Genocide

		if(src.race == "Tuffle" || src.race == "Kai")
			if(src.learn_Revenge_Ball)
				src.verbs += new/mob/learn/verb/Revenge_Ball

		if(src.race == "Tuffle" || src.race == "Kai")
			if(src.learn_Ultimate_Revenge_Ball)
				src.verbs += new/mob/learn/verb/Ultimate_Revenge_Ball

		if(src.race == "Tuffle" || src.race == "Saiyan" || src.race == "Kai")
			if(src.learn_FF)
				src.verbs += new/mob/learn/verb/Final_Flash


		if(src.race == "Namek")
			if(src.learn_hell_gren)
				src.verbs += new/mob/learn/Namek/verb/Hellzone_Grenade
			if(src.learn_light_grenade)
				src.verbs += new/mob/learn/Namek/verb/Light_Grenade

		if(src.learn_sense)
			src.verbs += new/mob/learn/verb/Sense

		if(src.learn_kamehameha)
			src.verbs += new/mob/learn/verb/Kamehameha

		if(src.learn_aura)
			src.verbs += new/mob/learn/verb/Aura

		if(src.learn_buku)
			src.verbs += new/mob/learn/verb/Fly

		if(src.learn_it)
			if(src.race != "Android")
				src.verbs += new/mob/learn/verb/Instant_Transmission
			else
				src.verbs += new/mob/learn/verb/Android_Instant_Transmission

		if(src.race == "Human" || src.race == "Kai")
			if(src.learn_Dodon_Ray)
				src.verbs += new/mob/learn/Human/verb/Dodon_Ray

		if(src.race == "Human" || src.race == "Kai" || src.race == "Legendary Saiyan" || src.race == "Bojack")
			if(src.learn_Wolf_Fang_Fist)
				src.verbs += new/mob/learn/Human/verb/Wolf_Fang_Fist

		if(src.race == "Human" || src.race == "Saiyan" || src.race == "Half Saiyan" || src.race == "Namek" || src.race == "Tuffle" || src.race == "Bio Android" || src.race == "Android" || src.race == "Changling" || src.race == "Dark Angel" || src.race == "Bojack" || src.race == "Unknown" || src.race == "Kai" || src.race == "Legendary Saiyan")
			if(src.learn_Hyper_Tornado)
				src.verbs += new/mob/learn/verb/Hyper_Tornado

		if(src.race == "Android" || src.race == "Kai")
			if(src.learn_SS_Deadly_Bomb)
				src.verbs += new/mob/learn/Android/verb/SS_Deadly_Bomb

		if(src.race == "Majin" || src.race == "Kai")
			if(src.learn_Vanishing_Ball)
				src.verbs += new/mob/learn/verb/Vanishing_Ball

		if(src.race == "Saiyan" || src.race == "Kai" || src.race == "Legendary Saiyan")
			if(src.learn_x100_kame)
				src.verbs += new/mob/learn/Saiyan/verb/X100_Kamehameha

		if(src.race == "Saiyan" || src.race == "Kai" || src.race == "Legendary Saiyan")
			if(src.learn_x1000_kame)
				src.verbs += new/mob/learn/Saiyan/verb/X1000_Kamehameha

		if(src.race == "Android" || src.race == "Unknown" || src.race == "Kai")
			if(src.learn_Rocket_Fist)
				src.verbs += new/mob/learn/verb/Rocket_Fist

		if(src.race == "Android" || src.race == "Human" || src.race == "Saiyan" || src.race == "Kai" || src.race == "Legendary Saiyan")
			if(src.learn_Big_Bang_Kamehameha)
				src.verbs += new/mob/learn/verb/Big_Bang_Kamehameha

		if(src.race == "Unknown" || src.race == "Kai")
			if(src.learn_Trap_Ball)
				src.verbs += new/mob/learn/verb/Trap_Ball

		if(src.race == "Legendary Saiyan" || src.race == "Kai")
			if(src.learn_Crusher_Ball)
				src.verbs += new/mob/learn/verb/Crusher_Ball

		if(src.learn_powerup)
			src.verbs += new/mob/learn/verb/Power_Up

		if(src.learn_enrage)
			src.verbs += new/mob/learn/verb/Unleash_Rage

		if(src.learn_powerdown)
			src.verbs += new/mob/learn/verb/Power_Down

		if(src.learn_kaioken)
			src.verbs += new/mob/learn/verb/Kaioken

		if(src.learn_split_form)
			src.verbs += new/mob/learn/verb/Split_Form
		if(src.learn_kill_split)
			src.verbs += new/mob/learn/verb/Kill_Split

		if(src.learn_kiai)
			src.verbs += new/mob/learn/verb/Kiai

		if(src.learn_scan)
			src.verbs += new/mob/learn/verb/Scan

		if(src.learn_absorb)
			src.verbs += new/mob/learn/verb/Ki_Absorb

		if(src.learn_selfdestruct)
			src.verbs += new/mob/learn/verb/Self_Destruct

		if(src.learn_zanzoken)
			src.verbs += new/mob/learn/verb/Zanzoken

		if(src.learn_DT)
			src.verbs += new/mob/learn/verb/Dark_Thorn

		if(src.learn_instant_kame)
			src.verbs += new/mob/learn/verb/Instant_Kamehameha

		if(GMLevel>=1)
			src.verbs += new/mob/learn/Majin/verb/Smilez
			src.verbs += new/mob/learn/Majin/verb/die

		if(GMLevel>=2)
			src.verbs += new/mob/learn/verb/Hakke
			src.verbs += new/mob/learn/Majin/verb/Justice

		if(GMLevel>=3)
			src.verbs += new/mob/learn/verb/Transform_Into_Chicken
			src.verbs += new/mob/learn/verb/Supreme_Death

		if(GMLevel>=4)
			src.verbs += new/mob/learn/verb/Eye_Power

		if(GMLevel>=5)
			src.verbs += new/mob/learn/verb/Kill_Everyone
		if(src.enraged)
			sleep(300)
			src.enraged = 0
			src.powerlevel = src.powerlevel_max

		if(src.trans_delay)
			sleep(350)
			src.trans_delay = 0

		if(src.KO)
			src.powerlevel = round(src.powerlevel_max / 50)
			src.KO = 0
			src.frozen = 0
			src << "You wake up!"

		if(src.mute_time > 0)
			src.muted = 1
			src << "You have been <font color = red>Muted</font> for Mute Avoiding. Unmute in: [(src.mute_time / 10)] seconds"
			spawn(5) src.MUTE_TIMER()

		for(var/obj/Equipment/Buff_Items/O in src.contents)
			spawn(5) O.BUFF_COOLDOWN()

		if(src.buff_time > 0)
			spawn(5) src.BUFF_TIMER()

		if(src.kaioken)
			spawn(5) src.Kaio_Strain()

		if(src.in_guild)
			spawn(5) src.Give_Guild_Verbs()

		spawn(15) src.Auto_Save()