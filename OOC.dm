mob/var/say_delay = 0
mob/var/muted = 0
mob/var/mute_time = 0
mob/var/spammed = 0
var/World_Mute=0
var/Channel_Mute = 0

var/list/PROFANITY = list ("F*CK","FUCK","FUC*","FU*K","FU(K","jacka|ss","fuc)king","ga...y", "as..s","FONT","D.ick","st.fu","G.ay","<br>","/n","<p>","B itch","B1tch","fuc king",".com","http://","Bull$hit","***","F***","B***","F**","b1tch","shi t","s hit","sh it","STFU","stfu","moron","bis h","b ish","f u","bi sh","bish","http","idiots","spirm","bi tch","boobs","tits","breasts","vagina","pussy","twat","fanny","penis","n00b","gay","dick","fuck","cunt","shit","asshole","nigger","cock","faggot","bitch","fag","biatch","bish","a$$hole","fuk","fck","fcuk","D0uche","semen","kracker","f a g","b i t c h","l o o s e r","g a y","n o o b","a s s","a s s h o l e","f u c k","c u n t")
var/list/FONT_SIZE = list ("<br>","/n","\n","<p>","  ","http://byond","<big>","<font size = 3>","<font size = 4>","<font size = 5>","<font size = 6>","<font size = 7>","<font size = 8>","<font size = 9>","<font size = 10>","<font size = 11>","<font size = 12>","<font size = 13>","<font size = 14>","<font size = 15>")

mob/proc/Check_For_Profanity(T as text,var/list/L)
	for(var/V in L)
		if(findtext(T,V))
			return TRUE

mob/proc/Check_For_font(T as text,var/list/T)
	for(var/V in T)
		if(findtext(T,V))
			return TRUE

mob/verb/OOC(T as text)
	set category = "Channels"

	if(src.muted)
		src << "You have been muted!"
		return

	if(World_Mute && !src.GMLevel)
		src << "The world is Muted!"
		return

	if(Channel_Mute && !src.GMLevel)
		src << "All Chat Channels are Muted!"
		return

	if(!src.GMLevel)
		if(src.say_delay >= 3)
			world << "<font color = #00B211>Dragon AI:</font> \red [src.name] Watch your fucking mouth ass hole cock sucking goblin whore. Now Shut your face for 30 seconds! haha check mode bitch"
			src.spammed ++
			src.AUTO_BAN()
			src.muted = 1
			spawn(300) src.muted = 0
			spawn(1200) src.spammed = 0
			return
	if(!src.GMLevel)
		if(Check_For_Profanity(T,PROFANITY) == TRUE)
			world << "<font color = #00B211>Dragon AI:</font> \red [src.name] Watch your fucking mouth ass hole cock sucking goblin whore. Now Shut your face for 30 seconds! haha check mode bitch"
			src.muted = 1
			spawn(300) src.muted = 0
			return

	if(Check_For_font(T,FONT_SIZE) == TRUE)
		world << "<font color = #00B211>Dragon AI:</font> \white [src.name] keep fucking spamming and you will get an automatic BAN by the dragon AI. So shut up for 30 seconds!"
		src.spammed ++
		src.AUTO_BAN()
		src.muted = 1
		spawn(300) src.muted = 0
		spawn(1200)	src.spammed = 0
		return

	if(!T)
		spawn() alert("Your message may not be blank.")
		return

	T = html_encode(T)

	if(lentext(T) > 100)
		spawn() alert("Your message can not exceed 500 characters.")
		T = copytext(T,1,500)

	else
		ChatLog(src,"OOC: [T]")
		for(var/client/C)
			if(!C)continue
			if(!C.mob) continue
			if(C.mob.Ignored.Find(usr)) continue
			if(!src.in_guild)
				if(C.mob.ooc_on)
					C << {"<b>\icon[usr.icon] <font color="#000066">{<font color="#FFFFFF">[src.title]<font color="#000066">}</font></font><font color=#999999> [src.name] OOC:<font color = [textcolor]> [s_smileys(T)]"}
					src.afk_time = 0
			else
				if(C.mob.ooc_on)
					C << {"<b>\icon[usr.icon] <font color="#000066">{<font color="#FFFFFF">[src.guild_name_html]<font color="#000066">}</font><font color="#000066">{<font color="#FFFFFF">[src.title]<font color="#000066">}</font></font><font color=#999999> [src.name] OOC:<font color = [textcolor]> [s_smileys(T)]"}
					src.afk_time = 0

	src.say_delay ++
	src.afk_time = 0
	spawn(100) src.say_delay = 0
	spawn(100) src.muted = 0




mob/PC/verb/Emote(T as text)
	set category = "Channels"
	var/list/L
	L = list("font size")

	if(!src.GMLevel)
		if(World_Mute == 1)
			src << "The world is muted!"
			return

	if(Check_For_Profanity(T,PROFANITY) == TRUE)
		world << "<font color = #00B211>Dragon AI:</font> \red [src.name] Watch your fucking mouth ass hole cock sucking goblin whore. Now Shut your face for 30 seconds! haha check mode bitch"
		src.muted = 1
		spawn(300) src.muted = 0
		return

	if(Channel_Mute && !src.GMLevel)
		src << "All Chat Channels are Muted!"
		return

	if(src.muted)
		src << "You have been muted!"
		return

	if(src.say_delay >= 3)
		alert("Flood Supression: You must wait 8 seconds before using Emote again.")
		src.spammed ++
		src.AUTO_BAN()
		src.muted = 1
		sleep(300)
		src.muted = 0
		sleep(1200)
		src.spammed = 0
		return

	for(var/X in L)
		if(findtext(T,X))
			alert("You may not change your font size.")
			return

	if(isnull(T) | T == "" | !T)
		alert("Your message may not be blank.")
		return

	if(lentext(T) > 50)
		alert("Your message can not exceed 50 characters.")
		return

	T = html_encode(T)

	ChatLog(src,"Emote: [T]")
	for(var/client/C)
		if(C.mob.ooc_on)
			C << {"<font color="#0099CC">[src.name] [T]"}
	src.say_delay += 1
	sleep(80)
	src.say_delay = 0
	src.muted = 0