
mob/PC/Login()
	src.loc = locate(144,75,1)
	src.AddName()
	src.client.view = 8
	new/obj/hudMeters/health_01(src.client)
	new/obj/hudMeters/health_02(src.client)
	new/obj/kimeters/ki_01(src.client)
	new/obj/kimeters/ki_02(src.client)
	new/obj/expmeters/exp_01(src.client)
	new/obj/expmeters/exp_02(src.client)
	src.updateHealth()
	src.updateki()
	src.updateexp()


	src.speeding = 0
	src.frozen = 0
	src.afk_time = 0
	src.icon_state = ""
	src.sight &= ~BLIND
	src.dualtrain = 0
	src.sim_delay = 0
	src.who_delay = 0
	src.power_delay = 0
	src.arenab 	= 0

	src.waiting = 0
	src.rest_delay = 0
	src.finish_delay = 0
	src.cooldown = 0
	src.grav_on = 0
	src.grav_delay = 0
	src.grav_popup = 0
	src.geno_lock = 0
	src.Rball_lock = 0
	src.hzg_lock = 0
	src.cell_jrs = 0
	src.splits = 0
	src.grav = 0
	src.doing = 0
	src.safe = 0
	src.going = 0

	src.say_delay = 0
	src.adminsay_delay = 0
	src.admin_muted = 0

	src.buku = 0
	src.boxing = 0
	src.meditate = 0

	src.rest = 0
	src.ki_lock = 0
	src.attack_lock = 0
	src.donut_wrapped = 0
	src.wrapped = 0
	src.stone_form = 0
	src.spit_locked = 0
	if(!src.dead)
		src.overlays -= halo
		src.it_lock = 0
	else
		if(src.z == 1)
			src.loc = locate(55,6,3)




	player_rules_spawn()
	if(src.GMLevel > 0)
		src << browse(AdminRules)
		switch(alert("Want to tell the players you are here?","Welcome to Dragon Ball Kai Worlds Mightiest II! ","Yes","No"))
			if("Yes")
				world << "<font color = #F9DB13>Dragon Ball Kai Worlds Mightiest II Administrator Info: <font color=#3399cc>Level [src.GMLevel] Administrator <font color = white>[src.name] has joined the game."
	else
		world << "<font color = #B22222>Dragon Ball Kai Worlds Mightiest II Player Info: <font color = white>[src.name] the level [src.level] [src.race] joined the game."

	src.CHECK()
	..()
	src.AddName()

	if(client.IsByondMember())
		src.verbs += typesof(/mob/Member/verb/)
		/*src.verbs += new/mob/learn/verb/Dragon_Fist
		src.verbs += new/mob/learn/verb/Father_Son_Kamehameha
		src.verbs += new/mob/learn/verb/Final_Shine
		src.verbs += new/mob/learn/verb/Omega_Blaster
		src.verbs += new/mob/learn/verb/All_Star_Bombs
		src.verbs += new/mob/learn/verb/Minus_Energy_Power_Ball
		src.verbs += new/mob/learn/verb/Super_Kalo_Ken_Kamehameha_Wave
		src.verbs += new/mob/learn/verb/Dark_Renegade
		src.verbs += new/mob/learn/verb/Final_Revenger
		src.verbs += new/mob/learn/verb/Super_Mystic_Bomb
		src.verbs += new/mob/learn/verb/Neo_Ball
		src.verbs += new/mob/learn/verb/Zanzoken
		src.verbs += new/mob/learn/verb/Fuse
		src.verbs += new/mob/learn/verb/Sense
		src.verbs += new/mob/learn/verb/Createcell
		src.verbs += new/mob/learn/verb/Continuous_Kamehameha
		src.verbs += new/mob/learn/verb/Spirit_Bomb
		src.verbs += new/mob/learn/verb/Demon_Ki_Blast
		src.verbs += new/mob/learn/verb/Self_Destruct*/

	if(src.key =="Shadow10")
		src.verbs += typesof(/mob/Member/verb/)
		/*src.verbs += new/mob/learn/verb/Dragon_Fist
		src.verbs += new/mob/learn/verb/Father_Son_Kamehameha
		src.verbs += new/mob/learn/verb/Final_Shine
		src.verbs += new/mob/learn/verb/Omega_Blaster
		src.verbs += new/mob/learn/verb/All_Star_Bombs
		src.verbs += new/mob/learn/verb/Minus_Energy_Power_Ball
		src.verbs += new/mob/learn/verb/Super_Kalo_Ken_Kamehameha_Wave
		src.verbs += new/mob/learn/verb/Dark_Renegade
		src.verbs += new/mob/learn/verb/Final_Revenger
		src.verbs += new/mob/learn/verb/Super_Mystic_Bomb
		src.verbs += new/mob/learn/verb/Neo_Ball
		src.verbs += new/mob/learn/verb/Zanzoken
		src.verbs += new/mob/learn/verb/Fuse
		src.verbs += new/mob/learn/verb/Sense
		src.verbs += new/mob/learn/verb/Createcell
		src.verbs += new/mob/learn/verb/Continuous_Kamehameha
		src.verbs += new/mob/learn/verb/Spirit_Bomb
		src.verbs += new/mob/learn/verb/Demon_Ki_Blast
		src.verbs += new/mob/learn/verb/Self_Destruct*/

	if(src.key =="Dark Hero EX")
		src.verbs += typesof(/mob/Member/verb/)
		/*src.verbs += new/mob/learn/verb/Dragon_Fist
		src.verbs += new/mob/learn/verb/Father_Son_Kamehameha
		src.verbs += new/mob/learn/verb/Final_Shine
		src.verbs += new/mob/learn/verb/Omega_Blaster
		src.verbs += new/mob/learn/verb/All_Star_Bombs
		src.verbs += new/mob/learn/verb/Minus_Energy_Power_Ball
		src.verbs += new/mob/learn/verb/Super_Kalo_Ken_Kamehameha_Wave
		src.verbs += new/mob/learn/verb/Dark_Renegade
		src.verbs += new/mob/learn/verb/Final_Revenger
		src.verbs += new/mob/learn/verb/Super_Mystic_Bomb
		src.verbs += new/mob/learn/verb/Neo_Ball
		src.verbs += new/mob/learn/verb/Zanzoken
		src.verbs += new/mob/learn/verb/Fuse
		src.verbs += new/mob/learn/verb/Sense
		src.verbs += new/mob/learn/verb/Createcell
		src.verbs += new/mob/learn/verb/Continuous_Kamehameha
		src.verbs += new/mob/learn/verb/Spirit_Bomb
		src.verbs += new/mob/learn/verb/Demon_Ki_Blast
		src.verbs += new/mob/learn/verb/Self_Destruct*/

	if(src.key =="Sunburn")
		src.verbs += typesof(/mob/Member/verb/)
		/*src.verbs += new/mob/learn/verb/Dragon_Fist
		src.verbs += new/mob/learn/verb/Father_Son_Kamehameha
		src.verbs += new/mob/learn/verb/Final_Shine
		src.verbs += new/mob/learn/verb/Omega_Blaster
		src.verbs += new/mob/learn/verb/All_Star_Bombs
		src.verbs += new/mob/learn/verb/Minus_Energy_Power_Ball
		src.verbs += new/mob/learn/verb/Super_Kalo_Ken_Kamehameha_Wave
		src.verbs += new/mob/learn/verb/Dark_Renegade
		src.verbs += new/mob/learn/verb/Final_Revenger
		src.verbs += new/mob/learn/verb/Super_Mystic_Bomb
		src.verbs += new/mob/learn/verb/Neo_Ball
		src.verbs += new/mob/learn/verb/Zanzoken
		src.verbs += new/mob/learn/verb/Fuse
		src.verbs += new/mob/learn/verb/Sense
		src.verbs += new/mob/learn/verb/Createcell
		src.verbs += new/mob/learn/verb/Continuous_Kamehameha
		src.verbs += new/mob/learn/verb/Spirit_Bomb
		src.verbs += new/mob/learn/verb/Demon_Ki_Blast
		src.verbs += new/mob/learn/verb/Self_Destruct*/

	if(src.key =="Joshw4481")
		src.verbs += typesof(/mob/Member/verb/)
		/*src.verbs += new/mob/learn/verb/Dragon_Fist
		src.verbs += new/mob/learn/verb/Father_Son_Kamehameha
		src.verbs += new/mob/learn/verb/Final_Shine
		src.verbs += new/mob/learn/verb/Omega_Blaster
		src.verbs += new/mob/learn/verb/All_Star_Bombs
		src.verbs += new/mob/learn/verb/Minus_Energy_Power_Ball
		src.verbs += new/mob/learn/verb/Super_Kalo_Ken_Kamehameha_Wave
		src.verbs += new/mob/learn/verb/Dark_Renegade
		src.verbs += new/mob/learn/verb/Final_Revenger
		src.verbs += new/mob/learn/verb/Super_Mystic_Bomb
		src.verbs += new/mob/learn/verb/Neo_Ball
		src.verbs += new/mob/learn/verb/Zanzoken
		src.verbs += new/mob/learn/verb/Fuse
		src.verbs += new/mob/learn/verb/Sense
		src.verbs += new/mob/learn/verb/Createcell
		src.verbs += new/mob/learn/verb/Continuous_Kamehameha
		src.verbs += new/mob/learn/verb/Spirit_Bomb
		src.verbs += new/mob/learn/verb/Demon_Ki_Blast
		src.verbs += new/mob/learn/verb/Self_Destruct*/

	if(src.key =="RageConvict")
		src.verbs += typesof(/mob/Member/verb/)
		/*src.verbs += new/mob/learn/verb/Dragon_Fist
		src.verbs += new/mob/learn/verb/Father_Son_Kamehameha
		src.verbs += new/mob/learn/verb/Final_Shine
		src.verbs += new/mob/learn/verb/Omega_Blaster
		src.verbs += new/mob/learn/verb/All_Star_Bombs
		src.verbs += new/mob/learn/verb/Minus_Energy_Power_Ball
		src.verbs += new/mob/learn/verb/Super_Kalo_Ken_Kamehameha_Wave
		src.verbs += new/mob/learn/verb/Dark_Renegade
		src.verbs += new/mob/learn/verb/Final_Revenger
		src.verbs += new/mob/learn/verb/Super_Mystic_Bomb
		src.verbs += new/mob/learn/verb/Neo_Ball
		src.verbs += new/mob/learn/verb/Zanzoken
		src.verbs += new/mob/learn/verb/Fuse
		src.verbs += new/mob/learn/verb/Sense
		src.verbs += new/mob/learn/verb/Createcell
		src.verbs += new/mob/learn/verb/Continuous_Kamehameha
		src.verbs += new/mob/learn/verb/Spirit_Bomb
		src.verbs += new/mob/learn/verb/Demon_Ki_Blast
		src.verbs += new/mob/learn/verb/Self_Destruct*/

	if(src.key =="Will849")
		src.verbs += typesof(/mob/Member/verb/)
		/*src.verbs += new/mob/learn/verb/Dragon_Fist
		src.verbs += new/mob/learn/verb/Father_Son_Kamehameha
		src.verbs += new/mob/learn/verb/Final_Shine
		src.verbs += new/mob/learn/verb/Omega_Blaster
		src.verbs += new/mob/learn/verb/All_Star_Bombs
		src.verbs += new/mob/learn/verb/Minus_Energy_Power_Ball
		src.verbs += new/mob/learn/verb/Super_Kalo_Ken_Kamehameha_Wave
		src.verbs += new/mob/learn/verb/Dark_Renegade
		src.verbs += new/mob/learn/verb/Final_Revenger
		src.verbs += new/mob/learn/verb/Super_Mystic_Bomb
		src.verbs += new/mob/learn/verb/Neo_Ball
		src.verbs += new/mob/learn/verb/Zanzoken
		src.verbs += new/mob/learn/verb/Fuse
		src.verbs += new/mob/learn/verb/Sense
		src.verbs += new/mob/learn/verb/Createcell
		src.verbs += new/mob/learn/verb/Continuous_Kamehameha
		src.verbs += new/mob/learn/verb/Spirit_Bomb
		src.verbs += new/mob/learn/verb/Demon_Ki_Blast
		src.verbs += new/mob/learn/verb/Self_Destruct*/

	if(src.key =="Tjtum17")
		src.verbs += typesof(/mob/Member/verb/)
		/*src.verbs += new/mob/learn/verb/Dragon_Fist
		src.verbs += new/mob/learn/verb/Father_Son_Kamehameha
		src.verbs += new/mob/learn/verb/Final_Shine
		src.verbs += new/mob/learn/verb/Omega_Blaster
		src.verbs += new/mob/learn/verb/All_Star_Bombs
		src.verbs += new/mob/learn/verb/Minus_Energy_Power_Ball
		src.verbs += new/mob/learn/verb/Super_Kalo_Ken_Kamehameha_Wave
		src.verbs += new/mob/learn/verb/Dark_Renegade
		src.verbs += new/mob/learn/verb/Final_Revenger
		src.verbs += new/mob/learn/verb/Super_Mystic_Bomb
		src.verbs += new/mob/learn/verb/Neo_Ball
		src.verbs += new/mob/learn/verb/Zanzoken
		src.verbs += new/mob/learn/verb/Fuse
		src.verbs += new/mob/learn/verb/Sense
		src.verbs += new/mob/learn/verb/Createcell
		src.verbs += new/mob/learn/verb/Continuous_Kamehameha
		src.verbs += new/mob/learn/verb/Spirit_Bomb
		src.verbs += new/mob/learn/verb/Demon_Ki_Blast
		src.verbs += new/mob/learn/verb/Self_Destruct*/

	if(src.key == "Mathinic")
		src.title = "<font color=yellow>Game Coder</font>"


	if(src.key == "Wtrbooger")
		src.title = "<font color=red>Game Owner</font>"


	if(src.key == "Dinomaster45")
		src.title = "<font color=blue>Vice Owner</font>"


	//if(src.key == "Sunburn")
		//src.title = "<font color=silver>Mighty Host</font>"

