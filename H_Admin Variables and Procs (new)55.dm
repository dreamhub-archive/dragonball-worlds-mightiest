var/tmp/GM_WorldShutDownProc=0
//***********//
//***********//
//And now, 7 spots for all the other positions too. Just put in their keys and they will be
//given their appropriate ranks automatically when they log in if they are on that key.

//1: TE - Trial Enforcer
var/const/GM1=""
var/const/GM2=""
var/const/GM3=""
var/const/GM4=""
var/const/GM5=""
var/const/GM6=""
var/const/GM7=""
//2: HE - Enforcer
var/const/HA1=""
var/const/HA2=""
var/const/HA3=""
var/const/HA4=""
var/const/HA5=""
var/const/HA6=""
var/const/HA7=""

//3: ME - Master Enforcer
var/const/MA1="Tjtum17"
var/const/MA2="RageConvict"
var/const/MA3=""
var/const/MA4=""
var/const/MA5=""
var/const/MA6=""
var/const/MA7=""
//4: SM - Staff Council Member
var/const/SM1="Itachi real"
var/const/SM2="Will849"
var/const/SM3=""
var/const/SM4=""
var/const/SM5=""
var/const/SM6=""
var/const/SM7=""
//5: SC - High Council
var/const/HC1="Shadow10"
var/const/HC2=""
var/const/HC3=""
var/const/HC4=""
var/const/HC5=""
var/const/HC6=""
var/const/HC7=""
//6: GM* - Co Owner
var/const/Co_Owner1="Dinomaster45"
var/const/Co_Owner2="Jnice3000"
var/const/Co_Owner3=""
var/const/Co_Owner4=""
var/const/Co_Owner5=""
var/const/Co_Owner6=""
var/const/Co_Owner7=""
//7: GM* - Game Maker
var/const/GAME_MAKER1="Wtrbooger"
var/const/GAME_MAKER2="Mathinic"
var/const/GAME_MAKER3=""
var/const/GAME_MAKER4=""
var/const/GAME_MAKER5=""
var/const/GAME_MAKER6=""
var/const/GAME_MAKER7=""

//Each rank has control over all ranks below their own.
//*********************************//
//*********************************//
//There are now 5 spots that you can use to set variables that will NOT be included in the list
//when someone goes to edit someone else. key, ckey, client, type, overlays, contents, and most other things
//you wouldnt want edited- ever, are already removed. Just replace these with your own, and you are set.
var/const/EditIgnore1=""
var/const/EditIgnore2=""
var/const/EditIgnore3=""
var/const/EditIgnore4=""
var/const/EditIgnore5=""
//****************************//
//***World ShutDown Password
//If you would like to make it so that only those who know this password are allowed to shut
// down the world, just set one... currently it is set to 0, or null, meaning anyone can shut
// down your worlds.  I suggest you change it to some other password.
var/GM_ShutDownPass=null
var/annc_1 = "royce"
var/annc_2 = "royce"
var/annc_3 = "royce"
var/annc_4 = "royce"
var/annc_5 = "royce"
//**************************//
//****Prefixes****//
//You can enable or disable the prefixes, if you want to change what they are you have to do
//that manually :)  ((Unless I change it))   This has not been added yet
var/const/GM_PREFIXES=TRUE
//*******************************************************************************************//
//Other stuff... in order to make the people you want getting admin to get admin, you have to
//run the AdminLoad() proc on them at any given point, most likely at login, so if you want
//them to be added at login, then dont do anything because thats the default.
var/Host
mob/Login()
	sleep(0)
	spawn(0)

		if(client.address==null)
//			Host=usr.key
//			if(src.GMLevel <= 3)
//				usr<<"<font color=red><B>You Have Been Given Admin Powers"
//				A_GML3+=key
//				GMLevel=3
			spawn() status_change()
		AdminLoad()
		//PrefixCheck()
		..()
//*******************************************************************//
//*****************Basic Loady Stuff*********************************//
//*******************************************************************//
var/list/BootedB
var/list/BanRecord
var/list/BannedK
var/list/BannedA
var/list/TempBanK
var/list/TempBanA
var/list/LogList
var/list/A_GML1
var/list/A_GML2
var/list/A_GML3
var/list/A_GML4
var/list/A_GML5
var/list/A_GML6
var/list/A_GML7
var/PlayerLog=file("World Save Files/System/Connection/Player Connections.txt")
var/ChatLog=file("World Save Files/Chat Logs/Chat Log.txt")
var/AdminLog=file("World Save Files/System/Admin Verb Use/Admin Log.txt")

mob/proc/SAdminLog(mob/usr,Info)
	var/ISF=file("World Save Files/System/Admin Verb Use/[usr.ckey].txt")
	ISF<<"[Info]"
mob/proc/SChatLog(mob/usr,Info)
	var/ISF=file("World Save Files/Player Chat Logs/[usr.ckey].txt")
	ISF<<"[Info]"

mob/proc/SPlayerLog(client/usr,Info)
	var/ISF=file("World Save Files/System/Connection/[ckey].txt")
	ISF<<"[Info]"

world
	New()
		..()
		ALog("World Opened. [ReportDate(world.realtime)] Host Address: [world.address].")

		var/savefile/X=new("World Save Files/System/A_Admin.sav")
		X["Log"]>>LogList
		X["BootedB"]>>BootedB
		X["BannedK"]>>BannedK
		X["BannedA"]>>BannedA
		X["A_GML1"]>>A_GML1
		X["A_GML2"]>>A_GML2
		X["A_GML3"]>>A_GML3
		X["A_GML4"]>>A_GML4
		X["A_GML5"]>>A_GML5
		X["A_GML6"]>>A_GML6
		X["A_GML7"]>>A_GML7


		TempBanK = new /list
		TempBanA = new /list
		BanRecord = new /list
		if(isnull(BannedK))
			BannedK = new /list
		if(isnull(BannedA))
			BannedA = new /list
		if(isnull(A_GML1))
			A_GML1 = new /list
		if(isnull(A_GML2))
			A_GML2 = new /list
		if(isnull(A_GML3))
			A_GML3 = new /list
		if(isnull(A_GML4))
			A_GML4 = new /list
		if(isnull(A_GML5))
			A_GML5 = new /list
		if(isnull(A_GML6))
			A_GML6 = new /list
		if(isnull(A_GML7))
			A_GML7 = new /list



world/Del()
		ALog("World Closed. [ReportDate(world.realtime)] Host Address: [world.address].")
		var/savefile/X=new("World Save Files/System/A_Admin.sav")
		X["Log"]<<LogList
		X["BootedB"]<<BootedB
		X["BannedK"]<<BannedK
		X["BannedA"]<<BannedA
		X["A_GML1"]<<A_GML1
		X["A_GML2"]<<A_GML2
		X["A_GML3"]<<A_GML3
		X["A_GML4"]<<A_GML4
		X["A_GML5"]<<A_GML5
		X["A_GML6"]<<A_GML6
		X["A_GML7"]>>A_GML7

		..()

//////*****************//////
  //***Ban/Log Related***//
//////*****************//////
client/New()
	sleep(0)
	spawn(1)
/*		if(BootedB.Find(ckey))
			src << "\red You are temporarely booted from [world.name]"
			AdminMessage("[key] tried connecting from [address] Time: [ReportDate(world.realtime)]")
			spawn(1) del src
			return*/
		if(TempBanK.Find(ckey)&&TempBanA.Find(address))
			if(BanRecord.Find(ckey))
				src<<"<font color=red>You are banned from [world.name]"
				spawn(1) del src
				return
			AdminMessage("[key] tried connecting from [address] Time: [ReportDate(world.realtime)]")
			ALog("Temp Ban: [key] was prevented from connecting from [address] but was temp key and ip banned. Time: [ReportDate(world.realtime)]")
			usr<<"<font color=red>You are banned from this server"
			BanRecord+=ckey
			spawn(1) del src
			return
		if(TempBanK.Find(ckey))
			if(BanRecord.Find(ckey))
				src<<"<font color=red>You are banned from [world.name]"
				spawn(1) del src
				return
			AdminMessage("[key] tried connecting from [address] Time: [ReportDate(world.realtime)]")
			ALog("Temp Ban: [key] was prevented from connecting from [address] but was temp key banned. Time: [ReportDate(world.realtime)]")
			usr<<"<font color=red>You are banned from this server"
			BanRecord+=ckey
			spawn(1) del src
			return
		if(TempBanA.Find(address))
			if(BanRecord.Find(ckey))
				src<<"<font color=red>You are banned from [world.name]"
				spawn(1) del src
				return
			AdminMessage("[key] tried connecting from [address] Time: [ReportDate(world.realtime)]")
			ALog("Temp Ban: [key] was prevented from connecting from [address] but was temp ip banned. Time: [ReportDate(world.realtime)]")
			usr<<"<font color=red>You are banned from [world.name]"
			BanRecord+=ckey
			spawn(1) del src
			return
		if(BannedK.Find(ckey)&&BannedA.Find(address))
			if(BanRecord.Find(ckey))
				src<<"<font color=red>You are banned from [world.name]"
				spawn(1)
					del src
				return
			AdminMessage("[key] tried connecting from [address] Time: [ReportDate(world.realtime)]")
			ALog("Ban: [key] was prevented from connecting from address [address]. Time: [ReportDate(world.realtime)]")
			BanRecord+=ckey
			usr<<"<font color=red>You are banned from [world.name]"
			spawn(1)
				del src
			return
		if(BannedK.Find(ckey))
			if(BanRecord.Find(ckey))
				src<<"<font color=red>You are banned from [world.name]"
				spawn(1)
					del src
				return
			AdminMessage("[key] tried connecting from [address] Time: [ReportDate(world.realtime)]")
			ALog("Ban: [key] was prevented from connecting from address [address]. Time: [ReportDate(world.realtime)]")
			BanRecord+=ckey
			usr<<"<font color=red>You are banned from [world.name]"
			spawn(1)
				del src
			return
		if(BannedA.Find(address))
			if(BanRecord.Find(ckey))
				src<<"<font color=red>You are banned from [world.name]"
				spawn(1)
					del src
				return
			AdminMessage("[key] tried connecting from [address] Time: [ReportDate(world.realtime)]")
			ALog("Ban: [key] was prevented from connecting from address [address]. Time: [ReportDate(world.realtime)]")
			BanRecord+=ckey
			usr<<"<font color=red>You are banned from [world.name]"
			spawn(1)
				del src
			return
	sleep(0)
	..()
	spawn(5) PLog("[key] Connected. Mob Name: [mob.name]. Time: [ReportDate(world.realtime)]. Address: [address].")


client/Del()
	PLog("[key] Disconnected. Time: [ReportDate(world.realtime)]. Address: [address].")
	..()
//*******************//
//***Special Procs***//
//*******************//

mob/proc/AdminLoad()
	if(key==GAME_MAKER1||key==GAME_MAKER2||key==GAME_MAKER3||key==GAME_MAKER4||GAME_MAKER5||key==GAME_MAKER6)
		ApplyGM(7)
		return
	if(key==Co_Owner1||key==Co_Owner2||key==Co_Owner3||key==Co_Owner4||Co_Owner5||key==Co_Owner6)
		ApplyGM(6)
		return
	if(key==HC1||key==HC2||key==HC3||key==HC4||key==HC5||key==HC6)
		ApplyGM(5)
		return
	if(key==SM1||key==SM2||key==SM3||key==SM4||key==SM5||key==SM6||key==SM7)
		ApplyGM(4)
		return
	if(A_GML1.Find(key))
		ApplyGM(1)
		return
	if(A_GML2.Find(key))
		ApplyGM(2)
		return
	if(A_GML3.Find(key))
		ApplyGM(3)
		return
	if(A_GML4.Find(key))
		ApplyGM(4)
		return
	if(A_GML5.Find(key))
		ApplyGM(5)
		return
	if(key==GM1||key==GM2||key==GM3||key==GM4||key==GM5||key==GM6||key==GM7)
		ApplyGM(1)
		return
	if(key==HA1||key==HA2||key==HA3||key==HA4||key==HA5||key==HA6||key==HA7)
		ApplyGM(2)
		return
	if(key==MA1||key==MA2||key==MA3||key==MA4||key==MA5||key==MA6||key==MA7)
		ApplyGM(3)
		return


mob/proc/GMLockCheck()
	if(usr.GMLock==1)
		return 1
	return 0

//*************//
//*Log Related*//
//*************//
proc/ALog(Text)
	AdminLog<<"[Text]"
proc/PLog(Text)
	PlayerLog<<"[Text]"
proc/ChatLog(mob/M,Text)
	ChatLog<<"Time: [ReportDate(world.realtime)] Key: [M.key] Name: [M]: [Text]"
	M.SChatLog(M,"Time: [ReportDate(world.realtime)] Key: [M.key] Name: [M]: [Text]")
