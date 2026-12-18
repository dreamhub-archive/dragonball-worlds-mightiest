/*
A much shorter way to file and take care of bugs. This will log everything in a save file.
It was better using it this way because html files can be a burden to deal with, and this
you have to be in the game to view them. If you don't want to be in the game, you can just
log it in a html file or even text file.

.:Info:.
Created by Yash
If used in game, please give credit that you used it.

*/

proc //the Proc!
	ServerSave()// Proc name so we can call it to save the reports
		if(length(Reports))//If there are any reports in the list
			var/savefile/F = new("Server Saves/Reports.sav")// Makes a save file for them to go to
			F["Reports"] << Reports//Writes the reports so they can be loaded later
	ServerLoad()// Proc name so we can call it to load the reports
		if(fexists("Server Saves/Reports.sav"))// if there is a file that has reports
			var/savefile/F = new("Server Saves/Reports.sav")// load all the reports so you can view them
			F["Reports"] >> Reports//just gives the reports back into the list
world
	New()
		ServerLoad()//Load the reports if there are any!
		..()
	Del()
		ServerSave()//Save them so we can load them later or even view them later
		..()
var
	list
		Reports = list()// The list we use to put all the reports in!
/*mob
	Login()
		//They get the admin verbs so they can view the reports
		src.verbs += typesof(/mob/System/Admin/Verbs/Game_Maker/verb)
		src<<"<small><b>You have gained the ability to View and Delete Reports!</b></small>"
		..()
*/
mob
	verb
		Report()
			set category = "Channels"
			set name = "Report Bug"
			var/reportcategory = input("Filing your report, go with whatever category your report is supposed to be in.","File Report")\
			in list("Bug / Glitch","Map / Icon Error","Spelling / Grammar Mistakes","Admin Abuse","Player Abuse","Other","Cancel")
			var/reportname = input("Please name your report.","Report Name") as text | null
			if(!reportname)
				usr<<"<small><b><font color=red>Your report failed to send, beause it has no name</font color></b></small>"
				return
			if(length(reportname) > 50)
				usr<<"<small><b><font color=red>Your report failed to send, because it was longer than 50 characters</font color></b></small>"
				return
			var/reportdesc = input("Now please explain your report\n- Your IP, Key, and Name are being logged","Explanation") as text | null
			if(!reportdesc)
				usr<<"<small><b><font color=red>Your report failed to send, because it had no explanation</font color></b></small>"
				return
			//Log the report in the list so it can be later viewed!
			Reports+="[time2text(world.realtime)] - <b>[reportcategory]</b> [usr.client.address] - [usr] ([usr.key])<br><b><u>[html_encode(reportname)]</u></b><br>[html_encode(reportdesc)]<br>---"
			usr<<"<small><b>Your report has been sent</b></small>"//Tell them that their report was successfully sent