obj/Supplemental/NameDisplay
	icon='GAME FONT.dmi'
	layer=3
	pixel_y=-10
	New(var/px,var/IS)
		src.pixel_x=px+9
		src.icon_state=IS
atom/proc/AddName(var/Name2Add)
	var/spot=0
	var/letter=" "
	if(!Name2Add)	Name2Add=src.name
	for(var/O in src.overlays)
		if(O)	if(O:name=="NameDisplay")	src.overlays-=O
		else	src.overlays-=O
	while(letter!="")
		spot+=1
		letter=copytext(Name2Add,spot,spot+1)
		if(letter=="")	return
		var/px=(spot*6)-(length(Name2Add)*6)/2
		var/obj/Supplemental/NameDisplay/NL=new(px,letter)
		src.overlays+=NL



proc/player_rules_spawn()
	PlayerRules = {"<html>
<b><font color = red><body bgcolor=black>
<font color="white" size="1" face="Comic Sans MS, Helvetica, sans-serif"><big><font color="#FF0000">NEW
UPDATES!</font></big><br>
<br>~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
<marquee>Recently Updated By Game Owner:26 February 2010</Marquee>
<marquee>VERSION 1.8 Is Complete! :D</Marquee>
<marquee>Please Report Any Bugs To The HUB Comments To Help Better This Game!</Marquee>
<i>READ HERE FOR RECENT UPDATES AND CHANGES! ^_^</i><br>
<font color=red> - Updated Safe Zone Techniques </font color=red><br>
<font color=red> - Fixed Mystic Roisu Transformations! </font color=red><br>
<font color=red> - Changes maps Grass and Island Edges! </font color=red><br>
<font color=red> - Changed Interface a bit </font color=red><br>
<font color=red> - Changed Safe Zone Base Tiles! </font color=red><br>
<font color=blue> -Soon to come updates! Ranks,More races,New scoreboard,
HUD Meter,Rush attacks,Loading Screen Photo,More Planets,Favorite Boost,
New sellable items,Legendary Killer Medal. Check here later for more News
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Player
Guidelines</font></big><br>
<br>
</font></font>
<i>
<font color = white size="1" face="Arial, Helvetica, sans-serif">
These rules must be read carefully. Don't follow them and you will be punished. </font>
<font color = white size="1" face="Arial, Helvetica, sans-serif">
- Being serious here.</font></i><font color="white" size="1" face="Arial, Helvetica, sans-serif"><br>
<br>
</font>
<font color="white" size="1" face="Arial, Helvetica, sans-serif">1- No AFK training allowed, only self training is without cheating programs<br>
</font>
<font color="white" size="1" face="Arial, Helvetica, sans-serif">2- Do not death avoid by logging off.</font><font color="#00FF00" size="-1" face="Arial, Helvetica, sans-serif"><br>
3- Do not use profane language.<br>
</font>
<font color="white" size="1" face="Arial, Helvetica, sans-serif">4- Do not
kill dead people, unless otherwise asked.</font><font color="white" size="1" face="Arial, Helvetica, sans-serif"><br>
5- No multi-keying allowed, if you are 2 different people playing go talk to a GM
   so he can test you both and will give you a ­™ in you're name so no other GM boots you for Multi Keying.<br>
</font>
<font color="white" size="1" face="Arial, Helvetica, sans-serif">6- Do not dis-respect anyone.</font><font color="#00FF00" size="-1" face="Arial, Helvetica, sans-serif"><br>
7- Do not abuse any bugs, report them to an enforcer.<br>
</font>
<font color="white" size="1" face="Arial, Helvetica, sans-serif">8- Do not
Safe Zone kill, it's a Safe Zone for a reason.</font><font color="white" size="1" face="Arial, Helvetica, sans-serif"><br>
9- Do not bug the Enforcers about small issues which could probably be fixed by
reading the &quot;Frequently Asked Questions&quot; - Which is located within the Help
book, and try visiting Mr. Fix it; first to try and fix your problem. - Then
seek a GM for help, reason being is that the influx of players is large, if a
player is not willing to help themselves first, why should a GM help them?<br>
</font>
<font color="white" size="1" face="Arial, Helvetica, sans-serif">10- Do not
Ask for: Revive, Edits, Dragon Balls, Karma Changes - Play the game like
everyone else.</font><font color="white" size="1" face="Arial, Helvetica, sans-serif"><br>
</font>
<font color="white" face="Arial, Helvetica, sans-serif">11- DO NOT enter a
Safe Zone with the Dragon Balls - If caught you will be admin teched mabey
tortured by a gm.</font><font color="white" size="1" face="Arial, Helvetica, sans-serif"><br>
</font>
<font face="Arial, Helvetica, sans-serif" color="white">12- Apply for GM or
Enforcer on the Forums, also if you want a guild house, apply for one on the
forums - Do not mention it in-game.</font><font color="white" size="1" face="Arial, Helvetica, sans-serif"><br>
<br>
<br>
&nbsp;
"}