mob/proc/AdminBadLog(Offence,Reason,Other,mob/M)
	AdminLog<<{"Attempted [Offence]:
   [usr], GM Rank [GMLevel] tried to [Offence] [M], GM Rank [M.GMLevel].
   Reason: [Reason] (If Given)
   Other Information: [Other] (If Given)"}
	AdminLog<<"   Admin Information: Key: [usr.key] - IP Address: [usr.client.address]"
	if(M.key)
		AdminLog<<"   Target Information: Key: [M.key] - IP Address: [M.client.address]"
	else
		AdminLog<<"   Target Information: Key: Null - IP Address: Null"
	AdminLog<<"   Date/Time: [ReportDate(world.realtime)]\n"
	if(M.key)
		SAdminLog(usr,{"[Offence]:
   [usr], GM Rank [GMLevel] [Offence]ed [M], GM Rank [M.GMLevel].
   Reason: [Reason] (If Given)
   Other Information: [Other] (If Given)
   Admin Information: Key: [usr.key] - IP Address: [usr.client.address]
   Target Information: Key: [M.key] - IP Address: [M.client.address]
   Date/Time: [ReportDate(world.realtime)]\n"})
	else
		SAdminLog(usr,{"[Offence]:
   [usr], GM Rank [GMLevel] [Offence]ed [M], GM Rank [M.GMLevel].
   Reason: [Reason] (If Given)
   Other Information: [Other] (If Given)
   Admin Information: Key: [usr.key] - IP Address: [usr.client.address]
   Target Information: Name: [M.name] - Type: [M.type]
   Date/Time: [ReportDate(world.realtime)]\n"})
mob/proc/AdminLog(Offence,Reason,Other,mob/M)
	AdminLog<<{"[Offence]:
   [usr], GM Rank [GMLevel] [Offence]ed [M], GM Rank [M.GMLevel].
   Reason: [Reason] (If Given)
   Other Information: [Other] (If Given)
   Admin Information: Key: [usr.key] - IP Address: [usr.client.address]"}
	if(M.key)
		AdminLog<<"   Target Information: Key: [M.key] - IP Address: [M.client.address]"
	else
		AdminLog<<"   Target Information: Key: Null - IP Address: Null"
	AdminLog<<"   Date/Time: [ReportDate(world.realtime)]\n"
	if(M.key)
		SAdminLog(usr,{"[Offence]:
   [usr], GM Rank [GMLevel] [Offence]ed [M], GM Rank [M.GMLevel].
   Reason: [Reason] (If Given)
   Other Information: [Other] (If Given)
   Admin Information: Key: [usr.key] - IP Address: [usr.client.address]
   Target Information: Key: [M.key] - IP Address: [M.client.address]
   Date/Time: [ReportDate(world.realtime)]\n"})
	else
		SAdminLog(usr,{"[Offence]:
   [usr], GM Rank [GMLevel] [Offence]ed [M], GM Rank [M.GMLevel].
   Reason: [Reason] (If Given)
   Other Information: [Other] (If fn)
   Admin Information: Key: [usr.key] - IP Address: [usr.client.address]
   Target Information: Name: [M.name] - Type: [M.type]
   Date/Time: [ReportDate(world.realtime)]\n"})
proc/AdminMessage(MSG)
	for(var/mob/X in world)
		if(X.GMLevel>=1)
			X<<"<b><font color=silver><font color=red>Admin Message:</font> [MSG]"
proc/AdminChat(MSG)
	for(var/mob/X in world)
		if(X.GMLevel>=1)
			X<<"<b><font color=#ff4500>Admin Chat: </font><font color= white><b>[usr]: [MSG]"


//*****************//
//***Admin Verbs***//
//*****************//

mob/System/Admin/Verbs
	Monitor/verb

//****************//
//***Admin Chat***//
//****************//
		Admin_Chat(T as text)
			set category = "Admin"
			AdminChat(T)
			ALog("Admin Chat: [usr]: [T]")
			SAdminLog(usr,"Admin Chat: [usr]: [T] [s_smileys(T)]")

//*********************//
//***Log Information***//
//*********************//
		Log_Information(T as null|text)
			set category = "Admin"
			set desc="Log Information In The Admin Log That Any Admin Can Read"
			if(!T)
				return
			if(length(T)>=750)
				usr<<"Length Is Not To Exceed 750, Break It Down."
				return
			var/Z=alert({"Is This Correct?
"[usr] Logs: [T]""},"Correct?","Yes","No")
			if(Z=="No")
				return
			ALog("[usr] Logs: [T]")

		Jail()
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			var/list/Menu = list()

			for(var/mob/M in world)
				if(istype(M,/mob/PC) || istype(M,/mob/NPC) || istype(M,/mob/Monster))
					if(M.it_lock == 0)
						if(M != "PC")
							Menu.Add(M)

			var/mob/PC/M = input("Put who in Jail?","Select!") as mob in Menu
			world<<"[M] has been jailed by [usr]."
			M.loc = locate(191,21,3)
			M.ki_lock = 1
			M.GMLocked = 1
			spawn(500) M.it_lock = 0
			M.doing = 1
			M.zanzoken = 1
			switch(alert("Are you sure you want to mute [M]?","Mute [M]","Yes","No"))
				if("Yes")
					goto Yes
				if("No")
					return
			return
			Yes
			if(M.GMLevel>=GMLevel)
				AdminBadLog("Mute","No Reason","No Other",M)
				return
			else
				var/Reason=input("Input a reason if wanted.")as null|text
				var/Time=input({"For How Long? (In Seconds)
(Max of 600 Seconds (10 Minutes))
(Input 0 or below 0 for target to remiain muted until
unmuted. Any time past 10 minutes will be lowered
to 10 minutes.)"})as num
				if(Time>=600)
					Time=600
				if(Time>=1)
					Time*=10
				if(Reason)
					if(Time)
						world<<"<b>[M] has been <font color=red>Muted</font> by [src]. ([Reason])([Time/10] Seconds)"
					else
						world<<"<b>[M] has been <font color=red>Muted</font> by [src]. ([Reason])"
				else
					if(Time)
						world<<"<b>[M] has been <font color=red>Muted</font> by [src]. ([Time/10] Seconds)"
					else
						world<<"<b>[M] has been <font color=red>Muted</font> by [src]."
				M.muted = 1
				AdminLog("Mute","[Reason]","Time: [Time/10] Seconds",M)
				if(Time<=0)
					return
				sleep(Time)
				if(!M)return
				M.muted = 0
				world<<"<b>[M] has been <font color=red>Unmuted."
				return


		Un_Jail()
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			var/list/Menu = list()

			for(var/mob/M in world)
				if(istype(M,/mob/PC) || istype(M,/mob/NPC) || istype(M,/mob/Monster))
					if(M.it_lock == 0)
						if(M != "PC")
							Menu.Add(M)

			var/mob/PC/M = input("Remove who from Jail?","Select!") as mob in Menu
			world<<"<font color = red>[M] <font color = white>has been released from jail."
			M.loc = locate(144,74,1)
			M.ki_lock = 0
			M.GMLocked = 0
			M.muted = 0
			M.doing = 0
			M.zanzoken = 0
			world<<"<font color = red>[M] <font color = white>Automatically Un-Muted."




//**********//
//***Boot***//
//**********//



		Boot(mob/M in world)
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			switch(alert("Are you sure you want to boot [M]?","Boot [M]","Yes","No"))
				if("Yes")
					if(M.GMLevel>=GMLevel)
						AdminMessage("[usr] tried Booting [M].")
						AdminBadLog("Boot","No Reason","No Other",M)
						return
					else
						var/Reason=input("Input a reason if wanted.")as null|text

						AdminLog("Boot","[Reason]","No Other",M)
						if(Reason)
							world<<"<b>[M] has been <font color = red>Booted</font> by [src]. ([Reason])"
							del M
						else
							world<<"<b>[M] has been <font color = red>Booted</font> by [src]."
							del M

					if("No")
						return

//**********//
//***Mute***//
//**********//


		Mute(mob/M in world)
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			switch(alert("Are you sure you want to mute [M]?","Mute [M]","Yes","No"))
				if("Yes")
					goto Yes
				if("No")
					return
			return
			Yes
			if(M.GMLevel>=GMLevel)
				AdminMessage("[usr] tried Muting [M]")
				AdminBadLog("Mute","No Reason","No Other",M)
				return
			else
				var/Reason=input("Input a reason if wanted.")as null|text
				var/Time=input({"For How Long? (In Seconds)
(Max of 600 Seconds (10 Minutes))
(Input 0 or below 0 for target to remiain muted until
unmuted. Any time past 10 minutes will be lowered
to 10 minutes.)"})as num
				if(Time>=600)
					Time=600
				if(Time>=1)
					Time*=10
				if(Reason)
					if(Time)
						world<<"<b>[M] has been <font color=red>Muted</font> by [src]. ([Reason])([Time/10] Seconds)"
					else
						world<<"<b>[M] has been <font color=red>Muted</font> by [src]. ([Reason])"
				else
					if(Time)
						world<<"<b>[M] has been <font color=red>Muted</font> by [src]. ([Time/10] Seconds)"
					else
						world<<"<b>[M] has been <font color=red>Muted</font> by [src]."
				M.muted = 1
				AdminLog("Mute","[Reason]","Time: [Time/10] Seconds",M)
				if(Time<=0)
					return
				sleep(Time)
				if(!M)return
				M.muted = 0
				world<<"<b>[M] has been <font color=red>Unmuted."
				return

		GM_Guild(mob/M in world)
			set category = "Admin"
			switch(input("Mute or Unmute?")in list("Mute","Unmute"))
				if("Mute")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					switch(alert("Are you sure you want to guild mute [M]?","Guild Mute [M]","Yes","No"))
						if("Yes")
							goto Yes
						if("No")
							return
					return
					Yes
					if(M.GMLevel>=GMLevel)
						AdminMessage("[usr] tried Guild Muting [M]")
						AdminBadLog("Mute","No Reason","No Other",M)
						return
					else
						var/Reason=input("Input a reason if wanted.")as null|text
						var/Time=input({"For How Long? (In Seconds)
		(Max of 600 Seconds (10 Minutes))
		(Input 0 or below 0 for target to remiain muted until
		unmuted. Any time past 10 minutes will be lowered
		to 10 minutes.)"})as num
						if(Time>=600)
							Time=600
						if(Time>=1)
							Time*=10
						if(Reason)
							if(Time)
								world<<"<b>[M] has been <font color=red>Guild Muted</font> by [src]. ([Reason])([Time/10] Seconds)"
							else
								world<<"<b>[M] has been <font color=red>Guild Muted</font> by [src]. ([Reason])"
						else
							if(Time)
								world<<"<b>[M] has been <font color=red>Guild Muted</font> by [src]. ([Time/10] Seconds)"
							else
								world<<"<b>[M] has been <font color=red>Guild Muted</font> by [src]."
						M.gm_guild_muted=1
						AdminLog("Mute","[Reason]","Time: [Time/10] Seconds",M)
						if(Time<=0)
							return
						sleep(Time)
						if(!M)return
						M.gm_guild_muted=0
						world<<"<b>[M] has been <font color=red>Guild Unmuted."
						return


//************//
//***Unmute***//
//************//
				if("Unmute")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					switch(alert("Are you sure you want to guild unmute [M]?","Guild UnMute [M]","Yes","No"))
						if("Yes")
							world<<"<b>[M] has been <font color=red>Guild UnMuted</font> by [src]."
							M.gm_guild_muted=0
							M.guild_muted = 0
							AdminLog("UnMute","No Reason","No Other",M)
							return


						if("No")
							return
				else
					return


		Unmute(mob/M in world)
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			switch(alert("Are you sure you want to unmute [M]?","UnMute [M]","Yes","No"))
				if("Yes")
					world<<"<b>[M] has been <font color=red>UnMuted</font> by [src]."
					M.muted=0
					AdminLog("UnMute","No Reason","No Other",M)
					return


				if("No")
					return


//**********//
//***Warn***//
//**********//


		Warn(mob/M in world)
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			switch(alert("Are you sure you want to warn [M]?","Warn [M]","Yes","No"))
				if("Yes")
					goto Yes
				if("No")
					return
			return
			Yes
			var/Warn=input("Include What In The Warning? (Admin Warning: \[Warning\])")as text
			var/Type=input("Alert (Popup) or send in chat bar?")in list(/*"Alert"*/,"Text")
			if(Type=="Alert")
				M<<alert("Admin Warning: [Warn] ~ [usr]")
			if(Type=="Text")
				M<<"<font color =silver><font color=red>Admin Warning: </font>[Warn] ~ [usr]"
			AdminLog("Warn","[Warn]","[Type]",M)
			AdminMessage("[usr] Warned [M]: [Warn].")



	Enforcer/verb
		Fix_Arena()
			set category = "Admin"
			arena_battle_on = 0
			usr<<"Fixed."
			AdminMessage("[usr] Fixed World Arena")

		Saga_Difficulty()
			set category = "Admin"
			if(saga_difficulty == "Easy")
				switch(alert({"What Difficulty do you wish to set the Sagas to?
Medium (x2)
Hard (x3.5)
Extreme (x5)"},"Saga Difficulty","Medium","Hard","Extreme"))
					if("Medium")
						saga_difficulty = "Medium"
						return
					if("Hard")
						saga_difficulty = "Hard"
						return
					if("Extreme")
						saga_difficulty = "Extreme"
						return

			if(saga_difficulty == "Medium")
				switch(alert({"What Difficulty do you wish to set the Sagas to?
Easy (Default)
Hard (x3.5)
Extreme (x5)"},"Saga Difficulty","Easy","Hard","Extreme"))
					if("Easy")
						saga_difficulty = "Easy"
						return
					if("Hard")
						saga_difficulty = "Hard"
						return
					if("Extreme")
						saga_difficulty = "Extreme"
						return

			if(saga_difficulty == "Hard")
				switch(alert({"What Difficulty do you wish to set the Sagas to?
Easy (Default)
Medium (x2)
Extreme (x5)"},"Saga Difficulty","Easy","Hard","Extreme"))
					if("Easy")
						saga_difficulty = "Easy"
						return
					if("Medium")
						saga_difficulty = "Medium"
						return
					if("Extreme")
						saga_difficulty = "Extreme"
						return

			if(saga_difficulty == "Extreme")
				switch(alert({"What Difficulty do you wish to set the Sagas to?
Easy (Default)
Medium (x2)
Hard (x3.5)"},"Saga Difficulty","Easy","Medium","Hard"))
					if("Easy")
						saga_difficulty = "Easy"
						return
					if("Medium")
						saga_difficulty = "Medium"
						return
					if("Hard")
						saga_difficulty = "Hard"
						return


		Special_Announce(message as message)//this is too make a special announcement
			set category = "Admin"
			set name = "Admin Announce"
			set desc = "(message) Announce something to all players logged in"
			for(var/client/C)
				C.mob << "<font size=1><hr><center><font color= red><b> [usr] announces:<br></font>\red [message]</center><hr>"

		Summon(mob/M in world)
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
			M.loc = locate(src.x,src.y-1,src.z)
			if(usr.GMLevel >= 6)
				switch(alert("Announce to Admin Chat?","Admin Chat","Yes","No"))
					if("Yes")
						AdminMessage("[usr] has summoned [M]!")
						return
					else
						return
			else
				AdminMessage("[usr] has summoned [M]!")
				return


		HTML_Announce(message as message)///Brand new Announce!
			set category = "Admin"
			for(var/mob/M in world)
				var/html_doc = "<head><title>Announcment</title></head><body bgcolor=#000000 text=#FFFFFF><center><B><U><font color = red><font size=1><font face=Verdana>Announcement</U><BR>From: [usr]</font><BR><BR><font face=Verdana><font color=COCOCO>[message]"
				M << browse(html_doc,"window=Announce")

		Rename(mob/M in world)
			set category = "Admin"
			set desc="Change A Mob's Name or check for nameless players"
			var/newname = input("Change name to what?") as text

			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return

			if(Check_For_Syms(newname,SYM_TAGS) == TRUE)
				alert("Your name may not have symbols in it.")

			for(var/mob/N in world)
				if(N.name==""||N.name==null||N.name==0)
					N.name="NameLess"
					usr<<"<font color=red>Found Nameless. Renamed to NameLess. Key: [N.key]"
			M.name=newname
			src.AddName()
			usr << "You <font color = green>Changed</font> [M]`s name"
			AdminMessage("[usr] ([usr.key]) has changed [M]'s name ([M.key])")

//--------------//
//***Read Log***//
//--------------//
//var/PlayerLog=file("System/Admin/PlayerLog.txt")
//var/ChatLog=file("System/Admin/ChatLog.txt")
//var/AdminLog=file("System/Admin/AdminLog.txt")
		Stop_Music()//Stop playing the music
			set category = "Admin"
			world << sound(null)

		Play_Music(S as sound)//Play the music
			set category = "Admin"
			world << sound(S)

		Read_Log()
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			var/X=alert({"Select Log."},"Read Log","Chat Log","Admin Log","Player Log")
			if(X=="Chat Log")
				var/YY=input("Collective (Everyone) or Individual Chat Logs?")in list("All","Individual")
				if(YY=="All")goto All
				var/Which=input({"Whos file would you like to read?(CKey, Example: AJX would be ajx,
FiRe-MaN would be fireman"})as null|text
				if(!Which) return
				usr<<file("World Save Files/Player Chat Logs/[Which].txt")
				return
				All
				if(file("World Save Files/Chat Logs/Chat Log.txt"))
					usr<<file("World Save Files/Chat Logs/Chat Log.txt")
					return
				else
					usr<<alert("No Log Located")
					return
			if(X=="Admin Log")
				var/YY=input("Collective (Everyone) or Individual Admin Files?")in list("All","Individual")
				if(YY=="All")goto All
				var/Which=input({"Whos file would you like to read?(CKey, Example: AJX would be ajx,
FiRe-MaN would be fireman"})as null|text
				if(!Which)
					return
				usr<<file("World Save Files/System/Admin Verb Use/[Which].txt")
				return
				All
				if(file("World Save Files/System/Admin Verb Use/Admin Log.txt"))
					usr<<file("World Save Files/System/Admin Verb Use/Admin Log.txt")
					return
				else
					usr<<alert("No Log Located")
					return
			if(X=="Player Log")
				var/YY=input("Collective (Everyone) or Individual Player Logs?")in list("All","Individual")
				if(YY=="All")goto All
				var/Which=input({"Whos file would you like to read?(CKey, Example: AJX would be ajx,
FiRe-MaN would be fireman"})as null|text
				if(!Which) return
				usr<<file("System/Admin/PlayerLogs/[Which].txt")
				return
				All
				if(file("World Save Files/System/Connection/Player Connections.txt"))
					usr<<file("World Save Files/System/Connection/Player Connections.txt")
					return
				else
					usr<<alert("No Log Located")
					return


//***********//
//***Repop***//
//***********//
		Repop()
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			switch(alert("Are you sure you want to repop the world?","Repop","Yes","No"))
				if("Yes")
					goto Yes
				if("No")
					return
			return
			Yes
			world.Repop()

			for(var/obj/sbbk/O in world)
				del(O)

			for(var/obj/death_beam4/O2 in world)
				del(O2)

			for(var/obj/techs/beam/x100_Kamehameha/O3 in world)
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







			world<<"<font size=0><font color=red>World Repop."
			AdminMessage("[usr] Repopped the world.")
			AdminLog("Repop","No Reason","No Other",usr)

//*********//
//**UnBan**//
//*********//
//***Ban***//
//*********//
//*BanList*//
//*********//

		BanList()
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			switch(input("Select List: KeyBan. IPBan.") in list("KeyBan","IPBan"))
				if("KeyBan")
					input("Banned List:","Banned List(Key)")as null|anything in BannedK
					return
				if("IPBan")
					input("Banned List:","Banned List(IP)")as null|anything in BannedA
					return
			return


		UnBan()
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			var/ListB=input("Which List Do You Want To Remove Something From?","Unban")in list("Key","IP")
			if(ListB=="IP")
				var/UnBan = input("Remove What From Address Banned List?","UnBan") as null|anything \
					in BannedA
				if(!UnBan) return
				BannedA -= UnBan
				for(var/mob/M in world)
					if(M.GMLevel)
						M << "[src] UnBanned [UnBan]."
			else
				var/UnBan = input("Remove What From Key Banned List?","UnBan") as null|anything \
					in BannedK
				if(!UnBan) return
				BannedK -= UnBan
				for(var/mob/M in world)
					if(M.GMLevel)
						M << "[src] UnBanned [UnBan]."



//************//
//***Reboot***//
//************//


		Reboot()
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			switch(alert("Are you sure you want to reboot the world?","Reboot World","Yes","No"))
				if("Yes")
					goto Yes
				if("No")
					return
			Yes
			var/Time=input("How Long Till Reboot?")in list("Reboot Now","Set Time Reboot")
			if(Time=="Reboot Now")
				AdminLog("Reboot","[Time] - Reboot Type","None",usr)
				world.Reboot()
			if(Time=="Set Time Reboot")
				TryAgain
				var/TType=alert("Select Time: Seconds or Minutes.","Select Time","Seconds","Minutes")
				var/TTime=input("Select Amount Of Time. (In [TType])")as num
				var/ANNC="<font color=red><b>Server Announcement:</b><font color=blue>"
				if(TTime<=0)
					usr<<"Please Enter A Valid Number"
					goto TryAgain
				if(TType=="Seconds")
					TTime*=10
				if(TType=="Minutes")
					TTime=TTime*10*60
				AdminLog("Reboot","[TType] - Reboot Type","[TTime] - Reboot Time In Ticks. [TTime/600] Minutes",usr)
				while(TTime>6000)
					world<<"[ANNC] World Rebooting In [TTime/10] Seconds, or [TTime/600] Minutes."
					TTime-=6000
					sleep(6000)
				while(TTime>600)
					world<<"[ANNC] World Rebooting In [TTime/10] Seconds, or [TTime/600] Minutes."
					TTime-=600
					sleep(600)
				while(TTime>100)
					world<<"[ANNC] World Rebooting In [TTime/10] Seconds."
					TTime-=100
					sleep(100)
				while(TTime>=10)
					world<<"[ANNC] World Rebooting In [TTime/10] Seconds."
					TTime-=10
					sleep(10)
				world<<"[ANNC] World Rebooting Now!"
				spawn(2)
				world.Reboot()


//****************//
//***Admin Lock***//
//****************//

		Admin_Powers(mob/M in world)
			set category = "Admin"
			switch(input("Admin Powers Lock or Unlock?")in list("Lock","Unlock"))
				if("Lock")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					if(M.GMLevel==0)
						usr<<"<font color=red>They Have No Admin Powers!"
						return
					if(M.GMLock==1)
						usr<<"<font color=red>Their Powers Are Locked!"
						return
					switch(alert("Are you sure you want to lock [M]'s admin powers?","Lock [M]","Yes","No"))
						if("Yes")
							goto Yes
						if("No")
							return
					return
					Yes
					if(M.GMLevel>=GMLevel)
						AdminMessage("[usr] tried Locking [M]'s Admin Powers")
						AdminBadLog("Admin Lock","No Reason","No Other",M)
						return
					var/Reason=input({"Input Reason. Reasons for this action WILL be checked, unless explained
		elsewhere. If a stupid reason is given, your admin powers may be stripped."})as text
					M.GMLock=1
					AdminMessage("[usr] Locked [M]'s Admin Powers ~ Reason: [Reason]")
					AdminLog("Admin Lock","[Reason]","No Other",M)

				if("Unlock")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					if(M.GMLevel==0)
						usr<<"<font color=red>They Have No Admin Powers!"
						return
					if(M.GMLock==0)
						usr<<"<font color=red>Their Powers Aren't Locked!"
						return
					switch(alert("Are you sure you want to unlock [M]'s admin powers?","UnLock [M]","Yes","No"))
						if("Yes")
							goto Yes
						if("No")
							return
					return
					Yes
					if(M.GMLevel>=GMLevel)
						AdminMessage("[usr] tried UnLocking [M]'s Admin Powers")
						AdminBadLog("Admin UnLock","No Reason","No Other",M)
						return
					var/Reason=input({"Input Reason. Reasons for this action WILL be checked, unless explained
		elsewhere. If a stupid reason is given, your admin powers may be stripped."})as text
					M.GMLock=0
					AdminMessage("[usr] UnLocked [M]'s Admin Powers ~ Reason: [Reason]")
					AdminLog("Admin UnLock","[Reason]","No Other",M)

///////******************///////
 //***Movement Lock/Unlock***//
///////******************///////
 //***World Movement Lock***//
   //*********************//
 //**World Movement Unlock**//
///////******************///////

		Movement(mob/M in world)
			set category = "Admin"
			switch(input("Movement Lock or Unlock?")in list("Lock","Unlock"))
				if("Lock")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					switch(alert("Are you sure you want to lock [M]'s movement?","Movement Lock [M]","Yes","No"))
						if("Yes")
							if(M.GMLevel>=GMLevel&&!M==usr)
								AdminMessage("[usr] tried locking [M]'s movement.")
								AdminBadLog("Movement Lock","No Reason","No Other",M)
								return
							else
								var/Reason=input("Input a reason.")as text
								AdminLog("Movement Lock","[Reason]","No Other",M)
								if(Reason)
									world<<"<b>[M]'s <font color = red>Movement</font> has been <font color = red>Locked </font>by [src]. ([Reason])"
								else
									world<<"<b>[M]'s <font color = red>Movement</font> has been <font color = red>Locked </font> by [src]."
								M.GMLocked=1
								M.ki_lock=1
								M.it_blocked=1
						if("No")
							return
				if("Unlock")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					switch(alert("Are you sure you want to UnLock [M]'s movement?","Movement UnLock [M]","Yes","No"))
						if("Yes")
							if(M.GMLevel>=GMLevel&&!M==usr)
								if(!GMLevel==7)
									AdminMessage("[usr] tried UnLocking [M]'s movement.")
									AdminBadLog("Movement UnLock","No Reason","No Other",M)
							var/Reason=input("Input a reason.")as text
							AdminLog("Movement UnLock","[Reason]","No Other",M)
							if(Reason)
								world<<"<b>[M]'s <font color = red>Movement</font> has been <font color = red>UnLocked </font>by [src]. ([Reason])"
							else
								world<<"<b>[M]'s <font color = red>Movement</font> has been <font color = red>UnLocked </font> by [src]."
							M.GMLocked=0
							M.it_blocked=0
							M.ki_lock=0
						if("No")
							return
		Multi_Key_Check()
			set category = "Admin"
			set desc = "Check All Player for Multi Keying"

			var/Found[0]
			for(var/mob/M in world)
				if(Found.Find(M))continue
				if(M.client)
					for(var/mob/M2 in world)
						if(!M2.client)continue
						if(!M2)continue
						if(M == M2)continue
						if(M.client.address == M2.client.address)
							Found += M
							Found += M2
							usr << "<B>\red Match Found!"
							usr << "<B><font color = #999999>Name:</font> [M.name] <B><font color = #999999>- Key:</font> [M.key] <B><font color = #999999>- Address:</font> [M.client.address]."
							usr << "<B><font color = #999999>Name:</font> [M2.name] <B><font color = #999999>- Key:</font> [M2.key] <B><font color = #999999>- Address:</font> [M2.client.address]."

		Start_Sagas()
			set category = "Admin"
			if(sagas_on == 0)
				switch(alert("Good or Evil?","Sagas","Good","Evil","Cancel"))
					if("Good")
						sagas_stopped = 0
						sagas_on = 1
						sagas_good = 1
						spawn(20) SAGA_CHECK_2()
					if("Evil")
						sagas_stopped = 0
						sagas_on = 1
						sagas_evil = 1
						spawn(20) SAGA_CHECK()

					if("Cancel")
						return

			else
				usr << "Sagas are already On!"
				return

		top_Sagas()
			set category = "Admin"
			if(sagas_on == 1)
				sagas_stopped = 1
				world << "<font color = lime>Saga Information:</font> Sagas have been De-Activated!"
				saga = "Not On"
				part = "Not On"
				location = "Not On"
				sagas_evil = 0
				sagas_good = 0
				sagas_on = 0
				raditz_saga 			= 0
				raditz_saga_on			= 0
				vegeta_saga 			= 0
				vegeta_saga_on			= 0

				ginyu_saga 				= 0
				ginyu_saga_on			= 0
				frieza_saga 			= 0
				frieza_saga_on			= 0
				frieza2_saga_on			= 0
				frieza3_saga_on			= 0
				frieza4_saga_on			= 0
				frieza5_saga_on			= 0

				android_saga 			= 0
				android_saga_on			= 0
				android2_saga_on		= 0
				android3_saga_on		= 0
				cell_saga				= 0
				cell_saga_on			= 0
				cell2_saga_on			= 0
				cell3_saga_on			= 0
				majin_saga 				= 0
				majin_saga_on			= 0
				majin2_saga_on			= 0
				majin3_saga_on			= 0
				majin4_saga_on			= 0
				majin5_saga_on			= 0
				majin6_saga_on			= 0

				goku_piccolo_saga		= 0
				goku_piccolo_saga_on	= 0
				z_force_saga			= 0
				z_force_saga_on			= 0
				z_force_saga2_on		= 0

				z_force_2_saga			= 0
				z_force_2_saga_on		= 0
				z_force2_2_saga_on		= 0
				super_piccolo_saga		= 0
				super_piccolo_saga_on	= 0
				super_goku_saga			= 0
				super_goku_saga_on		= 0
				ssj_goku_saga			= 0
				ssj_goku_saga2_on		= 0

				trunks_saga				= 0
				trunks_saga_on			= 0

				ssj_goku_2_saga			= 0
				ssj_goku_2_saga_on		= 0
				ssj_vegeta_saga			= 0
				ssj_vegeta_saga_on		= 0

				super_piccolo_2_saga 	= 0
				super_piccolo_2_saga_on = 0

				ascended_vegeta_saga 	= 0
				ascended_vegeta_saga_on	= 0
				ascended_trunks_saga 	= 0
				ascended_trunks_saga_on	= 0
				z_fighters_3_saga	 	= 0
				z_fighters_3_saga_on 	= 0
				ssj_2_gohan				= 0
				ssj_2_gohan_on			= 0

				ssj_2_gohan_2_saga		= 0
				ssj_2_gohan_2_saga_on	= 0
				ssj_2_goku_saga			= 0
				ssj_2_goku_saga_on		= 0
				gotenks_saga			= 0
				gotenks_saga_on			= 0
				mystic_gohan_saga		= 0
				mystic_gohan_saga_on	= 0
				vegito_saga				= 0
				vegito_saga_on			= 0
				goku_vegeta_kais_saga	= 0
				goku_vegeta_kais_saga_on	= 0
				spawn() status_change()

				for(var/mob/Saga/M in world)
					del(M)
			else
				usr << "Sagas are already Stopped!"
				return


		Ban(mob/M in world)
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			switch(alert("Are you sure you want to ban [M]?","Ban [M]","Yes","No"))
				if("Yes")
					if(M.GMLevel>=GMLevel)
						AdminMessage("[usr] tried Banning [M].")
						AdminBadLog("Ban","No Reason","No Other",M)
						return
					else
						var/Reason=input("Input a reason.(Mandantory)")as text
						var/Type=input("Ban Key or Address?")in list("Key","Address","Both")
						AdminLog("Ban","[Reason]","No Other",M)
						world<<"<b>[M] has been <font color = red>Banned</font> by [src]. ([Type])([Reason])"
						if(Type=="Key")
							BannedK+=M.ckey
						if(Type=="Address")
							BannedA+=M.client.address
						if(Type=="Both")
							BannedK+=M.ckey
							BannedA+=M.client.address
						del M
					if("No")
						return


		Ban_Specific()
			set category = "Admin"
			set desc="Ban by a specific key, use if the target is NOT in world"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			var/Reason=input("Input a reason for banning (Mandantory, please be minorly descriptive)")as text
			var/Other=input("Other Information?")as null|text
			var/BND
			var/TYP=input("Ban By A Key Or IP?")in list("Key")
			if(TYP=="Key")goto Key
			var/IPBan=input("Ban What IP? (Type It In)")as null|num
			if(!IPBan) return
			BND=IPBan
			BannedA+=IPBan
			goto Log
			Key
			var/GML1[ckey(A_GML1)]
			var/GML2[ckey(A_GML2)]
			var/GML3[ckey(A_GML3)]
			var/GML4[ckey(A_GML4)]
			var/GML5[ckey(A_GML5)]

			var/KeyBan=input({"Ban What Key? (Type It In, no caps (ckey format) FiRe-MaN would be
fireman, AJX would be ajx, SuPeRssj04GokUMaStErPwnEr-xTremeWoOoOIrUlE would be go away :D)"})as null|text
			if(!KeyBan) return
			if(GML1.Find(KeyBan))
				if(GMLevel>=2)goto Next2
				usr<<"You can only ban admins of a lower rank than yourself!"
				return
			if(GML2.Find(KeyBan))
				if(GMLevel>=3)goto Next2
				usr<<"You can only ban admins of a lower rank than yourself!"
				return
			if(GML3.Find(KeyBan))
				if(GMLevel>=4)goto Next2
				usr<<"You can only ban admins of a lower rank than yourself!"
				return
			if(GML4.Find(KeyBan))
				if(GMLevel>=5)goto Next2
				usr<<"You can only ban admins of a lower rank than yourself!"
				return
			if(GML5.Find(KeyBan))
				usr<<"You can only ban admins of a lower rank than yourself!"
				return
			if(KeyBan==ckey(GAME_MAKER1)||KeyBan==ckey(GAME_MAKER2)||KeyBan==ckey(GAME_MAKER3)||KeyBan==ckey(GAME_MAKER4)||KeyBan==ckey(GAME_MAKER5)||KeyBan==ckey(GAME_MAKER6)||KeyBan==ckey(GAME_MAKER7))
				usr<<"You can only ban admins of a lower rank than yourself!"
				return
			if(KeyBan==ckey(GM1)||KeyBan==ckey(GM2)||KeyBan==ckey(GM3)||KeyBan==ckey(GM4)||KeyBan==ckey(GM5)||KeyBan==ckey(GM6)||KeyBan==ckey(GM7))
				if(GMLevel>=2)goto Next2
				usr<<"You can only ban admins of a lower rank than yourself!"
				return
			if(KeyBan==ckey(HA1)||KeyBan==ckey(HA2)||KeyBan==ckey(HA3)||KeyBan==ckey(HA4)||KeyBan==ckey(HA5)||KeyBan==ckey(HA6)||KeyBan==ckey(HA7))
				if(GMLevel>=3)goto Next2
				usr<<"You can only ban admins of a lower rank than yourself!"
				return
			if(KeyBan==ckey(MA1)||KeyBan==ckey(MA2)||KeyBan==ckey(MA3)||KeyBan==ckey(MA4)||KeyBan==ckey(MA5)||KeyBan==ckey(MA6)||KeyBan==ckey(MA7))
				if(GMLevel>=4)goto Next2
				usr<<"You can only ban admins of a lower rank than yourself!"
				return
			if(KeyBan==ckey(SM1)||KeyBan==ckey(SM2)||KeyBan==ckey(SM3)||KeyBan==ckey(SM4)||KeyBan==ckey(SM5)||KeyBan==ckey(SM6)||KeyBan==ckey(SM7))
				if(GMLevel>=5)goto Next2
				usr<<"You can only ban admins of a lower rank than yourself!"
				return
			Next2
			BND=KeyBan
			BannedK+=KeyBan
			Log
			AdminLog("Specific Ban","[Reason]","Target: [BND]; [Other]",usr)
			AdminMessage("[usr] Banned [BND] for [Reason].")


		Ban_Specified_IP_Address()
			set category = "Admin"
			set desc="Ban by a specific IP, use if the target is NOT in world"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			var/BND
			var/Reason=input("Input a reason for banning (Mandantory, please be minorly descriptive)")as text

			var/IPBan=input("Ban What IP? (Type It In)")as null|text
			if(!IPBan) return
			BND=IPBan
			BannedA+=IPBan
			goto Log

			Log
			AdminLog("Specific IP Ban","[Reason]","Target: [BND]",usr)
			AdminMessage("[usr] Banned [BND] for [Reason].")



		Player_Check()
			set category = "Admin"
			set desc="Check player IPs and Keys"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			usr<<"<font color=silver>Player Information:"
			for(var/mob/M in world)
				if(M.client)
					usr<<"<font color=silver>  Name: [M.name]. Key: [M.key]. Address: [M.client.address]."


//******************//
//***World Mute  ***//
//******************//
//***World Unmute***//
//******************//
		World_Mute()
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			var/GoGo=alert("Are you sure you want to mute everyone?","World Mute","Yes","No")
			if(GoGo=="No")
				return
			for(var/mob/M in world)
				if(usr==M) continue
				if(M.GMLevel>=GMLevel)
					M<<"You were not muted because you are an admin equal to or above [usr]'s rank."
					continue
				World_Mute=1
			AdminLog("World Mute","No Reason","No Other",usr)
			world<<"<font color=red>[usr] has muted everyone!"

		World_UnMute()
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			var/GoGo=alert("Are you sure you want to unmute everyone?","World UnMute","Yes","No")
			if(GoGo=="No")
				return
			for(var/mob/M in world)
				if(usr==M) continue
				if(M.GMLevel>=GMLevel)
					M<<"You were not unmuted because you are an admin equal to or above [usr]'s rank."
					continue
				World_Mute=0
			AdminLog("World UnMute","No Reason","No Other",usr)
			world<<"<font color=red>[usr] has unmuted everyone!"


		Channel_Mute()
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			var/GoGo=alert("Are you sure you want to mute everyone?","World Mute","Yes","No")
			if(GoGo=="No")
				return
			for(var/mob/M in world)
				if(usr==M) continue
				if(M.GMLevel>=GMLevel)
					M<<"You were not muted because you are an admin equal to or above [usr]'s rank."
					continue
				Channel_Mute=1
			AdminLog("World Mute","No Reason","No Other",usr)
			world<<"<font color=red>[usr] has muted all chat channels!"

		Channel_UnMute()
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			var/GoGo=alert("Are you sure you want to unmute chat channels?","Channel UnMute","Yes","No")
			if(GoGo=="No")
				return
			for(var/mob/M in world)
				if(usr==M) continue
				Channel_Mute=0
				World_Mute = 0
			AdminLog("Channel UnMute","No Reason","No Other",usr)
			world<<"<font color=red>[usr] has unmuted all chat channels!"

//*****************//
//***Teleport   ***//
//*****************//
//***Teleport_To***//
//*****************//
		Teleport()
			set category = "Admin"
			set desc="Teleport To Coordinates"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			var/mob/WH
			var/YN
			Start
			var/XT=alert("Teleport Someone Else or Yourself","Teleporting","Self","Other")
			var/LocX=input("Teleport [XT] to what X location?(1-[world.maxx])")as num
			var/LocY=input("Teleport [XT] to what Y location?(1-[world.maxy])")as num
			var/LocZ=input("Teleport [XT] to what Z location?(1-[world.maxz])")as num
			if(XT=="Other")
				WH=input("Whom Do You Wish To Teleport?")as mob in world
				YN=alert({"Is This Correct?
 Teleport: [WH]
 Target Location: [LocX], [LocY], [LocZ]"},"Correct?","Yes","No")
			if(XT=="Self")
				WH=usr
				YN=alert({"Is This Correct?
 Teleport: [XT]
 Target Location: [LocX], [LocY], [LocZ]"},"Correct?","Yes","No","Cancel")
			if(YN=="No")
				goto Start
			if(YN=="Cancel")
				return
			WH.loc=locate(LocX,LocY,LocZ)
			if(usr.GMLevel >= 6)
				switch(alert("Announce to Admin Chat?","Admin Chat","Yes","No"))
					if("Yes")
						AdminMessage("[usr] has teleported [WH] to [LocX],[LocY],[LocZ]!")
						return
					else
						return
			else
				AdminMessage("[usr] has teleported [WH] to [LocX],[LocY],[LocZ]!")
				return

		Teleport_To()
			set category = "Admin"
			set desc="Teleport Self or Other to Target"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			var/mob/WH
			var/YN
			Start
			var/XT=alert("Teleport Someone Else or Yourself","Teleporting","Self","Other")
			var/mob/Targ
			if(XT=="Other")
				WH=input("Whom Do You Wish To Teleport?")as mob in world
				Targ=input("Whom do you wish to teleport [WH] to?")as mob in world
				YN=alert({"Is This Correct?
 Teleport: [WH]
 Target: [Targ]"},"Correct?","Yes","No")
			if(XT=="Self")
				Targ=input("Whom do you wish to teleport to?")as mob in world
				WH=usr
				YN=alert({"Is This Correct?
 Teleport: [XT]
 Target [Targ]"},"Correct?","Yes","No","Cancel")
			if(YN=="No")
				goto Start
			if(YN=="Cancel")
				return
			WH.loc=Targ.loc
			if(usr.GMLevel >= 6)
				switch(alert("Announce to Admin Chat?","Admin Chat","Yes","No"))
					if("Yes")
						AdminMessage("[usr] has teleported [WH] to [Targ]!")
						return
					else
						return
			else
				AdminMessage("[usr] has teleported [WH] to [Targ]!")
				return
//**************//
//***Announce***//
//**************//


		Announce(T as text)
			set category = "Admin"
			world<<{"<font color=red><b>Admin Announcement: </b><font color=blue>
[T] ~ [usr]([usr.key])"}


//****************************//
//***Promote/Demote Monitor***//
//****************************//





//************//
//Invisibility//
//************//
		Invisibility()
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			var/icon/Z=new(usr.icon)
			Z.DrawBox(rgb(1,1,1),1,32,11,15)
			Z.DrawBox(rgb(255,255,255),5,29,7,19)
			Z.DrawBox(rgb(255,255,255),3,29,9,27)
			Z.DrawBox(rgb(255,255,255),3,19,9,21)
			if(invisibility==0)
				usr.overlays+=Z
				invisibility=GMLevel
				if(density) density=0
				AdminLog("Invisibility","No Reason","No Other",usr)
				AdminMessage("[usr] Has used the Invisibility verb!")

			else
				usr.overlays-=Z
				invisibility=0
				density = 1


		Change_Title()
			set category = "Admin"
			var/list/Menu = list()
			for(var/mob/M in world)
				if(!M.client) continue
				Menu.Add(M)

			var/mob/M = input("Change Who's Title?","Guild Change Title") as null | anything in Menu
			if(!M)return
			if(istype(M,/mob))

				switch(alert("Do you wish to Alter their Custom Title?","Change Title","Yes","No"))
					if("Yes")
						var/new_title = input("What do you wish their Title to be called?(HTML Allowed)","Custom Title") as text | null
						M.title = new_title

						usr << "[M] has been granted the title of [new_title]!"
						M << "(GM)[usr] has granted you the title of [new_title]!"


					if("No")

						return



		Delete(mob/M as mob|obj|turf|area)
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return

			if(ismob(M))
				if(M.client)
					usr<<alert("Use Boot For This")
					return
			AdminLog("Delete","[M.type] ","[M]",usr)
			del M
			if(usr.GMLevel >= 6)
				switch(alert("Announce to Admin Chat?","Admin Chat","Yes","No"))
					if("Yes")
						AdminMessage("[usr] has deleted [M]!")
						return
					else
						return
			else
				AdminMessage("[usr] has deleted [M]!")
				return

		Fix(mob/PC/M in world)
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			switch(input("What would you like to Do?")in list("Fix Overlays","Fix Underlays"))
				if("Fix Overlays")
					switch(alert("Do you wish to remove [M]'s Hair?","Overlay Removal","Yes","No"))
						if("Yes")
							M.overlays -= M.overlays
							if(M.race == "Saiyan")
								M.overlays += tail
							if(GMLevel >= 6)
								switch(alert("Announce to Admin Chat?","Admin Chat","Yes","No"))
									if("Yes")
										AdminMessage("[usr] has fixed [M]'s Overlays!")
									else
										return
							else
								AdminMessage("[usr] has fixed [M]'s Overlays!")
						else
							return

				if("Fix Underlays")
					switch(alert("Do you wish to remove [M]'s Aura?","Underlay Removal","Yes","No"))
						if("Yes")
							M.underlays -= M.underlays

							if(M.aura_on == 1)
								M.aura_on = 0
							if(usr.GMLevel >= 6)
								switch(alert("Announce to Admin Chat?","Admin Chat","Yes","No"))
									if("Yes")
										AdminMessage("[usr] has fixed [M]'s Underlays!")
									else
										return
							else
								AdminMessage("[usr] has fixed [M]'s Underlays!")
						else
					return

		Host_Budokai()
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			world<<"<font color = red>Budokai Information: <font color = white>A Budokai has begun, click 'Join Budokai' to participate!"
			for(var/mob/PC/B in world)
				B.verbs += new/mob/learn/verb/Join_Budokai

		End_Budokai()
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			world<<"<font color = red>Budokai Information: <font color = white>Budokai Submissions have now ended!"
			for(var/mob/PC/B in world)
				B.verbs -= new/mob/learn/verb/Join_Budokai

		Revive_Dbs()
			set category = "Admin"
			switch(input("Which Dbs?")in list("Mystic","Earth","Namek","Black Star"))
				if("Earth")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					for(var/obj/Dragonballs/O in world)
						del O
					sleep(10)
					world.dragonball_loader()


				if("Namek")
					set category = "Admin"
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					for(var/obj/Namek_Dragonballs/O in world)
						del O
					sleep(10)
					world.dragonball_loadern()


				if("Black Star")
					set category = "Admin"
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					for(var/obj/Black_Star_Dragonballs/O in world)
						del O
					sleep(10)
					world.dragonball_loaderbs()

				if("Mystic")
					set category = "Admin"
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					for(var/obj/Mystic_Dragonballs/O in world)
						del O
					sleep(10)
					world.dragonball_loaderm()



		Destroy_Dbs()
			set category = "Admin"
			switch(input("Which Dbs?")in list("Mystic","Earth","Namek","Black Star"))
				if("Earth")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					world << "The <font color=blue>Earth\font dragonballs have been destroyed by [usr]!"
					for(var/obj/Dragonballs/O in world)
						del O
				if("Namek")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					world << "The <font color=blue>Namek\font dragonballs have been destroyed by [usr]!"
					for(var/obj/Namek_Dragonballs/O in world)
						del O
				if("Black Star")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					world << "The <font color=grey>Black Star\font dragonballs have been destroyed by [usr]!"
					for(var/obj/Black_Star_Dragonballs/O in world)
						del O

				if("Mystic")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					world << "The <font color=green>Mystic Dragonballs have been destroyed by [usr]!"
					for(var/obj/Mystic_Dragonballs/O in world)
						del O


		Scatter_Dbs()
			set category = "Admin"
			switch(input("Which Dbs?")in list("Mystic","Earth","Namek","Black Star"))
				if("Earth")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					world << "The dragonballs have been scattered around <font color=blue>Earth\font by [usr]!"
					for(var/obj/Dragonballs/O in world)
						O.x = rand(1,150)
						O.y = rand(1,150)
						O.z = 1
				if("Namek")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					world << "The dragonballs have been scattered around <font color=blue>Namek\font by [usr]!"
					for(var/obj/Namek_Dragonballs/O in world)
						O.x = rand(1,150)
						O.y = rand(1,150)
						O.z = 2
				if("Black Star")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					world << "The Black Star Dragonballs have been scattered around <font color=blue>the Galaxy\font by [usr]!"
					for(var/obj/Black_Star_Dragonballs/O in world)
						O.x = rand(1,150)
						O.y = rand(1,150)
						O.z = 2
				if("Mystic")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					world << "The Mystic Dragonballs have been scattered around <font color=blue>the Galaxy\font by [usr]!"
					for(var/obj/Mystic_Dragonballs/O in world)
						O.x = rand(1,150)
						O.y = rand(1,150)
						O.z = 2


		View_Player_Stats(mob/M in world)
			set category = "Admin"
			var/form = ""
			if(!M.form_1)
				form = "Normal State"

			if(!M.form_1 && M.inverted)
				form = "\white Inverted Power"

			if(M.form_5)
				if(M.race == "Saiyan")
					form = "\yellow Super Saiyan 4"
				if(M.race == "Half Saiyan")
					if(M.fused)
						form = "\yellow Super Saiyan 3"
					else
						form = "\white Mystic"
				if(M.race == "Changling")
					form = "\white Form 5"

				if(M.race == "Human")
					form = "<font color = red>Super Human</font>"
				if(M.race == "Demon")
					form = "<font color=maroon>Full Power</font>"
			else
				if(M.form_4)
					if(M.race == "Saiyan")
						form = "\yellow Super Saiyan 3"
					if(M.race == "Half Saiyan")
						form = "\yellow Super Saiyan 2 (Fully Ascended)"
					if(M.race == "Changling")
						form = "\white Form 4 100%"
					if(M.race == "Majin")
						form = "<font color=#E358B4>Kid Majin</font>"
					if(M.race == "Tuffle")
						form = "\yellow Super Tuffle 2"
					if(M.race == "Human")
						form = "<font color = #EB7F00>Full Potential</font>"
					if(M.race == "Namek")
						form = "\green Super Namek 2"
					if(M.race == "Bio-Android")
						form = "\green Perfect Form (Power Weighted)"
				else
					if(M.form_3)
						if(M.race == "Saiyan" || M.race == "Half Saiyan")
							form = "\yellow Super Saiyan 2"
						if(M.race == "Changling")
							form = "\white Form 4"
						if(M.race == "Majin")
							form = "<font color=#E358B4>Super Majin 2</font>"
						if(M.race == "Tuffle")
							form = "\yellow Infected Tuffle 2"
						if(M.race == "Human")
							form = "<font color = #EB7F00>Advanced Focus</font>"
						if(M.race == "Namek")
							form = "\green Super Namek 2"
						if(M.race == "Bio-Android")
							form = "\green Perfect Form"
						if(M.race == "Demon")
							form = "<font color=maroon>Pure Evil</font>"

					else
						if(M.form_2)
							if(M.race == "Saiyan" || M.race == "Half Saiyan")
								form = "\yellow Ascended Super Saiyan"
							if(M.race == "Changling")
								form = "\white Form 3"
							if(M.race == "Majin")
								form = "<font color=#E358B4>Super Majin</font>"
							if(M.race == "Tuffle")
								form = "\yellow Super Tuffle"
							if(M.race == "Human")
								form = "<font color = #EB7F00>Focus</font>"
							if(M.race == "Namek")
								form = "\green Ascended Namek"
							if(M.race == "Bio-Android")
								form = "\green Perfect Form"
							if(M.race == "Android")
								form = "\blue Ultimate Android"
							if(M.race == "Demon")
								form = "<font color=maroon>Demon Ascension</font>"

						else
							if(M.form_1)
								if(M.race == "Saiyan" || M.race == "Half Saiyan")
									form = "\yellow Super Saiyan"
								if(M.race == "Changling")
									form = "\white Form 2"
								if(M.race == "Majin")
									form = "<font color=#E358B4>Thin Majin</font>"
								if(M.race == "Tuffle")
									form = "\yellow Infected Tuffle"
								if(M.race == "Human")
									form = "<font color = #EB7F00>Potential Unlocked</font>"
								if(M.race == "Namek")
									form = "\green Super Namek"
								if(M.race == "Bio-Android")
									form = "\green Imperfect Form"
								if(M.race == "Android")
									form = "\blue Super Android"
								if(M.race == "Demon")
									form = "<font color=maroon>Demonic Will</font>"
			src << "---------------------"
			src << "<font size = 4>[M]</size>"
			src << "<font size = 2>Key: [M.key]</size>"
			src << "Karma: [M.karma]: [M.karma_rating]%"
			src << ""
			src << "Level: [M.level]"
			src << "Training Points : [M.tp]"
			src << "Powerlevel: [num2text(M.powerlevel,10000000)] / [num2text(M.powerlevel_max,10000000)]"
			src << "Ki: [num2text(M.ki,10000000)] / [num2text(M.ki_max,10000000)]"
			src << "Strength: [num2text(M.strength,10000000)] / [num2text(M.strength_max,10000000)]"
			src << "Defence: [num2text(M.defence,10000000)] / [num2text(M.defence_max,10000000)]"
			src << ""
			src << "Earth Wishes: [M.wishes] / 5"
			src << "Namek Wishes: [M.namek_wishes] / 3"
			src << "Zenni: [M.zenni]"
			src << "Banked Zenni: [M.banked_zenni]"
			src << ""
			src << "Block Skill: [M.block] %"
			src << "Counter Skill: [M.counter] %"
			src << "Reflect Skill: [M.reflect] %"
			src << "Dodge Skill: [M.dodge] %"
			src << "Critical Skill: [M.critical] %"
			src << ""
			src << "Currently In: [form]"
			if(src.GMLevel > 2)
				src << "Energy Code: [num2text(M.energy_code,1000000)]"
				src << "---------------------"



	Master_Admin/verb


		Summon_Dbs()
			set category = "Admin"
			switch(input("Which Dbs?")in list("Mystic","Earth","Namek","Black Star"))
				if("Earth")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					usr << "You summon the dragonballs."
					for(var/obj/Dragonballs/O in world)
						O.loc = locate(usr.x,usr.y,usr.z)
				if("Namek")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					usr << "You summon the dragonballs."
					for(var/obj/Namek_Dragonballs/O in world)
						O.loc = locate(usr.x,usr.y,usr.z)
				if("Black Star")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					usr << "You summon the dragonballs."
					for(var/obj/Black_Star_Dragonballs/O in world)
						O.loc = locate(usr.x,usr.y,usr.z)
				if("Mystic")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					usr << "You summon the dragonballs."
					for(var/obj/Mystic_Dragonballs/O in world)
						O.loc = locate(usr.x,usr.y,usr.z)

		Enter_Admin_Room()
			set category = "Admin"
			usr << "You have entered the Admin Room!"
			usr.loc = locate(203,101,5)

		Exit_Admin_Room()
			set category = "Admin"
			usr << "You have exited the Admin Room!"
			usr.loc = locate(144,52,1
			)


		Give(mob/M in world)
			set category = "Admin"
			switch(input("What would you like to give")in list("Rage","Training Points","Kills","Levels","Powerlevel","Ki","Defense","Strength"))
				if("Training Points")
					var/amount = input("How many Training Points?") as num
					switch(alert("Are you sure?","Training Points","Yes","No"))
						if("Yes")
							goto Yes

						if("No")
							return
					Yes
						M.tp += amount
						usr << "[M] Gains [amount] Training Points"
					AdminMessage("[usr] ([usr.key]) has given [M] ([M.key]) [amount] training points")
					AdminLog("Training points","How Many: [amount]","Who: [M]",usr)

				if("Rage")
					var/amount = input("How much?") as num
					switch(alert("Are you sure?","Rage","Yes","No"))
						if("Yes")
							goto Yes

						if("No")
							return
					Yes
						M.rage += amount

				if("Powerlevel")
					var/amount = input("How much?") as num
					switch(alert("Are you sure?","Powerlevel","Yes","No"))
						if("Yes")
							goto Yes

						if("No")
							return
					Yes
						M.powerlevel_max += amount
						M.powerlevel += amount

				if("Ki")
					var/amount = input("How much?") as num
					switch(alert("Are you sure?","Ki","Yes","No"))
						if("Yes")
							goto Yes

						if("No")
							return
					Yes
						M.ki_max += amount
						M.ki += amount

				if("Strength")
					var/amount = input("How much?") as num
					switch(alert("Are you sure?","Strength","Yes","No"))
						if("Yes")
							goto Yes

						if("No")
							return
					Yes
						M.strength_max += amount
						M.strength += amount

				if("Defense")
					var/amount = input("How much?") as num
					switch(alert("Are you sure?","Defense","Yes","No"))
						if("Yes")
							goto Yes

						if("No")
							return
					Yes
						M.defence_max += amount
						M.defence += amount

				if("Kills")
					var/amount = input("How many kills?") as num
					M.kills += amount
					return

				if("Levels")
					var/amount = input("How many levels (10000000 is the maximum)?") as num
					if(amount > 10000000 )
						alert("You Can not put more than 110000000 levels!")
						return
					else
						AdminMessage("[usr] ([usr.key]) has leveled [M] ([M.key]) [amount] times")
						AdminLog("Level UP","How Many levels: [amount]","Who: [M]",usr)
						while(amount > 0)
							M.exp = M.tnl
							amount -= 1
							M.Quiet_Level_Up()

		Revive(var/mob/M in world)
			set category = "Admin"
			if(M.dead==1)
				M.fatigue = 0
				M.powerlevel = M.powerlevel_max
				M.strength = M.strength_max
				M.speed = M.speed_max
				M.defence = M.defence_max
				M.ki = M.ki_max
				M.overlays -= usr.halo
				M.overlays -= usr.halo
				M.overlays -= usr.halo
				M.overlays -= halo
				M.overlays -= halo
				M.overlays -= halo
				M.it_blocked = 0
				M.loc = locate(144,73,1)
				arena_battle_on = 0
				M.arenab = 0
				M.safe = 1
				M.dead = 0
				M.it_lock = 0
				M.ki_lock = 0
				M.buku_lock = 0
				M.wrapped = 0
				M.frozen = 0
				M.speeding = 0
				M.doing = 0
				M.boxing = 0
				M.waiting = 0
				M.one_time = 0
				M.buku = 0
				world <<"<font size=1><b>[M] has been revived by [usr]</b>"
				sleep(300)
				M.safe = 0
			else
				usr<<"<font size=1>They arent dead"

		Create()
			set category = "Admin"
			var/CCX
			var/CanMake[]
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			var/Type1=input("Select Creation Type")in list("Object","Turf","Mobile","Cancel")
			if(Type1=="Object") goto Object
			if(Type1=="Turf")goto Turf
			if(Type1=="Mobile")goto Mobile
			return
			Object
			CanMake+=typesof(/obj)
			CanMake+="Cancel"
			var/NOBJ=input("Create What object?")in CanMake
			view(6) << "\red [usr] waves his hand around and WOOSH!!! creates a new object!"
			if(NOBJ=="Cancel") return
			CCX=NOBJ
			new CCX(locate(x,y-1,z))
			goto Log
			Turf
			CanMake+=typesof(/turf,/area)
			CanMake+="Cancel"
			var/NTRF=input("Create What turf?")in CanMake
			view(6) << "\red [usr] waves his hand around and WOOSH!!! creates a new turf!"
			if(NTRF=="Cancel") return
			CCX=NTRF
			new CCX(locate(x,y-1,z))
			goto Log
			Mobile
			CanMake+=typesof(/mob)
			CanMake+="Cancel"
			var/NMOB=input("Create What mobile?")in CanMake
			view(6) << "\red [usr] waves his hand around and WOOSH!!! creates a new NPC!"
			if(NMOB=="Cancel") return
			CCX=NMOB
			new CCX(locate(x,y-1,z))
			goto Log
			Log
			ALog({"Create:
   [usr] Created a [Type1], [CCX]"})
			SAdminLog(usr,{"Create:
   [usr] Created a [Type1], [CCX]"})
			if(usr.GMLevel >= 6)
				switch(alert("Announce to Admin Chat?","Admin Chat","Yes","No"))
					if("Yes")
						AdminMessage("[usr] has created a(n) [CCX]!")
						return
					else
						return
			else
				AdminMessage("[usr] has created a(n) [CCX]!")
				return
			return
		Post_Announcement()
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return

			var/annc = input("What is your announcement to the world?") as message
			switch(input("which slot?")in list("Slot 1","Slot 2","Slot 3","Slot 4","Slot 5","Cancel"))

				if("Slot 1")
					if(!annc)
						annc = ""
						annc_1 = ""
					else
						annc_1 = "---------------------------------------------------<br>[usr.name] ([usr.key]) : [annc]<br>"
						alert("Announcment Saved to slot 1")
						player_rules_spawn()

				if("Slot 2")
					if(!annc)
						annc = ""
						annc_2 = ""
					else
						annc_2 = "---------------------------------------------------<br>[usr.name] ([usr.key]) : [annc]<br>"
						alert("Announcment Saved to slot 2")
						player_rules_spawn()
				if("Slot 3")
					if(!annc)
						annc = ""
						annc_3 = ""
					else
						annc_3 = "---------------------------------------------------<br>[usr.name] ([usr.key]) : [annc]<br>"
						alert("Announcment Saved to slot 3")
						player_rules_spawn()
				if("Slot 4")
					if(!annc)
						annc = ""
						annc_4 = ""
					else
						annc_4 = "---------------------------------------------------<br>[usr.name] ([usr.key]) : [annc]<br>"
						alert("Announcment Saved to slot 4")
						player_rules_spawn()
				if("Slot 5")
					if(!annc)
						annc = ""
						annc_5 = ""
					else
						annc_5 = "---------------------------------------------------<br>[usr.name] ([usr.key]) : [annc]<br>"
						alert("Announcment Saved to slot 5")
						player_rules_spawn()
				if("Cancel")
					alert("Canceled")
					return


	Staff_Member/verb



		Heal_World()
			set category = "Admin"
			for(var/mob/PC/M in world)
				M.powerlevel = M.powerlevel_max
				M.ki = M.ki_max
				M.strength = M.strength_max
				M.defence = M.defence_max
				M.speed = M.speed_max
				M.fatigue = 0
				if(M.dead==1)
					M.overlays -= usr.halo
					M.overlays -= usr.halo
					M.overlays -= usr.halo
					M.overlays -= halo
					M.overlays -= halo
					M.overlays -= halo
					M.it_blocked = 0
					M.loc = locate(144,73,1)
					M.it_blocked = 0
					arena_battle_on = 0
					M.arenab = 0
					M.safe = 1
					M.dead = 0
					M.it_lock = 0
					M.ki_lock = 0
					M.buku_lock = 0
					M.wrapped = 0
					M.frozen = 0
					M.speeding = 0
					M.doing = 0
					M.boxing = 0
					M.waiting = 0
					M.one_time = 0
					M.buku = 0
					M << "\white You feel revitalized!"
					spawn(300) M.safe = 0
			world << "<font color = blue>[usr] has healed and revived the world!"

		Edit(mob/O as obj|mob|turf|area in world)
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			if(ismob(O))
				if(O.GMLevel>=usr.GMLevel)
					if(!usr.GMLevel==7)
						alert("You can only Edit Admins of a rank lower than your own.")
						AdminBadLog("Edit","None","None",O)
						return
			var/Choices[0]
			for(var/V in O.vars) Choices+=V
			Choices-="key"
			Choices-="ckey"
			Choices-="contents"
			Choices-="verbs"
			Choices-="overlays"
			Choices-="underlays"
			Choices-="GMLevel"
			Choices-="GMLock"
			Choices-="GMLocked"
			Choices-="GM_ChatMute"
			Choices-="vars"
			Choices-="group"
			Choices-="type"
			Choices-="parent_type"
			Choices-="client"

			var/variable = input("Which var?","Var") in Choices
			var/default
			var/typeof = O.vars[variable]
			var/dir
			var/L


			if(isnull(typeof))
				usr << "Unable to determine variable type."

			else if(isnum(typeof))
				usr << "Variable appears to be <b>NUM</b>."
				default = "num"
				dir = 1

			else if(istext(typeof))
				usr << "Variable appears to be <b>TEXT</b>."
				default = "text"

			else if(isloc(typeof))
				usr << "Variable appears to be <b>REFERENCE</b>."
				default = "reference"

			else if(isicon(typeof))
				usr << "Variable appears to be <b>ICON</b>."
				typeof = "\icon[typeof]"
				default = "icon"

			else if(istype(typeof,/atom) || istype(typeof,/datum))
				usr << "Variable appears to be <b>TYPE</b>."
				default = "type"

			else if(istype(typeof,/list))
				usr << "Variable appears to be <b>LIST</b>."
				default = "cancel"

			else if(istype(typeof,/client))
				usr << "Variable appears to be <b>CLIENT</b>."
				default = "cancel"

			else
				usr << "Variable appears to be <b>FILE</b>."
				default = "file"

			usr << "Variable contains: [typeof]"
			if(dir)
				switch(typeof)
					if(1)
						dir = "NORTH"
					if(2)
						dir = "SOUTH"
					if(4)
						dir = "EAST"
					if(8)
						dir = "WEST"
					if(5)
						dir = "NORTHEAST"
					if(6)
						dir = "SOUTHEAST"
					if(9)
						dir = "NORTHWEST"
					if(10)
						dir = "SOUTHWEST"
					else
						dir = null
				if(dir)
					usr << "If a direction, direction is: [dir]"

			var/class = input("What kind of variable?","Variable Type",default) in list("text",
				"num","type","reference","icon","file","restore to default","cancel")

			switch(class)
				if("cancel")
					return

				if("restore to default")
					O.vars[variable] = initial(O.vars[variable])
					L = "Restored to Default"

				if("text")
					O.vars[variable] = input("Enter new text:","Text",\
						O.vars[variable]) as text
					L = O.vars[variable]

				if("num")
					O.vars[variable] = input("Enter new number:","Num",\
						O.vars[variable]) as num
					L = O.vars[variable]

				if("type")
					O.vars[variable] = input("Enter type:","Type",O.vars[variable]) \
						in typesof(/obj,/mob,/area,/turf)
					L = O.vars[variable]

				if("reference")
					O.vars[variable] = input("Select reference:","Reference",\
						O.vars[variable]) as mob|obj|turf|area in world
					L = O.vars[variable]

				if("file")
					O.vars[variable] = input("Pick file:","File",O.vars[variable]) \
						as file
					L = O.vars[variable]

				if("icon")
					O.vars[variable] = input("Pick icon:","Icon",O.vars[variable]) \
						as icon
					L = O.vars[variable]
			if(usr.GMLevel >= 6)
				switch(alert("Announce to Admin Chat?","Announce?","Yes","No"))
					if("Yes")
						AdminMessage("[usr] has editted [O]'s \"[variable]\" from \"[typeof]\" to \"[L]\"!")
						return
					else
						return
			AdminMessage("[usr] has editted [O]'s \"[variable]\" from \"[typeof]\" to \"[L]\"!")
			AdminLog("Edit","Variable: [variable]","Typesof: [typeof]",usr)


		Edit_Wishes(mob/M in world)
			set category = "Admin"
			switch(input("Which wishes?")in list("Earth","Namek"))
				if("Earth")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					var/amount = input("Edit Earth wishes to what?") as num
					switch(alert("Are you sure?","Edit","Yes","No"))
						if("Yes")
							M.wishes = amount
							AdminLog("Edit Earth Wish","Variable: Wish","Amount: [amount]",usr)
							AdminMessage("[usr] ([usr.key]) has Edited [M]'s ([M.key]) Earth Wish to [amount]")

						else
							return

				else if("Namek")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					var/amount = input("Edit Namek wishes to what?") as num
					switch(alert("Are you sure?","Edit","Yes","No"))
						if("Yes")
							M.namek_wishes = amount
							AdminLog("Edit Namek Wish","Variable: Wish","Amount: [amount]",usr)
							AdminMessage("[usr] ([usr.key]) has Edited [M]'s ([M.key]) Namek Wish to [amount]")

						else
							return



		Edit_Stats(mob/M in world)
			set category = "Admin"
			switch(input("What would you like to edit")in list("Power Level","Ki","Strength","Defense","Nothing"))
				if("Power Level")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					var/amount = input("Edit Base Powerlevel to what?") as num
					switch(alert("Are you sure?","Edit","Yes","No"))
						if("Yes")
							M.powerlevel_max = amount
							AdminLog("Edit Powerlevel","Variable: Powerlevel_max","Amount: [amount]",usr)
							AdminMessage("[usr] ([usr.key]) has Edited [M]'s ([M.key]) Powerlevel to [amount]")

						else
							return

				if("Strength")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					var/amount = input("Edit Base Strength to what?") as num
					switch(alert("Are you sure?","Edit","Yes","No"))
						if("Yes")
							M.strength_max = amount
							AdminLog("Edit Strength","Variable: Strength_max","Amount: [amount]",usr)
							AdminMessage("[usr] ([usr.key]) has Edited [M]'s ([M.key]) Strength to [amount]")

						else
							return

				if("Defense")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					var/amount = input("Edit Base Defense to what?") as num
					switch(alert("Are you sure?","Edit","Yes","No"))
						if("Yes")
							M.defence_max = amount
							AdminLog("Edit Defense","Variable: Defense_max","Amount: [amount]",usr)
							AdminMessage("[usr] ([usr.key]) has Edited [M]'s ([M.key]) Defense to [amount]")

						else
							return

				if("Ki")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					var/amount = input("Edit Base Ki to what?") as num
					switch(alert("Are you sure?","Edit","Yes","No"))
						if("Yes")
							M.ki_max = amount
							AdminLog("Edit Ki","Variable: Ki_max","Amount: [amount]",usr)
							AdminMessage("[usr] ([usr.key]) has Edited [M]'s ([M.key]) Ki to [amount]")

						else
							return

				else
					return






//^^^^^^^^^^^^^^^^//
//^^^Delete Log^^^//
//^^^^^^^^^^^^^^^^//



	Staff_Member
	High_Council/verb


		Give_Techs(var/M/ in world)
			set category = "Admin"
			world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> Give [src.name] some techs"
			sleep(8)
			src.verbs += new/mob/learn/verb/Galick_Gun
			src.verbs += new/mob/learn/verb/Big_Bang_Attack
			src.verbs += new/mob/learn/verb/Crusher_Ball
			src.verbs += /mob/learn/verb/Sense
			src.verbs += /mob/learn/verb/Dark_Thorn
			src.verbs += /mob/learn/verb/Instant_Kamehameha
			src.verbs += /mob/learn/verb/Instant_Transmission
			src.verbs += /mob/learn/verb/Final_Flash
			src.verbs += /mob/learn/Saiyan/verb/Fake_Moon
			src.verbs += /mob/learn/Saiyan/verb/X10_Kamehameha
			src.verbs +=/mob/learn/verb/Big_Bang_Kamehameha
			src.verbs +=/mob/learn/verb/Specail_Beam_Cannon
			src.verbs += /mob/learn/verb/Revenge_Ball
			src.verbs += /mob/learn/verb/Super_Kamehameha
			src.verbs += /mob/learn/verb/Super_Ghost_Kamikaze_Attack
			src.verbs += /mob/learn/verb/Rocket_Fist
			src.verbs += new/mob/learn/verb/Burning_Attack
			src.verbs += new/mob/learn/verb/Continuous_Kamehameha
			src.verbs += /mob/learn/verb/Revenge_Ball
			src.verbs += /mob/learn/verb/Rocket_Fist
			world <<"<font size=1><b><font color=red>Admin Info:</font> \white [src.name] has been given some techs  "


		ForceNewName(mob/M in world)
			set name = "Force Name"
			set category = "Admin"
			GotoName
			var/varOldName = M:name
			var/varNewName = input(M,"[usr:name] has asked you too change your name","New Name","[M:name]") as text
			if(varNewName == varOldName)
				M << "Can't have your old name!"
				goto GotoName
			if(length(varNewName) < 3 || length(varNewName) > 10000)
				M << "Invalid length!"
				goto GotoName
			if(alert("Is this new name ok?",varNewName,"Yes","No") == "No")
				M << "[usr] disapproves"
				goto GotoName
			M:name = varNewName
			src.AddName()
			world << "[varOldName] is now [varNewName]"


		Demote_Admin(mob/M in world)
			set category = "Admin"
			switch(input("Which one would you like to do?")in list("Demote Admin Level","Demote To Player"))
				if("Demote Admin Level")
					if(GMLockCheck())
						usr<<"<font color=red>Your Admin Powers Are Locked."
						return
					if(M.GMLevel==0)
						usr<<"<font color=red>They have no admin powers."
						return
					switch(alert("Are you sure you want to demote [M]'s admin powers?","Demote Admin [M]","Yes","No"))
						if("Yes")
							goto Yes
						if("No")
							return
					return
					Yes
					var/GLevel=input("What level of admin do you want to demote [M] to?")as num
					var/GRank
					if(GLevel<=-1||GLevel>=6)
						usr<<alert("Enter a valid number between 0 and 6!")
						goto Yes
					switch(GLevel)
						if(0) GRank="Basic Player"
						if(1) GRank="Trial Enforcer"
						if(2) GRank="Enforcer"
						if(3) GRank="Master Enforcer"
						if(4) GRank="Staff Council"
						if(5) GRank="High Council"
						if(6) GRank="Co Owner"
					switch(alert({"Is This Correct?
Target: [M] ([M.key])
Selected Rank: [GLevel], [GRank]"},"Demoting Admin","Yes","No"))
						if("Yes")
							goto Next
						if("No")
							alert("Canceled.")
							return
					Next
					if(M.GMLevel>=usr.GMLevel)
						alert("You can only Demote Admins of a rank lower than your own.")
						AdminBadLog("Remove Admin","Number Level: [GLevel]","Rank: [GRank]",M)
						return
					if(GLevel>=M.GMLevel)
						usr<<"They are already below or equal to that rank."
						return
					AdminLog("Demote Admin","Number Level: [GLevel]","Rank: [GRank]",M)
					AdminMessage("[usr] ([usr.key]) has demoted [M] ([M.key]) to[GRank]. [M] old level: [M.GMLevel]")
					switch(M.GMLevel)
						if(1) A_GML1-=M.key
						if(2) A_GML2-=M.key
						if(3) A_GML3-=M.key
						if(4) A_GML4-=M.key
						if(5) A_GML5-=M.key


					switch(GLevel)
						if(1) A_GML1+=M.key
						if(2) A_GML2+=M.key
						if(3) A_GML3+=M.key
						if(4) A_GML4+=M.key
						if(5) A_GML5+=M.key

					M.GMLevel = GLevel

					spawn(1) M.RemoveGM()
				//	spawn(1) M.PrefixCheck()
					spawn(15) M.AdminLoad(GLevel)
					spawn(5) M.client.Save_1()
					return

				if("Demote To Player")
					if(M.GMLevel >= usr.GMLevel)
						AdminMessage("[usr] ([usr.key]) has tried to demote [M] ([M.key])")
						usr << "You can only demote admins in a lower rank than you"
						return
					switch(alert("Do you wish to take away all of [M]'s Admin rights?","Demote to player","Yes","No"))
						if("Yes")
							AdminMessage("[usr] ([usr.key]) has Taken away all of [M]'s ([M.key]) Admin rights")
							M.GMLevel = 0
							//M.PrefixCheck()
							M.RemoveGM()
							M.title = "<font color=white>Player"
							M.client.Save_1()
							switch(M.GMLevel)
								if(1) A_GML1 -= M.key
								if(2) A_GML2 -= M.key
								if(3) A_GML3 -= M.key
								if(4) A_GML4 -= M.key
								if(5) A_GML5 -= M.key

		Promote_Admin(mob/M in world)
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			if(M.GMLock==1)
				usr<<"<font color=red>Their Powers Are Locked!"
				return
			switch(alert("Are you sure you want to grant [M] admin powers?","Grant Admin To [M]","Yes","No"))
				if("Yes")
					goto Yes
				if("No")
					return
			return
			Yes
			var/GLevel=input("What level of admin do you want to give [M]?")as num
			var/GRank
			if(GLevel<=0||GLevel>=7)
				usr<<alert("Enter a valid number between 1 and 6")
				goto Yes
			switch(GLevel)
				if(1) GRank="Trial Enforcer"
				if(2) GRank="Enforcer"
				if(3) GRank="Master Enforcer"
				if(4) GRank="Staff Council"
				if(5) GRank="High Council"
				if(6) GRank="Co Owner"
			switch(alert({"Is This Correct?
Target: [M] ([M.key])
Selected Rank: [GLevel], [GRank]"},"Promoting Admin","Yes","No"))
				if("Yes")
					goto Next
				if("No")
					alert("Canceled.")
					return
			Next
			if(usr.GMLevel==5)
				goto Skip
			if(GLevel>=usr.GMLevel)
				alert("You can only Promote Admins of a rank lower than your own.")
				AdminBadLog("Promote Admin","Number Level: [GLevel]","Rank: [GRank]",M)
				return
			Skip
			if(GLevel<=M.GMLevel)
				usr<<"They are already above or equal to that rank."
				return
			switch(M.GMLevel)
				if(1) A_GML1-=M.key
				if(2) A_GML2-=M.key
				if(3) A_GML3-=M.key
				if(4) A_GML4-=M.key
				if(5) A_GML5-=M.key

			AdminLog("Promote Admin","Number Level: [GLevel]","Rank: [GRank]",M)
			AdminMessage("[usr] ([usr.key]) has made [M] ([M.key]) a [GRank]. [M] old level: [M.GMLevel]")
			alert(M,"[usr] made you an admin. Rank: [GRank]")
			M.GMLevel=GLevel
			switch(GLevel)
				if(1) A_GML1+=M.key
				if(2) A_GML2+=M.key
				if(3) A_GML3+=M.key
				if(4) A_GML4+=M.key
				if(5) A_GML5+=M.key
				if(6) A_GML6+=M.key
				if(7) A_GML7+=M.key

			spawn(1)M.ApplyGM(GLevel)
			//spawn(1)M.PrefixCheck()
			sleep(5)
			return


	Game_Maker/verb

		Hide_Presence()
			set category = "Admin"
			set desc="Hides your Presence in the Who & Online Admins"
			switch(alert("Do you want to hide your Presence or Reveal your Self?","Hide or Reveal","Reveal","Hide"))
				if("Reveal")
					usr.hidden = 0
					AdminMessage("[usr]([usr.key]) has Revealed his presence!")
					world << "<font color = #B22222>Player Info: <font color = white>[src.name] the [src.race] joined the server."
				if("Hide")
					usr.hidden = 1
					AdminMessage("[usr]([usr.key]) has Hidden his presence!")
					world << "<font color = #B22222>News: <font color = white>[src] has left the server."


		Dragon_Make_Devil(var/mob/M in world)
			set category = "Dragon A.I"
			world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> Dragon A.I,Make [M] a Uber Devil"
			sleep(8)
			M.level = 800000
			M.karma = "Evil"
			M.karma_rating = 9999999999999999999
			M.powerlevel = 90000000000000000
			M.powerlevel_max = 900000000000000
			M.strength = 90000000000000000
			M.strength_max = 900000000000000
			M.ki = 90000000000000000
			M.ki_max = 900000000000000
			M.defence = 90000000000000000
			M.defence_max = 900000000000000
			world <<"<font size=1><b><font color=red>Dragon A.I:</font> \white I have made [M] a Devil  "

		Dragon_Make_God(var/mob/M in world)
			set category = "Dragon A.I"
			world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> Dragon A.I,Make [M] a Powerful God"
			sleep(8)
			M.level = 800000
			M.karma = "Good"
			M.karma_rating = 9999999999999999999
			M.powerlevel = 90000000000000000
			M.powerlevel_max = 900000000000000
			M.strength = 900000000000000
			M.strength_max = 900000000000000
			M.ki = 900000000000000
			M.ki_max = 900000000000000
			M.defence = 900000000000000
			M.defence_max = 900000000000000
			world <<"<font size=1><b><font color=red>Dragon A.I:</font> \white I have made [M] a God "

		Dragon_Online_enforcers()
			set category = "Dragon A.I"
			var/count = 0
			world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> Dragon A.I,How many Enforcers online"
			sleep(8)
			world <<"<font size=1><b><font color=red>Dragon A.I:</font> \white  "
			for(var/mob/X in world)
				if(X.GMLevel)
					count += 1
					world << "[X] - [X.GMLevel]"
			world << "Enforcers Online: [count]"

		Dragon_Dynamic_Scan(var/mob/M in world)
			set category = "Dragon A.I"
			world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> Dragon A.I,Scan [M]'s Skills"
			sleep(8)
			world <<"<font size=1><b><font color=red>Dragon A.I:</font> \white [M]'s Skills are "
			world << "Block Skill: [M.block] %"
			world << "Counter Skill: [M.counter] %"
			world << "Reflect Skill: [M.reflect] %"
			world << "Dodge Skill: [M.dodge] %"
			world << "Critical Skill: [M.critical] %"

		Dragon_World_Status()
			set category = "Dragon A.I"
			world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> Dragon A.I,Whats status of World"
			sleep(8)
			world <<"<font size=1><b><font color=red>Dragon A.I:</font> \white </b>"
			world << {"<font color=red><small>Server Hosted On: <font color=blue>[world.system_type]"}
			world << {"<font color=red><small>Server Address: byond://[world.address]:[world.port]"}

		Dragon_View_Player_Special_Stats(var/mob/M in world)
			set category = "Dragon A.I"
			world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> Dragon A.I,gimme a speacial Scan on [M]"
			sleep(8)
			world <<"<font size=1><b><font color=red>Dragon A.I:</font> \white [M] Stats are </b>"
			world << "Level: [M.level]"
			world << "Fatigue: [num2text(M.fatigue,10000000)] / [num2text(M.fatigue_max,10000000)]"

		Dragon_Summon(mob/M in world)
			set category = "Dragon A.I"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> Dragon A.I,Summon [M] to me"
			sleep(8)
			world <<"<font size=1><b><font color=red>Dragon A.I:</font> \white I have Teleported [M] to you </b>"
			M.loc = locate(src.x,src.y-1,src.z)

		Dragon_View_Player_Stats(var/mob/M in world)
			set category = "Dragon A.I"
			world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> Dragon A.I,Scan [M]"
			sleep(8)
			world <<"<font size=1><b><font color=red>Dragon A.I:</font> \white [M] Stats are </b>"
			world << "Powerlevel: [num2text(M.powerlevel,10000000)] / [num2text(M.powerlevel_max,10000000)]"
			world << "Ki: [num2text(M.ki,10000000)] / [num2text(M.ki_max,10000000)]"
			world << "Strength: [num2text(M.strength,10000000)] / [num2text(M.strength_max,10000000)]"
			world << "Defence: [num2text(M.defence,10000000)] / [num2text(M.defence_max,10000000)]"

		Dragon_Jail(mob/M in world)
			set category = "Dragon A.I"
			if(alert("Dragon A.I Are you sure you want me to jail [M]?","Jail","Yes","No") == "Yes")
				world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> Dragon A.I,Jail [M]"
				sleep(8)
				world <<"<font size=1><b><font color=red>Dragon A.I:</font> \white I have jailed [M] "
				if(M)
					M.loc = locate(58,140,7)

		Dragon_Kill(mob/M in world)
			set category = "Dragon A.I"
			world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> Dragon A.I,Kill [M]"
			if(alert("Are you sure you want me to kill [M]?","Death","Yes","No") == "Yes")
				sleep(8)
				world <<"<font size=1><b><font color=red>Dragon A.I:</font> \white I have Killed [M]"
				if(M)
					M.dead=1
					M.loc = locate(55,6,3)
		Dragon_World_Kill()
			set category = "Dragon A.I"
			world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> Dragon A.I,Kill Everyone"
			if(alert("Are you sure you want me to kill?","Death","Yes","No") == "Yes")
				sleep(8)
				world <<"<font size=1><b><font color=red>Dragon A.I:</font> \white I have Killed everyone"
				for(var/mob/PC/M in world)
					if(M==usr)
						continue
					if(M)
						M.dead=1
						M.loc = locate(55,6,3)

		Speacial_Kill(mob/M in world)
			set category = "Dragon A.I"
			world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> [M] I,v had it time for me to kill you "
			if(alert("Are you sure you wanna kill [M]?","Death","Yes","No") == "Yes")
				if(M)
					M.dead=1
					M.loc = locate(55,6,3)
				sleep(8)
				world <<"<font size=1><b><font color=red>Death Information:</font> \white [M] has been killed by [src]"

		GM_Kill(mob/M in world)
			set category = "Dragon A.I"
			if(alert("Are you sure you wanna kill [M]?","Death","Yes","No") == "Yes")
				if(M)
					M.dead=1
					M.loc = locate(55,6,3)
				sleep(8)
				world <<"<font size=1><b><font color=red>Death Information:</font> \white [M] has been GM killed by [src]"


		Dragon_Revive(var/mob/M in world)
			set category = "Dragon A.I"
			if(M.dead==1)
				world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> Dragon A.I,revive [M]"
				sleep(8)
				world <<"<font size=1><b><font color=red>Dragon A.I:</font> \white I have Revived [M] </b>"
				M.fatigue = 0
				M.powerlevel = M.powerlevel_max
				M.strength = M.strength_max
				M.speed = M.speed_max
				M.defence = M.defence_max
				M.ki = M.ki_max
				M.overlays -= usr.halo
				M.overlays -= usr.halo
				M.overlays -= usr.halo
				M.overlays -= halo
				M.overlays -= halo
				M.overlays -= halo
				M.it_blocked = 0
				M.loc = locate(142,57,1)
				M.dead = 0
				M.safe = 1
				sleep(300)
				M.safe = 0
			else
				world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> Dragon A.I,revive [M]"
				sleep(8)
				world<<"<font size=1><font color=red>Dragon A.I:</font> \white he isnt Dead"

		Dragon_Boot(mob/M in world)
			set category = "Dragon A.I"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			switch(alert("Are you sure you want to boot [M]?","Boot [M]","Yes","No"))
				if("Yes")
					if(M.GMLevel>=GMLevel)
						AdminMessage("Dragon A.I tried Booting [M].")
						AdminBadLog("Boot","No Reason","No Other",M)
						return
					else
						var/Reason=input("Input a reason if wanted.")as null|text

						AdminLog("Boot","[Reason]","No Other",M)
						if(Reason)
							world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> Dragon A.I,boot [M]"
							sleep(8)
							world<<"<b><font color=red>Dragon A.I:</font> \white I have Booted [M] as commanded. "
							del M

					if("No")
						return

		Dragon_Player_Check()
			set category = "Dragon A.I"
			players = 0
			for(var/mob/PC/C)
				if(C.client)
					players += 1
			world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> Dragon A.I,How many players online"
			sleep(8)
			world<< "<font color=red>Dragon A.I:</font> \white There is [players] players online"
			status_change()

		Dragon_World_Mute()
			set category = "Dragon A.I"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			var/GoGo=alert("Are you sure you want to mute everyone?","World Mute","Yes","No")
			if(GoGo=="No")
				return
			world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> Dragon A.I,mute the world"
			for(var/mob/M in world)
				if(usr==M) continue
				if(M.GMLevel>=GMLevel)
					M<<"You were not muted because you are an admin equal to or above [usr]'s rank."
					continue
				World_Mute=1
			AdminLog("World Mute","No Reason","No Other",usr)
			sleep(8)
			world<<"<font color=red>Dragon A.I:</font> \white I have muted everyone!"

		Dragon_World_UnMute()
			set category = "Dragon A.I"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			var/GoGo=alert("Are you sure you want to unmute everyone?","World Mute","Yes","No")
			if(GoGo=="No")
				return
			world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> Dragon A.I,unmute the world"
			for(var/mob/M in world)
				if(usr==M) continue
				if(M.GMLevel>=GMLevel)
					M<<"You were never muted because you are an admin equal to or above [usr]'s rank."
					continue
				World_Mute=0
			AdminLog("World unMute","No Reason","No Other",usr)
			sleep(8)
			world<<"<font color=red>Dragon A.I:</font> \white I have unmuted everyone!"


		Dragon_World_Movement_Lock()
			set category = "Dragon A.I"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			var/GoGo=alert("Are you sure you want to lock everyone's movement?","World Movement Lock","Yes","No")
			if(GoGo=="No")
				return
			world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> Dragon A.I,Lock everyones movement"
			for(var/mob/M in world)
				if(usr==M) continue
				if(M.GMLevel>=GMLevel)
					M<<"You were not locked because you are an admin equal to or above [usr]'s rank."
					continue
				M.GMLocked=1
			AdminLog("World Lock Movement","No Reason","No Other",usr)
			sleep(8)
			world<<"<font color=red>Dragon A.I:</font> \white I have locked everyone's movement!"

		Dragon_World_Movement_UnLock()
			set category = "Dragon A.I"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			var/GoGo=alert("Are you sure you want to unlock everyone's movement?","World Movement UnLock","Yes","No")
			if(GoGo=="No")
				return
			world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> Dragon A.I,unlock everyones movement"
			for(var/mob/M in world)
				if(usr==M) continue
				if(M.GMLevel>=GMLevel)
					M<<"You were not unlocked because you are an admin equal to or above [usr]'s rank."
					continue
				M.GMLocked=0
			AdminLog("World UnLock Movement","No Reason","No Other",usr)
			sleep(8)
			world<<"<font color=red>Dragon A.I:</font> \white I have unlocked everyone's movement!"

		Dragon_Special_Announce(message as message)//this is too make a special announcement
			set category = "Dragon A.I"
			set name = "Admin Announce2"
			set desc = "(message) Announce something to all players logged in"
			for(var/client/C)
				C.mob << "<font size=1><font color= red><b> Dragon A.I : <b></font>\white [message]</center>"

		Dragon_Ban(mob/M in world)
			set category = "Dragon A.I"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			switch(alert("Are you sure you want to ban [M]?","Ban [M]","Yes","No"))
				if("Yes")
					if(M.GMLevel>=GMLevel)
						AdminMessage("Dragon A.I tried Banning [M].")
						AdminBadLog("Ban","No Reason","No Other",M)
						return
					else
						world<<"<b><font color=#000066>{<font color=#FFFFFF>[src.guild_name_html]<font color=#000066>}</font><font color=#000066>{<font color=#FFFFFF>[src.title]<font color=#000066>}</font></font><font color=#999999> [src.name] OOC:<font color = #CCCCCC> Dragon A.I,ban [M]"
						var/Type=input("Ban Key or Address?")in list("Key","Address","Both")
						world<<"<b><font color=red>Dragon A.I: </font> \white I have banned [M] as commanded."
						if(Type=="Key")
							BannedK+=M.ckey
						if(Type=="Address")
							BannedA+=M.client.address
						if(Type=="Both")
							BannedK+=M.ckey
							BannedA+=M.client.address
						del M
					if("No")
						return

		Server()
			set category = "Admin"
			switch(input("What would you like to do?")in list("Update Players","Player Limit On/Off","Set Player Limit"))
				if("Update Players")
					players = 0
					for(var/mob/PC/C)
						if(C.client)
							players += 1
					usr << "Players Online: [players]"
					status_change()

				if("Player Limit On/Off")
					switch(alert("On or Off?","Player Limit","On","Off"))
						if("On")
							player_limit_on = 1
							status_change()
							AdminMessage("[usr] ([usr.key]) has turned the player limit On")

						if("Off")
							player_limit_on = 0
							status_change()
							AdminMessage("[usr] ([usr.key]) has turned the player limit Off")
				if("Set Player Limit")
					var/limit = input("Set to what?") as num
					max_players = limit
					status_change()
					AdminMessage("[usr]([usr.key]) has set the player limit to [limit].")

		Delete_Log()
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			var/X=alert({"Select Log."},"Read Log","Chat Log","Admin Log","Player Log")
			if(X=="Chat Log")
				if(file("System/Admin/ChatLog.txt"))
					fdel("System/Admin/ChatLog.txt")
					AdminMessage("[usr] Deleted The [X]!")
					ALog("Log Deletion: [usr] Deleted [X].")
					SAdminLog("Log Deletion: [usr] Deleted [X].")
					return
				else
					usr<<alert("No Log Located")
					return
			if(X=="Admin Log")
				var/YY=input("Collective (Everyone) or Individual Admin Files?","Deletion")in list("All","Individual")
				if(YY=="All")goto All
				var/Which=input({"Whos file would you like to delete?(CKey, Example: AJX would be ajx,
FiRe-MaN would be fireman"},"Delete What File")as null|text
				if(!Which)
					return
				fdel("System/Admin/AdminLogs/[Which].txt")
				AdminMessage("[usr] Deleted The [X]! {[Which]}")
				ALog("Log Deletion: [usr] Deleted [X] {[Which]}.")
				SAdminLog("Log Deletion: [usr] Deleted [X] {[Which]}.")
				return
				All
				if(file("System/Admin/AdminLogs/AdminLog.txt"))
					fdel("System/Admin/AdminLogs/AdminLog.txt")
					AdminMessage("[usr] Deleted The [X]!")
					ALog("Log Deletion: [usr] Deleted [X].")
					SAdminLog("Log Deletion: [usr] Deleted [X].")
					return
				else
					usr<<alert("No Log Located")
					return
			if(X=="Player Log")
				if(file("System/Admin/PlayerLog.txt"))
					fdel("System/Admin/PlayerLog.txt")
					AdminMessage("[usr] Deleted The [X]!")
					ALog("Log Deletion: [usr] Deleted [X].")
					SAdminLog("Log Deletion: [usr] Deleted [X].")
					return
				else
					usr<<alert("No Log Located")
					return



		World_ShutDown()
			set category = "Admin"
			if(GMLockCheck())
				usr<<"<font color=red>Your Admin Powers Are Locked."
				return
			var/YN=alert("Are You Sure You Want To Close The World?","World ShutDown","No","Yes","Disable World Shutdown")
			if(YN=="No")
				return
			if(YN=="Disable World Shutdown")
				if(GM_WorldShutDownProc==0)
					alert("The World Isn't Trying To Shut Down.")
					return
				var/Stop=alert("Stop World Shutdown?","Stop World ShutDown.","Yes","No")
				if(Stop=="Yes")
					GM_WorldShutDownProc=0
					AdminMessage("[usr] stopped the world shutdown.")
					AdminLog("World ShutDown Stop","No Reason","No Other",world)
					return
				else
					usr<<alert("Ok. Not Stopping ShutDown.")
					return
			var/YN2=alert("Are You Positive You Want To Shut Down The World?","World ShutDown","No","Yes")
			if(YN2=="No")
				return
			if(GM_ShutDownPass)
				var/PassW=input("Enter World Shutdown Password.")as num|password
				if(!PassW==GM_ShutDownPass)
					usr<<alert("Error. Incorrect Password.")
					return
			var/YN3=alert("Last Chance. Are you totally sure you want to close the world?","World ShutDown","No","Yes")
			if(YN3=="No")
				return
			GM_WorldShutDownProc=1
			alert("Closing World In 27 Seconds")
			world<<"<font color=red>World Closing In 27 Seconds, Save your Characters."
			AdminMessage("[usr] has innitiated the world shutdown. To disable, press ~World ShutDown verb and select Disable World Shutdown.")
			AdminLog("World ShutDown","No Reason","No Other",usr)
			sleep(100)
			if(GM_WorldShutDownProc==1)
				world<<"<font color=red>World Closing In 17 Seconds."
				goto Go1
			else
				world<<"<font color=red>World Close Disabled."
				return
			Go1
			sleep(100)
			if(GM_WorldShutDownProc)
				world<<"<font color=red>World Closing In 7 Seconds."
				goto Go2
			else
				world<<"<font color=red>World Close Disabled."
				return
			Go2
			sleep(70)
			if(GM_WorldShutDownProc)
				goto Go3
			else
				world<<"<font color=red>World Close Disabled."
				return
			Go3
			world<<"<font color=red>Closing World."
			del world

//**//




mob/proc/ApplyGM(Level)
	if(Level)
		if(Level>=0&&Level<=7)
			GMLevel=Level
	if(GMLevel==0)
		return
	if(GMLevel>=1)
		for(var/X in typesof(/mob/System/Admin/Verbs/Monitor/verb))
			src.verbs+=X
	if(GMLevel>=2)
		for(var/X in typesof(/mob/System/Admin/Verbs/Enforcer/verb))
			src.verbs+=X
	if(GMLevel>=3)
		for(var/X in typesof(/mob/System/Admin/Verbs/Master_Admin/verb))
			src.verbs+=X
	if(GMLevel>=4)
		for(var/X in typesof(/mob/System/Admin/Verbs/Staff_Member/verb))
			src.verbs+=X
	if(GMLevel>=5)
		for(var/X in typesof(/mob/System/Admin/Verbs/High_Council/verb))
			src.verbs+=X
	if(GMLevel>=6)
		for(var/X in typesof(/mob/System/Admin/Verbs/Game_Maker/verb))
			src.verbs+=X
	return

mob/proc/RemoveGM()
	for(var/X in typesof(/mob/System/Admin/Verbs/Monitor/verb))
		src.verbs-=X
	for(var/X in typesof(/mob/System/Admin/Verbs/Enforcer/verb))
		src.verbs-=X
	for(var/X in typesof(/mob/System/Admin/Verbs/Master_Admin/verb))
		src.verbs-=X
	for(var/X in typesof(/mob/System/Admin/Verbs/Staff_Member/verb))
		src.verbs-=X
	for(var/X in typesof(/mob/System/Admin/Verbs/High_Council/verb))
		src.verbs-=X
	for(var/X in typesof(/mob/System/Admin/Verbs/Game_Maker/verb))
		src.verbs-=X


mob/Logout()
	RemoveGM()
	GMLevel=0
	..()


//**************************//
//***Spuzzum's Time Procs***//
//**************************//
proc/ReportDate(time)
	var/format = "hh:mm:ss MM/DD/YYYY"
	return time2text(time, format)

proc/ReportTime(time)
	time = round(world.time/10, 1) //round to the nearest second
	var/hours = round(time / 3600)
	time %= 3600
	var/minutes = round(time / 60)
	time %= 60
	if(minutes < 10) minutes = "0[minutes]"
	if(time < 10) time = "0[time]"
	return "[hours]:[minutes]:[time]"



mob/var/GMLevel=0
mob/var/GMLock=0
mob/var/GMLocked=0
mob/var/GM_ChatMute=0
mob/Move()
	if(GMLocked) return 0
	.=..()

mob/proc/AUTO_BAN()
	if(src.spammed >= 3)
		world << "[src.key] has been \red AUTOBANNED \font for spamming(Key and IP Address)!"
		BannedK+=src.ckey
		BannedA+=src.client.address
		del src

mob/proc/AUTO_BAN_2()
	world << "[src.key] has been \red AUTOBANNED \font (Key and IP Address)!"
	BannedK+=src.ckey
	BannedA+=src.client.address
	del src

	if(GMLevel>=6) src.title = "<font color=silver>Highest Council</font>"

	if(GMLevel>=5) src.title = "<font color=red>High Council</font>"

	if(GMLevel>=4) src.title = "<font color=blue>Staff Council</font>"

	if(GMLevel>=3) src.title = "<font color=red>Master Enforcer</font>"

	if(GMLevel>=2) src.title = "<font color=blue>Game Enforcer</font>"

	if(GMLevel>=1) src.title = "<font color=yellow>Trial Enforcer</font>"








