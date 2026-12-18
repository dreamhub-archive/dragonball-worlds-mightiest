client/Topic(href,href_list)
    if("Rules" in href_list) usr << browse(Rules,"window=Main;[htmlop]")
    if("Credits" in href_list) usr << browse(Credits,"window=Main;[htmlop]")
    if("Close" in href_list) usr << browse(Close,"window=Main;[htmlop]")
    if("Back" in href_list) usr << browse(Main,"window=Main;[htmlop]")
    if("Newbie" in href_list) usr << browse(Newbie,"window=Main;[htmlop]")
    if("Transform" in href_list) usr << browse(Transform,"window=Main;[htmlop]")
    if("Techniques" in href_list)usr << browse(Techniques,"window=Main;[htmlop]")





mob/PC/verb
	Game_Guide()
		set category = "Channels"
		sleep(12)
		src << browse(Main,"window=Main;[htmlop]")

var
	htmlop = "border=1;can_close=0;can_resize=1;can_minimize=0;titlebar=0"//HTML OPTIONS You May Change These Any Time {{border=1;can_close=1;can_resize=1;can_minimize=1;titlebar=1}}
	css={"
<style type="text/css">
body {background-color: black;color: white;font-family: Tahoma;font-size: 8pt;}
.box {height:18px;width:138px;border:1px solid #950000;background-color:#bbbbbb;font-family:Tahoma;font-size:7pt;color:white;}
.button {border:1px solid #950000;background-color:#bbbbbb;font-family:Tahoma;font-size:8pt;color:#4D515F;}
a:link, a:active, a:visited, a:hover {color:#950000;font-size:11px;text-decoration:none;font-family:Tahoma;}
TD {font-family: Tahoma;font-size: 11px;line-height: 13px;color: white;}</style>"}

//<font face = courier>
var/
	Main = {"
	[css]<html>
	<head><title>Game Guide</title></head><body>
	<div align="right"><a href='?Close'>Close</A></div>
	<B><center>Game Guide</b></center>
	<hr>
	<H4><div align="left">
	<a href='?Rules'>Rules</A><BR>
	<a href='?Newbie'>Newbie Guide</A><BR>
	<a href='?Transform'>Transformations</A><BR>
	<a href='?Techniques'>Technique List</A><br>
	<a href='?Credits'>Credits</A><br>
	<br><br><br><hr>
	<font color=white><b><u><small>Message Of The Day:</b></u><br/><br/>This is the version 1.8 of Dragon Ball Kai Worlds Mightiest II, you know we may have bugs so please people report them to an enforcer or to the forums so we can make this the 2nd best dbz game on byond!
	<br><br><font color=green><center><i> Version 1.8</i></center>
	</font>
	</body>
	</html>
	"}
	Credits = {"
	[css]<html>
	<head><title>Credits</title></head><body>
	<div align="right"><a href = '?Back'>Back</A></div>
	<B>Credits</b><HR>
	<center><B><font color=red><i>Owner</i><br>
	<font color = white>wtrbooger(wtrbooger)<br><hr>
	<font color = white>Null()
	<font color = white>()<BR><hr>
	<BR><BR></center><font color=lime><small><i>Theres a chance we do not need moderators, if so apply on the forums if a spot is open!</i>
	</body>
	</html>
	"}

	Newbie = {"
	[css]
	<div align="right"><a href = '?Back'>Back</A></div>
	<B>Newbie Guide</b><br><hr>

Training: You have plenty of ways to train in Dragon Ball Kai Worlds Mightiest II. We will make new things for this game and if you have any ideas for the game tell to a enforcer or post in forums <br>
<br>
Self Train<br>
Dual Train<br>
Gravity Train<br>
Weights Train<br>
Defeat Sagas<br>
Defeat other players<br>
<br>
Self Train:<br>
Hit the 'Training' tab, located at the top right corner of your screen, and click 'Train'. Your character will start shadow boxing. Self Train gives Exp, Training Points and Zenni. It's the most popular training way in the game.<br>
<br>
Dual Train:<br>
You need to have a partner for this training, so get a friend, hit the 'Training' tab, located at the top right corner of your screen, and click 'Dual Train'. Your partner must be 1 block away from you. Dual Train gives slightly more Exp than Self Train and Training Points.<br>
<br>
Gravity Train: You can either go to Capsule Coorporation, or visit the Hyperbolic Time Chamber. Capsule Coorp. Step down the stairs into the Gravity Rooms. You must fly up Korins Tower into the lookout. Note that the HBTC is limited, you may only go in twice, so make good use of your time there. HBTC gravity is the best way to Level Up in the game.<br>
<br>
Weights Train: You can get weighted clothing from the Shop Keepers. Weighted clothing give Exp as you walk around. It's a very decent way to train. You can also visit the Gyms located on several parts of the map. At the Gym you may find some Dummies, Defense Machines, Weights, Treadmills and Ki Machines. You can punch or shoot dummies to increase your combat ability, both ki and melee. Weights raise your strength, Defense Machines raise your defense, Treadmills raise your stamina.<br>
<br>
Sagas: Sagas give exp and zenni, and its fun to go by the anime!<br>
<br>
Player vs Player: You kill other players over level 50 and gain Exp Zenni and Custom Points depending on their level.<br>
<br>
------------------------------------------------------------------------------ <br>
<br>
Training Attributes: Training Points <br>
<br>
Training Points: Use them at {NPC} Yamcha for stat boosts on Powerlevel, Ki, Strength, Defense.<br>
<br>
Skill Points: Use them at {NPC} Hercule for skill boosts on Dodge, Deflect, Critical and Counter. Skill points are given by Leveling Up.<br>
<br>
------------------------------------------------------------------------------ <br>
<br>
Basic Stats: Level, Powerlevel, Ki, Strength, Defense, Fatigue, Counter, Critical, Deflect and Dodge<br>.
<br>
Level: Your characters training level. Level determines how far you have trained. Level is used for Technique requirements. The higher your Level, the easier your remaining stats will raise. Your Level will grow once your Exp reaches 100%.<br>
<br>
Powerlevel: This is your characters health. Powerlevel influences melee damage and defense and is a requirement for Transformations. Once your Powerlevel reaches 0, you will die or get knocked out.<br>
<br>
Ki: This is your characters energy. The higher your Ki, the more damage your special techniques will cause.<br>
<br>
Strength: Strength is your characters attack power. The higher your strength, the more melee damage you will cause.<br>
<br>
Defense: Defense is your characters defense against melee attacks. The higher your Defense, the less damage melee attacks will cause.<br>
<br>
Fatigue: Stamina. Once Fatigue reaches 100%, you will no longer be able to train, therefore, you will not gain any Exp (You may still kill NPCs and Players for Exp). The treadmill is a good way to increase your Stamina.<br>
<br>
Counter: Your ability to Counter your opponents melee attacks.<br>
<br>
Critical: Your ability to attack your opponents with more damage than your normal attack.<br>
<br>
Deflect: Your ability to Deflect your opponents Ki attacks.<br>
<br>
Dodge: Your ability to Dodge your opponents melee and Ki attacks.<br>



"}

	Close
	Rules = {"
	[css]<html>
	<head><title>Game Rules</title></head><body>
	<div align="right"><a href = '?Back'>Back</A></div>
	<B>Player Rules</b><br><hr>
	1. Spamming is not allowed and will not be taken lightly, you will be servely punished.<br>
	2. No Dragonballs in any safe zone. You will be asked to drop them then if you dont you will be punished.<br>
	3. Do not advertise other byond games, what happens in this game stays in this game.<br>
	4. There will be no killing in safe zones. You have been warned.<br>
	5. Any program to help you train while you are afk is illegal, it will result in a wipe.<br>
	6. Try not to caps if possible.<br>
	7. Do not post Mature Links.<br>
	8. Please do not post this link in other games, we do not want a bad rep.<br>
	9. Do not interupt arena battles.<br>
	10. Common Rules not needed to mention(asking for edit, admin, etc...)<br>
	<br><br>
	<font color=red><i>Remember to follow are these rules or they may be consequences...<br>


	</body>
	</html>
	"}





	Transform = {"
	[css]<html>
	<div align="right"><a href = '?Back'>Back</A></div>
<head>
<meta http-equiv="Content-Type"
content="text/html; charset=iso-8859-1">
<meta name="GENERATOR" content="Microsoft FrontPage 6.0">
<title>Untitled Normal Page</title>
</head>

<body bgcolor="#000000" text="#FFFFFF">
<p align="center"><strong><em style="font-style: normal"> <font size="4" face="Tahoma">
Transformations Chart</font></em><font face="Tahoma" style="font-size: 8pt"><em><br>
  </font></strong></p>
<p align="center">&nbsp;</p>
<div align="center">
  <table border="2" cellpadding="3">
    <tr>
      <td width="135">
		<font color="#FFFF00" face="Tahoma" style="font-size: 8pt"><strong>
		Nameks</strong></font></td>
      <td width="167"><div align="left">
		<font face="Tahoma" style="font-size: 8pt" color="#FFFF00"><em><strong>
		Powerlevel Required</strong></em></font></div></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Fuse w/ Nail</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">1,000,000 and
		Level 350</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Fuse w/ Kami</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">35,000,000
		and Level 800 </font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Namek</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">80,000,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Namek 2</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">100,000,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Namek 3</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">1,000,000,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Ascended Namek</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">2,000,000,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Pure Namek</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">3,000,000,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Namek Leader</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">
		100,000,000,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Metal Namek</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">
		250,000,000,000</font></td>
    </tr>
    <tr>
  </table>
  <br>
	<br>
  <br>
  <table border="2" cellpadding="3">
    <tr>
      <td width="58" align="left">
		<font color="#FFFF00" face="Tahoma" style="font-size: 8pt"><strong>
		Majins</strong></font></td>
      <td width="167" align="left">
		<font face="Tahoma" style="font-size: 8pt" color="#FFFF00"><em><strong>
		Powerlevel Required</strong></em></font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Thin Majin</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">80,000, Evil
		Karma, 15 eats and Level 75</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Majin</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">2,500,000, 50
		eats and Level 350 </font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Majin 2</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">30,000,000,
		100 eats, 15 Absorbs and Level 750 </font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Kid
		Majin</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">40,000,000,
		400 eats and Level 1150 </font></td>
    </tr>
  </table>
  <br>
  <font face="Tahoma" style="font-size: 8pt"><strong>Thin Transform:</strong>
	Unleash Rage with tranformation requirement<br>
  <br>
  <br>
  <font face="Tahoma" style="font-size: 8pt"><strong>Super Buu Transform:</strong>
	eat candy with transformation requirement<br>
  <br>
  <br>
  <font face="Tahoma" style="font-size: 8pt"><strong>Superbuu 2:</strong> Absorb
	opponent while wrapped with transformation requirement(revertable)<br>
  <br>
  </font>
  <table border="2" cellpadding="3">
    <tr>
      <td><font color="#FFFF00" face="Tahoma" style="font-size: 8pt"><strong>
		Half Saiyans</strong></font></td>
      <td><font face="Tahoma" style="font-size: 8pt"><em><strong>Powerlevel
		Required</strong></em></font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">100,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Ultra Super Saiyan</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">350,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan 2</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">750,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan 2(Fully Ascended)</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">1,800,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Mystic
        </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">5,000,000 And
		Mystic Training</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan 3</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">Fused
		5,000,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Mystic</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">10,000,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Tenrai form</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">15,000,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Tenrai form</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">20,000,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Tenrai 2</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">40,000,000</font></td>
    </tr>
  </table>
  <p>&nbsp;</p>
  <font face="Tahoma" style="font-size: 8pt"><br>
  </font>
  <table border="2" cellpadding="3">
    <tr>
      <td><font color="#FFFF00" face="Tahoma" style="font-size: 8pt"><strong>
		Saiyans</strong></font></td>
      <td><font face="Tahoma" style="font-size: 8pt"><em><strong>Powerlevel
		Required</strong></em></font></td>
    </tr>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">10Million</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Ultra Super Saiyan</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">15Million</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan 2</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">20Million</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan 3</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">30Million</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan 4</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">40Million</font></td>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan 5</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">50Million</font></td>
    <tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan 6</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">60Million</font></td>
    <tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan 6.5</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">65Million</font></td>
    <tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan 7</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">70Million</font></td>
    <tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan 8</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">80Million</font></td>
    <tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan 9</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">90Million</font></td>
    <tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan 10</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">300Billion</font></td>
    <tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan 11</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">400Billion</font></td>
    <tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan 12</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">600Billion</font></td>
    <tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan 13</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">700Billion</font></td>
      <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan 14</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">800Billion</font></td>
    <tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan 15</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">1Trillion</font></td>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan 4/15 Fusion</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">Fused
		20,000,000</font></td>
  </table>
</div>
<p align="center"><font face="Tahoma" style="font-size: 8pt"><strong>Note:</strong>
  Super Saiyan can be gain through 1 of 2 ways. <br>
  -If you have a Honour Chromosome, witness 5 Deaths to Transform.<br>
  -If you have a Pride Chromosome, reach level 50 to Transform.</font></p>
<p align="center">&nbsp;</p>
<div align="center">
  <table border="2" cellpadding="3">
    <tr>
      <td><font color="#FFFF00" face="Tahoma" style="font-size: 8pt"><strong>
		Humans</strong></font></td>
      <td><font face="Tahoma" style="font-size: 8pt" color="#FFFF00"><em><strong>
		Powerlevel Required</strong></em></font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Unlock Potential
        </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">100,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Focus
        </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">350,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Advanced Focus</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">650,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Full Potential</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">1,500,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Human</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">4,900,000</font></td>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Half God</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">10,000,000</font></td>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Pure God</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">20,000,000</font></td>
    </tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Elder God</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">30,000,000</font></td>
    </tr>
    </tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Younger God</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">30,000,000</font></td>
    </tr>
    </tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Human Student</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">6,000,000,000</font></td>
    </tr>
    </tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Human Master</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">
		10,000,000,000</font></td>
    </tr>

  </table>
  <p>&nbsp;</p>
  <br>
  <table border="2" cellpadding="3">
    <tr>
      <td width="129">
		<font color="#FFFF00" face="Tahoma" style="font-size: 8pt"><strong>
		Changlings</strong></font></td>
      <td width="145"><div align="left">
		<font face="Tahoma" style="font-size: 8pt" color="#FFFF00"><em><strong>
		Powerlevel Required</strong></em></font></div></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Form 2</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">150,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Form 3</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">350,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Form 4</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">750,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Form 4 (100% Power) </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">1,500,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Form 5 </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">5,000,000</font></td>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Final Form </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">10,000,000</font></td>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Final Form Fully Completed </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">15,000,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Ultimate Form Fully Completed </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">20,000,000</font></td>
    </tr>

  </table>
  <p>&nbsp;</p>
  <table border="2" cellpadding="3">
    <tr>
      <td><strong><font color="#FFFF00"><span style="font-size: 8pt">Dark Namek</span></font></strong></td>
      <td><div align="right">
		<font face="Tahoma" style="font-size: 8pt" color="#FFFF00"><em><strong>
		Powerlevel Required</strong></em></font></div></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Second Form </strong></font></td>
      <td align="right"><span style="font-size: 8pt">2,500,000 and level 750</span></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Third Form</strong></font></td>
      <td align="right"><span style="font-size: 8pt">5,000,000 and level 2000</span></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Fourth Form</strong></font></td>
      <td align="right"><span style="font-size: 8pt">14</span><font face="Tahoma" style="font-size: 8pt">,000,000
		and level 4000</font></td>
    </tr>
  </table>
	<p>All Dark Namek Forms are Permanant.</p>
  <p>&nbsp;</p>
  <br>
  <table border="2" cellpadding="3">
    <tr>
      <td width="183">
		<font color="#FFFF00" face="Tahoma" style="font-size: 8pt"><strong>Bio
		Android </strong></font></td>
      <td width="174"><div align="left">
		<font face="Tahoma" style="font-size: 8pt" color="#FFFF00"><em><strong>
		Powerlevel Required</strong></em></font></div></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Imperfect Form </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">1,000,000 and
		25 Absorbtions</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Perfect Form </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">25,000,000
		and 50 Absorbtions</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Ultimate Perfect Form (Power Weighted)</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">90,000,000
		and Level 1250</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Excelled Form</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">100,000,000
		and Level 1500</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Form</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">150,000,000
		and Level 2000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Demon Form</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">200,000,000
		and Level 5000</font></td>
    </tr>
  </table>
</div>
<p align="center"> <font face="Tahoma" style="font-size: 8pt"><strong>Note:</strong>
  Imperfect and Perfect Forms are Perminant. (Power Weighted is Revertable)</font>
</p>
<p align="center"> &nbsp;</p>
<div align="center">
  <table border="2" cellpadding="3">
    <tr>
      <td><font color="#FFFF00" face="Tahoma" style="font-size: 8pt"><strong>
		Tuffle</strong></font></td>
      <td><div align="left">
		<font face="Tahoma" style="font-size: 8pt" color="#FFFF00"><em><strong>
		Powerlevel Required</strong></em></font></div></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Infected Tuffle </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">2,000,000 -
		25 Infects and Evil Karma</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Infected Tuffle 2</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">30,000,000 -
		75 Infects and 60% Evil Karma</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Tuffle</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">30,000,000
		100 Infects</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Oozaru Tuffle</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">50,000,000 -
		100 Infects and 100% Evil Karma</font></td>
    </tr>
    <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Super
	Tuffle 2</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">60,000,000</font></td>
    </tr>
  </table>
</div>
<p align="center"> <font face="Tahoma" style="font-size: 8pt"><strong>Note:</strong>
  Infected Tuffle 1 and Infected Tuffle 2 are Perminant. (Super Tuffle and
Golden Oozaru is Revertable)</font>
</p>
<p align="center"> &nbsp;</p>
  </font> </p>
<div align="center">
  <table border="2" cellpadding="3">
    <tr>
      <td><font color=#FFFF00 face="Tahoma" style="font-size: 8pt"><strong>Demon</strong></font></td>
      <td><div align="right">
		<font face="Tahoma" style="font-size: 8pt" color="#FFFF00"><em><strong>
		Powerlevel Required</strong></em></font></div></td>
    </tr>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Demonic Will </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">150,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Demon Ascension</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">350,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Pure Evil</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">1,000,000</font></td>
    </tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Max
		Power</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">5,000,000</font></td>
    </tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Pure Demonic Form</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">10,000,000</font></td>
    </tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Pure Satan</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">15,000,000</font></td>
    </tr>
    </tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Devils Syndicate</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">20,000,000</font></td>
    </tr>
    </tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Powered up to the Limit</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">30,000,000</font></td>
    </tr>
    </tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Demon King</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">40,000,000</font></td>
    </tr>
  </table>
	<p>&nbsp;</div>

<br><div align="center">
  <table border="2" cellpadding="3">
    <tr>
      <td><font color="#FFFF00" face="Tahoma" style="font-size: 8pt"><strong>
		Android</strong></font></td>
      <td><div align="left">
		<font face="Tahoma" style="font-size: 8pt" color="#FFFF00"><em><strong>
		Powerlevel Required</strong></em></font></div></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Prototype Form </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">1,000,000 6
		microchips and 70 kills</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Complete Form</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">50,000,000 6
		microchips and 100 kills</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Android</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">100,000,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Gero's Assistant Android</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">150,000,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Hidden Form</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">
		6,000,000,000,000 and 500 kills</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Hidden Form</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">
		7,000,000,000,000 and 600 kills</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Leader of universe</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">
		8,000,000,000,000 and 700 kills. This will be changed soon</font></td>
    </tr>
  </table>
	<p>&nbsp;</div>
  </body>
</html>

  </font> </p>
<div align="center">
  <table border="2" cellpadding="3">
    <tr>
      <td><font color=#FFFF00 face="Tahoma" style="font-size: 8pt"><strong>
		Unknown</strong></font></td>
      <td><div align="right">
		<font face="Tahoma" style="font-size: 8pt" color="#FFFF00"><em><strong>
		Powerlevel Required</strong></em></font></div></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Second Form </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">100000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Third Form</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">2500000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Fourth Form</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">30000000</font></td>
    </tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		100% Forth Form</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">60000000</font></td>
    </tr>
  </table>
	<p>&nbsp;</div>

  </font> </p>
<div align="center">
  <table border="2" cellpadding="3">
    <tr>
      <td><font color=#FFFF00 face="Tahoma" style="font-size: 8pt"><strong>Dark
		Angel</strong></font></td>
      <td><div align="right">
		<font face="Tahoma" style="font-size: 8pt" color="#FFFF00"><em><strong>
		Powerlevel Required</strong></em></font></div></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		True Angel Form </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">30000000</font></td>
    </tr>
    <tr>

    </font> </p>
<div align="center">
  </table>
	<p>&nbsp;</p>
  <table border="2" cellpadding="3">
    <tr>
      <td><strong><font face="Tahoma" style="font-size: 8pt" color="#FFFF00">
		Saibaman</font></strong></td>
      <td><div align="right">
		<font face="Tahoma" style="font-size: 8pt" color="#FFFF00"><em><strong>
		Powerlevel Required</strong></em></font></div></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Second Form </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">5,000,000 and
		Level 3000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Third Form</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">15,000,000
		and level 5000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Fourth Form</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">25,000,000</font></td>
    </tr>
      </table>
	<p>&nbsp;</p>
  <table border="2" cellpadding="3">
    <tr>
      <td><font color=#FFFF00 face="Tahoma" style="font-size: 8pt"><strong>
		Bojack</strong></font></td>
      <td><div align="right">
		<font face="Tahoma" style="font-size: 8pt" color="#FFFF00"><em><strong>
		Powerlevel Required</strong></em></font></div></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Final Form </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">10000000</font></td>
    </tr>
    <tr>

      </font> </p>
<div align="center">
  </table>
	<p>&nbsp;</p>
  <table border="2" cellpadding="3">
    <tr>
      <td><font color=#FFFF00 face="Tahoma" style="font-size: 8pt"><strong>
		Legendary Saiyan</strong></font></td>
      <td><div align="right">
		<font face="Tahoma" style="font-size: 8pt" color="#FFFF00"><em><strong>
		Powerlevel Required</strong></em></font></div></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Enraged Form</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">350,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Second Enraged Form</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">1,500,000</font></td>
    </tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Third Enraged Form</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">4,900,000</font></td>
    </tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Super Saiyan</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">5,000,000</font></td>
    </tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Legendary Super saiyan</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">10,000,000</font></td>
    </tr>
  </table>
	<p>&nbsp;</div>

  </font> </p>
<div align="center">
  <table border="2" cellpadding="3">
    <tr>
      <td><font color=#FFFF00 face="Tahoma" style="font-size: 8pt"><strong>Kai</strong></font></td>
      <td><div align="right">
		<font face="Tahoma" style="font-size: 8pt" color="#FFFF00"><em><strong>
		Powerlevel Required</strong></em></font></div></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		King Kai </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">85,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Supreme Kai</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">250,000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Elder Kai</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">500,000</font></td>
    </tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Grand Kai</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">1,500,000</font></td>
    </tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Ultimate Kai</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">5,000,000</font></td>
    </tr>
  </table>
	<p>&nbsp;</p>
  <table border="2" cellpadding="3">
    <tr>
      <td><strong><font face="Tahoma" style="font-size: 8pt" color="#FFFF00">Bio
		Warrior</font></strong></td>
      <td><div align="right">
		<font face="Tahoma" style="font-size: 8pt" color="#FFFF00"><em><strong>
		Powerlevel Required</strong></em></font></div></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Second Form </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">5,000,000 and
		Level 3000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Third Form</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">15,000,000
		and level 5000</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>
		Fourth Form</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">25,000,000</font></td>
    </tr>
      </table>
</div>
"}
	Techniques = {"
	[css]
	<html>
	<div align="right"><a href = '?Back'>Back</A></div>

<head>
<meta http-equiv="Content-Type"
content="text/html; charset=iso-8859-1">
<meta name="GENERATOR" content="Microsoft FrontPage 6.0">
<title>Untitled Normal Page</title>
</head>

<body bgcolor="#000000" text="#FFFFFF">
<p align="center"><strong><em style="font-style: normal">
<font face="Tahoma" size="4" color="#00FF00">Techniques Chart</font><font size="2" face="Tahoma"><br>
  </font></em></strong></p>
<em>
<p><font size="2">&nbsp;</font></p>
<div align="center">
  <table border="2" cellpadding="3">
    <tr>
      <td width="135"><font color="#FFFF00" face="Tahoma" size="2"><strong>
		Nameks</strong></font></td>
      <td width="167"><strong><font face="Tahoma" color="#FFFF00" size="2">
		Requirements</font></strong></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Special Beam
		Cannon</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 500</font></td>
    </tr>
    <tr>
      <td height="24"><strong><font face="Tahoma" color="#6699FF" size="2">Hell
		Zone Grenade</font></strong></td>
      <td align="right" height="24"><font face="Tahoma" size="2">Level 850</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Light Grenade</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 350</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Invert</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 1000</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Hyper Tornado</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 950</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Regenerate</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Starting Technique</font></td>
    </tr>
    </table>
  <p>&nbsp;</p>
  <table border="2" cellpadding="3">
    <tr>
      <td width="135"><font color="#FFFF00" face="Tahoma" size="2"><strong>
		Dark Namek</strong></font></td>
      <td width="167"><strong><font face="Tahoma" color="#FFFF00" size="2">
		Requirements</font></strong></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Special Beam
		Cannon</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 500</font></td>
    </tr>
    <tr>
      <td height="24"><strong><font face="Tahoma" color="#6699FF" size="2">Hell
		Zone Grenade</font></strong></td>
      <td align="right" height="24"><font face="Tahoma" size="2">Level 850</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Light Grenade</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 350</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Invert</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 1000</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Regenerate</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Starting Technique</font></td>
    </tr>
	<tr>
      <td><strong><font face="Tahoma" size="2" color="#6699FF">Stone Spit</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 100</font></td>
    </tr>
	<tr>
      <td><strong><font face="Tahoma" size="2" color="#6699FF">Mouth Blast</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 500</font></td>
    </tr>
	<tr>
      <td><strong><font face="Tahoma" size="2" color="#6699FF">Revenge Ball</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 850</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" size="2" color="#6699FF">Hell Flash</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 500</font></td>
    </tr>
    </table>
  <font size="2">
  <br>
	<br>
  <br>
  </font>
  <table border="2" cellpadding="3">
    <tr>
      <td width="58" align="left"><font color="#FFFF00" face="Tahoma" size="2"><strong>
		Majins</strong></font></td>
      <td width="167" align="left"><em style="font-style: normal"><strong>
		<font face="Tahoma" color="#FFFF00" size="2">Requirements</font></strong></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Genocide</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 850</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Invert</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 1000</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Vanishing Ball</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 2000 </font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Fat Wrap</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Starting Technique</font></td>
    </tr>
    </table>
  <p>&nbsp;</p>
  <table border="2" cellpadding="3">
    <tr>
      <td width="58" align="left"><strong>
		<font face="Tahoma" size="2" color="#FFFF00">Kai</font></strong></td>
      <td width="167" align="left"><em style="font-style: normal"><strong>
		<font face="Tahoma" color="#FFFF00" size="2">Requirements</font></strong></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" size="2" color="#6699FF">Wolf Fang Fist</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 850</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" size="2" color="#6699FF">Big Bang
		Kamehameha</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 4500</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" size="2" color="#6699FF">Crusher Ball</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 850</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" size="2" color="#6699FF">Rapid Ki Blast</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 250</font></td>
    </tr>
	<tr>
      <td><strong><font face="Tahoma" size="2" color="#6699FF">Galactic Donut</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 100</font></td>
    </tr>
	<tr>
      <td><strong><font face="Tahoma" size="2" color="#6699FF">Hyper Tornado</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 950</font></td>
    </tr>
    </table>
  <p>&nbsp;</p>
  <table border="2" cellpadding="3">
    <tr>
      <td width="58" align="left"><strong>
		<font face="Tahoma" size="2" color="#FFFF00">Saibaman</font></strong></td>
      <td width="167" align="left"><em style="font-style: normal"><strong>
		<font face="Tahoma" color="#FFFF00" size="2">Requirements</font></strong></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" size="2" color="#6699FF">Trap Ball</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 100</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Invert</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 1000</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" size="2" color="#6699FF">Crusher Ball</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 850 </font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" size="2" color="#6699FF">Rapid Ki Blast</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 250</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" size="2" color="#6699FF">Galactic Donut</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 100</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" size="2" color="#6699FF">Revenge Ball</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 850</font></td>
    </tr>
	<tr>
      <td><strong><font face="Tahoma" size="2" color="#6699FF">Hell Flash</font></strong></td>
      <td align="right"><font face="Tahoma" size="2">Level 500</font></td>
    </tr>
    </table>
  <font size="2">
  <br>
  </font><font face="Tahoma"><font size="2">
  <br>
  </font>

  </font> <font face="Tahoma" style="font-size: 8pt">
  <table border="2" cellpadding="3">
    <tr>
      <td><font color="#FFFF00" face="Tahoma" size="2"><strong>Half Saiyans</strong></font></td>
      <td><em style="font-style: normal"><strong>
		<font face="Tahoma" color="#FFFF00" size="2">Requirements</font></strong></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Hyper Tornado</font></strong></td>
      <td align="right"><font size="2">Level 950</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Fusion</font></strong></td>
      <td align="right"><font size="2">Level 600</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Rapid Ki Blast</font></strong></td>
      <td align="right"><font size="2">Level 250</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Galactic Donut</font></strong></td>
      <td align="right"><font size="2">Level 100</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Masenko</font></strong></td>
      <td align="right"><font size="2">Level 500</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Super Kamehameha</font></strong></td>
      <td align="right"><font size="2">Level 950</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Super Ghost Kamikaze Attack</font></strong></td>
      <td align="right"><font size="2">Level 1000</font></td>
    </tr>
    </table>
  <p>&nbsp;</p>

  </font>
  <font face="Tahoma" size="2"><br>
  </font>
  <font face="Tahoma" style="font-size: 8pt">
  <table border="2" cellpadding="3">
    <tr>
      <td><font color="#FFFF00" face="Tahoma" size="2"><strong>Saiyans</strong></font></td>
      <td><em style="font-style: normal"><strong>
		<font face="Tahoma" color="#FFFF00" size="2">Requirements</font></strong></td>
    </tr>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">x100 Kamehameha</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 1000</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">x1000 Kamehameha</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 2000</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Big Bang Kamehameha</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 4500</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Final Flash</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 500</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Fake Moon</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 15</font></td>
    <tr>
      <td><strong><font color="#6699FF" size="2">x10 Kamehameha</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 500</font></td>
    <tr>
      <td><strong><font color="#6699FF" size="2">Fusion</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 600</font></td>
    <tr>
      <td><strong><font color="#6699FF" size="2">Rapid Ki Blast</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 250</font></td>
    <tr>
      <td><strong><font color="#6699FF" size="2">Galactic Donut</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 100</font></td>
    <tr>
      <td><strong><font color="#6699FF" size="2">Hyper Tornado</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 950</font></td>
    </table>
</div>
<p>&nbsp;</p>
<p>&nbsp;</p>
<div align="center">
  <table border="2" cellpadding="3">
    <tr>
      <td><font color="#FFFF00" face="Tahoma" size="2"><strong>Humans</strong></font></td>
      <td><em style="font-style: normal"><strong>
		<font face="Tahoma" color="#FFFF00" size="2">Requirements</font></strong></td>
    </tr>
    <tr>
      <td><strong><font size="2" color="#6699FF">Wolf Fang Fist</font></strong><font color="#6699FF" face="Tahoma"><strong><font size="2">
		</font>
        </strong></font></td>
      <td align="right"><font size="2" color="#00FF99">Level 850</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Big Bang Kamehameha</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 4500</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Rapid Ki Blast</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 250</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Galactic Donut</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 100</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Dodon Ray</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 850</font></td>
    <tr>
      <td><strong><font color="#6699FF" size="2">Hyper Tornado</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 950</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Distructo Disk</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Starting Technique</font></td>
    </tr>
    </tr>
    </tr>

  </table>
  <p>&nbsp;</p>

  </font> <font face="Tahoma" size="2">
  <br>

  </font> <font face="Tahoma" style="font-size: 8pt">
  <table border="2" cellpadding="3">
    <tr>
      <td width="129"><font color="#FFFF00" face="Tahoma" size="2"><strong>
		Changlings</strong></font></td>
      <td width="145"><em style="font-style: normal"><strong>
		<font face="Tahoma" color="#FFFF00" size="2">Requirements</font></strong></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Death Beam</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 500</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Kienzan Disk</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 350</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Hyper Tornado</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 950</font></td>
    </tr>

  </table>
  <p>&nbsp;</p>
  <table border="2" cellpadding="3">
    <tr>
      <td width="129"><strong><font color="#FFFF00" size="2">Bio Warrior</font></strong></td>
      <td width="145"><em style="font-style: normal"><strong>
		<font face="Tahoma" color="#FFFF00" size="2">Requirements</font></strong></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Regenerate</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Starting Technique</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Special Beam Cannon</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 500</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Hell Flash</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 500</font></td>
    </tr>
	<tr>
      <td><strong><font color="#6699FF" size="2">Invert</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 1000</font></td>
    </tr>
	<tr>
      <td><strong><font color="#6699FF" size="2">SS Deadly Bomb</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 2000</font></td>
    </tr>
	<tr>
      <td><strong><font color="#6699FF" size="2">Rocket Fist</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 500</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Big Bang Kamehameha</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 4500</font></td>
    </tr>

  </table>
	<p>&nbsp;</p>
	<font face="Tahoma" size="2">
  <br>

  </font>
  <table border="2" cellpadding="3">
    <tr>
      <td width="183"><font color="#FFFF00" face="Tahoma" size="2"><strong>Bio
		Android </strong></font></td>
      <td width="174"><em style="font-style: normal"><strong>
		<font face="Tahoma" color="#FFFF00" size="2">Requirements</font></strong></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Invert</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 1000</font></td>
    </tr>
	<tr>
      <td><strong><font color="#6699FF" size="2">Hyper Tornado</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 950</font></td>
    </tr>
	<tr>
      <td><strong><font color="#6699FF" size="2">Special Beam Cannon</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 500</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Absorb</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Starting Technique</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Regenerate</font></strong></td>
      <td align="right"><em style="font-style: normal">
		<font face="Tahoma" size="2" color="#00FF99">Starting Technique</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Distructo Disk</font></strong></td>
      <td align="right"><em style="font-style: normal">
		<font face="Tahoma" size="2" color="#00FF99">Starting Technique</font></td>
    </tr>
    </table>
</div>
<p> &nbsp;</p>
<p> &nbsp;</p>
<div align="center">
  <table border="2" cellpadding="3">
    <tr>
      <td><font color="#FFFF00" face="Tahoma" size="2"><strong>Tuffle</strong></font></td>
      <td><em style="font-style: normal"><strong>
		<font face="Tahoma" color="#FFFF00" size="2">Requirements</font></strong></td>
    </tr>
    <tr>
      <td><font color="#6699FF" face="Tahoma" size="2"><strong>Invert</strong></font></td>
      <td align="right"><font size="2" color="#00FF99">Level 1000</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Hyper Tornado</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 950</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Ultimate Revenge Ball</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 850</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Final Flash</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 500</font></td>
    </tr>
    <tr>
    <td><strong><font color="#6699FF" size="2">Revenge Ball</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 850</font></td>
    </tr>
    <td><strong><font color="#6699FF" size="2">Infect</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Starting Technique</font></td>
    </tr>
  </table>
</div>
<p> &nbsp;</p>
<p> &nbsp;</p>
  </p>
<div align="center">
  <table border="2" cellpadding="3" width="277">
    <tr>
      <td><font color=#FFFF00 face="Tahoma" size="2"><strong>Demon</strong></font></td>
      <td><em style="font-style: normal"><strong>
		<font face="Tahoma" color="#FFFF00" size="2">Requirements</font></strong></td>
    </tr>
    </tr>
    <tr>
      <td height="23"><strong><font color="#6699FF" size="2">Stone Spit</font></strong></td>
      <td align="right" height="23"><font size="2" color="#00FF99">Level 100</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Mouth Blast</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 500</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Demon Ki Blast</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Starting Technique</font></td>
    </tr>
    </tr>
    </tr>
    </tr>
      </table>
	<p>&nbsp;</div>

<font face="Tahoma" size="2">

<br>

  </font> <div align="center">
  <table border="2" cellpadding="3">
    <tr>
      <td><font color="#FFFF00" face="Tahoma" size="2"><strong>Android</strong></font></td>
      <td><em style="font-style: normal"><strong>
		<font face="Tahoma" color="#FFFF00" size="2">Requirements</font></strong></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Hell Flash</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 500</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Invert</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 1000</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Hyper Tornado</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 950</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">SS Deadly Bomb</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 2000</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Rocket Fist</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 500</font></td>
    </tr>
    <tr>
      <td><strong><font color="#6699FF" size="2">Big Bang Kamehameha</font></strong></td>
      <td align="right"><font size="2" color="#00FF99">Level 4500</font></td>
    </tr>
    </table>
	<p>&nbsp;</div>
  </body>
</html>

  </font> </p>
<div align="center">
  <table border="2" cellpadding="3">
    <tr>
      <td><font color=#FFFF00 face="Tahoma" size="2"><strong>Unknown</strong></font></td>
      <td><em style="font-style: normal"><strong>
		<font face="Tahoma" color="#FFFF00" size="2">Requirements</font></strong></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Invert</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 1000</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Hyper Tornado</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 950</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Rocket Fist</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 500</font></td>
    </tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Trap Ball</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 100</font></td>
    </tr>
  </table>
	<p>&nbsp;</div>

  <font size="2">

  </font> </font> </p>
<div align="center">
  <table border="2" cellpadding="3">
    <tr>
      <td><font color=#FFFF00 face="Tahoma" size="2"><strong>Dark Angel</strong></font></td>
      <td><em style="font-style: normal"><strong>
		<font face="Tahoma" color="#FFFF00" size="2">Requirements</font></strong></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Hyper Tornado</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 950</font></td>
    </tr>
    <tr>

    </font> </p>
	<font size="2">
<div align="center">
  	</font>
	</table>
	<p>&nbsp;</p>
  <table border="2" cellpadding="3">
    <tr>
      <td><font color=#FFFF00 face="Tahoma" size="2"><strong>Bojack</strong></font></td>
      <td><em style="font-style: normal"><strong>
		<font face="Tahoma" color="#FFFF00" size="2">Requirements</font></strong></td>
    </tr>
    <tr>
      <td><font color="#6699FF" face="Tahoma" size="2"><strong>Hyper Tornado </strong></font></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 950</font></td>
    </tr>
    <tr>
      <td><font color="#6699FF" face="Tahoma" size="2"><strong>Wolf Fang Fist </strong></font></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 850</font></td>
    </tr>
    <tr>

      </font> </p>
		<font size="2">
<div align="center">
  	</font>
	</table>
	<p>&nbsp;</p>
  <table border="2" cellpadding="3">
    <tr>
      <td><font color=#FFFF00 face="Tahoma" size="2"><strong>Legendary Saiyan</strong></font></td>
      <td><em style="font-style: normal"><strong>
		<font face="Tahoma" color="#FFFF00" size="2">Requirements</font></strong></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Big Bang
		Kamehameha</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 4500</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Crusher Ball</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 850</font></td>
    </tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Rapid Ki Blast</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 250</font></td>
    </tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Galactic Donut</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 100</font></td>
    </tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Hyper Tornado</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 950</font></td>
    </tr>
  	<tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">x100 Kamehameha</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 1000</font></td>
    </tr>
	<tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">x1000 Kamehameha</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 2000</font></td>
    </tr>
	<tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Wolf Fang Fist</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 850</font></td>
    </tr>
  </table>
	<p>&nbsp;</p>
  <table border="2" cellpadding="3">
    <tr>
      <td><strong><font face="Tahoma" color="#FFFF00" size="2">Techniques for
		All Races:</font></strong></td>
      <td><em style="font-style: normal"><strong>
		<font face="Tahoma" color="#FFFF00" size="2">Requirements</font></strong></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Sense</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 5</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Bukujutsu</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 10</font></td>
    </tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Enrage</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 15</font></td>
    </tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Aura</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 10</font></td>
    </tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Powerdown</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 25</font></td>
    </tr>
  	<tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">powerup</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 25</font></td>
    </tr>
	<tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Split Form</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 500</font></td>
    </tr>
	<tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Kill Split</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level 500</font></td>
    </tr>
	<tr>
      <td><strong><font face="Tahoma" size="2" color="#6699FF">Combo</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Level ????</font></td>
    </tr>
  </table>
	<p>&nbsp;</p>
  <table border="2" cellpadding="3">
    <tr>
      <td><strong><font face="Tahoma" color="#FFFF00" size="2">NPC Techniqyes:</font></strong></td>
      <td><em style="font-style: normal"><strong>
		<font face="Tahoma" color="#FFFF00" size="2">Requirements</font></strong></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Tapion</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Solar Flare</font></td>
    </tr>
    <tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Trunks</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Burning
		Attack</font></td>
    </tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Vegeta</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Bing Bang
		Attack</font></td>
    </tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Gero</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Instant
		Transmission</font></td>
    </tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Gero</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Ki Absorb</font></td>
    </tr>
  	<tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Gero</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Scan</font></td>
    </tr>
	<tr>
      <td height="23"><strong><font face="Tahoma" color="#6699FF" size="2">
		Master Roshi</font></strong></td>
      <td align="right" height="23">
		<font face="Tahoma" size="2" color="#00FF99">Kamehameha</font></td>
    </tr>
	<tr>
      <td><strong><font face="Tahoma" color="#6699FF" size="2">Saiyaman</font></strong></td>
      <td align="right"><font face="Tahoma" size="2" color="#00FF99">Continuous
		Kamehameha</font></td>
    </tr>
	<tr>
      <td><b><font size="2" color="#6699FF">Tien</font></b></td>
      <td align="right"><font size="2" color="#00FF99">Kia</font></td>
    </tr>
	<tr>
      <td><b><font size="2" color="#6699FF">Turles</font></b></td>
      <td align="right"><font size="2" color="#00FF99">Blast Wave</font></td>
    </tr>
	<tr>
      <td><b><font size="2" color="#6699FF">Piccolo</font></b></td>
      <td align="right"><font size="2" color="#00FF99">Zanzoken</font></td>
    </tr>
	<tr>
      <td><b><font size="2" color="#6699FF">Goz</font></b></td>
      <td align="right"><font size="2" color="#00FF99">Death Ball</font></td>
    </tr>
	<tr>
      <td><b><font size="2" color="#6699FF">Yardrat Goku</font></b></td>
      <td align="right"><font size="2" color="#00FF99">Instant Transmission</font></td>
    </tr>
	<tr>
      <td><b><font size="2" color="#6699FF">King Kai</font></b></td>
      <td align="right"><font size="2" color="#00FF99">Kaioken</font></td>
    </tr>
	<tr>
      <td><b><font size="2" color="#6699FF">King Kai</font></b></td>
      <td align="right"><font size="2" color="#00FF99">Spirit Bomb</font></td>
    </tr>
	<tr>
      <td><b><font size="2" color="#6699FF">King Vegeta</font></b></td>
      <td align="right"><font size="2" color="#00FF99">Galick Gun</font></td>
    </tr>
	<tr>
      <td><b><font size="2" color="#6699FF">Past Gohan</font></b></td>
      <td align="right"><font size="2" color="#00FF99">Dark Thorn</font></td>
    </tr>
	<tr>
      <td><b><font size="2" color="#6699FF">Super Vegito</font></b></td>
      <td align="right"><font size="2" color="#00FF99">Instant Kamehameha</font></td>
    </tr>
	<tr>
      <td><b><font size="2" color="#6699FF">Dende</font></b></td>
      <td align="right"><font size="2" color="#00FF99">Super Rapid Ki Blast</font></td>
    </tr>
	<tr>
      <td><b><font size="2" color="#6699FF">Yamcha</font></b></td>
      <td align="right"><font size="2" color="#00FF99">Spirit Ball</font></td>
    </tr>
	<tr>
      <td><font size="2" color="#6699FF"><b>Krillin</b></font></td>
      <td align="right"><font size="2" color="#00FF99">Static Shot</font></td>
    </tr>
	<tr>
      <td><font size="2" color="#6699FF"><b>Babidi</b></font></td>
      <td align="right"><font size="2" color="#00FF99">Black Hell Fire</font></td>
    </tr>
	<tr>
      <td><font size="2" color="#6699FF"><b>Goten</b></font></td>
      <td align="right"><font size="2" color="#00FF99">Ki Catalyst</font></td>
    </tr>
	<tr>
      <td><font size="2" color="#6699FF"><b>Supreme Kai</b></font></td>
      <td align="right"><font size="2" color="#00FF99">Power Ball</font></td>
    </tr>
	<tr>
      <td><font size="2" color="#6699FF"><b>Guru</b></font></td>
      <td align="right"><font size="2" color="#00FF99">Power Transfer</font></td>
    </tr>
	<tr>
      <td><font size="2" color="#6699FF"><b>?????</b></font></td>
      <td align="right"><font size="2" color="#00FF99">Dimension Shatter</font></td>
    </tr>
  </table>
	<p><font size="4" color="#00FF00">There are Other Techniques not listed here
	for various reasons.</font></p>
	<p>&nbsp;</p>
	<p>&nbsp;</div> "}








mob/proc/Multi_File()
	src << browse({"

<html>

<head>
<meta http-equiv="Content-Type"
content="text/html; charset=iso-8859-1">
<meta name="GENERATOR" content="Microsoft FrontPage 5.0">
<title>Untitled Normal Page</title>
</head>

<body bgcolor="#000000" text="#FFFFFF">
<p align="center"><strong><em style="font-style: normal"> <font size="4" face="Tahoma">Transformation
  Multipliers</font></em><font face="Tahoma" style="font-size: 8pt"><em><br>
  </font></strong></p>
<p align="center">&nbsp;</p>
<div align="center">
  <table border="2" cellpadding="3">
    <tr>
      <td width="135"><font color="#008000" face="Tahoma" style="font-size: 8pt"><strong>Nameks</strong></font></td>
      <td width="167"><div align="right"><font face="Tahoma" style="font-size: 8pt"><em><strong>Multiplier
          </strong></em></font></div></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Super
        Namek</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 2.5 KI: 2.5 STR: 2.5 DEF: 2.5
        </font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Ascended
        Super Namek</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 3 KI: 4 STR: 4 DEF: 4
         </font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Super
        Namek 2</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 7 KI: 7 STR: 5 DEF: 7
         </font></td>
    </tr>
  </table>
<br>
  <table border="2" cellpadding="3">
    <tr>
      <td width="58"><font color="#FF80FF" face="Tahoma" style="font-size: 8pt"><strong>Majins</strong></font></td>
      <td width="167"><div align="right"><font face="Tahoma" style="font-size: 8pt"><em><strong>Multiplier
          </strong></em></font></div></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Thin
        Majin</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 2.5 KI: 2.5 STR: 2.5 DEF: 2.5
       </font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Super
        </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 4 KI: 3 STR: 4 DEF: 4
        </font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Super
        Majin 2</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 7 KI: 7 STR: 5 DEF: 7
         </font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Kid
        Majin</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 6.5 KI: 7 STR: 5 DEF: 6.5
        </font></td>
    </tr>
  </table>
<br>
  </font>
  <table border="2" cellpadding="3">
    <tr>
      <td><font color="#FFFF00" face="Tahoma" style="font-size: 8pt"><strong>Half
        Saiyans</strong></font></td>
      <td><font face="Tahoma" style="font-size: 8pt"><em><strong>Multiplier</strong></em></font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Super
        Saiyan</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 10 KI: 8 STR: 9 DEF: 8</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Ultra
        Super Saiyan</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 18 KI: 13 STR: 14 DEF: 15</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Super
        Saiyan 2</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 23 KI: 18 STR: 19 DEF: 20</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Super
        Saiyan 2(Fully Ascended)</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 28 KI: 23 STR: 24 DEF: 25</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Mystic
        </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 33 KI: 28 STR: 29 DEF: 30</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Super
        Saiyan 3</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 35 KI: 33 STR: 33 DEF: 34</font></td>
    </tr>
  </table>
  <br>
  <font face="Tahoma" style="font-size: 8pt"><br>
  </font>
  <table border="2" cellpadding="3">
    <tr>
      <td><font color="#FFFF00" face="Tahoma" style="font-size: 8pt"><strong>Saiyans</strong></font></td>
      <td><font face="Tahoma" style="font-size: 8pt"><em><strong>Multiplier</strong></em></font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Super
        Saiyan</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 13 KI: 8 STR: 10 DEF: 9</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Ultra
        Super Saiyan</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 18 KI: 13 STR: 15 DEF: 14</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Super
        Saiyan 2</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 23 KI: 18 STR: 20 DEF: 19</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Super
        Saiyan 3</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 28 KI: 23 STR: 25 DEF: 24</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Super
        Saiyan 4</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 33 KI: 28 STR: 30 DEF: 29</font></td>
    </tr>
  </table>
</div>
<br>
<div align="center">
  <table border="2" cellpadding="3">
    <tr>
      <td><font color="#FF0000" face="Tahoma" style="font-size: 8pt"><strong>Humans</strong></font></td>
      <td><font face="Tahoma" style="font-size: 8pt"><em><strong>Multiplier</strong></em></font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Focus
        </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 12 KI: 8 STR: 10 DEF: 10</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>High
        Tension</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 17 KI: 13 STR: 15 DEF: 15</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Advanced
        Focus</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 22 KI: 18 STR: 20 DEF: 20</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Super
        Human</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 27 KI: 23 STR: 25 DEF: 25</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Super
        Human 2</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 32 KI: 28 STR: 30 DEF: 30</font></td>
    </tr>


  </table>
  <br>
</div>
<div align="center">
  <table border="2" cellpadding="3">
    <tr>
      <td width="129"><font color="#0000FF" face="Tahoma" style="font-size: 8pt"><strong>Changlings</strong></font></td>
      <td width="145"><div align="right"><font face="Tahoma" style="font-size: 8pt"><em><strong>Multiplier
          </strong></em></font></div></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Form
        2</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 13 KI: 10 STR: 9 DEF: 8</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Form
        3</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 18 KI: 15 STR: 14 DEF: 13</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Form
        4</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 23 KI: 20 STR: 19 DEF: 18</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Form
        4 (100% Power) </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 28 KI: 25 STR: 24 DEF: 23</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Form
        5 </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 33 KI: 30 STR: 29 DEF: 28</font></td>
    </tr>

  </table>
</div>
<br>
<div align="center">
  <table border="2" cellpadding="3">
    <tr>
      <td width="183"><font color="#33CC66" face="Tahoma" style="font-size: 8pt"><strong>Bio
        Android </strong></font></td>
      <td width="174"><div align="right"><font face="Tahoma" style="font-size: 8pt"><em><strong>Multiplier
          </strong></em></font></div></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Imperfect
        Form </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 2.5 KI: 2.5 STR: 2.5 DEF: 2.5
        </font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Perfect
        Form </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 4 KI: 2 STR: 4 DEF: 3
       </font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Perfect
        Form (Power Weighted)</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 7 KI: 10 STR: 7 DEF: 7
        </font></td>
    </tr>
  </table>
</div>
<br>
<div align="center">
  <table border="2" cellpadding="3">
    <tr>
      <td><font color="#00FFFF" face="Tahoma" style="font-size: 8pt"><strong>Tuffle</strong></font></td>
      <td><div align="right"><font face="Tahoma" style="font-size: 8pt"><em><strong>Multiplier
          </strong></em></font></div></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Infected
        Tuffle </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 2.5 KI: 2.5 STR: 2.5 DEF: 2.5</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Infected
        Tuffle 2</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 3 KI: 2 STR: 4 DEF: 4</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Super
        Tuffle</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 7 KI: 10 STR: 7 DEF: 7 </font></td>
    </tr>
  </table>
</div>
  </font>
<br><div align="center">
  <table border="2" cellpadding="3">
    <tr>
      <td><font color=maroon face="Tahoma" style="font-size: 8pt"><strong>Demon</strong></font></td>
      <td><div align="right"><font face="Tahoma" style="font-size: 8pt"><em><strong>Multiplier
          </strong></em></font></div></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Demonic
        Will </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 12 KI: 10 STR: 12 DEF: 8</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Demon
        Ascension</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 17 KI: 15 STR: 17 DEF: 13</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Pure
        Evil</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 27 KI: 25 STR: 27 DEF: 24</font></td>
    </tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Full
        Power</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 32 KI: 30 STR: 31 DEF: 28</font></td>
    </tr>
  </table>
</div>

<br><div align="center">
  <table border="2" cellpadding="3">
    <tr>
      <td><font color="#3399cc" face="Tahoma" style="font-size: 8pt"><strong>Android</strong></font></td>
      <td><div align="right"><font face="Tahoma" style="font-size: 8pt"><em><strong>Multiplier
          </strong></em></font></div></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Super
        Android </strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 7.5 KI: 8.5 STR: 8.5 DEF: 8.5</font></td>
    </tr>
    <tr>
      <td><font color="#FF8000" face="Tahoma" style="font-size: 8pt"><strong>Ultimate
        Android</strong></font></td>
      <td align="right"><font face="Tahoma" style="font-size: 8pt">PL: 6 KI: 8 STR: 8 DEF: 6</font></td>
    </tr>
  </table>
</div>
  </body>
</html>
	"})





mob/proc/ECs_File()

	src << browse ({"
<b><font color = red><body bgcolor=black>
<font color="#FFFFFF" size="-1" face="Arial, Helvetica, sans-serif"><big><font color="#FF0000">Energy Codes
</font></big><br><br><b>
**************~Earth NPCs~***************<br>
Banker: 5432211<br>
Barber: 5432233<br>
Broker: 9384736<br>
Bulma: 5534561<br>
Dende: 6574567<br>
Dr Briefs: 1242351<br>
Goku: 2290876<br>
Korin: 5564321<br>
Krillin: 5321659<br>
Master Roshi: 9987654<br>
Mr Fix: 2634523<br>
Shop Keeper (Clothing): 5445677<br>
Shop Keeper (Weights): 4456744<br>
Shop Keeper (Misc): 8879554<br>
Tien: 8876976<br>
Trunks- 7234561<br>
Vegeta- 7227361<br>
Videl: 2245332<br>
Yamcha: 1356437<br>
************~Planet Namek NPCs~************<br>
Frieza: 9980776<br>
Guru: 6678554<br>
Piccolo: 2254343<br>
************~Other World NPCs~************<br>
Dabura: 2234155<br>
King Kai: 2215368<br>
Supreme Kai: 3317954<br>
King Kai's Gym: 9087651<br></font>
<br>

"})
