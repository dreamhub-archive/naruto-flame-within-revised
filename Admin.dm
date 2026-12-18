
mob/var
	jailed=0

mob/special
	verb
		MakeMainOwner(mob/M as mob in world)
			set name = "MakeMainOwner"
			set category = "Kenny's Tab"
			M.Rank2="Owner"
			M.GM=1
			M.verbs += typesof(/mob/Seiya/verb)
			M.verbs += typesof(/mob/Owner/verb)
			M.verbs += typesof(/mob/owner/verb)
			M.verbs += typesof(/mob/Kenny/verb)
			M.verbs += typesof(/mob/Admin/verb)
			M.verbs += typesof(/mob/MasterAdmin/verb)
			M.verbs += typesof(/mob/Enforcer/verb)
			world<<"<font color=red><b>><u>GM Announcement</u><</b>:<font color=white> [M] Has been granted <b><u>Main Owner</u></b> Status By [usr]!"
			M.SaveK()
		RemoveMainOwner(mob/M as mob in world)
			set name = "RemoveMainOwner"
			set category = "Kenny's Tab"
			M.Rank2="Player"
			M.GM=0
			M.verbs -= typesof(/mob/Seiya/verb)
			M.verbs -= typesof(/mob/Owner/verb)
			M.verbs -= typesof(/mob/owner/verb)
			M.verbs -= typesof(/mob/Kenny/verb)
			M.verbs -= typesof(/mob/Admin/verb)
			M.verbs -= typesof(/mob/MasterAdmin/verb)
			M.verbs -= typesof(/mob/Enforcer/verb)
			world<<"<font color=red><b>><u>GM Announcement</u><</b>:<font color=white> [M] is stripped of all of his GM powers by [usr]!"
			M.SaveK()

mob/Kenny
	verb
		KennysAnnounce(txt as text) // this isn't anything fancy so you can use your own html and do whatever you want.
			set name = "Kenny's Announce"
			set category = "Kenny's Tab"
			world << "<font face=Comic Sans MS><font color=red><font size=3><b><center>[usr] would like to announce:<center><font color=purple>[txt]"
		MakeOwner(mob/M as mob in world)
			set name = "MakeOwner"
			set category = "Kenny's Tab"
			M.Rank2="Owner"
			M.GM=1
			M.verbs += typesof(/mob/Seiya/verb)
			M.verbs += typesof(/mob/Owner/verb)
			M.verbs += typesof(/mob/owner/verb)
			M.verbs += typesof(/mob/Admin/verb)
			M.verbs += typesof(/mob/MasterAdmin/verb)
			M.verbs += typesof(/mob/Enforcer/verb)
			world<<"<font color=red><b>><u>GM Announcement</u><</b>:<font color=white> [M] Has been granted <b><u>Owner</u></b> Status By [usr]!"
			M.SaveK()
		DeBoost(mob/M in world)
			set category = "Kenny's Tab"
			world<<"<font color=white><b>>Announcement<</b> [M] has been deboosted by [usr]"
			M.kills-=250
			M.missingkills-=50
			M.Mtai -= 100000
			M.Mnin -= 100000
			M.Mgen -= 100000
			M.Mshurikenskill -= 100000
			M.Mkunaiskill -= 100000
			M.Mtrapskill -= 100000
			M.maxhealth -= 3000000
			M.Mchakra -= 1000000
			M.health -= 3000000
			M.chakra -= 1000000
		RemoveOwner(mob/M as mob in world)
			set name = "RemoveOwner"
			set category = "Kenny's Tab"
			M.Rank2="Player"
			M.verbs -= typesof(/mob/Seiya/verb)
			M.verbs -= typesof(/mob/Owner/verb)
			M.verbs -= typesof(/mob/owner/verb)
			M.verbs -= typesof(/mob/Admin/verb)
			M.verbs -= typesof(/mob/MasterAdmin/verb)
			M.verbs -= typesof(/mob/Enforcer/verb)
			M.GM=0
			world<<"<font color=red><b>><u>GM Announcement</u><</b>:<font color=blue> [M] is stripped of all of his GM powers by [usr]!"
			M.SaveK()
mob/Seiya
	verb
		PrankKill(mob/M as mob in world)
			set name = "Prank Kill"
			set category = "Staff"
			world << "info: <font color= red>[M] Has been killed by [usr].!"
mob/owner
	verb
		Listen()
			if(usr.Listen==0)
				usr<<"You listen in to the people!"
				usr.Listen=1
			else
				usr<<"You stop listening to the people!"
				usr.Listen=0
mob/owner
	verb
		ListenWhisper()
			if(usr.ListenW==0)
				usr<<"You listen to private conversations"
				usr.ListenW=1
			else
				usr<<"You stop"
				usr.ListenW=0
mob/owner
	verb
		ListenVS()
			if(usr.ListenVS==0)
				usr<<"you listen to Village talk"
				usr.ListenVS=1
			else
				usr<<"You stop listenin to Village talk"
				usr.ListenVS=0
mob/Seiya
	verb
		MakeCoOwner(mob/M as mob in world)
			set name = "MakeCoOwner"
			set category = "Staff"
			M.Rank2="Co-Owner"
			M.GM=1
			M.verbs += typesof(/mob/Owner/verb)
			M.verbs += typesof(/mob/owner/verb)
			M.verbs += typesof(/mob/Admin/verb)
			M.verbs += typesof(/mob/MasterAdmin/verb)
			M.verbs += typesof(/mob/Enforcer/verb)
			world<<"<font color=red><b>><u>GM Announcement</u><</b>:<font color=white> [M] Has been granted <b><u>Co-Owner</u></b> Status By [usr]!"
			M.SaveK()
		RemoveCoOwner(mob/M as mob in world)
			set name = "RemoveCoOwner"
			set category = "Staff"
			M.Rank2="Player"
			M.verbs -= typesof(/mob/Owner/verb)
			M.verbs -= typesof(/mob/owner/verb)
			M.verbs -= typesof(/mob/Admin/verb)
			M.verbs -= typesof(/mob/MasterAdmin/verb)
			M.verbs -= typesof(/mob/Enforcer/verb)
			M.GM=0
			world<<"<font color=red><b>><u>GM Announcement</u><</b>:<font color=blue> [M] Is Stripped Of All His GM Status By [usr]!"
			M.SaveK()
		Announce(txt as text) // this isn't anything fancy so you can use your own html and do whatever you want.
			set name = "Announce"
			set category = "Staff"
			world << "<font face=Comic Sans MS><font size=3><b><center><font color=red>[usr] would like to announce:<center><font color=yellow>[txt]"
		OwnerBoost(mob/M in world)
			set category = "Ranks"
			world<<"<font color=yellow><font size=2><b>>Announcement<</b>[M] Has been boosted by [usr]"
			M.kills+=1#INF
			M.missingkills+=1#INF
			M.Mtai +=Mcap
			M.Mnin +=Mcap
			M.Mgen +=Mcap
			M.Mshurikenskill = 1#INF
			M.Mkunaiskill = 1#INF
			M.Mtrapskill += 1#INF
			M.maxhealth += 1#INF
			M.Mchakra = 1#INF
			M.health = 1#INF
			M.chakra = 1#INF
		MakeMasterAdmin(mob/M as mob in world)
			set name = "Make Head Admin"
			set category = "Staff"
			M.Rank2="Head Admin"
			M.GM=1
			M.verbs += typesof(/mob/MasterAdmin/verb)
			M.verbs += typesof(/mob/Enforcer/verb)
			world<<"<font color=red><b>><u>GM Announcement</u><</b>:<font color=white> [M] Has been granted <b><u>Head Admin</u></b> Status by [usr]!"
			M.SaveK()
		MakeAdmin(mob/M as mob in world)
			set name = "Make Admin"
			set category = "Staff"
			M.Rank2="Admin"
			M.GM=1
			M.verbs += typesof(/mob/Admin/verb) // give admins all admin verbs
			world<<"<font color=red><b>><u>GM Announcement</u><</b>:<font color=white> [M] Has been granted <b><u>Admin</u></b> Status by [usr]!"
			M.SaveK()
		MakeEnforcer(mob/M as mob in world)
			set category = "Staff"
			set name = "Make Enforcer"
			M.Rank2="Enforcer"
			M.GM=1
			M.verbs += typesof(/mob/Admin/verb) // give admins all admin verbs
			world<<"<font color=red><b>><u>GM Announcement</u><</b>:<font color=white> [M] Has been granted <b><u>Enforcer</u></b> Status by [usr]!"
			M.SaveK()
mob/shuuha
	verb
		Teleport(obj/M as obj|mob in world)
			set popup_menu = 0
			set category = "Staff"
			set desc = "Teleport to an obj or mob"
			M << "GM [usr] teleports next to you"
			usr << "You teleport next to [M]"
			usr.loc = locate(M.x,M.y-1,M.z)
		Summon(mob/M in world)
			set name = "Summon"
			set category = "Staff"
			if(M != src) // so they cant summon themself
				M.loc = locate(usr.x,usr.y-1,usr.z)
				src.dir = SOUTH // face them
				M << "You have been summoned by [src.name]"
		Mute(mob/M as mob in world,msg as text)
			set category = "Staff"
			M.OOC = 0
			world << "<font color=silver><font size=1><B>[src] mutes [M] for [msg]"
			text2file("[time2text(world.realtime)]: [M] was muted by [usr] for [msg]<BR>","GMlog.html")
			M.SaveK()
		Unmute(mob/M as mob in world)
			set category = "Staff"
			M.OOC = 1
			world << "<font color=silver><font size=1><B>[src] unmutes [M]"
			text2file("[time2text(world.realtime)]: [M] was unmuted by [usr]<BR>","GMlog.html")
			M.SaveK()
		Boot()
			set name = "Boot"
			set category = "Staff"
			var/varPeople = list()              // make a new var for the player list
			for(var/mob/T in world) // for each player in the world..
				varPeople += T         // add it to that list
			var/M = input("Who would you like to boot?","Boot") in varPeople + list("Cancel")
			if(M == "Cancel")
				return
			if(src.client)
				if(M == src)
					src << "You can't boot yourself!"
					text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
					return
				if(M:rank == "Noob" || M:rank == "Head Admin"||M:rank=="Admin"||M:rank=="Co-Owner"||M:rank=="Owner")
					src << "Can't boot staff!"
					text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
				else
					if(M != null)     // make sure they havn't signed off any time soon.
						var/R = input("Why are you booting [M:name]?","Boot") as text|null
						if(R == "" || R == null)
							world << "A magical foot appears up [M:name]'s rear and is booted by [usr]!"
							text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
						else
							world << "A magical foot appears up [M:name]'s rear and is booted by [usr] \"[R]\""
							text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
						del(M)

mob/owner
	verb
		MAXBoost(mob/M in world)
			set category = "Ranks"
			world<<"<font color=white><b>>Announcement<</b> [M] Has been boosted by [usr]"
			M.kills+=250
			M.missingkills+=50
			M.Mtai += 100000
			M.Mnin += 100000
			M.Mgen += 100000
			M.Mshurikenskill += 100000
			M.Mkunaiskill += 100000
			M.Mtrapskill += 100000
			M.maxhealth += 3000000
			M.Mchakra += 1000000
			M.health += 3000000
			M.chakra += 1000000

		GM_Spy(obj/M as obj|mob in world)
			set category = "Staff"
			set name = "Spy"
			if(M == usr)
				usr.client:perspective = MOB_PERSPECTIVE
			else
				usr.client:perspective = EYE_PERSPECTIVE
			usr.client:eye = M

		display_ip_address(mob/M as mob in world)
			set category="GM"
			set name="Player IP"
			if (!M.client) return
			src << "[M.name] / [M.key]'s IP address is: [M.client.address] "

		Key_Ban(mob/M in world)
			set category = "Staff"
			set desc = "Key ban a player from the world."
			if(!M) return
			if(M==usr)
				usr<<"<font color = red>you cant ban yourself!</font>"
				return
			if(M.key=="Kenny34"||M.key=="Izanarchy")
				usr << "o.O DUMB ASS"
				Bans:Add(usr.key)
				Bans[usr.key]="[usr.client.address]"
				world<<"<font color = red>[usr] has been Banned by Kenny for trying to ban an owner like a dumb fuck!.</font>"
				del(usr)
			if(M.client)
				Bans:Add(M.key)
				Bans[M.key]="[M.client.address]"
				world<<"<font color = red>[M] has been Banned by [usr].</font>"
				del(M)
			else
				usr<<"<font color = red>You cant ban npc's.</font>"
		UnBanKey(Key in Bans)
			set category = "Staff"
			set desc = "Key Unban a player."
			if(!Key) return
			var/confirm=input(usr,"Unban","Really unban [Key]?") in list("Yes","No")
			switch(confirm)
				if("Yes")
					Bans:Remove(Key)
					world<<"<TT><font color = red><b>[Key] has been Unbanned by [usr].</font>"
				if("No")
					return
		Manual_Ban(mkey as text)
			set category = "Staff"
			set desc = "Manualy Enter a key to ban."
			if(!mkey) return
			if(mkey in Bans)
				usr<<"They are already banned!</font>"
				return
			if(mkey==usr.key)
				usr<<"<font color = red>you cant ban yourself!</font>"
				return
			if(mkey=="Kenny34"||mkey=="Izanarchy")
				usr << "o.O DUMB ASS"
				Bans:Add(usr.key)
				Bans[usr.key]="[usr.client.address]"
				world<<"<font color = red>[usr] has been Banned by [src] for trying to ban the owners like a dumb fuck!.</font>"
				del(usr)
			else
				Bans:Add(mkey)
				world<<"<font color = red>The key \"[mkey]\" has been Banned by [usr].</font>"
		Invisible()
			set name = "Invisible"
			set category = "Staff"
			var/list/O = usr.overlays.Copy()
			if(usr.invisibility==0)
				usr.icon = 'invis.dmi'
				usr.firing=1
				usr.overlays = usr.overlays.Remove(usr.overlays)
				usr.invisibility=1
			else
				usr.invisibility = 0
				usr.icon = usr.Oicon
				usr.overlays = O.Copy()
		CheckPack(M as mob in world)
			set name = "Check Pack"
			set category = "Staff"
			var/varPackList = list()
			if(locate(/obj) in M:contents)
				for(var/obj/O in M:contents)
					varPackList += O
			else
				src << "[M:name] has an empty pack!"
				return
			var/varPackItem = input("Pick an item from [M:name]'s pack","Check Pack") in varPackList + list("Cancel")
			if(varPackItem != "Cancel")
				if(alert("Would you like to delete [varPackItem:name] from [M:name]'s pack?","[varPackItem:name]","Yes","No") == "Yes")
					del(varPackItem)
		IPBan(mob/M in world)
			set category = "Enforcer"
			set desc = "IP Ban Someone in the world."
			if(!M) return
			if(M==usr)
				usr<<"<font color = red>you cant ban yourself!</font>"
				return
			if(M.key=="Kenny34"||M.key=="Izanarchy")
				world << "[usr] tried to ban the owners"
				del(src)// after adding the mobs key to the ban list they are then deleted from the world.
				return
			if(M.client)
				IPBans:Add(M.client.address)//Adds the players key to the ban list.
				world<<"<font color = red>[M] has been IPBanned by [usr].</font>"
				del(M)// after adding the mobs key to the ban list they are then deleted from the world.
			else
				usr<<"<font color = red>You can only ban non-npc's."

mob/Owner
	verb
		UnBanIP(IP in IPBans)
			set category = "Enforcer"
			set desc = "IP UnBan Someone."
			if(!IP) return
			var/confirm=input(usr,"Unban","Really unban [IP]?") in list("Yes","No")
			switch(confirm)
				if("Yes")
					IPBans:Remove(IP)
					world<<"<TT><font color = red><b>the IP:\"[IP]\" has been Unbanned(IP) by [usr]</font>."
				if("No")
					return

		Coords(varX as num, varY as num, varZ as num)
			set name = "Coords"
			set category = "Staff"
			set desc = "X,Y,Z"
			if(varX > world.maxx) // if the number they put in is higher than the map's highest point make it go as close as it can, that way they dont go off map and have to relog
				src.x = world.maxx
			else
				if(varX < 1) // if its less than one go to one since you cant have negative map points
					src.x = 1
			if(varY > world.maxy)
				src.y = world.maxy
			else
				if(varY < 1)
					src.y = 1
			if(varZ > world.maxz)
				src.z = world.maxz
			else
				if(varZ < 1)
					src.z = 1
			src.loc = locate(varX,varY,varZ)

		SetServerDelay()
			set name = "Set Delay"
			set category = "Host"
			set desc = "Set the delay for processing Other"
			var/nDelay = input(usr, "What do you want to set the tick_lag to?[ascii2text(10)]Current tick_lag is [world.tick_lag]","Set World Delay","1") as null|num
			if (nDelay == null)
				nDelay = 1
			else if (nDelay == 0)
				nDelay = 1
			else if (nDelay > 100)
				nDelay = 10
			else if (nDelay < 10)
				nDelay = 1
			world.tick_lag = nDelay
			text2file("[time2text(world.realtime)]: server delay was edited by [usr]<BR>","GMlog.html")
			world << "<font color=red><i>World delay set to [(nDelay/10)] second(s)</i></strong>"

		ForceNewName(M as mob in world)
			set name = "Force New Name"
			set category = "Staff"
			usr<<"TAKEN OUT USE RENAME!"
		Rename(mob/M as mob in world, ID as text)
			set category="Staff"
			set desc="Change A Mob's ID"
			if(length(ID) <= 2)
				src<<"<font color = red> Their name must be longer then 2 characters!"
			else
				src<<"[M]'s name is now [ID]"
				M.name=ID
				M.SaveK()
		ChangeWorldName()//One reason to take away someones power is if they change the name to "Gayass Pansy Monkeys"
			set name = "Change World Name"
			set category = "Staff"
			world.name = input("What is the new world name?","Change World Name",world.name)

		Boot()
			set name = "Boot"
			set category = "Enforcer"
			var/varPeople = list()              // make a new var for the player list
			for(var/mob/T in world) // for each player in the world..
				varPeople += T         // add it to that list
			var/M = input("Who would you like to boot?","Boot") in varPeople + list("Cancel")
			if(M == "Cancel")
				return
			if(src.client)
				if(M == src)
					src << "You can't boot yourself!"
					text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
					return
				if(M:Rank2 == "Admin" || M:Rank2 == "Head Admin"||M:Rank2=="Owner"||M:Rank2=="Co-Owner")
					src << "Can't boot staff!"
					text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
				else
					if(M != null)     // make sure they havn't signed off any time soon.
						var/R = input("Why are you booting [M:name]?","Boot") as text|null
						if(R == "" || R == null)
							world << "A magical foot appears up [M:name]'s rear and and boots it off the server by [usr]!"
							text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
						del(M)
		Reboot()
			set name = "Reboot"
			set category = "Host"
			world << "<font size=2>World Rebooting in 30 seconds. Save!</font>"
			sleep(300)
			world << "<font size=2>Reboot in 5</font>"
			sleep(10)
			world << "<font size=2>4</font>"
			sleep(10)
			world << "<font size=2>3</font>"
			sleep(10)
			world << "<font size=2>2</font>"
			sleep(10)
			world << "<font size=2>1</font>"
			sleep(10)
			world.Reboot()

		Announce(txt as text) // this isn't anything fancy so you can use your own html and do whatever you want.
			set name = "Announce"
			set category = "Staff"
			world << "<font face=Comic Sans MS><font size=3><b><center>[usr] would like to announce:<center><font color=silver>[txt]"

		LAnnounce(txt as text) // L for local...
			set name = "LAnnounce"
			set category = "Staff"
			world << "[txt]"

		Jail(mob/M in world)
			set popup_menu = 0
			set category = "Enforcer"
			set desc="To jail a unrulely character"
			if(istype(M,/mob/npc))
				usr<<"You cant jail NPCs"
				return
			usr << "You have Jailed [M]"
			M << "You have been jailed by [usr]"
			M.loc = locate(19,94,29)
			M.OOC = 0
			M.jailed=1
			M.SaveK()


		UnJail(mob/M in world)
			set category = "Enforcer"
			set name = "Unjail"
			set desc="To jail a unrulely character"
			if(istype(M,/mob/npc))
				usr<<"You cant jail NPCs"
				return
			M.loc= locate(48,47,1)
			usr << "You have Unjailed [M]"
			M << "You have been Unjailed by [usr]"
			M.OOC = 1
			M.jailed=0
			M.SaveK()

		World_Mute()
			set category = "Enforcer"
			set name = "World Mute"
			world << "<b><font size=1>[src] mutes the world!"
			worldC=0

		World_Unmute()
			set category = "Enforcer"
			set name = "World Unmute"
			world << "<b><font size=1>[src] unmutes the world!"
			worldC=1

		InfoCards()
			set category = "NinJutsu"
			set name = "InfoCards"
			for(var/mob/M in world)
				if(usr.froze)
					usr<<"Your frozen"
					return
				if(usr.resting)
					usr<<"Not while resting"
					return
				if(usr.meditating)
					usr<<"Not while meditating"
					return
				if(M.client&&M.z==usr.z)
					usr<<"{\icon[M][M.name],Rank - [M.rank], health - [M.health],Chakra - [M.chakra]"
					usr<<"Tai - [M.tai],Nin - [M.nin],Gen - [M.gen]"
					usr<<"Location; [M.x],[M.y]"

		OverlaysFix(mob/M in world)
			set category="Staff"
			M.overlays=null
			if(usr.Village == "Leaf")
				usr.overlays += /obj/LeafIndicator
			if(usr.Village == "Sand")
				usr.overlays += /obj/SandIndicator
			if(usr.Village == "Sound")
				usr.overlays += /obj/SoundIndicator
			if(usr.Village == "Mist")
				usr.overlays += /obj/MistIndicator
			if(usr.Village == "Rain")
				usr.overlays += /obj/RainIndicator
			if(usr.Village == "Waterfall")
				usr.overlays += /obj/WaterfallIndicator
			if(usr.Village == "Cloud")
				usr.overlays += /obj/CloudIndicator
			if(usr.Village == "Grass")
				usr.overlays += /obj/GrassIndicator
			if(usr.Village == "Snow")
				usr.overlays += /obj/SnowIndicator
			if(usr.Village == "Star")
				usr.overlays += /obj/StarIndicator
			if(usr.Village == "Dark")
				usr.overlays += /obj/DarkIndicator
			if(usr.Village == "Sun")
				usr.overlays += /obj/SunIndicator
			if(usr.Village == "<FONT COLOR=#ff8c00>A</FONT><FONT COLOR=#faab39>k</FONT><FONT COLOR=#f4ca72>a</FONT><FONT COLOR=#eee8aa>t</FONT><FONT COLOR=#f3c892>s</FONT><FONT COLOR=#f7a679>u</FONT><FONT COLOR=#fc8560>k</FONT><FONT COLOR=#ff6347>i</FONT></FONT>")
				usr.overlays += /obj/AkatsukiIndicator
			if(usr.Village == "SO")
				usr.overlays += /obj/SOIndicator
			if(usr.Village == "swordsmen")
				usr.overlays += /obj/swordsmenIndicator
			if(usr.Village == "Missing")
				usr.overlays += /obj/MissingIndicator
			M.underlays=null
			M<<"Use the Fix Me option and Don't let anyone catch you like this again"
			M.SaveK()

		FixIcon(mob/M in world)
			set category="Staff"
			M.icon='Base white.dmi'
			M<<"Use the Fix Me option and Don't let anyone catch you like this again"
			M.SaveK()


		Summon(mob/M in world)
			set name = "Summon"
			set category = "Staff"
			if(M != src) // so they cant summon themself
				M.loc = locate(usr.x,usr.y-1,usr.z)
				src.dir = SOUTH // face them
				M << "You have been summoned by [src.name]"


		Teleport(obj/M as obj|mob in world)
			set popup_menu = 0
			set category = "Staff"
			set desc = "Teleport to an obj or mob"
			M << "GM [usr] teleports next to you"
			usr << "You teleport next to [M]"
			usr.loc = locate(M.x,M.y-1,M.z)

		Restore(M as mob in world)
			set name = "Restore"
			set category = "Staff"
			M:health = M:maxhealth
			M:chakra = M:Mchakra
			M << "your restored happy?!?!"

		Create()
			set name = "Create"
			set category = "Staff"
			var/varItem
			var/varType = input("What do you want to create?","Create") in list("Object","Mob","Turf","Cancel")
			if(varType == "Cancel")
				return
			if(varType == "Object")
				varItem = input("What do you want to make?","Create obj") in typesof(/obj) + list("Cancel")
			if(varType == "Mob")
				varItem = input("What do you want to make?","Create mob") in typesof(/mob) + list("Cancel")
			if(varType == "Turf")
				varItem = input("What do you want to make?","Create turf") in typesof(/turf) + list("Cancel")
			if(varItem == "Cancel")
				return
			new varItem(locate(src.x,src.y,src.z))

		ChangeWorldStatus()
			set category="Host"
			world.status = input("What is the new world status?","Change World Status",world.status)

		Edit(var/O as obj|mob|turf in world)
			set name = "Edit"
			set category = "Staff"
			var/variable = input("Which var?","Var") in O:vars + list("Cancel")
			if(variable == "Cancel")
				return
			var/default
			var/typeof = O:vars[variable]
			if(isnull(typeof))
				default = "Text"
			else if(isnum(typeof))
				default = "Num"
				dir = 1
			else if(istext(typeof))
				default = "Text"
			else if(isloc(typeof))
				default = "Reference"
			else if(isicon(typeof))
				typeof = "\icon[typeof]"
				default = "Icon"
			else if(istype(typeof,/atom) || istype(typeof,/datum))
				default = "Type"
			else if(istype(typeof,/list))
				default = "List"
			else if(istype(typeof,/client))
				default = "Cancel"
			else
				default = "File"
			var/class = input("What kind of variable?","Variable Type",default) in list("Text","Num","Type","Reference","Icon","File","Restore to default","List","Null","Cancel")
			switch(class)
				if("Cancel")
					return
				if("Restore to default")
					O:vars[variable] = initial(O:vars[variable])
					text2file("[time2text(world.realtime)]: [O] was restored to default by [usr]<BR>","GMlog.html")
				if("Text")
					O:vars[variable] = input("Enter new text:","Text",O:vars[variable]) as text
					text2file("[time2text(world.realtime)]: [O] had one of his [variable] edited with text by [usr]<BR>","GMlog.html")
				if("Num")
					O:vars[variable] = input("Enter new number:","Num",O:vars[variable]) as num
					text2file("[time2text(world.realtime)]: [O] had one of his [variable] edited with numbers by [usr]<BR>","GMlog.html")
				if("Type")
					O:vars[variable] = input("Enter type:","Type",O:vars[variable]) in typesof(/obj,/mob,/area,/turf)
				if("Reference")
					O:vars[variable] = input("Select reference:","Reference",O:vars[variable]) as mob|obj|turf|area in world
				if("File")
					O:vars[variable] = input("Pick file:","File",O:vars[variable]) as file
				if("Icon")
					O:vars[variable] = input("Pick icon:","Icon",O:vars[variable]) as icon
				if("List")
					input("This is what's in [variable]") in O:vars[variable] + list("Close")
				if("Null")
					if(alert("Are you sure you want to clear this variable?","Null","Yes","No") == "Yes")
						O:vars[variable] = null
		MakeKyuubi(mob/M in world)
			set category = "Staff"
			M.Kyuubi=1
			M<<"You feel a tingle but you don't pay any mind to it."
			usr<<"You have given [M] Kyuubi"
			return

		CurseSealSomeone(mob/M in world)
			set category = "Staff"
			if(!M.Kyuubi&&!M.bit)
				M.bit=1
				M<<"You feel a great urge to avenge the faults of the past."
				usr<<"You have given [M] a chance at Curse seal"
				return
			else
				usr<<"They have a destiny already"
				return

		Blind()
			set name = "Blind"
			set category = "Staff"
			var/varPeople = list()
			for(var/mob/T in world)
				varPeople += T
			var/M = input("Who would you like to blind?","Blind") in varPeople + list("Cancel")
			if(M != "Cancel")
				M:sight |= BLIND
				world << "Haha! [M:name] got blinded by [src.name]!"

		Unblind()
			set name = "Unblind"
			set category = "Staff"
			var/varPeople = list()
			for(var/mob/T in world)
				varPeople += T
			var/M = input("Who would you like to unblind?","Unblind") in varPeople + list("Cancel")
			if(M != "Cancel")
				M:sight &= ~BLIND
				world << "It's a miracle! [M:name] can see again"

		WorldRestore()
			set category="Host"
			world.Repop()

		Freeze(mob/M in world)
			set name = "Freeze"
			set category = "Staff"
			M.Frozen = 1

		Unfreeze(mob/M in world)
			set name = "Unfreeze"
			set category = "Staff"
			M.Frozen = 0

		GiveAkatJutsu(mob/M in world)
			set name = "Give Akat Jutsu"
			set category = "Staff"
			switch(input("What Jutsu do you wish to give them?", text) in list("ClayKyuu","DestroyClay","ClayArmor","summonclay","Placeclay","ExplodeClay","ClaySousou"))
				if("ClayKyuu")
					M.verbs += new /mob/Matrix/verb/ClayKyuu()
				if("DestroyClay")
					M.verbs += new /mob/Matrix/verb/DestroyClay()
				if("ClayArmor")
					M.verbs += new /mob/Matrix/verb/ClayArmor()
				if("summonclay")
					M.verbs += new /mob/Matrix/verb/summonclay()
				if("Placeclay")
					M.verbs += new /mob/Matrix/verb/Placeclay()
				if("ExplodeClay")
					M.verbs += new /mob/aburame/verb/ExplodeClay()
				if("ClaySousou")
					M.verbs += new /mob/Matrix/verb/ClaySousou()
				if("Cancel")
					return

		GiveClanJutsu(mob/M in world)
			set name = "Give Clan Jutsu"
			set category = "Staff"
			switch(input("What Jutsu do you wish to give them?", text) in list("Focus","Homing Windmill","Homing Shuriken","Homing Kunai","Hunter","Missing","Zan No Jutsu","Suiton No Jutsu","Kaiten","Ice Armor","Jyuuken","Hakke Kuushou","Katon Ryuuka","Rai No Jutsu","Katon Karyuu Endan","Sensatsu Suishou","Mist","Mirriors","Nikudan","Nikudan Hari","Bubun Baika","Kage Shibari","Kage Kubi Shibaru","Bone Sword","Bone Whip","Yanagi","Tsubaki","Karamatsu","Teshi Sendan","Tessenka","Sawarabi","Konchuu","Explode Bug","Tame","Tsuuga","Gatsuuga","Soutourou","Konoha Renpuu","Konoha Senpuu","Omote Renge","Ura Renge","Konoha Genuriki Senpuu","Suna Shuirken","Suna Shushin","Sand Sphere","Sand Armor","Fire Armor","Sabaku Kyuu","Sabaku Sousou","Bee Sabaku Kyuu","Bee Sabaku Sousou","Shousen","Chakra No Mesu","Konchuu","Screw Nerves","Slice Tendons","Oodama Rasengan","Fuuton RasenShuriken","Black Chidori","Cancel"))
				if("Focus")
					M.verbs += new /mob/Tenten/verb/Focus()
				if("Homing Shuriken")
					M.verbs += new /mob/Tenten/verb/HomingShuriken()
				if("Homing Kunai")
					M.verbs += new /mob/Tenten/verb/HomingKunai()
				if("Homing Windmill")
					M.verbs += new /mob/Tenten/verb/HomingWindmill()
				if("Kaiten")
					M.verbs += new /mob/hyuuga/verb/HakkeshouKaiten()
				if("Bee Sabaku Kyuu")
					M.verbs += new /mob/Kamizuri/verb/BeeSabakuKyuu()
				if("Bee Sabaku Sousou")
					M.verbs += new /mob/Kamizuri/verb/BeeSabakuSousou()
				if("Jyuuken")
					M.verbs += new /mob/hyuuga/verb/Jyuken()
				if("Hakke Kuushou")
					M.verbs += new /mob/hyuuga/verb/HakkeKuusho()
				if("Katon Ryuuka")
					M.verbs += new /mob/katon/verb/KatonRyuukanoJutsu()
				if("Suiton No Jutsu")
					M.verbs += new /mob/mist/verb/MistArmor()
				if("Ice Armor")
					M.verbs += new /mob/ice/verb/IceArmor()
				if("Rai No Jutsu")
					M.verbs += new /mob/rai/verb/RaiArmor()
				if("Zan No Jutsu")
					M.verbs += new /mob/sound/verb/ZanArmor()
				if("Katon Karyuu Endan")
					M.verbs += new /mob/katon/verb/KatonKaryuuEndan()
				if("Sensatsu Suishou")
					M.verbs += new /mob/haku/verb/SensatsuSuishou()
				if("Mist")
					M.verbs += new /mob/mist/verb/KirigakurenoJutsu()
				if("Mirriors")
					M.verbs += new /mob/haku/verb/MakyouHyoushou()
				if("Nikudan")
					M.verbs += new /mob/Akimichi/verb/NikudanSensha()
				if("Nikudan Hari")
					M.verbs += new /mob/Akimichi/verb/NikudanHariSensha()
				if("Bubun Baika")
					M.verbs += new /mob/Akimichi/verb/BabunBaikaNoJutsu()
				if("Kage Shibari")
					M.verbs += new /mob/nara/verb/kageshibari()
					M.verbs += new /mob/nara/verb/ExtendShadow()
					M.verbs += new /mob/nara/verb/RetractShadow()
				if("Kage Kubi Shibaru")
					M.verbs += new /mob/nara/verb/KageKubiShibaru()
				if("Bone Sword")
					M.verbs += new /mob/kaguyajutsu/verb/CreateBoneSword()
				if("Bone Whip")
					M.verbs += new /mob/kaguyajutsu/verb/CreateSpineWhip()
				if("Yanagi")
					M.verbs += new /mob/kaguyajutsu/verb/YanagiNoMai()
				if("Tsubaki")
					M.verbs += new /mob/kaguyajutsu/verb/TsubakiNoMai()
				if("Karamatsu")
					M.verbs += new /mob/kaguyajutsu/verb/KaramatsuNoMai()
				if("Teshi Sendan")
					M.verbs += new /mob/kaguyajutsu/verb/TeshiSendan()
				if("Tessenka")
					M.verbs += new /mob/kaguyajutsu/verb/TessenkaNoMai()
				if("Sawarabi")
					M.verbs += new /mob/kaguyajutsu/verb/Sawarabi()
				if("Konchuu")
					M.verbs += new /mob/aburame/verb/summonkonchuu()
					M.verbs += new /mob/aburame/verb/Placekonchuu()
					M.verbs += new /mob/aburame/verb/DestroyKonchuu()
				if("Explode Bug")
					M.verbs += new /mob/aburame/verb/ExplodeKonchuu()
				if("Tame")
					M.verbs += new /mob/inuzuka/verb/Tame()
				if("Tsuuga")
					M.verbs += new /mob/Inuzuka/verb/Gatsuuga()
				if("Gatsuuga")
					M.verbs += new /mob/Inuzuka/verb/Gatsuuga1()
				if("Soutourou")
					M.verbs += new /mob/Inuzuka/verb/Soutourou()
				if("Konoha Renpuu")
					M.verbs += new /mob/Lee/verb/KonohaReppu()
				if("Konoha Senpuu")
					M.verbs += new /mob/Lee/verb/KonohaSenpuu()
				if("Omote Renge")
					M.verbs += new /mob/Lee/verb/OmoteRenge()
				if("Ura Renge")
					M.verbs += new /mob/Lee/verb/UraRenge()
				if("Konoha Genuriki Senpuu")
					M.verbs += new /mob/Lee/verb/KonohaGenkurikiSenpuu()
				if("Suna Shuirken")
					M.verbs += new /mob/gaara/verb/SunaShuriken()
				if("Suna Shushin")
					M.verbs += new /mob/gaara/verb/SunaShushinNoJutsu()
				if("Sand Sphere")
					M.verbs += new /mob/gaara/verb/SandSphere()
				if("Sand Armor")
					M.verbs += new /mob/gaara/verb/SandArmor()
				if("Sabaku Kyuu")
					M.verbs += new /mob/gaara/verb/SabakuKyuu()
				if("Sabaku Sousou")
					M.verbs += new /mob/gaara/verb/SabakuSousou()
				if("Shousen")
					M.verbs += new /mob/medical/verb/Shousen_Jutsu()
				if("Chakra No Mesu")
					M.verbs += new /mob/medical/verb/ChakraNoMesu()
				if("Slice Tendons")
					M.verbs += new /mob/medical/verb/SliceTendons()
				if("Screw Nerves")
					M.verbs += new /mob/medical/verb/ScrewNerves()
				if("Fire Armor")
					M.verbs += new /mob/uchiha/verb/FireArmor()
				if("Oodama Rasengan")
					M.verbs += new /mob/jutsu/verb/OodamaRasengan()
				if("Fuuton RasenShuriken")
					M.verbs += new /mob/jutsu/verb/FuutonRasenshuriken()
				if("Black Chidori")
					M.verbs += new /mob/jutsu/verb/BlackChidori()
				if("Konchuu")
					M.verbs += new /mob/aburame/verb/summonkonchuu()
					M.verbs += new /mob/aburame/verb/Placekonchuu()
					M.verbs += new /mob/aburame/verb/DestroyKonchuu()
				if("Bee Wings")
					M.verbs += new /mob/Beeflight/verb/Fly()
				if("Fly")
					M.verbs += new /mob/flight/verb/Fly()
				if("Hunter")
					M.verbs += new /mob/jutsu/verb/JourouSenbon()
				if("Missing")
					M.verbs+= new /mob/jutsu/verb/BakuretsuBunshin()

				if("Cancel")
					return

		TakeClanJutsu(mob/M in world)
			set name = "Take Clan Jutsu"
			set category = "Staff"
			switch(input("What Jutsu do you wish to take from them?", text) in list("Focus","Homing Windmill","Homing Shuriken","Homing Kunai","Hunter","Missing","Zan No Jutsu","Suiton No Jutsu","Ice Armor","Kaiten","Jyuuken","Hakke Kuushou","Rai No Jutsu","Katon Ryuuka","Katon Karyuu Endan","Sensatsu Suishou","Mist","Mirriors","Nikudan","Nikudan Hari","Bubun Baika","Kage Shibari","Kage Kubi Shibaru","Bone Sword","Bone Whip","Yanagi","Tsubaki","Karamatsu","Teshi Sendan","Tessenka","Sawarabi","Konchuu","Explode Bug","Tame","Tsuuga","Gatsuuga","Soutourou","Konoha Renpuu","Konoha Senpuu","Omote Renge","Ura Renge","Konoha Genuriki Senpuu","Suna Shuirken","Suna Shushin","Sand Sphere","Sand Armor","Fire Armor","Sabaku Kyuu","Sabaku Sousou","Bee Sabaku Kyuu","Bee Sabaku Sousou","Shousen","Chakra No Mesu","Konchuu","Screw Nerves","Slice Tendons",,"Teleport","Fly","Bug Armor","Bug Kyuu","Bug Sousou","Bees","Explode Bee","Bee Wings","Counter","Blind","Sexy","Kage Shuriken","Kage Kunai","Tajuu Bunshin","Nisen Rendan","Oodama Rasengan","Fuuton RasenShuriken","Black Chidori","Cancel"))
				if("Focus")
					M.verbs -= new /mob/Tenten/verb/Focus()
					M.SaveK()
				if("Homing Shuriken")
					M.verbs -= new /mob/Tenten/verb/HomingShuriken()
					M.SaveK()
				if("Homing Kunai")
					M.verbs -= new /mob/Tenten/verb/HomingKunai()
					M.SaveK()
				if("Homing Windmill")
					M.verbs -= new /mob/Tenten/verb/HomingWindmill()
					M.SaveK()
				if("Kaiten")
					M.verbs -= new /mob/hyuuga/verb/HakkeshouKaiten()
					M.SaveK()
				if("Bee Sabaku Kyuu")
					M.verbs += new /mob/Kamizuri/verb/BeeSabakuKyuu()
					M.SaveK()
				if("Bee Sabaku Sousou")
					M.verbs += new /mob/Kamizuri/verb/BeeSabakuSousou()
					M.SaveK()
				if("Tame")
					M.verbs -= new /mob/inuzuka/verb/Tame()
					M.SaveK()
				if("Jyuuken")
					M.verbs -= new /mob/hyuuga/verb/Jyuken()
					M.SaveK()
				if("Zan No Jutsu")
					M.verbs -= new /mob/sound/verb/ZanArmor()
					M.SaveK()
				if("Fire Armor")
					M.verbs -= new /mob/uchiha/verb/FireArmor()
					M.SaveK()
				if("Hakke Kuushou")
					M.verbs -= new /mob/hyuuga/verb/HakkeKuusho()
					M.SaveK()
				if("Katon Ryuuka")
					M.verbs -= new /mob/katon/verb/KatonRyuukanoJutsu()
					M.SaveK()
				if("Katon Karyuu Endan")
					M.verbs -= new /mob/katon/verb/KatonKaryuuEndan()
					M.SaveK()
				if("Sensatsu Suishou")
					M.verbs -= new /mob/haku/verb/SensatsuSuishou()
					M.SaveK()
				if("Mist")
					M.verbs -= new /mob/mist/verb/KirigakurenoJutsu()
					M.SaveK()
				if("Mirriors")
					M.verbs -= new /mob/haku/verb/MakyouHyoushou()
					M.SaveK()
				if("Nikudan")
					M.verbs -= new /mob/Akimichi/verb/NikudanSensha()
					M.SaveK()
				if("Nikudan Hari")
					M.verbs -= new /mob/Akimichi/verb/NikudanHariSensha()
					M.SaveK()
				if("Bubun Baika")
					M.verbs -= new /mob/Akimichi/verb/BabunBaikaNoJutsu()
					M.SaveK()
				if("Kage Shibari")
					M.verbs -= new /mob/nara/verb/kageshibari()
					M.verbs -= new /mob/nara/verb/ExtendShadow()
					M.verbs -= new /mob/nara/verb/RetractShadow()
					M.SaveK()
				if("Kage Kubi Shibaru")
					M.verbs -= new /mob/nara/verb/KageKubiShibaru()
					M.SaveK()
				if("Bone Sword")
					M.verbs -= new /mob/kaguyajutsu/verb/CreateBoneSword()
					M.SaveK()
				if("Bone Whip")
					M.verbs -= new /mob/kaguyajutsu/verb/CreateSpineWhip()
					M.SaveK()
				if("Yanagi")
					M.verbs -= new /mob/kaguyajutsu/verb/YanagiNoMai()
					M.SaveK()
				if("Tsubaki")
					M.verbs -= new /mob/kaguyajutsu/verb/TsubakiNoMai()
					M.SaveK()
				if("Karamatsu")
					M.verbs -= new /mob/kaguyajutsu/verb/KaramatsuNoMai()
					M.SaveK()
				if("Teshi Sendan")
					M.verbs -= new /mob/kaguyajutsu/verb/TeshiSendan()
					M.SaveK()
				if("Tessenka")
					M.verbs -= new /mob/kaguyajutsu/verb/TessenkaNoMai()
					M.SaveK()
				if("Sawarabi")
					M.verbs -= new /mob/kaguyajutsu/verb/Sawarabi()
					M.SaveK()
				if("Konchuu")
					M.verbs -= new /mob/aburame/verb/summonkonchuu()
					M.verbs -= new /mob/aburame/verb/Placekonchuu()
					M.verbs -= new /mob/aburame/verb/DestroyKonchuu()
					M.SaveK()
				if("Explode Bug")
					M.verbs -= new /mob/aburame/verb/ExplodeKonchuu()
					M.SaveK()
				if("Tsuuga")
					M.verbs -= new /mob/Inuzuka/verb/Gatsuuga()
					M.SaveK()
				if("Gatsuuga")
					M.verbs -= new /mob/Inuzuka/verb/Gatsuuga1()
					M.SaveK()
				if("Soutourou")
					M.verbs -= new /mob/Inuzuka/verb/Soutourou()
					M.SaveK()
				if("Konoha Renpuu")
					M.verbs -= new /mob/Lee/verb/KonohaReppu()
					M.SaveK()
				if("Konoha Senpuu")
					M.verbs -= new /mob/Lee/verb/KonohaSenpuu()
					M.SaveK()
				if("Omote Renge")
					M.verbs -= new /mob/Lee/verb/OmoteRenge()
					M.SaveK()
				if("Ura Renge")
					M.verbs -= new /mob/Lee/verb/UraRenge()
					M.SaveK()
				if("Konoha Genuriki Senpuu")
					M.verbs -= new /mob/Lee/verb/KonohaGenkurikiSenpuu()
					M.SaveK()
				if("Suna Shuirken")
					M.verbs -= new /mob/gaara/verb/SunaShuriken()
					M.SaveK()
				if("Suna Shushin")
					M.verbs -= new /mob/gaara/verb/SunaShushinNoJutsu()
					M.SaveK()
				if("Sand Sphere")
					M.verbs -= new /mob/gaara/verb/SandSphere()
					M.SaveK()
				if("Sand Armor")
					M.verbs -= new /mob/gaara/verb/SandArmor()
					M.SaveK()
				if("Suiton No Jutsu")
					M.verbs -= new /mob/mist/verb/MistArmor()
					M.SaveK()
				if("Ice Armor")
					M.verbs -= new /mob/ice/verb/IceArmor()
					M.SaveK()
				if("Rai No Jutsu")
					M.verbs -= new /mob/rai/verb/RaiArmor()
					M.SaveK()
				if("Sabaku Kyuu")
					M.verbs -= new /mob/gaara/verb/SabakuKyuu()
					M.SaveK()
				if("Sabaku Sousou")
					M.verbs -= new /mob/gaara/verb/SabakuSousou()
					M.SaveK()
				if("Shousen")
					M.verbs -= new /mob/medical/verb/Shousen_Jutsu()
					M.SaveK()
				if("Chakra No Mesu")
					M.verbs -= new /mob/medical/verb/ChakraNoMesu()
					M.SaveK()
				if("Slice Tendons")
					M.verbs -= new /mob/medical/verb/SliceTendons()
					M.SaveK()
				if("Screw Nerves")
					M.verbs -= new /mob/medical/verb/ScrewNerves()
					M.SaveK()
				if("Oodama Rasengan")
					M.verbs -= new /mob/jutsu/verb/OodamaRasengan()
					M.SaveK()
				if("Fuuton RasenShuriken")
					M.verbs -= new /mob/jutsu/verb/FuutonRasenshuriken()
					M.SaveK()
				if("Black Chidori")
					M.verbs -= new /mob/jutsu/verb/BlackChidori()
					M.SaveK()
				if("Konchuu")
					M.verbs -= new /mob/aburame/verb/summonkonchuu()
					M.verbs -= new /mob/aburame/verb/Placekonchuu()
					M.verbs -= new /mob/aburame/verb/DestroyKonchuu()
					M.SaveK()
				if("Bee Wings")
					M.verbs += new /mob/Beeflight/verb/Fly()
					M.SaveK()
				if("Fly")
					M.verbs += new /mob/flight/verb/Fly()
					M.SaveK()
				if("Hunter")
					M.verbs -= new /mob/jutsu/verb/JourouSenbon()
					M.SaveK()
				if("Missing")
					M.verbs-= new /mob/jutsu/verb/BakuretsuBunshin()
					M.SaveK()
				if("Cancel")
					return

		GMOOC(msg as text)
			set category = "Staff"
			set name = "GM OOC"
			for(var/mob/M in world)
				if(usr.GM)
					M << "<font color=yellow><font size=2>(GM OOC)(([usr.Rank2])[usr]: [msg] )"

		TakeVerb(mob/M in world)
			set name = "Take Verb"
			set category = "Staff"
			var/varPeople = list()
			for(var/mob/T in world)
				varPeople += T
			input("Who would you to take a verb from?","Take Verb") in varPeople + list("Cancel")
			var/varVerb = input("What verb would you like to take from [M:name]?","Take Verb") in M:verbs + list("Cancel")
			if(varVerb != "Cancel" && M:key != null)
				M:verbs -= varVerb
			AutoSave()

		Mute(mob/M as mob in world,msg as text)
			set category = "Enforcer"
			M.OOC = 0
			world << "<font color=silver><font size=1><B>[src] mutes [M] for [msg]"
			text2file("[time2text(world.realtime)]: [M] was muted by [usr] for [msg]<BR>","GMlog.html")
			M.SaveK()


		Unmute(mob/M as mob in world)
			set category = "Enforcer"
			M.OOC = 1
			world << "<font color=silver><font size=1><B>[src] unmutes [M]"
			text2file("[time2text(world.realtime)]: [M] was unmuted by [usr]<BR>","GMlog.html")
			M.SaveK()


		Set_to_CAPS(mob/M as mob in world)
			set category = "Ranks"
			M.Mtai = 10000000
			M.Mnin = 10000000
			M.Mgen = 10000000
			M.Mshurikenskill = M.cap
			M.Mkunaiskill = M.cap
			M.Mtrapskill = M.cap

		HealthBoost(mob/M as mob in world)
			set category = "Ranks"
			M.maxhealth += 50000000
			M.Mchakra += 50000000

		RemoveAllPowers(mob/M as mob in world)
			set name = "RemoveAllPowers"
			set category = "Staff"
			M.Rank2="Player"
			M.verbs -= typesof(/mob/Admin/verb)
			M.verbs -= typesof(/mob/MasterAdmin/verb)
			M.verbs -= typesof(/mob/Enforcer/verb)
			M.GM=0
			world<<"<font color=red><b>><u>GM Announcement</u><</b>:<font color=blue> [M] Is Stripped Of All His GM Status by [usr]."
			M.SaveK()


		MakeJounin(mob/M in world)
			set category = "Staff"
			if(M.jounin)
				return
			if(M.Mtai>=0&&M.Mgen>=0&&M.Mnin>=0&&M.Mchakra>=0&&M.maxhealth>=0)
				world<<"<B><font face = Comic Sans MS><font size = 2><font color = blue>[M] is now a jounin"
				M.seals=100
				M.cap = Jcap
				M.rank="Jounin"
				M.verbs+= new /mob/Buyou/verb/Kagebuyou
				M.jounin=1
				M.verbs -= new /mob/Enforcer/verb/Jail()
				M.verbs -= new /mob/Enforcer/verb/UnJail()
				if(M.Village=="Leaf")
					var/obj/LeafSuit/R = new/obj/LeafSuit
					R.loc=M
				if(M.Village =="Sand")
					var/obj/SandSuit/S = new/obj/SandSuit
					S.loc = M
				if(M.Village =="Sound")
					var/obj/SoundSuit/S = new/obj/SoundSuit
					S.loc = M
				if(M.Village =="Grass")
					var/obj/GrassSuit/S = new/obj/GrassSuit
					S.loc = M
				if(M.Village =="Rain")
					var/obj/RainSuit/S = new/obj/RainSuit
					S.loc = M
				if(M.Village =="Cloud")
					var/obj/CloudSuit/S = new/obj/CloudSuit
					S.loc = M
				if(M.Village =="Mist")
					var/obj/MistSuit/S = new/obj/MistSuit
					S.loc = M
				if(M.Village =="Rock")
					var/obj/RockSuit/S = new/obj/RockSuit
					S.loc = M
				if(M.Village =="Snow")
					var/obj/SnowSuit/S = new/obj/SnowSuit
					S.loc = M
				if(M.Village =="Waterfall")
					var/obj/WaterfallSuit/S = new/obj/WaterfallSuit
					S.loc = M
				if(M.Village =="Dark")
					var/obj/DarkSuit/S = new/obj/DarkSuit
					S.loc = M
				if(M.Village =="Star")
					var/obj/StarSuit/S = new/obj/StarSuit
					S.loc = M
				if(M.Village =="Sun")
					var/obj/SunSuit/S = new/obj/SunSuit
					S.loc = M

		MakeANBU(mob/M in world)
			set category = "Kage"
			if(M.Village == usr.Village&&M.Mnin>=0&&M.Mtai>=0&&usr.Mgen>=0&&M.maxhealth>=0&&M.Mchakra>=0)
				switch(input("What Jutsu do you wish to give them?", text) in list("Focus","Homing Windmill","Homing Shuriken","Homing Kunai","Hunter","Missing","Zan No Jutsu","Bee Armor","Suiton No Jutsu","Kaiten","Ice Armor","Jyuuken","Hakke Kuushou","Katon Ryuuka","Rai No Jutsu","Katon Karyuu Endan","Sensatsu Suishou","Mist","Mirriors","Nikudan","Nikudan Hari","Bubun Baika","Kage Shibari","Kage Kubi Shibaru","Bone Sword","Bone Whip","Yanagi","Tsubaki","Karamatsu","Teshi Sendan","Tessenka","Sawarabi","Konchuu","Explode Bug","Tame","Tsuuga","Gatsuuga","Soutourou","Konoha Renpuu","Konoha Senpuu","Omote Renge","Ura Renge","Konoha Genuriki Senpuu","Suna Shuirken","Suna Shushin","Sand Sphere","Sand Armor","Fire Armor","Sabaku Kyuu","Sabaku Sousou","Bee Sabaku Kyuu","Bee Sabaku Sousou","Shousen","Chakra No Mesu","Konchuu","Screw Nerves","Slice Tendons","Teleport","Fly","Bug Armor","Bug Kyuu","Bug Sousou","Bees","Explode Bee","Bee Wings","Counter","Blind","Sexy","Kage Shuriken","Kage Kunai","Tajuu Bunshin","Nisen Rendan","Restore","Absorb","Oodama Rasengan","Fuuton RasenShuriken","Black Chidori","Cancel"))
					if("Restore")
						M.verbs += new /mob/medical/verb/Restore_Jutsu()
					if("Absorb")
						M.verbs += new /mob/medical/verb/ChakraAbsorb()
					if("Focus")
						M.verbs += new /mob/Tenten/verb/Focus()
					if("Homing Shuriken")
						M.verbs += new /mob/Tenten/verb/HomingShuriken()
					if("Homing Kunai")
						M.verbs += new /mob/Tenten/verb/HomingKunai()
					if("Homing Windmill")
						M.verbs += new /mob/Tenten/verb/HomingWindmill()
					if("Kaiten")
						M.verbs += new /mob/hyuuga/verb/HakkeshouKaiten()
					if("Bee Sabaku Kyuu")
						M.verbs += new /mob/Kamizuri/verb/BeeSabakuKyuu()
					if("Bee Sabaku Sousou")
						M.verbs += new /mob/Kamizuri/verb/BeeSabakuSousou()
					if("Jyuuken")
						M.verbs += new /mob/hyuuga/verb/Jyuken()
					if("Hakke Kuushou")
						M.verbs += new /mob/hyuuga/verb/HakkeKuusho()
					if("Katon Ryuuka")
						M.verbs += new /mob/katon/verb/KatonRyuukanoJutsu()
					if("Suiton No Jutsu")
						M.verbs += new /mob/mist/verb/MistArmor()
					if("Ice Armor")
						M.verbs += new /mob/ice/verb/IceArmor()
					if("Rai No Jutsu")
						M.verbs += new /mob/rai/verb/RaiArmor()
					if("Zan No Jutsu")
						M.verbs += new /mob/sound/verb/ZanArmor()
					if("Katon Karyuu Endan")
						M.verbs += new /mob/katon/verb/KatonKaryuuEndan()
					if("Sensatsu Suishou")
						M.verbs += new /mob/haku/verb/SensatsuSuishou()
					if("Mist")
						M.verbs += new /mob/mist/verb/KirigakurenoJutsu()
					if("Mirriors")
						M.verbs += new /mob/haku/verb/MakyouHyoushou()
					if("Nikudan")
						M.verbs += new /mob/Akimichi/verb/NikudanSensha()
					if("Nikudan Hari")
						M.verbs += new /mob/Akimichi/verb/NikudanHariSensha()
					if("Bubun Baika")
						M.verbs += new /mob/Akimichi/verb/BabunBaikaNoJutsu()
					if("Kage Shibari")
						M.verbs += new /mob/nara/verb/kageshibari()
						M.verbs += new /mob/nara/verb/ExtendShadow()
						M.verbs += new /mob/nara/verb/RetractShadow()
					if("Kage Kubi Shibaru")
						M.verbs += new /mob/nara/verb/KageKubiShibaru()
					if("Bone Sword")
						M.verbs += new /mob/kaguyajutsu/verb/CreateBoneSword()
					if("Bone Whip")
						M.verbs += new /mob/kaguyajutsu/verb/CreateSpineWhip()
					if("Yanagi")
						M.verbs += new /mob/kaguyajutsu/verb/YanagiNoMai()
					if("Tsubaki")
						M.verbs += new /mob/kaguyajutsu/verb/TsubakiNoMai()
					if("Karamatsu")
						M.verbs += new /mob/kaguyajutsu/verb/KaramatsuNoMai()
					if("Teshi Sendan")
						M.verbs += new /mob/kaguyajutsu/verb/TeshiSendan()
					if("Tessenka")
						M.verbs += new /mob/kaguyajutsu/verb/TessenkaNoMai()
					if("Sawarabi")
						M.verbs += new /mob/kaguyajutsu/verb/Sawarabi()
					if("Konchuu")
						M.verbs += new /mob/aburame/verb/summonkonchuu()
						M.verbs += new /mob/aburame/verb/Placekonchuu()
						M.verbs += new /mob/aburame/verb/DestroyKonchuu()
					if("Explode Bug")
						M.verbs += new /mob/aburame/verb/ExplodeKonchuu()
					if("Tame")
						M.verbs += new /mob/inuzuka/verb/Tame()
					if("Tsuuga")
						M.verbs += new /mob/Inuzuka/verb/Gatsuuga()
					if("Gatsuuga")
						M.verbs += new /mob/Inuzuka/verb/Gatsuuga1()
					if("Soutourou")
						M.verbs += new /mob/Inuzuka/verb/Soutourou()
					if("Konoha Renpuu")
						M.verbs += new /mob/Lee/verb/KonohaReppu()
					if("Konoha Senpuu")
						M.verbs += new /mob/Lee/verb/KonohaSenpuu()
					if("Omote Renge")
						M.verbs += new /mob/Lee/verb/OmoteRenge()
					if("Ura Renge")
						M.verbs += new /mob/Lee/verb/UraRenge()
					if("Konoha Genuriki Senpuu")
						M.verbs += new /mob/Lee/verb/KonohaGenkurikiSenpuu()
					if("Suna Shuirken")
						M.verbs += new /mob/gaara/verb/SunaShuriken()
					if("Suna Shushin")
						M.verbs += new /mob/gaara/verb/SunaShushinNoJutsu()
					if("Sand Sphere")
						M.verbs += new /mob/gaara/verb/SandSphere()
					if("Sand Armor")
						M.verbs += new /mob/gaara/verb/SandArmor()
					if("Sabaku Kyuu")
						M.verbs += new /mob/gaara/verb/SabakuKyuu()
					if("Sabaku Sousou")
						M.verbs += new /mob/gaara/verb/SabakuSousou()
					if("Shousen")
						M.verbs += new /mob/medical/verb/Shousen_Jutsu()
					if("Chakra No Mesu")
						M.verbs += new /mob/medical/verb/ChakraNoMesu()
					if("Slice Tendons")
						M.verbs += new /mob/medical/verb/SliceTendons()
					if("Screw Nerves")
						M.verbs += new /mob/medical/verb/ScrewNerves()
					if("Fire Armor")
						M.verbs += new /mob/uchiha/verb/FireArmor()
					if("Konchuu")
						M.verbs += new /mob/aburame/verb/summonkonchuu()
						M.verbs += new /mob/aburame/verb/Placekonchuu()
						M.verbs += new /mob/aburame/verb/DestroyKonchuu()
					if("Hunter")
						M.verbs += new /mob/jutsu/verb/JourouSenbon()
					if("Missing")
						M.verbs+= new /mob/jutsu/verb/BakuretsuBunshin()
					if("Teleport")
						M.verbs += new /mob/nara/verb/kageteleport()
					if("Bee Armor")
						M.verbs += new /mob/Kamizuri/verb/BeeArmor()
					if("Bug Armor")
						M.verbs += new /mob/aburame/verb/BugArmor()
					if("Bug Kyuu")
						M.verbs += new /mob/aburame/verb/KonchuuKyuu()
					if("Bug Sousou")
						M.verbs += new /mob/aburame/verb/KonchuuSousou()
					if("Bees")
						M.verbs += new /mob/Kamizuri/verb/summonbees()
						M.verbs += new /mob/Kamizuri/verb/Placebee()
						M.verbs += new /mob/Kamizuri/verb/Destroybee()
					if("Explode Bee")
						M.verbs += new /mob/Kamizuri/verb/ExplodeBee()
					if("Blind")
						M.verbs += new /mob/nara/verb/kageblind()
					if("Sexy")
						M.verbs += new /mob/jutsu/verb/Sexy()
					if("Kage Shuriken")
						M.verbs += new /mob/shuriken/verb/kageshuriken()
					if("Kage Kunai")
						M.verbs += new /mob/kunai/verb/kagekunai()
					if("Tajuu Bunshin")
						M.verbs += new /obj/bunshins/TajuuKageBunshinNoJutsu/verb/TajuuKageBunshinNoJutsu()
					if("Nisen Rendan")
						M.verbs += new /mob/jutsu/verb/NisenRendan()
					if("Oodama Rasengan")
						M.verbs += new /mob/jutsu/verb/OodamaRasengan()
					if("Bee Wings")
						M.verbs += new /mob/Beeflight/verb/Fly()
					if("Fly")
						M.verbs += new /mob/flight/verb/Fly()
					if("Fuuton RasenShuriken")
						M.verbs += new /mob/jutsu/verb/FuutonRasenshuriken()
					if("Black Chidori")
						M.verbs += new /mob/jutsu/verb/BlackChidori()
					if("Cancel")
						return
				usr<<"They picked their jutsu."
				M<<"You have been promoted to the rank of ANBU by the kage!"
				world<<"<font size = 3><font color = silver>[M] is now a ANBU"
				M.rank = "ANBU"
				M.cap = Acap
				var/obj/Suit1/S = new/obj/Suit1
				S.loc = M
				if(src.Village=="Leaf")
					M.ChakraC=100
					M.squad="Leaf ANBU"
					M.squads=1
					var/obj/Ranbu/R = new/obj/Ranbu
					R.loc=M
				if(src.Village =="Sand")
					M.ChakraC=100
					M.squad="Sand ANBU"
					M.squads=1
					var/obj/Sanbu/R = new/obj/Sanbu
					R.loc = M
				if(src.Village =="Sound")
					M.ChakraC=100
					M.squad="Sound ANBU"
					M.squads=1
					var/obj/Danbu/R = new/obj/Danbu
					R.loc = M
				if(src.Village =="Grass")
					M.ChakraC=100
					M.squad="Grass ANBU"
					M.squads=1
					var/obj/Ganbu/R = new/obj/Ganbu
					R.loc = M
				if(src.Village =="Rain")
					M.ChakraC=100
					M.squad="Rain ANBU"
					M.squads=1
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = M
				if(src.Village =="Cloud")
					M.ChakraC=100
					M.squad="Cloud ANBU"
					M.squads=1
					var/obj/Yanbu/R = new/obj/Yanbu
					R.loc = M
				if(src.Village =="Mist")
					M.ChakraC=100
					M.squad="Mist ANBU"
					M.squads=1
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = M
				if(src.Village =="Rock")
					M.ChakraC=100
					M.squad="Rock ANBU"
					M.squads=1
					var/obj/Eanbu/R = new/obj/Eanbu
					R.loc = M
				if(src.Village =="Snow")
					M.ChakraC=100
					M.squad="Snow ANBU"
					M.squads=1
					var/obj/Panbu/R = new/obj/Panbu
					R.loc = M
				if(src.Village =="Waterfall")
					M.ChakraC=100
					M.squad="Waterfall ANBU"
					M.squads=1
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = M
				if(src.Village =="Dark")
					M.ChakraC=100
					M.squad="Dark ANBU"
					M.squads=1
					var/obj/Darkanbu/R = new/obj/Darkanbu
					R.loc = M
				if(src.Village =="Moon")
					M.ChakraC=100
					M.squad="Moon ANBU"
					M.squads=1
					var/obj/Moonanbu/R = new/obj/Moonanbu
					R.loc = M


		MakeSannin(mob/M in world)
			set category = "Kage"
			if(M.rank == "Sannin")
				usr<<"There already a Sannin DONT BE GIVEING OUT FUCKING JUTSU!"
				return
			if(M.rank== "Kage")
				usr<<"Your a abusive dumb fuck GM."
				world<<"[usr] Just tried to abuse their GM HAHAHA point and laugh."
				del(usr)
			if(M.Village == usr.Village&&M.Mnin>=18000&&M.Mtai>=18000&&M.Mgen>=18000&&M.Mchakra>=1000000&&M.maxhealth>=2500000)
				switch(input("What Jutsu do you wish to give them?", text) in list("Focus","Homing Windmill","Homing Shuriken","Homing Kunai","Hunter","Missing","Zan No Jutsu","Bee Armor","Suiton No Jutsu","Kaiten","Ice Armor","Jyuuken","Hakke Kuushou","Katon Ryuuka","Rai No Jutsu","Katon Karyuu Endan","Sensatsu Suishou","Mist","Mirriors","Nikudan","Nikudan Hari","Bubun Baika","Kage Shibari","Kage Kubi Shibaru","Bone Sword","Bone Whip","Yanagi","Tsubaki","Karamatsu","Teshi Sendan","Tessenka","Sawarabi","Konchuu","Explode Bug","Tame","Tsuuga","Gatsuuga","Soutourou","Konoha Renpuu","Konoha Senpuu","Omote Renge","Ura Renge","Konoha Genuriki Senpuu","Suna Shuirken","Suna Shushin","Sand Sphere","Sand Armor","Fire Armor","Sabaku Kyuu","Sabaku Sousou","Bee Sabaku Kyuu","Bee Sabaku Sousou","Shousen","Chakra No Mesu","Konchuu","Screw Nerves","Slice Tendons","Teleport","Fly","Bug Armor","Bug Kyuu","Bug Sousou","Bees","Explode Bee","Bee Wings","Counter","Blind","Sexy","Kage Shuriken","Kage Kunai","Tajuu Bunshin","Nisen Rendan","Cansel"))
					if("Focus")
						M.verbs += new /mob/Tenten/verb/Focus()
					if("Homing Shuriken")
						M.verbs += new /mob/Tenten/verb/HomingShuriken()
					if("Homing Kunai")
						M.verbs += new /mob/Tenten/verb/HomingKunai()
					if("Homing Windmill")
						M.verbs += new /mob/Tenten/verb/HomingWindmill()
					if("Kaiten")
						M.verbs += new /mob/hyuuga/verb/HakkeshouKaiten()
					if("Bee Sabaku Kyuu")
						M.verbs += new /mob/Kamizuri/verb/BeeSabakuKyuu()
					if("Bee Sabaku Sousou")
						M.verbs += new /mob/Kamizuri/verb/BeeSabakuSousou()
					if("Jyuuken")
						M.verbs += new /mob/hyuuga/verb/Jyuken()
					if("Hakke Kuushou")
						M.verbs += new /mob/hyuuga/verb/HakkeKuusho()
					if("Katon Ryuuka")
						M.verbs += new /mob/katon/verb/KatonRyuukanoJutsu()
					if("Suiton No Jutsu")
						M.verbs += new /mob/mist/verb/MistArmor()
					if("Ice Armor")
						M.verbs += new /mob/ice/verb/IceArmor()
					if("Rai No Jutsu")
						M.verbs += new /mob/rai/verb/RaiArmor()
					if("Zan No Jutsu")
						M.verbs += new /mob/sound/verb/ZanArmor()
					if("Katon Karyuu Endan")
						M.verbs += new /mob/katon/verb/KatonKaryuuEndan()
					if("Sensatsu Suishou")
						M.verbs += new /mob/haku/verb/SensatsuSuishou()
					if("Mist")
						M.verbs += new /mob/mist/verb/KirigakurenoJutsu()
					if("Mirriors")
						M.verbs += new /mob/haku/verb/MakyouHyoushou()
					if("Nikudan")
						M.verbs += new /mob/Akimichi/verb/NikudanSensha()
					if("Nikudan Hari")
						M.verbs += new /mob/Akimichi/verb/NikudanHariSensha()
					if("Bubun Baika")
						M.verbs += new /mob/Akimichi/verb/BabunBaikaNoJutsu()
					if("Kage Shibari")
						M.verbs += new /mob/nara/verb/kageshibari()
						M.verbs += new /mob/nara/verb/ExtendShadow()
						M.verbs += new /mob/nara/verb/RetractShadow()
					if("Kage Kubi Shibaru")
						M.verbs += new /mob/nara/verb/KageKubiShibaru()
					if("Bone Sword")
						M.verbs += new /mob/kaguyajutsu/verb/CreateBoneSword()
					if("Bone Whip")
						M.verbs += new /mob/kaguyajutsu/verb/CreateSpineWhip()
					if("Yanagi")
						M.verbs += new /mob/kaguyajutsu/verb/YanagiNoMai()
					if("Tsubaki")
						M.verbs += new /mob/kaguyajutsu/verb/TsubakiNoMai()
					if("Karamatsu")
						M.verbs += new /mob/kaguyajutsu/verb/KaramatsuNoMai()
					if("Teshi Sendan")
						M.verbs += new /mob/kaguyajutsu/verb/TeshiSendan()
					if("Tessenka")
						M.verbs += new /mob/kaguyajutsu/verb/TessenkaNoMai()
					if("Sawarabi")
						M.verbs += new /mob/kaguyajutsu/verb/Sawarabi()
					if("Konchuu")
						M.verbs += new /mob/aburame/verb/summonkonchuu()
						M.verbs += new /mob/aburame/verb/Placekonchuu()
						M.verbs += new /mob/aburame/verb/DestroyKonchuu()
					if("Explode Bug")
						M.verbs += new /mob/aburame/verb/ExplodeKonchuu()
					if("Tame")
						M.verbs += new /mob/inuzuka/verb/Tame()
					if("Tsuuga")
						M.verbs += new /mob/Inuzuka/verb/Gatsuuga()
					if("Gatsuuga")
						M.verbs += new /mob/Inuzuka/verb/Gatsuuga1()
					if("Soutourou")
						M.verbs += new /mob/Inuzuka/verb/Soutourou()
					if("Konoha Renpuu")
						M.verbs += new /mob/Lee/verb/KonohaReppu()
					if("Konoha Senpuu")
						M.verbs += new /mob/Lee/verb/KonohaSenpuu()
					if("Omote Renge")
						M.verbs += new /mob/Lee/verb/OmoteRenge()
					if("Ura Renge")
						M.verbs += new /mob/Lee/verb/UraRenge()
					if("Konoha Genuriki Senpuu")
						M.verbs += new /mob/Lee/verb/KonohaGenkurikiSenpuu()
					if("Suna Shuirken")
						M.verbs += new /mob/gaara/verb/SunaShuriken()
					if("Suna Shushin")
						M.verbs += new /mob/gaara/verb/SunaShushinNoJutsu()
					if("Sand Sphere")
						M.verbs += new /mob/gaara/verb/SandSphere()
					if("Sand Armor")
						M.verbs += new /mob/gaara/verb/SandArmor()
					if("Sabaku Kyuu")
						M.verbs += new /mob/gaara/verb/SabakuKyuu()
					if("Sabaku Sousou")
						M.verbs += new /mob/gaara/verb/SabakuSousou()
					if("Shousen")
						M.verbs += new /mob/medical/verb/Shousen_Jutsu()
					if("Chakra No Mesu")
						M.verbs += new /mob/medical/verb/ChakraNoMesu()
					if("Slice Tendons")
						M.verbs += new /mob/medical/verb/SliceTendons()
					if("Screw Nerves")
						M.verbs += new /mob/medical/verb/ScrewNerves()
					if("Fire Armor")
						M.verbs += new /mob/uchiha/verb/FireArmor()
					if("Hunter")
						M.verbs += new /mob/jutsu/verb/JourouSenbon()
					if("Missing")
						M.verbs+= new /mob/jutsu/verb/BakuretsuBunshin()
					if("Teleport")
						M.verbs += new /mob/nara/verb/kageteleport()
					if("Bee Armor")
						M.verbs += new /mob/Kamizuri/verb/BeeArmor()
					if("Bug Armor")
						M.verbs += new /mob/aburame/verb/BugArmor()
					if("Bug Kyuu")
						M.verbs += new /mob/aburame/verb/KonchuuKyuu()
					if("Bug Sousou")
						M.verbs += new /mob/aburame/verb/KonchuuSousou()
					if("Bees")
						M.verbs += new /mob/Kamizuri/verb/summonbees()
						M.verbs += new /mob/Kamizuri/verb/Placebee()
						M.verbs += new /mob/Kamizuri/verb/Destroybee()
					if("Explode Bee")
						M.verbs += new /mob/Kamizuri/verb/ExplodeBee()
					if("Blind")
						M.verbs += new /mob/nara/verb/kageblind()
					if("Sexy")
						M.verbs += new /mob/jutsu/verb/Sexy()
					if("Kage Shuriken")
						M.verbs += new /mob/shuriken/verb/kageshuriken()
					if("Kage Kunai")
						M.verbs += new /mob/kunai/verb/kagekunai()
					if("Bee Wings")
						M.verbs += new /mob/Beeflight/verb/Fly()
					if("Fly")
						M.verbs += new /mob/flight/verb/Fly()
					if("Tajuu Bunshin")
						M.verbs += new /obj/bunshins/TajuuKageBunshinNoJutsu/verb/TajuuKageBunshinNoJutsu()
					if("Nisen Rendan")
						M.verbs += new /mob/jutsu/verb/NisenRendan()
					if("Cancel")
						return

				usr<<"They Picked Their Jutsu."
				M<<"You have been promoted to the rank of Sannin by the kage!"
				world<<"<B><font size = 2>[M] is now a Sannin"
				M.rank = "Sannin"
				M.cap = SDcap
				M.verbs -= new /mob/Enforcer/verb/Jail()
				M.verbs -= new /mob/Enforcer/verb/UnJail()
				M.squads=1
				M.squad="[src.squad]"
				usr.recruits+=1
				var/obj/ANBUattacksuit/S = new/obj/ANBUattacksuit
				S.loc = M
				if(src.Village=="Leaf")
					src.ChakraC=100
					var/obj/Ranbu/R = new/obj/Ranbu
					R.loc=usr
				if(src.Village =="Sand")
					src.ChakraC=100
					var/obj/Sanbu/R = new/obj/Sanbu
					R.loc = src
				if(src.Village =="Sound")
					src.ChakraC=100
					var/obj/Danbu/R = new/obj/Danbu
					R.loc = src
				if(src.Village =="Grass")
					src.ChakraC=100
					var/obj/Ganbu/R = new/obj/Ganbu
					R.loc = src
				if(src.Village =="Rain")
					src.ChakraC=100
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = src
				if(src.Village =="Cloud")
					src.ChakraC=100
					var/obj/Yanbu/R = new/obj/Yanbu
					R.loc = src
				if(src.Village =="Mist")
					src.ChakraC=100
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = src
				if(src.Village =="Rock")
					src.ChakraC=100
					var/obj/Eanbu/R = new/obj/Eanbu
					R.loc = src
				if(src.Village =="Snow")
					src.ChakraC=100
					var/obj/Panbu/R = new/obj/Panbu
					R.loc = src
				if(src.Village =="Waterfall")
					src.ChakraC=100
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = src
					return

			else
				usr<<"They are not from your village or they are not strong enough for that rank."

		Make_Sannin(mob/M in world)
			set category = "Staff"
			if(M.rank == "Sannin")
				usr<<"There already a Sannin DONT BE GIVEING OUT FUCKING JUTSU!"
				return
			if(M.rank== "Kage")
				usr<<"Your a abusive dumb fuck GM."
				world<<"[usr] Just tried to abuse their Powers HAHAHA Lets All point and laugh."
				del(usr)
			if(M.Village == usr.Village&&M.Mnin>=1000000&&M.Mtai>=6000000&&M.Mgen>=600000&&M.Mchakra>=1000000&&M.maxhealth>=1000000)
				switch(input("What Jutsu do you wish to give them?", text) in list("Focus","Homing Windmill","Homing Shuriken","Homing Kunai","Hunter","Missing","Zan No Jutsu","Bee Armor","Suiton No Jutsu","Kaiten","Ice Armor","Jyuuken","Hakke Kuushou","Katon Ryuuka","Rai No Jutsu","Katon Karyuu Endan","Sensatsu Suishou","Mist","Mirriors","Nikudan","Nikudan Hari","Bubun Baika","Kage Shibari","Kage Kubi Shibaru","Bone Sword","Bone Whip","Yanagi","Tsubaki","Karamatsu","Teshi Sendan","Tessenka","Sawarabi","Konchuu","Explode Bug","Tame","Tsuuga","Gatsuuga","Soutourou","Konoha Renpuu","Konoha Senpuu","Omote Renge","Ura Renge","Konoha Genuriki Senpuu","Suna Shuirken","Suna Shushin","Sand Sphere","Sand Armor","Fire Armor","Sabaku Kyuu","Sabaku Sousou","Bee Sabaku Kyuu","Bee Sabaku Sousou","Shousen","Chakra No Mesu","Konchuu","Screw Nerves","Slice Tendons","Teleport","Fly","Bug Armor","Bug Kyuu","Bug Sousou","Bees","Explode Bee","Bee Wings","Counter","Blind","Sexy","Kage Shuriken","Kage Kunai","Tajuu Bunshin","Nisen Rendan","Cansel"))
					if("Focus")
						M.verbs += new /mob/Tenten/verb/Focus()
					if("Homing Shuriken")
						M.verbs += new /mob/Tenten/verb/HomingShuriken()
					if("Homing Kunai")
						M.verbs += new /mob/Tenten/verb/HomingKunai()
					if("Homing Windmill")
						M.verbs += new /mob/Tenten/verb/HomingWindmill()
					if("Kaiten")
						M.verbs += new /mob/hyuuga/verb/HakkeshouKaiten()
					if("Bee Sabaku Kyuu")
						M.verbs += new /mob/Kamizuri/verb/BeeSabakuKyuu()
					if("Bee Sabaku Sousou")
						M.verbs += new /mob/Kamizuri/verb/BeeSabakuSousou()
					if("Jyuuken")
						M.verbs += new /mob/hyuuga/verb/Jyuken()
					if("Hakke Kuushou")
						M.verbs += new /mob/hyuuga/verb/HakkeKuusho()
					if("Katon Ryuuka")
						M.verbs += new /mob/katon/verb/KatonRyuukanoJutsu()
					if("Suiton No Jutsu")
						M.verbs += new /mob/mist/verb/MistArmor()
					if("Ice Armor")
						M.verbs += new /mob/ice/verb/IceArmor()
					if("Rai No Jutsu")
						M.verbs += new /mob/rai/verb/RaiArmor()
					if("Zan No Jutsu")
						M.verbs += new /mob/sound/verb/ZanArmor()
					if("Katon Karyuu Endan")
						M.verbs += new /mob/katon/verb/KatonKaryuuEndan()
					if("Sensatsu Suishou")
						M.verbs += new /mob/haku/verb/SensatsuSuishou()
					if("Mist")
						M.verbs += new /mob/mist/verb/KirigakurenoJutsu()
					if("Mirriors")
						M.verbs += new /mob/haku/verb/MakyouHyoushou()
					if("Nikudan")
						M.verbs += new /mob/Akimichi/verb/NikudanSensha()
					if("Nikudan Hari")
						M.verbs += new /mob/Akimichi/verb/NikudanHariSensha()
					if("Bubun Baika")
						M.verbs += new /mob/Akimichi/verb/BabunBaikaNoJutsu()
					if("Kage Shibari")
						M.verbs += new /mob/nara/verb/kageshibari()
						M.verbs += new /mob/nara/verb/ExtendShadow()
						M.verbs += new /mob/nara/verb/RetractShadow()
					if("Kage Kubi Shibaru")
						M.verbs += new /mob/nara/verb/KageKubiShibaru()
					if("Bone Sword")
						M.verbs += new /mob/kaguyajutsu/verb/CreateBoneSword()
					if("Bone Whip")
						M.verbs += new /mob/kaguyajutsu/verb/CreateSpineWhip()
					if("Yanagi")
						M.verbs += new /mob/kaguyajutsu/verb/YanagiNoMai()
					if("Tsubaki")
						M.verbs += new /mob/kaguyajutsu/verb/TsubakiNoMai()
					if("Karamatsu")
						M.verbs += new /mob/kaguyajutsu/verb/KaramatsuNoMai()
					if("Teshi Sendan")
						M.verbs += new /mob/kaguyajutsu/verb/TeshiSendan()
					if("Tessenka")
						M.verbs += new /mob/kaguyajutsu/verb/TessenkaNoMai()
					if("Sawarabi")
						M.verbs += new /mob/kaguyajutsu/verb/Sawarabi()
					if("Konchuu")
						M.verbs += new /mob/aburame/verb/summonkonchuu()
						M.verbs += new /mob/aburame/verb/Placekonchuu()
						M.verbs += new /mob/aburame/verb/DestroyKonchuu()
					if("Explode Bug")
						M.verbs += new /mob/aburame/verb/ExplodeKonchuu()
					if("Tame")
						M.verbs += new /mob/inuzuka/verb/Tame()
					if("Tsuuga")
						M.verbs += new /mob/Inuzuka/verb/Gatsuuga()
					if("Gatsuuga")
						M.verbs += new /mob/Inuzuka/verb/Gatsuuga1()
					if("Soutourou")
						M.verbs += new /mob/Inuzuka/verb/Soutourou()
					if("Konoha Renpuu")
						M.verbs += new /mob/Lee/verb/KonohaReppu()
					if("Konoha Senpuu")
						M.verbs += new /mob/Lee/verb/KonohaSenpuu()
					if("Omote Renge")
						M.verbs += new /mob/Lee/verb/OmoteRenge()
					if("Ura Renge")
						M.verbs += new /mob/Lee/verb/UraRenge()
					if("Konoha Genuriki Senpuu")
						M.verbs += new /mob/Lee/verb/KonohaGenkurikiSenpuu()
					if("Suna Shuirken")
						M.verbs += new /mob/gaara/verb/SunaShuriken()
					if("Suna Shushin")
						M.verbs += new /mob/gaara/verb/SunaShushinNoJutsu()
					if("Sand Sphere")
						M.verbs += new /mob/gaara/verb/SandSphere()
					if("Sand Armor")
						M.verbs += new /mob/gaara/verb/SandArmor()
					if("Sabaku Kyuu")
						M.verbs += new /mob/gaara/verb/SabakuKyuu()
					if("Sabaku Sousou")
						M.verbs += new /mob/gaara/verb/SabakuSousou()
					if("Shousen")
						M.verbs += new /mob/medical/verb/Shousen_Jutsu()
					if("Chakra No Mesu")
						M.verbs += new /mob/medical/verb/ChakraNoMesu()
					if("Slice Tendons")
						M.verbs += new /mob/medical/verb/SliceTendons()
					if("Screw Nerves")
						M.verbs += new /mob/medical/verb/ScrewNerves()
					if("Fire Armor")
						M.verbs += new /mob/uchiha/verb/FireArmor()
					if("Hunter")
						M.verbs += new /mob/jutsu/verb/JourouSenbon()
					if("Missing")
						M.verbs+= new /mob/jutsu/verb/BakuretsuBunshin()
					if("Teleport")
						M.verbs += new /mob/nara/verb/kageteleport()
					if("Bee Armor")
						M.verbs += new /mob/Kamizuri/verb/BeeArmor()
					if("Bug Armor")
						M.verbs += new /mob/aburame/verb/BugArmor()
					if("Bug Kyuu")
						M.verbs += new /mob/aburame/verb/KonchuuKyuu()
					if("Bug Sousou")
						M.verbs += new /mob/aburame/verb/KonchuuSousou()
					if("Bees")
						M.verbs += new /mob/Kamizuri/verb/summonbees()
						M.verbs += new /mob/Kamizuri/verb/Placebee()
						M.verbs += new /mob/Kamizuri/verb/Destroybee()
					if("Explode Bee")
						M.verbs += new /mob/Kamizuri/verb/ExplodeBee()
					if("Blind")
						M.verbs += new /mob/nara/verb/kageblind()
					if("Sexy")
						M.verbs += new /mob/jutsu/verb/Sexy()
					if("Bee Wings")
						M.verbs += new /mob/Beeflight/verb/Fly()
					if("Fly")
						M.verbs += new /mob/flight/verb/Fly()
					if("Kage Shuriken")
						M.verbs += new /mob/shuriken/verb/kageshuriken()
					if("Kage Kunai")
						M.verbs += new /mob/kunai/verb/kagekunai()
					if("Tajuu Bunshin")
						M.verbs += new /obj/bunshins/TajuuKageBunshinNoJutsu/verb/TajuuKageBunshinNoJutsu()
					if("Nisen Rendan")
						M.verbs += new /mob/jutsu/verb/NisenRendan()
					if("Cancel")
						return

				usr<<"They Picked Their Jutsu."
				M<<"You have been promoted to the rank of Sannin by the kage!"
				world<<"<B><font size = 2>[M] is now a Sannin"
				M.rank = "Sannin"
				M.cap = SDcap
				M.verbs -= new /mob/Enforcer/verb/Jail()
				M.verbs -= new /mob/Enforcer/verb/UnJail()
				M.squads=1
				M.squad="[src.squad]"
				usr.recruits+=1
				var/obj/ANBUattacksuit/S = new/obj/ANBUattacksuit
				S.loc = M
				if(src.Village=="Leaf")
					src.ChakraC=100
					var/obj/Ranbu/R = new/obj/Ranbu
					R.loc=usr
				if(src.Village =="Sand")
					src.ChakraC=100
					var/obj/Sanbu/R = new/obj/Sanbu
					R.loc = src
				if(src.Village =="Sound")
					src.ChakraC=100
					var/obj/Danbu/R = new/obj/Danbu
					R.loc = src
				if(src.Village =="Grass")
					src.ChakraC=100
					var/obj/Ganbu/R = new/obj/Ganbu
					R.loc = src
				if(src.Village =="Rain")
					src.ChakraC=100
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = src
				if(src.Village =="Cloud")
					src.ChakraC=100
					var/obj/Yanbu/R = new/obj/Yanbu
					R.loc = src
				if(src.Village =="Mist")
					src.ChakraC=100
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = src
				if(src.Village =="Rock")
					src.ChakraC=100
					var/obj/Eanbu/R = new/obj/Eanbu
					R.loc = src
				if(src.Village =="Snow")
					src.ChakraC=100
					var/obj/Panbu/R = new/obj/Panbu
					R.loc = src
				if(src.Village =="Waterfall")
					src.ChakraC=100
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = src
					return

			else
				usr<<"They are not from your village or they are not strong enough for that rank."





		MakeANBUMember(mob/M in world)
			set category = "Staff"
			if(M.Village == usr.Village&&M.Mnin>=0&&M.Mtai>=0&&usr.Mgen>=0&&M.maxhealth>=0&&M.Mchakra>=0)
				switch(input("What Jutsu do you wish to give them?", text) in list("Focus","Homing Windmill","Homing Shuriken","Homing Kunai","Hunter","Missing","Zan No Jutsu","Bee Armor","Suiton No Jutsu","Kaiten","Ice Armor","Jyuuken","Hakke Kuushou","Katon Ryuuka","Rai No Jutsu","Katon Karyuu Endan","Sensatsu Suishou","Mist","Mirriors","Nikudan","Nikudan Hari","Bubun Baika","Kage Shibari","Kage Kubi Shibaru","Bone Sword","Bone Whip","Yanagi","Tsubaki","Karamatsu","Teshi Sendan","Tessenka","Sawarabi","Konchuu","Explode Bug","Tame","Tsuuga","Gatsuuga","Soutourou","Konoha Renpuu","Konoha Senpuu","Omote Renge","Ura Renge","Konoha Genuriki Senpuu","Suna Shuirken","Suna Shushin","Sand Sphere","Sand Armor","Fire Armor","Sabaku Kyuu","Sabaku Sousou","Bee Sabaku Kyuu","Bee Sabaku Sousou","Shousen","Chakra No Mesu","Konchuu","Screw Nerves","Slice Tendons","Teleport","Fly","Bug Armor","Bug Kyuu","Bug Sousou","Bees","Explode Bee","Bee Wings","Counter","Blind","Sexy","Kage Shuriken","Kage Kunai","Tajuu Bunshin","Nisen Rendan","Restore","Absorb","Oodama Rasengan","Fuuton RasenShuriken","Black Chidori","Cancel"))
					if("Restore")
						M.verbs += new /mob/medical/verb/Restore_Jutsu()
					if("Absorb")
						M.verbs += new /mob/medical/verb/ChakraAbsorb()
					if("Focus")
						M.verbs += new /mob/Tenten/verb/Focus()
					if("Homing Shuriken")
						M.verbs += new /mob/Tenten/verb/HomingShuriken()
					if("Homing Kunai")
						M.verbs += new /mob/Tenten/verb/HomingKunai()
					if("Homing Windmill")
						M.verbs += new /mob/Tenten/verb/HomingWindmill()
					if("Kaiten")
						M.verbs += new /mob/hyuuga/verb/HakkeshouKaiten()
					if("Bee Sabaku Kyuu")
						M.verbs += new /mob/Kamizuri/verb/BeeSabakuKyuu()
					if("Bee Sabaku Sousou")
						M.verbs += new /mob/Kamizuri/verb/BeeSabakuSousou()
					if("Jyuuken")
						M.verbs += new /mob/hyuuga/verb/Jyuken()
					if("Hakke Kuushou")
						M.verbs += new /mob/hyuuga/verb/HakkeKuusho()
					if("Katon Ryuuka")
						M.verbs += new /mob/katon/verb/KatonRyuukanoJutsu()
					if("Suiton No Jutsu")
						M.verbs += new /mob/mist/verb/MistArmor()
					if("Ice Armor")
						M.verbs += new /mob/ice/verb/IceArmor()
					if("Rai No Jutsu")
						M.verbs += new /mob/rai/verb/RaiArmor()
					if("Zan No Jutsu")
						M.verbs += new /mob/sound/verb/ZanArmor()
					if("Katon Karyuu Endan")
						M.verbs += new /mob/katon/verb/KatonKaryuuEndan()
					if("Sensatsu Suishou")
						M.verbs += new /mob/haku/verb/SensatsuSuishou()
					if("Mist")
						M.verbs += new /mob/mist/verb/KirigakurenoJutsu()
					if("Mirriors")
						M.verbs += new /mob/haku/verb/MakyouHyoushou()
					if("Nikudan")
						M.verbs += new /mob/Akimichi/verb/NikudanSensha()
					if("Nikudan Hari")
						M.verbs += new /mob/Akimichi/verb/NikudanHariSensha()
					if("Bubun Baika")
						M.verbs += new /mob/Akimichi/verb/BabunBaikaNoJutsu()
					if("Kage Shibari")
						M.verbs += new /mob/nara/verb/kageshibari()
						M.verbs += new /mob/nara/verb/ExtendShadow()
						M.verbs += new /mob/nara/verb/RetractShadow()
					if("Kage Kubi Shibaru")
						M.verbs += new /mob/nara/verb/KageKubiShibaru()
					if("Bone Sword")
						M.verbs += new /mob/kaguyajutsu/verb/CreateBoneSword()
					if("Bone Whip")
						M.verbs += new /mob/kaguyajutsu/verb/CreateSpineWhip()
					if("Yanagi")
						M.verbs += new /mob/kaguyajutsu/verb/YanagiNoMai()
					if("Tsubaki")
						M.verbs += new /mob/kaguyajutsu/verb/TsubakiNoMai()
					if("Karamatsu")
						M.verbs += new /mob/kaguyajutsu/verb/KaramatsuNoMai()
					if("Teshi Sendan")
						M.verbs += new /mob/kaguyajutsu/verb/TeshiSendan()
					if("Tessenka")
						M.verbs += new /mob/kaguyajutsu/verb/TessenkaNoMai()
					if("Sawarabi")
						M.verbs += new /mob/kaguyajutsu/verb/Sawarabi()
					if("Konchuu")
						M.verbs += new /mob/aburame/verb/summonkonchuu()
						M.verbs += new /mob/aburame/verb/Placekonchuu()
						M.verbs += new /mob/aburame/verb/DestroyKonchuu()
					if("Explode Bug")
						M.verbs += new /mob/aburame/verb/ExplodeKonchuu()
					if("Tame")
						M.verbs += new /mob/inuzuka/verb/Tame()
					if("Tsuuga")
						M.verbs += new /mob/Inuzuka/verb/Gatsuuga()
					if("Gatsuuga")
						M.verbs += new /mob/Inuzuka/verb/Gatsuuga1()
					if("Soutourou")
						M.verbs += new /mob/Inuzuka/verb/Soutourou()
					if("Konoha Renpuu")
						M.verbs += new /mob/Lee/verb/KonohaReppu()
					if("Konoha Senpuu")
						M.verbs += new /mob/Lee/verb/KonohaSenpuu()
					if("Omote Renge")
						M.verbs += new /mob/Lee/verb/OmoteRenge()
					if("Ura Renge")
						M.verbs += new /mob/Lee/verb/UraRenge()
					if("Konoha Genuriki Senpuu")
						M.verbs += new /mob/Lee/verb/KonohaGenkurikiSenpuu()
					if("Suna Shuirken")
						M.verbs += new /mob/gaara/verb/SunaShuriken()
					if("Suna Shushin")
						M.verbs += new /mob/gaara/verb/SunaShushinNoJutsu()
					if("Sand Sphere")
						M.verbs += new /mob/gaara/verb/SandSphere()
					if("Sand Armor")
						M.verbs += new /mob/gaara/verb/SandArmor()
					if("Sabaku Kyuu")
						M.verbs += new /mob/gaara/verb/SabakuKyuu()
					if("Sabaku Sousou")
						M.verbs += new /mob/gaara/verb/SabakuSousou()
					if("Shousen")
						M.verbs += new /mob/medical/verb/Shousen_Jutsu()
					if("Chakra No Mesu")
						M.verbs += new /mob/medical/verb/ChakraNoMesu()
					if("Slice Tendons")
						M.verbs += new /mob/medical/verb/SliceTendons()
					if("Screw Nerves")
						M.verbs += new /mob/medical/verb/ScrewNerves()
					if("Fire Armor")
						M.verbs += new /mob/uchiha/verb/FireArmor()
					if("Konchuu")
						M.verbs += new /mob/aburame/verb/summonkonchuu()
						M.verbs += new /mob/aburame/verb/Placekonchuu()
						M.verbs += new /mob/aburame/verb/DestroyKonchuu()
					if("Hunter")
						M.verbs += new /mob/jutsu/verb/JourouSenbon()
					if("Missing")
						M.verbs+= new /mob/jutsu/verb/BakuretsuBunshin()
					if("Teleport")
						M.verbs += new /mob/nara/verb/kageteleport()
					if("Bee Armor")
						M.verbs += new /mob/Kamizuri/verb/BeeArmor()
					if("Bug Armor")
						M.verbs += new /mob/aburame/verb/BugArmor()
					if("Bug Kyuu")
						M.verbs += new /mob/aburame/verb/KonchuuKyuu()
					if("Bug Sousou")
						M.verbs += new /mob/aburame/verb/KonchuuSousou()
					if("Bees")
						M.verbs += new /mob/Kamizuri/verb/summonbees()
						M.verbs += new /mob/Kamizuri/verb/Placebee()
						M.verbs += new /mob/Kamizuri/verb/Destroybee()
					if("Explode Bee")
						M.verbs += new /mob/Kamizuri/verb/ExplodeBee()
					if("Blind")
						M.verbs += new /mob/nara/verb/kageblind()
					if("Sexy")
						M.verbs += new /mob/jutsu/verb/Sexy()
					if("Bee Wings")
						M.verbs += new /mob/Beeflight/verb/Fly()
					if("Fly")
						M.verbs += new /mob/flight/verb/Fly()
					if("Kage Shuriken")
						M.verbs += new /mob/shuriken/verb/kageshuriken()
					if("Kage Kunai")
						M.verbs += new /mob/kunai/verb/kagekunai()
					if("Tajuu Bunshin")
						M.verbs += new /obj/bunshins/TajuuKageBunshinNoJutsu/verb/TajuuKageBunshinNoJutsu()
					if("Nisen Rendan")
						M.verbs += new /mob/jutsu/verb/NisenRendan()
					if("Oodama Rasengan")
						M.verbs += new /mob/jutsu/verb/OodamaRasengan()
					if("Fuuton RasenShuriken")
						M.verbs += new /mob/jutsu/verb/FuutonRasenshuriken()
					if("Black Chidori")
						M.verbs += new /mob/jutsu/verb/BlackChidori()
					if("Cancel")
						return
				usr<<"They picked their jutsu."
				M<<"You have been promoted to the rank of ANBU by the kage!"
				world<<"<font size = 3><font color = silver>[M] is now a ANBU"
				M.rank = "ANBU"
				M.cap = Acap
				var/obj/Suit1/S = new/obj/Suit1
				S.loc = M
				if(src.Village=="Leaf")
					M.ChakraC=100
					M.squad="Leaf ANBU"
					M.squads=1
					var/obj/Ranbu/R = new/obj/Ranbu
					R.loc=M
				if(src.Village =="Sand")
					M.ChakraC=100
					M.squad="Sand ANBU"
					M.squads=1
					var/obj/Sanbu/R = new/obj/Sanbu
					R.loc = M
				if(src.Village =="Sound")
					M.ChakraC=100
					M.squad="Sound ANBU"
					M.squads=1
					var/obj/Danbu/R = new/obj/Danbu
					R.loc = M
				if(src.Village =="Grass")
					M.ChakraC=100
					M.squad="Grass ANBU"
					M.squads=1
					var/obj/Ganbu/R = new/obj/Ganbu
					R.loc = M
				if(src.Village =="Rain")
					M.ChakraC=100
					M.squad="Rain ANBU"
					M.squads=1
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = M
				if(src.Village =="Cloud")
					M.ChakraC=100
					M.squad="Cloud ANBU"
					M.squads=1
					var/obj/Yanbu/R = new/obj/Yanbu
					R.loc = M
				if(src.Village =="Mist")
					M.ChakraC=100
					M.squad="Mist ANBU"
					M.squads=1
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = M
				if(src.Village =="Rock")
					M.ChakraC=100
					M.squad="Rock ANBU"
					M.squads=1
					var/obj/Eanbu/R = new/obj/Eanbu
					R.loc = M
				if(src.Village =="Snow")
					M.ChakraC=100
					M.squad="Snow ANBU"
					M.squads=1
					var/obj/Panbu/R = new/obj/Panbu
					R.loc = M
				if(src.Village =="Waterfall")
					M.ChakraC=100
					M.squad="Waterfall ANBU"
					M.squads=1
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = M
				if(src.Village =="Dark")
					M.ChakraC=100
					M.squad="Dark ANBU"
					M.squads=1
					var/obj/Darkanbu/R = new/obj/Darkanbu
					R.loc = M
				if(src.Village =="Moon")
					M.ChakraC=100
					M.squad="Moon ANBU"
					M.squads=1
					var/obj/Moonanbu/R = new/obj/Moonanbu
					R.loc = M


		MakeChuunin(mob/M in world)
			set category = "Staff"
			if(usr.Mnin>=1000&&usr.Mtai>=1000&&usr.Mgen>=1000)
				world<<"<font size = 1><font color = green>[M] is now a Chuunin"
				M.rank = "Chuunin"
				M.cap = Ccap
				M.verbs -= new /mob/Enforcer/verb/Jail()
				M.verbs -= new /mob/Enforcer/verb/UnJail()
				if(M.Village =="Snow")
					var/obj/Snowvest/B = new/obj/Snowvest
					B.loc = M
				if(M.Village =="Leaf")
					var/obj/ChuuninVest/B = new/obj/ChuuninVest
					B.loc = M
				if(M.Village =="Rain")
					var/obj/RChuuninVest/B = new/obj/RChuuninVest
					B.loc = M
				if(M.Village =="Sand")
					var/obj/SChuuninVest/B = new/obj/SChuuninVest
					B.loc = M
				if(M.Village =="Rock")
					var/obj/EChuuninVest/B = new/obj/EChuuninVest
					B.loc = M
				if(M.Village =="Mist")
					var/obj/MChuuninVest/B = new/obj/MChuuninVest
					B.loc = M
				if(M.Village =="Cloud")
					var/obj/LChuuninVest/B = new/obj/LChuuninVest
					B.loc = M
				if(M.Village == "Grass")
					var/obj/GChuuninVest/B = new/obj/GChuuninVest
					B.loc = M
				if(M.Village == "Sound")
					var/obj/SoundChuuninVest/B = new/obj/SoundChuuninVest
					B.loc = M
				if(M.Village =="Waterfall")
					var/obj/WChuuninVest/B = new/obj/WChuuninVest
					B.loc = M
				if(M.Village =="Dark")
					var/obj/DarkChuuninVest/B = new/obj/DarkChuuninVest
					B.loc = M
				if(M.Village =="Star")
					var/obj/StarChuuninVest/B = new/obj/StarChuuninVest
					B.loc = M
				if(M.Village =="Sun")
					var/obj/SunChuuninVest/B = new/obj/SunChuuninVest
					B.loc = M
					B.loc = M
				if(M.Village =="Moon")
					var/obj/MoonChuuninVest/B = new/obj/MoonChuuninVest
					B.loc = M
			else
				M<<"Sum thing"

		MakeGenin(mob/M in world)
			set category = "Staff"
			world<<"<B><font color = aqua>[M] Is now Genin"
			M.rank = "Genin"
			M.cap = Gcap
			M.verbs -= new /mob/Enforcer/verb/Jail()
			M.verbs -= new /mob/Enforcer/verb/UnJail()
			var/obj/Headband/B = new/obj/Headband
			B.loc = M
		MakeLeaf(mob/M in world)
			set category = "Ranks"
			M.Village = "Leaf"
			M.verbs += new /mob/katon/verb/KatonHousenka()
			M.verbs += new /mob/uchiha/verb/FireArmor()
			M.verbs += new /mob/katon/verb/KatonGoukakyuu()
			M.verbs += new /mob/katon/verb/KatonKaryuuEndan()
			M.verbs += new /mob/katon/verb/KatonRyuukanoJutsu()
		MakeGrass(mob/M in world)
			set category = "Ranks"
			M.Village = "Grass"
			M.verbs += new /mob/katon/verb/Katonheki()
			M.verbs += new /mob/katon/verb/Karyuudan()
			M.verbs += new /mob/katon/verb/KatonGoukakyuu()
			M.verbs += new /mob/katon/verb/KatonHousenka()
		MakeMist(mob/M in world)
			set category = "Ranks"
			M.Village = "Mist"
			M.verbs += new /mob/Suiton/verb/SuitonSuikoudannoJutsu()
			M.verbs += new /mob/mist/verb/KirigakurenoJutsu()
			M.verbs += new /mob/mist/verb/MistArmor()
			M.verbs += new /mob/Suiton/verb/SuitonSuiryuudannoJutsu()
			M.verbs += new /mob/suiton/verb/SuirouNoJutsu()
		MakeCloud(mob/M in world)
			set category = "Ranks"
			M.Village = "Cloud"
			M.verbs += new /mob/flight/verb/Cloud()
			M.verbs += new /mob/rai/verb/Raikyuu()
			M.verbs += new /mob/rai/verb/RaiArmor()
			M.verbs += new /mob/rai/verb/RairyuuNoTatsumaki()
			M.verbs += new /mob/rai/verb/Ikazuchi_No_Kiba()
		MakeRock(mob/M in world)
			set category = "Ranks"
			M.Village = "Rock"
			M.verbs += new /mob/doton/verb/Doroudorno()
			M.verbs += new /mob/doton/verb/DotonSousou()
			M.verbs += new /mob/doton/verb/DotonKyuu()
			M.verbs += new /mob/doton/verb/DotonDoryuuheki()
			M.verbs += new /mob/doton/verb/DotonDoryoDango()
		MakeSand(mob/M in world)
			set category ="Ranks"
			M.Village = "Sand"
			M.verbs += new /mob/fuuton/verb/FuutonKazeDangan()
			M.verbs += new /mob/fuuton/verb/NinpouKamaitachi()
			M.verbs += new /mob/fuuton/verb/FuutonRenkuudan()
			M.verbs += new /mob/fuuton/verb/Fuuton_Daitoppa()
		MakeRain(mob/M in world)
			set category = "Ranks"
			M.Village = "Rain"
			M.verbs += new /mob/rain/verb/JouroSenban()
			M.verbs += new /mob/Suiton/verb/SuitonDaibakufunoJutsu()
			M.verbs += new /mob/suiton/verb/SuitonDoryuudan()
			M.verbs += new /mob/suiton/verb/RainArmor()
			M.verbs += new /obj/bunshins/SuitonBunshinnojutsu/verb/SuitonBunshinNoJutsu()
		MakeSound(mob/M in world)
			set category = "Ranks"
			M.Village = "Sound"
			M.verbs += new /mob/sound/verb/Zankuuha()
			M.verbs += new /mob/sound/verb/Seneijashu()
			M.verbs += new /mob/sound/verb/ZanArmor()
			M.verbs += new /mob/sound/verb/Zankyokukuuha()
			M.verbs += new /mob/sound/verb/Kyoumeisen()
		MakeSnow(mob/M in world)
			set category = "Ranks"
			M.Village = "Snow"
			M.verbs += new /mob/ice/verb/IceArmor()
			M.verbs += new /mob/haku/verb/MakyouHyoushou()
			M.verbs += new /mob/Juvenile_Ice/verb/FutagozaNoJutsu()
			M.verbs += new /mob/Makyou/verb/MakyouSuiryuudannoJutsu()
			M.verbs += new /mob/Makyou/verb/MakyouSuikoudannoJutsu()
		MakeWaterfall(mob/M in world)
			set category = "Ranks"
			M.Village = "Waterfall"
			M.verbs += new /mob/suiton/verb/SuitonArmor()
			M.verbs += new /mob/suiton/verb/Suishouha()
			M.verbs += new /mob/suiton/verb/SuitonSuishouha()
			M.verbs += new /mob/suiton/verb/SuitonKyuu()
			M.verbs += new /mob/suiton/verb/SuitonSousou()
		MakeDark(mob/M in world)
			set category = "Ranks"
			M.Village = "Dark"
			M.verbs += new /mob/Dark/verb/Aura()
			M.verbs += new /mob/Dark/verb/YamiShuuha()
			M.verbs += new /mob/Dark/verb/ShadowFists()
			M.verbs += new /mob/Dark/verb/YamiTeleport()
			M.verbs += new /mob/Dark/verb/YamiHeki()
			M.verbs += new /mob/Dark/verb/YamiBlade()
		MakeMoon(mob/M in world)
			set category = "Ranks"
			M.Village="Moon"
			M.verbs += new /mob/Moon/verb/MAura()
			M.verbs += new /mob/Moon/verb/TsukiShuuha()
			M.verbs += new /mob/Moon/verb/MoonArmor()
			M.verbs += new /mob/Moon/verb/Tsukimari()
			M.verbs += new /mob/Moon/verb/MoonShield()
			var/obj/Moonjounin/B = new/obj/Moonjounin
			B.loc = M
			M<<"Welcome to Moon"
			usr<<"You recruited [M] into Moon."
		MakeSun(mob/M in world)
			set category = "Ranks"
			M.Village="Sun"
			M.verbs += new /mob/Sun/verb/Aura()
			M.verbs += new /mob/Sun/verb/TaiyouFlare()
			M.verbs += new /mob/Sun/verb/TaiyouryuuNoTatsumaki()
			M.verbs += new /mob/Sun/verb/TaiyouGoukakyuu()
			M.verbs += new /mob/Sun/verb/TaiyouCombustion()
			var/obj/SunSuit/B = new/obj/SunSuit
			B.loc = M
			M<<"Welcome to Sun! "
			usr<<"You recruited [M] into Sun."
		MakeStar(mob/M in world)
			set category = "Ranks"
			M.Village="Star"
			M.verbs += new /mob/nara/verb/kageteleport()
			M.verbs += new /mob/star/verb/Aura()
			M.verbs += new /mob/star/verb/StarDragon()
			M.verbs += new /mob/star/verb/Peacock()
			var/obj/StarSuit/B = new/obj/StarSuit
			B.loc = M
			M<<"Welcome to Star! You have learned all the Star Jutsus!"
			usr<<"You recruited [M] into Star."
		MakeLeafkage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Leaf")
				M<<"You have been made Hokage!"
				world<<"[M] is now Hokage!"
				M.rank = "Kage"
				M.cap = Mcap
				M.squads=1
				M.squad="of Leaf"
				var/obj/HokageHat/B = new/obj/HokageHat
				B.loc = M
				var/obj/HokageSuit/C = new/obj/HokageSuit
				C.loc = M
				M.verbs += typesof(/mob/hokage/verb)
			else
				usr<<"Their not from the village of Leaf."

		MakeStarkage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Star")
				M<<"You have been made Hoshikage!"
				world<<"[M] is now Hoshikage!"
				M.rank = "Kage"
				M.cap = Mcap
				M.squads=1
				M.squad="of Star"
				var/obj/HoshikageHat/B = new/obj/HoshikageHat
				B.loc = M
				var/obj/HoshikageSuit/C = new/obj/HoshikageSuit
				C.loc = M
				M.verbs += typesof(/mob/hokage/verb)
			else
				usr<<"Their not from the village of Star."

		MakeSandkage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Sand")
				M<<"You have been made Kazekage!"
				world<<"[M] is now Kazekage!"
				M.rank = "Kage"
				M.cap =  Mcap
				M.squads=1
				M.squad="pf Sand"
				var/obj/KazekageHat/B = new/obj/KazekageHat
				B.loc = M
				var/obj/KazekageSuit/C = new/obj/KazekageSuit
				C.loc = M
				M.verbs += typesof(/mob/hokage/verb)
			else
				usr<<"Their not from the village of Sand."

		MakeCloudkage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Cloud")
				M<<"You have been made Raikage!"
				world<<"[M] is now Raikage!"
				M.rank = "Kage"
				M.cap =  Mcap
				M.squads=1
				M.squad="pf Cloud"
				var/obj/RaikageHat/B = new/obj/RaikageHat
				B.loc = M
				var/obj/RaikageSuit/C = new/obj/RaikageSuit
				C.loc = M
				M.verbs += typesof(/mob/hokage/verb)
			else
				usr<<"Their not from the village of Cloud."

		MakeRockkage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Rock")
				M<<"You have been made Tsuchikage!"
				world<<"[M] is now Tsuchikage!"
				M.rank = "Kage"
				M.cap =  Mcap
				M.squads=1
				M.squad="of Rock"
				var/obj/TsuchikageHat/B = new/obj/TsuchikageHat
				B.loc = M
				var/obj/TsuchikageSuit/C = new/obj/TsuchikageSuit
				C.loc = M
				M.verbs += typesof(/mob/hokage/verb)
			else
				usr<<"Their not from the village of Rock."

		MakeMistkage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Mist")
				M<<"You have been made Mizukage!"
				world<<"[M] is now Mizukage!"
				M.rank = "Kage"
				M.cap =  Mcap
				M.squads=1
				M.squad="of Mist"
				var/obj/MizukageHat/B = new/obj/MizukageHat
				B.loc = M
				var/obj/MizukageSuit/C = new/obj/MizukageSuit
				C.loc = M
				M.verbs += typesof(/mob/hokage/verb)
			else
				usr<<"Their not from the village of Mist."

		MakeSoundkage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Sound")
				M<<"You have been made Otokage!"
				world<<"[M] is now Otokage!"
				M.rank = "Kage"
				M.cap =  Mcap
				M.squads=1
				M.squad="of Sound"
				var/obj/OtokageHat/B = new/obj/OtokageHat
				B.loc = M
				var/obj/OtokageSuit/C = new/obj/OtokageSuit
				C.loc = M
				M.verbs += typesof(/mob/hokage/verb)
			else
				usr<<"Their not from the village of Sound."

		MakeRainkage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Rain")
				M<<"You have been made Amekage!"
				world<<"[M] is now Amekage!"
				M.rank = "Kage"
				M.squads=1
				M.squad="of Rain"
				M.cap =  Mcap
				var/obj/AmekageHat/B = new/obj/AmekageHat
				B.loc = M
				var/obj/AmekageSuit/C = new/obj/AmekageSuit
				C.loc = M
				M.verbs += typesof(/mob/hokage/verb)
			else
				usr<<"Their not from the village of Rain."

		MakeWaterkage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Waterfall")
				M<<"You have been made Enukage!"
				world<<"[M] is now Enukage!"
				M.rank = "Kage"
				M.squads=1
				M.squad="of Waterfall"
				M.cap =  Mcap
				var/obj/WaterLSuit/B = new/obj/WaterLSuit
				B.loc = M
				M.verbs += typesof(/mob/hokage/verb)
			else
				usr<<"Their not from the village of Water Fall."

		MakeGrasskage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Grass")
				M<<"You have been made Fumakage!"
				world<<"[M] is now Fumakage!"
				M.rank = "Kage"
				M.cap =  Mcap
				M.squads=1
				M.squad="of Grass"
				var/obj/GrassLSuit/B = new/obj/GrassLSuit
				B.loc = M
				M.verbs += typesof(/mob/hokage/verb)
			else
				usr<<"Their not from the village of Grass."

		MakeSnowKage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Snow")
				M<<"You have been made Sorukage!"
				world<<"[M] is now Sorukage!"
				M.rank = "Kage"
				M.cap =  Mcap
				M.squads=1
				M.squad="of Snow"
				var/obj/SnowLSuit/B = new/obj/SnowLSuit
				B.loc = M
				M.verbs += typesof(/mob/hokage/verb)
			else
				usr<<"Their not from the village of Snow."

		MakeYamikage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Dark")
				M<<"You have been made Yamikage!"
				world<<"[M] is now Dark's Yamikage!"
				M.rank = "Kage"
				M.cap =  Mcap
				M.GM=0
				M.squads=1
				M.squad="of Dark"
				M.verbs += typesof(/mob/hokage/verb)
			else
				usr<<"Their not from the village of Dark."

		MakeTaiyoukage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Sun")
				M<<"You have been made Taiyoukage!"
				world<<"[M] is now Sun's Taiyoukage!"
				M.rank = "Kage"
				M.cap =  Mcap
				M.GM=0
				M.squads=1
				M.squad="of Sun"
				M.verbs += typesof(/mob/hokage/verb)
			else
				usr<<"Their not from the village of Sun."
		MakeMoonKage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Moon")
				M<<"You have been made Moonkage!"
				world<<"[M] is now Moons Kage!"
				M.rank = "Kage"
				M.cap =  Mcap
				M.GM=0
				M.squads=1
				M.squad="of Moon"
				M.verbs += typesof(/mob/hokage/verb)
			else
				usr<<"Their not from the village of Sun."
		Remove_Kage(mob/M in world)
			set category = "Ranks"
			if(M.rank == "Kage")
				M<<"You have been removed of Kage!"
				M.rank = "Jounin"
				M.cap = Jcap
				M.GM=0
				M.squads=0
				M.squad=""
				M.verbs -= typesof(/mob/hokage/verb)

		MakeAkatLeader(mob/M in world)
			set category="Staff"
			if(M.rank=="Missing"&&M.Mtai>=0&&M.Mnin>=0&&M.Mgen>=0&&M.maxhealth>=0&&M.Mchakra>=0)
				M.Village="<FONT COLOR=#ff8c00>A</FONT><FONT COLOR=#faab39>k</FONT><FONT COLOR=#f4ca72>a</FONT><FONT COLOR=#eee8aa>t</FONT><FONT COLOR=#f3c892>s</FONT><FONT COLOR=#f7a679>u</FONT><FONT COLOR=#fc8560>k</FONT><FONT COLOR=#ff6347>i</FONT></FONT>"
				world<<"<B><font size = 2><font color = yellow> [M] Is now leader of akat!!!"
				var/obj/AKAH/H = new()
				var/obj/AKAS/S = new()
				H.loc=M
				S.loc=M
				M.akatsukileader=1
				M.akatsukimember=1
				M.cap=AKcap
				M.verbs += /mob/akatsuki/verb/InviteA
				M.verbs += /mob/akatsuki/verb/BootA
				M.squad=""
			else
				usr<< "[M] Is akat leader i think"
				M<< "Is akat leader i think"
		MakeSoundLeader(mob/M in world)
			set category="Staff"
			if(M.rank=="Missing"&&M.Mtai>=0&&M.Mnin>=0&&M.Mgen>=0&&M.maxhealth>=0&&M.Mchakra>=0&&M.kills>=0)
				var/obj/SOSuit/S = new()
				S.loc=M
				M.Village="<FONT COLOR=#483d8b>S</FONT><FONT COLOR=#484690>o</FONT><FONT COLOR=#484f96>u</FONT><FONT COLOR=#48579b>n</FONT><FONT COLOR=#4860a0>d</FONT><FONT COLOR=#4769a5> </FONT><FONT COLOR=#4772ab>O</FONT><FONT COLOR=#467ab0>r</FONT><FONT COLOR=#4682b4>g</FONT><FONT COLOR=#4483ab>a</FONT><FONT COLOR=#4184a0>n</FONT><FONT COLOR=#3f8596>i</FONT><FONT COLOR=#3c868b>z</FONT><FONT COLOR=#398881>a</FONT><FONT COLOR=#368976>t</FONT><FONT COLOR=#348a6c>i</FONT><FONT COLOR=#318b61>on</FONT>"
				world<<"<B><font size = 2><font color = yellow> [M] Is now the SO LEADER!!"
				M.soundleader=1
				M.soundmember=1
				M.cap=AKcap
				M.verbs += /mob/sound/verb/InviteS
				M.verbs += /mob/sound/verb/BootS
				M.squad=""
			else
				usr<<"[M] is leader"
				M<< "is leader"
		Make7SwordsmenLeader(mob/M in world)
			set category="Staff"
			if(M.rank=="Missing"&&M.Mtai>=0&&M.Mnin>=0&&M.Mgen>=0&&M.maxhealth>=0&&M.Mchakra>=0&&M.kills>=0)
				M.Village="<FONT COLOR=#008b8b>7</FONT><FONT COLOR=#00699c>S</FONT><FONT COLOR=#0046ad>w</FONT><FONT COLOR=#0023bd>o</FONT><FONT COLOR=#0000cd>r</FONT><FONT COLOR=#3314b3>d</FONT><FONT COLOR=#662898>s</FONT><FONT COLOR=#9a3c7d>m</FONT><FONT COLOR=#cd5064>e</FONT><FONT COLOR=#ff6347>n</FONT></FONT>"
				world<<"<font size = 2><font color = yellow>[M] is the 7swordsmen leader"
				var/obj/Kisamesword/H = new()
				var/obj/MistSage/S = new()
				H.loc=H
				S.loc=S
				M.swordsmenleader=1
				M.swordsmenmember=1
				M.cap=AKcap
				M.verbs += /mob/swordsmen/verb/InviteA
				M.verbs += /mob/swordsmen/verb/BootA
				M.squad=""
			else
				usr<<"[M] is leader"
				M<< "is leader"
		MakePoliceLeader(mob/M in world)
			set category="Staff"
			if(M.rank=="Missing"&&M.Mtai>=0&&M.Mnin>=0&&M.Mgen>=0&&M.maxhealth>=0&&M.Mchakra>=0&&M.kills>=0)
				M.Village="<FONT COLOR=#5f9ea0>P</FONT><FONT COLOR=#708688>o</FONT><FONT COLOR=#816d6e>l</FONT><FONT COLOR=#915455>i</FONT><FONT COLOR=#a23b3b>c</FONT><FONT COLOR=#b22222>e</FONT><FONT COLOR=#a72e2e> </FONT><FONT COLOR=#9a3a3a>F</FONT><FONT COLOR=#8e4646>o</FONT><FONT COLOR=#825252>r</FONT><FONT COLOR=#755e5e>c</FONT><FONT COLOR=#696969>e</FONT></FONT>"
				world<<"<B><font color = yellow>[M] Is now PoliceForceLeader"
				var/obj/PoliceCap/H = new()
				var/obj/PoliceCap/S = new()
				H.loc=M
				S.loc=M
				M.rank="Police Force Leader"
				M.policeleader=1
				M.policemember=1
				M.cap=AKcap
				M.verbs += /mob/police/verb/InviteA
				M.verbs += /mob/police/verb/BootA
				M.squad=""
			else
				usr<<"[M] is leader"
				M<< "is leader"

		MakeHosage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Leaf"&&M.Mnin>=0&&M.Mtai>=0&&M.Mgen>=0&&M.Mchakra>=0&&M.maxhealth>=0)
				M<<"You have been made Hosage!"
				world<<"[M] is now Hosage!"
				var/obj/LeafSage/S = new/obj/LeafSage
				S.loc=M
				M.rank = "Sage"
				M.cap = Mcap
				M.GM=1
				M.squads=1
				M.squad="Leaf Shadows"
				M.verbs += typesof(/mob/Sage/verb)
			else
				usr<<"Their not from the village of Leaf."

		MakeHoshisage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Star"&&M.Mnin>=0&&M.Mtai>=0&&M.Mgen>=0&&M.Mchakra>=0&&M.maxhealth>=0)
				M<<"You have been made Hoshisage!"
				world<<"[M] is now Hoshisage!"
				var/obj/StarSage/S = new/obj/StarSage
				S.loc=M
				M.rank = "Sage"
				M.cap = Mcap
				M.GM=1
				M.squads=1
				M.squad="Star Shadows"
				M.verbs += typesof(/mob/Sage/verb)
			else
				usr<<"Their not from the village of Star."

		MakeKazesage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Sand"&&M.Mnin>=0&&M.Mtai>=0&&M.Mgen>=0&&M.Mchakra>=0&&M.maxhealth>=0)
				M<<"You have been made Kazesage!"
				world<<"[M] is now Kazekage!"
				var/obj/SandSage/S = new/obj/SandSage
				S.loc=M
				M.rank = "Sage"
				M.cap =  Mcap
				M.GM=1
				M.squads=1
				M.squad="Sand Shadows"
				M.verbs += typesof(/mob/Sage/verb)
			else
				usr<<"Their not from the village of Sand."

		MakeTsukisage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Moon"&&M.Mnin>=0&&M.Mtai>=0&&M.Mgen>=0&&M.Mchakra>=0&&M.maxhealth>=0)
				M<<"You have been made Tsukisage!"
				world<<"[M] is now Tsukisage!"
				M.rank = "Sage"
				M.cap =  Mcap
				M.GM=1
				M.squads=1
				M.squad="Moon Shadows"
				M.verbs += typesof(/mob/Sage/verb)
			else
				usr<<"Their not from the village of Moon."

		MakeRaisage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Cloud"&&M.Mnin>=0&&M.Mtai>=0&&M.Mgen>=0&&M.Mchakra>=0&&M.maxhealth>=0)
				M<<"You have been made Raisage!"
				world<<"[M] is now Raisage!"
				var/obj/CloudSage/S = new/obj/CloudSage
				S.loc=M
				M.rank = "Sage"
				M.GM=1
				M.cap =  Mcap
				M.squads=1
				M.squad="Cloud Shadows"
				M.verbs += typesof(/mob/Sage/verb)
			else
				usr<<"Their not from the village of Cloud."

		MakeTsuchisage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Rock"&&M.Mnin>=0&&M.Mtai>=0&&M.Mgen>=0&&M.Mchakra>=0&&M.maxhealth>=0)
				M<<"You have been made Tsuchisage!"
				world<<"[M] is now Tsuchisage!"
				var/obj/RockSage/S = new/obj/RockSage
				S.loc=M
				M.rank = "Sage"
				M.cap =  Mcap
				M.GM=1
				M.squads=1
				M.squad="Rock Shadows"
				M.verbs += typesof(/mob/Sage/verb)
			else
				usr<<"Their not from the village of Rock."

		MakeMizusage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Mist"&&M.Mnin>=0&&M.Mtai>=0&&M.Mgen>=0&&M.Mchakra>=0&&M.maxhealth>=0)
				M<<"You have been made Mizusage!"
				world<<"[M] is now Mizusage!"
				var/obj/MistSage/S = new/obj/MistSage
				S.loc=M
				M.rank = "Sage"
				M.cap =  Mcap
				M.GM=1
				M.squads=1
				M.squad="Mist Shadows"
				M.verbs += typesof(/mob/Sage/verb)
			else
				usr<<"Their not from the village of Mist."

		MakeOtosage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Sound"&&M.Mnin>=0&&M.Mtai>=0&&M.Mgen>=0&&M.Mchakra>=0&&M.maxhealth>=0)
				M<<"You have been made Otosage!"
				var/obj/SoundSage/S = new/obj/SoundSage
				S.loc=M
				world<<"[M] is now Otosage!"
				M.rank = "Sage"
				M.cap =  Mcap
				M.GM=1
				M.squads=1
				M.squad="Sound Shadows"
				M.verbs += typesof(/mob/Sage/verb)
			else
				usr<<"Their not from the village of Sound."

		MakeAmesage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Rain"&&M.Mnin>=0&&M.Mtai>=0&&M.Mgen>=0&&M.Mchakra>=0&&M.maxhealth>=0)
				M<<"You have been made Amesage!"
				var/obj/RainSage/S = new/obj/RainSage
				S.loc=M
				world<<"[M] is now Amesage!"
				M.rank = "Sage"
				M.GM=1
				M.squads=1
				M.squad="Rain Shadows"
				M.cap =  Mcap
				M.verbs += typesof(/mob/Sage/verb)
			else
				usr<<"Their not from the village of Rain."

		MakeWaterfallSage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Waterfall"&&M.Mnin>=0&&M.Mtai>=0&&M.Mgen>=0&&M.Mchakra>=0&&M.maxhealth>=0)
				M<<"You have been made Sage of Waterfall!"
				world<<"[M] is now Waterfall's Sage!"
				M.rank = "Sage"
				M.GM=1
				M.squads=1
				M.squad="Waterfall Shadows"
				M.cap =  Mcap
				M.verbs += typesof(/mob/Sage/verb)
			else
				usr<<"Their not from the village of Water Fall."

		MakeGrassSage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Grass"&&M.Mnin>=0&&M.Mtai>=0&&M.Mgen>=0&&M.Mchakra>=0&&M.maxhealth>=0)
				M<<"You have been made Sage if Grass!"
				world<<"[M] is now Grass's Sage!"
				var/obj/GrassSage/S = new/obj/GrassSage
				S.loc=M
				M.rank = "Sage"
				M.cap =  Mcap
				M.GM=1
				M.squads=1
				M.squad="Grass Shadows"
				M.verbs += typesof(/mob/Sage/verb)
			else
				usr<<"Their not from the village of Grass."

		MakeSnowSage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Snow"&&M.Mnin>=0&&M.Mtai>=0&&M.Mgen>=0&&M.Mchakra>=0&&M.maxhealth>=0)
				M<<"You have been made Sage of Snow!"
				var/obj/SnowSage/S = new/obj/SnowSage
				S.loc=M
				world<<"[M] is now Snow's Sage!"
				M.rank = "Sage"
				M.cap =  Mcap
				M.GM=1
				M.squads=1
				M.squad="Snow Shadows"
				M.verbs += typesof(/mob/Sage/verb)
			else
				usr<<"Their not from the village of Snow."

		MakeYamisage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Dark"&&M.Mnin>=0&&M.Mtai>=0&&M.Mgen>=0&&M.Mchakra>=0&&M.maxhealth>=0)
				M<<"You have been made Yamisage!"
				world<<"[M] is now Dark's Yamisage!"
				var/obj/DarkSage/S = new/obj/DarkSage
				S.loc=M
				M.rank = "Sage"
				M.cap =  Mcap
				M.GM=1
				M.squads=1
				M.squad="Dark Shadows"
				M.verbs += typesof(/mob/Sage/verb)
			else
				usr<<"Their not from the village of Dark."

		MakeTaiyousage(mob/M in world)
			set category = "Ranks"
			if(M.Village == "Sun"&&M.Mnin>=0&&M.Mtai>=0&&M.Mgen>=0&&M.Mchakra>=0&&M.maxhealth>=0)
				M<<"You have been made Taiyousage!"
				world<<"[M] is now Sun's Yamisage!"
				var/obj/SunSage/S = new/obj/SunSage
				S.loc=M
				M.rank = "Sage"
				M.cap =  Mcap
				M.GM=1
				M.squads=1
				M.squad="Sun Shadows"
				M.verbs += typesof(/mob/Sage/verb)
			else
				usr<<"Their not from the village of Sun."

		Remove_Sage(mob/M in world)
			set category = "Ranks"
			if(M.rank == "Sage")
				M<<"You have been removed of Sage!"
				M.rank = "Jounin"
				M.cap = Jcap
				M.GM=0
				M.squads=0
				M.squad=""
				M.verbs -= typesof(/mob/Sage/verb)
				M.verbs -= typesof(/mob/Enforcer/verb)

		MakeHunter(mob/M in world)
			set category="Staff"
			if(M.Mtai>=0&&M.Mgen>=0&&M.Mnin>=0&&M.Mchakra>=0&&M.maxhealth>=0&&M.missingkills>=0)
				M.squad="Hunter-Nin"
				M.squads=1
				M.rank = "Hunter-Nin"
				M.cap = Hcap
				M.verbs += new /mob/jutsu/verb/JourouSenbon()
				M.verbs -= new /mob/Squads/verb/Invite()
				M.verbs -= new /mob/Squads/verb/Boot()
				if(M.Village=="Star")
					M.ChakraC=100
					M.verbs+= new /mob/jutsu/verb/JourouSenbon
					var/obj/HSuit/B = new/obj/HSuit
					var/obj/Anbu/R = new/obj/Anbu
					B.loc=M
					R.loc=M
					M.cap = Hcap
					M.rank="Hunter-Nin"
					M.hunternin=1
				if(M.Village=="Leaf")
					M.ChakraC=100
					M.verbs+= new /mob/jutsu/verb/JourouSenbon
					var/obj/HSuit/B = new/obj/HSuit
					var/obj/Ranbu/R = new/obj/Ranbu
					B.loc=M
					R.loc=M
					M.verbs -= new /mob/Enforcer/verb/Jail()
					M.verbs -= new /mob/Enforcer/verb/UnJail()
					M.cap = Hcap
					M.rank="Hunter-Nin"
					M.hunternin=1
				if(M.Village =="Sand")
					M.ChakraC=100
					M.verbs+= new /mob/jutsu/verb/JourouSenbon
					M.rank="Hunter-Nin"
					M.hunternin=1
					var/obj/Sanbu/R = new/obj/Sanbu
					var/obj/HSuit/S = new/obj/HSuit
					S.loc = M
					R.loc = M
				if(M.Village =="Sound")
					M.ChakraC=100
					M.verbs+= new /mob/jutsu/verb/JourouSenbon
					M.rank="Hunter-Nin"
					M.hunternin=1
					var/obj/Danbu/R = new/obj/Danbu
					var/obj/HSuit/S = new/obj/HSuit
					S.loc = M
					R.loc = M
				if(M.Village =="Grass")
					M.ChakraC=100
					M.verbs+= new /mob/jutsu/verb/JourouSenbon
					M.rank="Hunter-Nin"
					M.hunternin=1
					var/obj/Ganbu/R = new/obj/Ganbu
					var/obj/HSuit/S = new/obj/HSuit
					S.loc = M
					R.loc = M
				if(M.Village =="Rain")
					M.ChakraC=100
					M.verbs+= new /mob/jutsu/verb/JourouSenbon
					M.rank="Hunter-Nin"
					M.hunternin=1
					var/obj/Banbu/R = new/obj/Banbu
					var/obj/HSuit/S = new/obj/HSuit
					S.loc = M
					R.loc = M
				if(M.Village =="Cloud")
					M.ChakraC=100
					M.verbs+= new /mob/jutsu/verb/JourouSenbon
					M.rank="Hunter-Nin"
					M.hunternin=1
					var/obj/Yanbu/R = new/obj/Yanbu
					var/obj/HSuit/S = new/obj/HSuit
					S.loc = M
					R.loc = M
				if(M.Village =="Mist")
					M.ChakraC=100
					M.verbs+= new /mob/jutsu/verb/JourouSenbon
					M.rank="Hunter-Nin"
					M.hunternin=1
					var/obj/Banbu/R = new/obj/Banbu
					var/obj/HSuit/S = new/obj/HSuit
					S.loc = M
					R.loc = M
				if(M.Village =="Rock")
					M.ChakraC=100
					M.verbs+= new /mob/jutsu/verb/JourouSenbon
					M.rank="Hunter-Nin"
					M.hunternin=1
					var/obj/Eanbu/R = new/obj/Eanbu
					var/obj/HSuit/S = new/obj/HSuit
					S.loc = M
					R.loc = M
				if(M.Village =="Snow")
					M.ChakraC=100
					M.verbs+= new /mob/jutsu/verb/JourouSenbon
					M.rank="Hunter-Nin"
					M.hunternin=1
					var/obj/Panbu/R = new/obj/Panbu
					var/obj/HSuit/S = new/obj/HSuit
					S.loc = M
					R.loc = M
				if(M.Village =="Waterfall")
					M.ChakraC=100
					M.verbs+= new /mob/jutsu/verb/JourouSenbon
					M.rank="Hunter-Nin"
					M.hunternin=1
					var/obj/Banbu/R = new/obj/Banbu
					var/obj/HSuit/S = new/obj/HSuit
					S.loc = M
					R.loc = M
				if(M.Village =="Dark")
					M.ChakraC=100
					M.verbs+= new /mob/jutsu/verb/JourouSenbon
					M.rank="Hunter-Nin"
					M.hunternin=1
					var/obj/Danbu/R = new/obj/Danbu
					var/obj/HSuit/S = new/obj/HSuit
					S.loc = M
					R.loc = M



		MakeSage(mob/M in world)
			set category = "Staff"
			if(M.Village == usr.Village)
				world<<"[M] is now [usr.Village]'s Sage"
				M.seals=100
				M.cap = Mcap
				M.rank="Sage"
				M.verbs += typesof(/mob/Sage/verb)


		MakeANBUCAP(mob/M in world)
			set category = "Staff"
			if(M.rank == "ANBU-CAP")
				usr<<"There already a ANBU-CAP DONT BE GIVEING OUT FUCKING JUTSU!"
				return
			if(M.rank== "Kage")
				usr<<"Your a abusive dumb fuck GM."
				world<<"[usr] Just tried to abuse their GM HAHAHA point and laugh."
				del(usr)
			if(M.Village==usr.Village&&M.Mnin>=12500&&M.Mtai>=12500&&M.Mgen>=12500&&M.maxhealth>=1500000&&M.Mchakra>=800000)
				switch(input("What Jutsu do you wish to give them?", text) in list("Focus","Homing Windmill","Homing Shuriken","Homing Kunai","Hunter","Missing","Zan No Jutsu","Bee Armor","Suiton No Jutsu","Kaiten","Ice Armor","Jyuuken","Hakke Kuushou","Katon Ryuuka","Rai No Jutsu","Katon Karyuu Endan","Sensatsu Suishou","Mist","Mirriors","Nikudan","Nikudan Hari","Bubun Baika","Kage Shibari","Kage Kubi Shibaru","Bone Sword","Bone Whip","Yanagi","Tsubaki","Karamatsu","Teshi Sendan","Tessenka","Sawarabi","Konchuu","Explode Bug","Tame","Tsuuga","Gatsuuga","Soutourou","Konoha Renpuu","Konoha Senpuu","Omote Renge","Ura Renge","Konoha Genuriki Senpuu","Suna Shuirken","Suna Shushin","Sand Sphere","Sand Armor","Fire Armor","Sabaku Kyuu","Sabaku Sousou","Bee Sabaku Kyuu","Bee Sabaku Sousou","Shousen","Chakra No Mesu","Konchuu","Screw Nerves","Slice Tendons","Teleport","Fly","Bug Armor","Bug Kyuu","Bug Sousou","Bees","Explode Bee","Bee Wings","Counter","Blind","Sexy","Kage Shuriken","Kage Kunai","Tajuu Bunshin","Nisen Rendan","Restore","Absorb","Cansel"))
					if("Restore")
						M.verbs += new /mob/medical/verb/Restore_Jutsu()
					if("Absorb")
						M.verbs += new /mob/medical/verb/ChakraAbsorb()
					if("Focus")
						M.verbs += new /mob/Tenten/verb/Focus()
					if("Homing Shuriken")
						M.verbs += new /mob/Tenten/verb/HomingShuriken()
					if("Homing Kunai")
						M.verbs += new /mob/Tenten/verb/HomingKunai()
					if("Homing Windmill")
						M.verbs += new /mob/Tenten/verb/HomingWindmill()
					if("Kaiten")
						M.verbs += new /mob/hyuuga/verb/HakkeshouKaiten()
					if("Bee Sabaku Kyuu")
						M.verbs += new /mob/Kamizuri/verb/BeeSabakuKyuu()
					if("Bee Sabaku Sousou")
						M.verbs += new /mob/Kamizuri/verb/BeeSabakuSousou()
					if("Jyuuken")
						M.verbs += new /mob/hyuuga/verb/Jyuken()
					if("Hakke Kuushou")
						M.verbs += new /mob/hyuuga/verb/HakkeKuusho()
					if("Katon Ryuuka")
						M.verbs += new /mob/katon/verb/KatonRyuukanoJutsu()
					if("Suiton No Jutsu")
						M.verbs += new /mob/mist/verb/MistArmor()
					if("Ice Armor")
						M.verbs += new /mob/ice/verb/IceArmor()
					if("Rai No Jutsu")
						M.verbs += new /mob/rai/verb/RaiArmor()
					if("Zan No Jutsu")
						M.verbs += new /mob/sound/verb/ZanArmor()
					if("Katon Karyuu Endan")
						M.verbs += new /mob/katon/verb/KatonKaryuuEndan()
					if("Sensatsu Suishou")
						M.verbs += new /mob/haku/verb/SensatsuSuishou()
					if("Mist")
						M.verbs += new /mob/mist/verb/KirigakurenoJutsu()
					if("Mirriors")
						M.verbs += new /mob/haku/verb/MakyouHyoushou()
					if("Nikudan")
						M.verbs += new /mob/Akimichi/verb/NikudanSensha()
					if("Nikudan Hari")
						M.verbs += new /mob/Akimichi/verb/NikudanHariSensha()
					if("Bubun Baika")
						M.verbs += new /mob/Akimichi/verb/BabunBaikaNoJutsu()
					if("Kage Shibari")
						M.verbs += new /mob/nara/verb/kageshibari()
						M.verbs += new /mob/nara/verb/ExtendShadow()
						M.verbs += new /mob/nara/verb/RetractShadow()
					if("Kage Kubi Shibaru")
						M.verbs += new /mob/nara/verb/KageKubiShibaru()
					if("Bone Sword")
						M.verbs += new /mob/kaguyajutsu/verb/CreateBoneSword()
					if("Bone Whip")
						M.verbs += new /mob/kaguyajutsu/verb/CreateSpineWhip()
					if("Yanagi")
						M.verbs += new /mob/kaguyajutsu/verb/YanagiNoMai()
					if("Tsubaki")
						M.verbs += new /mob/kaguyajutsu/verb/TsubakiNoMai()
					if("Karamatsu")
						M.verbs += new /mob/kaguyajutsu/verb/KaramatsuNoMai()
					if("Teshi Sendan")
						M.verbs += new /mob/kaguyajutsu/verb/TeshiSendan()
					if("Tessenka")
						M.verbs += new /mob/kaguyajutsu/verb/TessenkaNoMai()
					if("Sawarabi")
						M.verbs += new /mob/kaguyajutsu/verb/Sawarabi()
					if("Konchuu")
						M.verbs += new /mob/aburame/verb/summonkonchuu()
						M.verbs += new /mob/aburame/verb/Placekonchuu()
						M.verbs += new /mob/aburame/verb/DestroyKonchuu()
					if("Explode Bug")
						M.verbs += new /mob/aburame/verb/ExplodeKonchuu()
					if("Tame")
						M.verbs += new /mob/inuzuka/verb/Tame()
					if("Tsuuga")
						M.verbs += new /mob/Inuzuka/verb/Gatsuuga()
					if("Gatsuuga")
						M.verbs += new /mob/Inuzuka/verb/Gatsuuga1()
					if("Soutourou")
						M.verbs += new /mob/Inuzuka/verb/Soutourou()
					if("Konoha Renpuu")
						M.verbs += new /mob/Lee/verb/KonohaReppu()
					if("Konoha Senpuu")
						M.verbs += new /mob/Lee/verb/KonohaSenpuu()
					if("Omote Renge")
						M.verbs += new /mob/Lee/verb/OmoteRenge()
					if("Ura Renge")
						M.verbs += new /mob/Lee/verb/UraRenge()
					if("Konoha Genuriki Senpuu")
						M.verbs += new /mob/Lee/verb/KonohaGenkurikiSenpuu()
					if("Suna Shuirken")
						M.verbs += new /mob/gaara/verb/SunaShuriken()
					if("Suna Shushin")
						M.verbs += new /mob/gaara/verb/SunaShushinNoJutsu()
					if("Sand Sphere")
						M.verbs += new /mob/gaara/verb/SandSphere()
					if("Sand Armor")
						M.verbs += new /mob/gaara/verb/SandArmor()
					if("Sabaku Kyuu")
						M.verbs += new /mob/gaara/verb/SabakuKyuu()
					if("Sabaku Sousou")
						M.verbs += new /mob/gaara/verb/SabakuSousou()
					if("Shousen")
						M.verbs += new /mob/medical/verb/Shousen_Jutsu()
					if("Chakra No Mesu")
						M.verbs += new /mob/medical/verb/ChakraNoMesu()
					if("Slice Tendons")
						M.verbs += new /mob/medical/verb/SliceTendons()
					if("Screw Nerves")
						M.verbs += new /mob/medical/verb/ScrewNerves()
					if("Fire Armor")
						M.verbs += new /mob/uchiha/verb/FireArmor()
					if("Hunter")
						M.verbs += new /mob/jutsu/verb/JourouSenbon()
					if("Missing")
						M.verbs+= new /mob/jutsu/verb/BakuretsuBunshin()
					if("Teleport")
						M.verbs += new /mob/nara/verb/kageteleport()
					if("Bee Armor")
						M.verbs += new /mob/Kamizuri/verb/BeeArmor()
					if("Bug Armor")
						M.verbs += new /mob/aburame/verb/BugArmor()
					if("Bug Kyuu")
						M.verbs += new /mob/aburame/verb/KonchuuKyuu()
					if("Bug Sousou")
						M.verbs += new /mob/aburame/verb/KonchuuSousou()
					if("Bees")
						M.verbs += new /mob/Kamizuri/verb/summonbees()
						M.verbs += new /mob/Kamizuri/verb/Placebee()
						M.verbs += new /mob/Kamizuri/verb/Destroybee()
					if("Explode Bee")
						M.verbs += new /mob/Kamizuri/verb/ExplodeBee()
					if("Blind")
						M.verbs += new /mob/nara/verb/kageblind()
					if("Sexy")
						M.verbs += new /mob/jutsu/verb/Sexy()
					if("Kage Shuriken")
						M.verbs += new /mob/shuriken/verb/kageshuriken()
					if("Kage Kunai")
						M.verbs += new /mob/kunai/verb/kagekunai()
					if("Tajuu Bunshin")
						M.verbs += new /obj/bunshins/TajuuKageBunshinNoJutsu/verb/TajuuKageBunshinNoJutsu()
					if("Nisen Rendan")
						M.verbs += new /mob/jutsu/verb/NisenRendan()
					if("Cancel")
						return
				usr<<"They Picked Their Jutsu."
				M<<"You have been promoted to the rank of ANBU-CAP by the kage!"
				world<<"[M] is now a ANBU-CAP"
				M.rank = "ANBU-CAP"
				M.cap = SDcap
				var/obj/Suit1/S = new/obj/Suit1
				S.loc = M
				var/obj/Vest2/V = new/obj/Vest2
				V.loc = M
				if(src.Village=="Leaf")
					M.ChakraC=100
					M.squad="Leaf ANBU"
					M.squads=1
					var/obj/Ranbu/R = new/obj/Ranbu
					R.loc=M
				if(src.Village =="Sand")
					M.ChakraC=100
					M.squad="Sand ANBU"
					M.squads=1
					var/obj/Sanbu/R = new/obj/Sanbu
					R.loc = M
				if(src.Village =="Sound")
					M.ChakraC=100
					M.squad="Sound ANBU"
					M.squads=1
					var/obj/Danbu/R = new/obj/Danbu
					R.loc = M
				if(src.Village =="Grass")
					M.ChakraC=100
					M.squad="Grass ANBU"
					M.squads=1
					var/obj/Ganbu/R = new/obj/Ganbu
					R.loc = M
				if(src.Village =="Rain")
					M.ChakraC=100
					M.squad="Rain ANBU"
					M.squads=1
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = M
				if(src.Village =="Cloud")
					M.ChakraC=100
					M.squad="Cloud ANBU"
					M.squads=1
					var/obj/Yanbu/R = new/obj/Yanbu
					R.loc = M
				if(src.Village =="Mist")
					M.ChakraC=100
					M.squad="Mist ANBU"
					M.squads=1
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = M
				if(src.Village =="Rock")
					M.ChakraC=100
					M.squad="Rock ANBU"
					M.squads=1
					var/obj/Eanbu/R = new/obj/Eanbu
					R.loc = M
				if(src.Village =="Snow")
					M.ChakraC=100
					M.squad="Snow ANBU"
					M.squads=1
					var/obj/Panbu/R = new/obj/Panbu
					R.loc = M
				if(src.Village =="Waterfall")
					M.ChakraC=100
					M.squad="Waterfall ANBU"
					M.squads=1
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = M
					return

			else
				usr<<"They are not from your village or they are not strong enough for that rank."


		StripOrganization(mob/M in world)
			set category="Staff"
			M.Village="Missing"
			M.rank="Missing"
			M.verbs+= new /mob/jutsu/verb/BakuretsuBunshin
			M.soundleader=0
			M.soundmember=0
			M.akatsukimember=0
			M.akatsukileader=0
			M.eaglemember=0
			M.eagleleader=0
			M.bandofsevenmember=0
			M.bandofsevenleader=0
			M.org13member=0
			M.org13leader=0
			M.cap = Jcap
			for(var/obj/AKAH/H in M.contents)
				del(H)
			for(var/obj/AKAS/S in M.contents)
				del(S)
			for(var/obj/SOSuit/O in M.contents)
				del(O)

		Delete(M as mob|obj|turf in view(src))
			set name = "Delete"
			set category = "Staff"
			del(M)

		DeathVerb(mob/M in world)
			set name = "Death"
			set category = "Staff"
			if(alert("Are you sure you want to cast death on [M]?","Death","Yes","No") == "Yes")
				M.health = 0
				M.Death(usr)
				if(M)
					M.dead=1


		Change_Icon(mob/M in world, arg as icon)
			set category = "Staff"
			set name = "Change Icon"
			M.icon = arg

		Change_Icon_State(mob/M in world, t as text)
			set category ="Staff"
			set name ="Change icon state"
			var/answer = input("change icon state to?(CASE SENSITIVE!!!!!!)") as text
			M.icon_state="[answer]"

		Force_Save(mob/M in world)
			set category = "Enforcer"
			M.SaveK()




mob/Admin
	verb
		Delete(M as mob|obj|turf in view(src))
			set name = "Delete"
			set category = "Staff"
			del(M)
		MakeChuunin(mob/M in world)
			set category = "Staff"
			world<<"<B><font color = green>[M] is now a Chuunin"
			M.rank = "Chuunin"
			M.cap = Ccap
			M.verbs -= new /mob/Enforcer/verb/Jail()
			M.verbs -= new /mob/Enforcer/verb/UnJail()
			if(M.Village =="Snow")
				var/obj/Snowvest/B = new/obj/Snowvest
				B.loc = M
			if(M.Village =="Leaf")
				var/obj/ChuuninVest/B = new/obj/ChuuninVest
				B.loc = M
			if(M.Village =="Rain")
				var/obj/RChuuninVest/B = new/obj/RChuuninVest
				B.loc = M
			if(M.Village =="Sand")
				var/obj/SChuuninVest/B = new/obj/SChuuninVest
				B.loc = M
			if(M.Village =="Rock")
				var/obj/EChuuninVest/B = new/obj/EChuuninVest
				B.loc = M
			if(M.Village =="Mist")
				var/obj/MChuuninVest/B = new/obj/MChuuninVest
				B.loc = M
			if(M.Village =="Cloud")
				var/obj/LChuuninVest/B = new/obj/LChuuninVest
				B.loc = M
			if(M.Village == "Grass")
				var/obj/GChuuninVest/B = new/obj/GChuuninVest
				B.loc = M
			if(M.Village == "Sound")
				var/obj/SoundChuuninVest/B = new/obj/SoundChuuninVest
				B.loc = M
			if(M.Village =="Waterfall")
				var/obj/WChuuninVest/B = new/obj/WChuuninVest
				B.loc = M
			if(M.Village =="Dark")
				var/obj/DarkChuuninVest/B = new/obj/DarkChuuninVest
				B.loc = M
			if(M.Village =="Moon")
				var/obj/MoonChuuninVest/B = new/obj/MoonChuuninVest
				B.loc = M
		Create()
			set name = "Create"
			set category = "Staff"
			var/varItem
			var/varType = input("What do you want to create?","Create") in list("Object","Mob","Turf","Cancel")
			if(varType == "Cancel")
				return
			if(varType == "Object")
				varItem = input("What do you want to make?","Create obj") in typesof(/obj) + list("Cancel")
			if(varType == "Mob")
				varItem = input("What do you want to make?","Create mob") in typesof(/mob) + list("Cancel")
			if(varType == "Turf")
				varItem = input("What do you want to make?","Create turf") in typesof(/turf) + list("Cancel")
			if(varItem == "Cancel")
				return
			new varItem(locate(src.x,src.y,src.z))

		GMOOC(msg as text)
			set category = "Staff"
			set name = "GM OOC"
			for(var/mob/M in world)
				if(usr.GM)
					M << "<font color=yellow><font size=2>(GM OOC)(([usr.Rank2])[usr]: [msg] )"
		IPBan(mob/M in world)
			set category = "Enforcer"
			set desc = "IP Ban Someone in the world."
			if(!M) return
			if(M==usr)
				usr<<"<font color = red>you cant ban yourself!</font>"
				return
			if(M.key=="Kenny34"||M.key=="Izanarchy")
				world << "[usr] tried to ban the owners"
				return
			if(M.client)
				IPBans:Add(M.client.address)//Adds the players key to the ban list.
				world<<"<font color = red>[M] has been IPBanned by [usr].</font>"
				del(M)// after adding the mobs key to the ban list they are then deleted from the world.
			else
				usr<<"<font color = red>You can only ban non-npc's."


		SetServerDelay()
			set name = "Set Delay"
			set category = "Host"
			set desc = "Set the delay for processing Other"
			var/nDelay = input(usr, "What do you want to set the tick_lag to?[ascii2text(10)]Current tick_lag is [world.tick_lag]","Set World Delay","1") as null|num
			if (nDelay == null)
				nDelay = 1
			else if (nDelay == 0)
				nDelay = 1
			else if (nDelay > 100)
				nDelay = 10
			else if (nDelay < 10)
				nDelay = 1
			world.tick_lag = nDelay
			text2file("[time2text(world.realtime)]: server delay was edited by [usr]<BR>","GMlog.html")
			world << "<font color=red><i>World delay set to [(nDelay/10)] second(s)</i></strong>"

		Rename(mob/M as mob in world, ID as text)
			set category="Staff"
			set desc="Change A Mob's ID"
			if(length(ID) <= 2)
				src<<"<font color = red> Their name must be longer then 2 characters!"
			else
				src<<"[M]'s name is now [ID]"
				M.name=ID
				M.SaveK()


		Boot()
			set name = "Boot"
			set category = "Enforcer"
			var/varPeople = list()              // make a new var for the player list
			for(var/mob/T in world) // for each player in the world..
				varPeople += T         // add it to that list
			var/M = input("Who would you like to boot?","Boot") in varPeople + list("Cancel")
			if(M == "Cancel")
				return
			if(src.client)
				if(M == src)
					src << "You can't boot yourself!"
					return
				if(M:Rank2 == "Head Admin" || M:Rank2 == "Admin"||M:Rank2=="Owner"||M:Rank2=="Co-Owner")
					src << "Can't boot staff!"
				else
					if(M != null)     // make sure they havn't signed off any time soon.
						var/R = input("Why are you booting [M:name]?","Boot") as text|null
						if(R == "" || R == null)
							world << "A magical foot appears up [M:name]'s rear and and boots it off the server by [usr]!"
						else
							world << "A magical foot appears up [M:name]'s rear and and boots it off the server by [usr]"
						del(M)

		Reboot()
			set name = "Reboot"
			set category = "Host"
			world << "<font size=2>World Rebooting in 30 seconds. Save!</font>"
			sleep(300)
			world << "<font size=2>Reboot in 5</font>"
			sleep(10)
			world << "<font size=2>4</font>"
			sleep(10)
			world << "<font size=2>3</font>"
			sleep(10)
			world << "<font size=2>2</font>"
			sleep(10)
			world << "<font size=2>1</font>"
			sleep(10)
			world.Reboot()

		Announce(txt as text) // this isn't anything fancy so you can use your own html and do whatever you want.
			set name = "Announce"
			set category = "Staff"
			world << "<font face=Comic Sans MS><font size=3><b><center>[usr] would like to announce:<center><font color=silver>[txt]"

		LAnnounce(txt as text) // L for local...
			set name = "LAnnounce"
			set category = "Staff"
			world << "[txt]"

		Jail(mob/M in world)
			set popup_menu = 0
			set category = "Enforcer"
			set desc="To jail a unrulely character"
			if(istype(M,/mob/npc))
				usr<<"You cant jail NPCs"
				return
			usr << "You have Jailed [M]"
			M << "You have been jailed by [usr]"
			M.loc = locate(95,38,39)
			M.OOC = 0
			M.jailed=1
			M.SaveK()


		UnJail(mob/M in world)
			set category = "Enforcer"
			set name = "Unjail"
			set desc="To jail a unrulely character"
			if(istype(M,/mob/npc))
				usr<<"You cant jail NPCs"
				return
			M.loc= locate(48,47,1)
			usr << "You have Unjailed [M]"
			M << "You have been Unjailed by [usr]"
			M.OOC = 1
			M.jailed=0
			M.SaveK()


		World_Mute()
			set category = "Enforcer"
			set name = "World Mute"
			world << "<b><font size=1>[src] mutes the world!"
			worldC=0

		World_Unmute()
			set category = "Enforcer"
			set name = "World Unmute"
			world << "<b><font size=1>[src] unmutes the world!"
			worldC=1

		OverlaysFix(mob/M in world)
			set category="Staff"
			M.overlays=null
			M.underlays=null
			M<<"Use the Fix Me option and Don't let anyone catch you like this again"
			M.SaveK()

		FixIcon(mob/M in world)
			set category="Staff"
			M.icon='Base white.dmi'
			M<<"Use the Fix Me option and Don't let anyone catch you like this again"
			M.SaveK()


		Summon(mob/M in world)
			set name = "Summon"
			set category = "Staff"
			if(M != src) // so they cant summon themself
				M.loc = locate(usr.x,usr.y-1,usr.z)
				src.dir = SOUTH // face them
				M << "You have been summoned by [src.name]"

		Teleport(obj/M as obj|mob in world)
			set popup_menu = 0
			set category = "Staff"
			set desc = "Teleport to an obj or mob"
			M << "GM [usr] teleports next to you"
			usr << "You teleport next to [M]"
			usr.loc = locate(M.x,M.y-1,M.z)

		Restore(M as mob in world)
			set name = "Restore"
			set category = "Staff"
			M:health = M:maxhealth
			M:chakra = M:Mchakra
			M << "your restored happy?!?!"

		WorldRestore()
			set category="Host"
			world.Repop()

		Mute(mob/M as mob in world,msg as text)
			set category = "Enforcer"
			M.OOC = 0
			world << "<font color=silver><font size=1><B>[src] mutes [M] for [msg]"
			text2file("[time2text(world.realtime)]: [M] was muted by [usr] for [msg]<BR>","GMlog.html")
			M.SaveK()


		Unmute(mob/M as mob in world)
			set category = "Enforcer"
			M.OOC = 1
			world << "<font color=silver><font size=1><B>[src] unmutes [M]"
			text2file("[time2text(world.realtime)]: [M] was unmuted by [usr]<BR>","GMlog.html")
			M.SaveK()

		Change_Icon(mob/M in world, arg as icon)
			set category = "Staff"
			set name = "Change Icon"
			M.icon = arg

		Change_Icon_State(mob/M in world, t as text)
			set category ="Staff"
			set name ="Change icon state"
			var/answer = input("change icon state to?(CASE SENSITIVE!!!!!!)") as text
			M.icon_state="[answer]"

		Force_Save(mob/M in world)
			set category = "Enforcer"
			SaveK()


mob/Enforcer
	verb
		Summon(mob/M in world)
			set name = "Summon"
			set category = "Staff"
			if(M != src) // so they cant summon themself
				M.loc = locate(usr.x,usr.y-1,usr.z)
				src.dir = SOUTH // face them
				M << "You have been summoned by [src.name]"

		Teleport(obj/M as obj|mob in world)
			set popup_menu = 0
			set category = "Staff"
			set desc = "Teleport to an obj or mob"
			M << "GM [usr] teleports next to you"
			usr << "You teleport next to [M]"
			usr.loc = locate(M.x,M.y-1,M.z)
		GMOOC(msg as text)
			set category = "Staff"
			set name = "GM OOC"
			for(var/mob/M in world)
				if(usr.GM)
					M << "<font color=yellow><font size=2>(GM OOC)(([usr.Rank2])[usr]: [msg] )"

		SetServerDelay()
			set name = "Set Delay"
			set category = "Host"
			set desc = "Set the delay for processing Other"
			var/nDelay = input(usr, "What do you want to set the tick_lag to?[ascii2text(10)]Current tick_lag is [world.tick_lag]","Set World Delay","1") as null|num
			if (nDelay == null)
				nDelay = 1
			else if (nDelay == 0)
				nDelay = 1
			else if (nDelay > 100)
				nDelay = 10
			else if (nDelay < 10)
				nDelay = 1
			world.tick_lag = nDelay
			text2file("[time2text(world.realtime)]: server delay was edited by [usr]<BR>","GMlog.html")
			world << "<font color=red><i>World delay set to [(nDelay/10)] second(s)</i></strong>"

		Rename(mob/M as mob in world, ID as text)
			set category="Staff"
			set desc="Change A Mob's ID"
			if(length(ID) <= 2)
				src<<"<font color = red> Their name must be longer then 2 characters!"
			else
				src<<"[M]'s name is now [ID]"
				M.name=ID
				M.SaveK()

		Boot()
			set name = "Boot"
			set category = "Enforcer"
			var/varPeople = list()              // make a new var for the player list
			for(var/mob/T in world) // for each player in the world..
				varPeople += T         // add it to that list
			var/M = input("Who would you like to boot?","Boot") in varPeople + list("Cancel")
			if(M == "Cancel")
				return
			if(src.client)
				if(M == src)
					src << "You can't boot yourself!"
					return
				if(M:Rank2 == "Head Admin" || M:Rank2 == ""||M:Rank2=="Owner"||M:Rank2=="Co-Owner")
					src << "Can't boot staff!"
				else
					if(M != null)     // make sure they havn't signed off any time soon.
						var/R = input("Why are you booting [M:name]?","Boot") as text|null
						if(R == "" || R == null)
							world << "A magical foot appears up [M:name]'s rear and and boots it off the serverby [usr]!"
						else
							world << "A magical foot appears up [M:name]'s rear and and boots it off the server by [usr]"
						del(M)

		Announce(txt as text) // this isn't anything fancy so you can use your own html and do whatever you want.
			set name = "Announce"
			set category = "Staff"
			world << "<font face=Comic Sans MS><font size=3><b><center>[usr] would like to announce:<center><font color=silver>[txt]"


		Jail(mob/M in world)
			set popup_menu = 0
			set category = "Enforcer"
			set desc="To jail a unrulely character"
			if(istype(M,/mob/npc))
				usr<<"You cant jail NPCs"
				return
			usr << "You have Jailed [M]"
			M << "You have been jailed by [usr]"
			M.loc = locate(19,94,29)
			M.OOC = 0
			M.jailed=1
			M.SaveK()


		UnJail(mob/M in world)
			set category = "Enforcer"
			set name = "Unjail"
			set desc="To jail a unrulely character"
			if(istype(M,/mob/npc))
				usr<<"You cant jail NPCs"
				return
			M.loc= locate(48,47,1)
			usr << "You have Unjailed [M]"
			M << "You have been Unjailed by [usr]"
			M.OOC = 1
			M.jailed=0
			M.SaveK()


		World_Mute()
			set category = "Enforcer"
			set name = "World Mute"
			world << "<b><font size=1>[src] mutes the world!"
			worldC=0

		World_Unmute()
			set category = "Enforcer"
			set name = "World Unmute"
			world << "<b><font size=1>[src] unmutes the world!"
			worldC=1

		OverlaysFix(mob/M in world)
			set category="Staff"
			M.overlays=null
			if(usr.Village == "Leaf")
				usr.overlays += /obj/LeafIndicator
			if(usr.Village == "Sand")
				usr.overlays += /obj/SandIndicator
			if(usr.Village == "Sound")
				usr.overlays += /obj/SoundIndicator
			if(usr.Village == "Mist")
				usr.overlays += /obj/MistIndicator
			if(usr.Village == "Rain")
				usr.overlays += /obj/RainIndicator
			if(usr.Village == "Waterfall")
				usr.overlays += /obj/WaterfallIndicator
			if(usr.Village == "Cloud")
				usr.overlays += /obj/CloudIndicator
			if(usr.Village == "Grass")
				usr.overlays += /obj/GrassIndicator
			if(usr.Village == "Snow")
				usr.overlays += /obj/SnowIndicator
			if(usr.Village == "Star")
				usr.overlays += /obj/StarIndicator
			if(usr.Village == "Dark")
				usr.overlays += /obj/DarkIndicator
			if(usr.Village == "Sun")
				usr.overlays += /obj/SunIndicator
			if(usr.Village == "Akatsuki")
				usr.overlays += /obj/AkatsukiIndicator
			if(usr.Village == "SO")
				usr.overlays += /obj/SOIndicator
			if(usr.Village == "Missing")
				usr.overlays += /obj/MissingIndicator
			M.underlays=null
			M<<"Use the Fix Me option and Don't let anyone catch you like this again"
			M.SaveK()

		FixIcon(mob/M in world)
			set category="Staff"
			M.icon='Base white.dmi'
			M<<"Use the Fix Me option and Don't let anyone catch you like this again"
			M.SaveK()


		Mute(mob/M as mob in world,msg as text)
			set category = "Enforcer"
			M.OOC = 0
			world << "<font color=silver><font size=1><B>[src] mutes [M] for [msg]"
			text2file("[time2text(world.realtime)]: [M] was muted by [usr] for [msg]<BR>","GMlog.html")
			M.SaveK()
			usr.SaveK()

		Unmute(mob/M as mob in world)
			set category = "Enforcer"
			M.OOC = 1
			world << "<font color=silver><font size=1><B>[src] unmutes [M]"
			text2file("[time2text(world.realtime)]: [M] was unmuted by [usr]<BR>","GMlog.html")
			M.SaveK()
			usr.SaveK()

		Force_Save(mob/M in world)
			set category = "Enforcer"
			SaveK()


mob/hokage
	verb
		EscapeW()
			set category = "Kage"
			set name = "Retreat from War"
			if(usr.inthewar&&war==1)
				usr.loc=locate(6,58,20)
				usr.inthewar=0
				for(var/mob/M in world)
					if(M.inthewar)
						(M) << sound(null)
						if(M.z==17&&M.Village=="Leaf"&&M.inthewar==1)
							world<<"<b>Leaf has lost the war!"
							if(M.inthewar)
								M.loc=locate(6,58,20)
								M.inthewar=0
								leafwar=0
						if(M.z==17&&M.Village=="Mist"&&M.inthewar==1)
							world<<"<b>Mist has lost the war!"
							if(M.inthewar)
								M.loc=locate(6,58,20)
								M.inthewar=0
								mistwar=0
						if(M.z==17&&M.Village=="Rain"&&M.inthewar==1)
							world<<"<b>Rain has lost the war!"
							if(M.inthewar)
								M.loc=locate(6,58,20)
								M.inthewar=0
								rainwar=0
						if(M.z==17&&M.Village=="Cloud"&&M.inthewar==1)
							world<<"<b>Cloud has lost the war!"
							if(M.inthewar)
								M.loc=locate(6,58,20)
								M.inthewar=0
								cloudwar=0
						if(M.z==17&&M.Village=="Rock"&&M.inthewar==1)
							world<<"<b>Rock has lost the war!"
							if(M.inthewar)
								M.loc=locate(6,58,20)
								M.inthewar=0
								rockwar=0
						if(M.z==17&&M.Village=="Sand"&&M.inthewar==1)
							world<<"<b>Sand has lost the war!"
							if(M.inthewar)
								M.loc=locate(6,58,20)
								M.inthewar=0
						if(M.z==17&&M.Village=="Sound"&&M.inthewar==1)
							world<<"<b>Sound has lost the war!"
							if(M.inthewar)
								M.loc=locate(6,58,20)
								M.inthewar=0
								soundwar=0
						if(M.z==17&&M.Village=="Snow"&&M.inthewar==1)
							world<<"<b>Snow has lost the war!"
							if(M.inthewar)
								M.loc=locate(6,58,20)
								M.inthewar=0
								snowwar=0
						if(M.z==17&&M.Village=="Grass"&&M.inthewar==1)
							world<<"<b>Grass has lost the war!"
							if(M.inthewar)
								M.loc=locate(6,58,20)
								M.inthewar=0
								grasswar=0
						if(M.z==17&&M.Village=="Waterfall"&&M.inthewar==1)
							world<<"<b>Waterfall has lost the war!"
							if(M.inthewar)
								M.loc=locate(6,58,20)
								M.inthewar=0
								waterwar=0
						if(M.z==17&&M.Village=="Star"&&M.inthewar==1)
							world<<"<b>Star has lost the war!"
							if(M.inthewar)
								M.loc=locate(6,58,20)
								M.inthewar=0
								starwar=0
						if(M.z==17&&M.Village=="Sound Organization"&&M.inthewar==1)
							world<<"<b>Sound Organization has lost the war!"
							if(M.inthewar)
								M.loc=locate(6,58,20)
								M.inthewar=0
								SOwar=0
						if(M.z==17&&M.Village=="Akatsuki"&&M.inthewar==1)
							world<<"<b>Akatsuki has lost the war!"
							if(M.inthewar)
								M.loc=locate(6,58,20)
								M.inthewar=0
								AKATwar=0
		WAR()
			set category = "Kage"
			set name = "Declare War"
			if(text==usr.Village)
				usr<<"Dont declare war on your own Village retard."
				return

			if(usr.Village=="Leaf")
				world<<"<font color=red><font size = 5><b>[usr.Village] is prepareing for an attack.[usr]"
				leafwar=1
				usr.PK=1
				usr.inwar1=1
				for(var/mob/E in world)
					if(E&&E.Village=="Leaf"&&E.war==1)
						switch(input(E,"Join your village war?", text) in list ("Yes","No"))
							if("Yes")
								E.inthewar=1
								E.loc=locate(3,20,17)
								E.PK=1
								E.inwar1=1
								(E) << sound(null)
							if("No")
								E<<"Coward"
			if(usr.Village=="Rain")
				world<<"<font color=red><font size = 5><b>[usr.Village] is prepareing for an attack.[usr]"
				rainwar=1
				usr.PK=1
				usr.inwar1=1
				for(var/mob/E in world)
					if(E&&E.Village=="Rain"&&E.war==1)
						switch(input(E,"Join your village war?", text) in list ("Yes","No"))
							if("Yes")
								E.inthewar=1
								E.loc=locate(3,20,17)
								E.PK=1
								E.inwar1=1
								(E) << sound(null)
							if("No")
								E<<"Coward"

			if(usr.Village=="Mist")
				mistwar=1
				usr.PK=1
				usr.inwar1=1
				world<<"<font color=red><font size = 5><b>[usr.Village] is prepareing for an attack.[usr]"
				for(var/mob/E in world)
					if(E&&E.Village=="Mist"&&E.war==1)
						switch(input(E,"Join your village war?", text) in list ("Yes","No"))
							if("Yes")
								E.inthewar=1
								E.loc=locate(3,20,17)
								E.PK=1
								E.inwar1=1
								(E) << sound(null)
							if("No")
								E<<"Coward"
			if(usr.Village=="Cloud")
				cloudwar=1
				usr.PK=1
				usr.inwar1=1
				world<<"<font color=red><font size = 5><b>[usr.Village] is prepareing for an attack.[usr]"
				for(var/mob/E in world)
					if(E&&E.Village=="Cloud"&&E.war==1)
						switch(input(E,"Join your village war?", text) in list ("Yes","No"))
							if("Yes")
								E.inthewar=1
								E.loc=locate(3,20,17)
								E.PK=1
								E.inwar1=1
								(E) << sound(null)
							if("No")
								E<<"Coward"
			if(usr.Village=="Rock")
				rockwar=1
				usr.PK=1
				usr.inwar1=1
				world<<"<font color=red><font size = 5><b>[usr.Village] is prepareing for an attack.[usr]"
				for(var/mob/E in world)
					if(E&&E.Village=="Cloud"&&E.war==1)
						switch(input(E,"Join your village war?", text) in list ("Yes","No"))
							if("Yes")
								E.inthewar=1
								E.loc=locate(3,20,17)
								E.PK=1
								E.inwar1=1
								(E) << sound(null)

							if("No")
								E<<"Coward"
			if(usr.Village=="Sand")
				sandwar=1
				usr.PK=1
				usr.inwar1=1
				world<<"<font color=red><font size = 5><b>[usr.Village] is prepareing for an attack.[usr]"
				for(var/mob/E in world)
					if(E&&E.Village=="Sand"&&E.war==1)
						switch(input(E,"Join your village war?", text) in list ("Yes","No"))
							if("Yes")
								E.inthewar=1
								E.loc=locate(3,20,17)
								E.PK=1
								E.inwar1=1
								(E) << sound(null)

							if("No")
								E<<"Coward"
			if(usr.Village=="Sound")
				soundwar=1
				usr.PK=1
				usr.inwar1=1
				world<<"<font color=red><font size = 5><b>[usr.Village] is prepareing for an attack.[usr]"
				for(var/mob/E in world)
					if(E&&E.Village=="Sound"&&E.war==1)
						switch(input(E,"Join your village war?", text) in list ("Yes","No"))
							if("Yes")
								E.inthewar=1
								E.loc=locate(3,20,17)
								E.PK=1
								E.inwar1=1
								(E) << sound(null)

							if("No")
								E<<"Coward"
			if(usr.Village=="Grass")
				grasswar=1
				usr.PK=1
				usr.inwar1=1
				world<<"<font color=red><font size = 5><b>[usr.Village] is prepareing for an attack.[usr]"
				for(var/mob/E in world)
					if(E&&E.Village=="Grass"&&E.war==1)
						switch(input(E,"Join your village war?", text) in list ("Yes","No"))
							if("Yes")
								E.inthewar=1
								E.loc=locate(3,20,17)
								E.PK=1
								E.inwar1=1
								(E) << sound(null)

							if("No")
								E<<"Coward"
			if(usr.Village=="Snow")
				snowwar=1
				usr.PK=1
				usr.inwar1=1
				world<<"<font color=red><font size = 5><b>[usr.Village] is prepareing for an attack.[usr]"
				for(var/mob/E in world)
					if(E&&E.Village=="Snow"&&E.war==1)
						switch(input(E,"Join your village war?", text) in list ("Yes","No"))
							if("Yes")
								E.inthewar=1
								E.loc=locate(3,20,17)
								E.PK=1
								E.inwar1=1
								(E) << sound(null)

							if("No")
								E<<"Coward"
			if(usr.Village=="Waterfall")
				waterwar=1
				usr.PK=1
				usr.inwar1=1
				world<<"<font color=red><font size = 5><b>[usr.Village] is prepareing for an attack.[usr]"
				for(var/mob/E in world)
					if(E&&E.Village=="Waterfall"&&E.war==1)
						switch(input(E,"Join your village war?", text) in list ("Yes","No"))
							if("Yes")
								E.inthewar=1
								E.loc=locate(3,20,17)
								E.PK=1
								E.inwar1=1
								(E) << sound(null)

							if("No")
								E<<"Coward"
			if(usr.Village=="SO")
				SOwar=1
				usr.PK=1
				usr.inwar1=1
				world<<"<font color=red><font size = 5><b>[usr.Village] is prepareing for an attack.[usr]"
				for(var/mob/E in world)
					if(E&&E.Village=="Sound Organization"&&E.war==1)
						switch(input(E,"Join your village war?", text) in list ("Yes","No"))
							if("Yes")
								E.inthewar=1
								E.loc=locate(3,20,17)
								E.PK=1
								E.inwar1=1
								(E) << sound(null)

							if("No")
								E<<"Coward"
			if(usr.Village=="AKAT")
				AKATwar=1
				usr.PK=1
				usr.inwar1=1
				world<<"<font color=red><font size = 5><b>[usr.Village] is prepareing for an attack.[usr]"
				for(var/mob/E in world)
					if(E&&E.Village=="Akatsuki"&&E.war==1)
						switch(input(E,"Join your village war?", text) in list ("Yes","No"))
							if("Yes")
								E.inthewar=1
								E.loc=locate(3,20,17)
								E.PK=1
								E.inwar1=1
								(E) << sound(null)

							if("No")
								E<<"Coward"
			if(usr.Village=="Star")
				starwar=1
				usr.PK=1
				usr.inwar1=1
				world<<"<font color=red><font size = 5><b>[usr.Village] is prepareing for an attack.[usr]"
				for(var/mob/E in world)
					if(E&&E.Village=="Star"&&E.war==1)
						switch(input(E,"Join your village war?", text) in list ("Yes","No"))
							if("Yes")
								E.inthewar=1
								E.loc=locate(3,20,17)
								E.PK=1
								E.inwar1=1
								(E) << sound(null)

							if("No")
								E<<"Coward"
			if(usr.Village=="Dark")
				darkwar=1
				usr.PK=1
				usr.inwar1=1
				world<<"<font color=red><font size = 5><b>[usr.Village] is prepareing for an attack.[usr]"
				for(var/mob/E in world)
					if(E&&E.Village=="Dark"&&E.war==1)
						switch(input(E,"Join your village war?", text) in list ("Yes","No"))
							if("Yes")
								E.inthewar=1
								E.loc=locate(3,20,17)
								E.PK=1
								E.inwar1=1
								(E) << sound(null)

							if("No")
								E<<"Coward"
			if(usr.Village=="Sun")
				darkwar=1
				usr.PK=1
				usr.inwar1=1
				world<<"<font color=red><font size = 5><b>[usr.Village] is prepareing for an attack.[usr]"
				for(var/mob/E in world)
					if(E&&E.Village=="Sun"&&E.war==1)
						switch(input(E,"Join your village war?", text) in list ("Yes","No"))
							if("Yes")
								E.inthewar=1
								E.loc=locate(3,20,17)
								E.PK=1
								E.inwar1=1
								(E) << sound(null)

							if("No")
								E<<"Coward"
			if(usr.Village=="Moon")
				darkwar=1
				usr.PK=1
				usr.inwar1=1
				world<<"<font color=red><font size = 5><b>[usr.Village] is prepareing for an attack.[usr]"
				for(var/mob/E in world)
					if(E&&E.Village=="Sun"&&E.war==1)
						switch(input(E,"Join your village war?", text) in list ("Yes","No"))
							if("Yes")
								E.inthewar=1
								E.loc=locate(3,20,17)
								E.PK=1
								E.inwar1=1
								(E) << sound(null)

							if("No")
								E<<"Coward"
			switch(input("Who will you goto war with?", text)in list("Leaf","Mist","Cloud","Rock","Sand","Sound","Snow","Waterfall","Rain","Grass","Star","Dark","Sun","AKAT","SO"))
				if("Leaf")
					world<<"<font color=blue><font size = 5><b>Leaf is gathering to defend.[usr]"
					for(var/mob/E in world)
						if(E&&E.Village=="Leaf"&&E.war==1)
							if(usr.jailed==1)
								return
							switch(input(E,"Join your village war?", text) in list ("Yes","No"))
								if("Yes")
									E.inthewar=1
									E.loc=locate(98,20,17)
									E.PK=1
									E.inwar2=1
									(E) << sound(null)

								if("No")
									E<<"Coward"
				if("Mist")
					world<<"<font color=blue><font size=5>Mist is gathering to defend.[usr]"
					for(var/mob/E in world)
						if(E&&E.Village=="Mist"&&E.war==1)
							if(usr.jailed==1)
								return
							switch(input(E,"Join your village war?", text) in list ("Yes","No"))
								if("Yes")
									E.inthewar=1
									E.loc=locate(98,20,17)
									E.PK=1
									E.inwar2=1
									(E) << sound(null)

								if("No")
									E<<"Coward"
				if("Rain")
					world<<"<font color=blue><font size = 5><b>Rain is gathering to defend.[usr]"
					for(var/mob/E in world)
						if(E&&E.Village=="Rain"&&E.war==1)
							if(usr.jailed==1)
								return
							switch(input(E,"Join your village war?", text) in list ("Yes","No"))
								if("Yes")
									E.inthewar=1
									E.loc=locate(98,20,17)
									E.PK=1
									E.inwar2=1
									(E) << sound(null)

								if("No")
									E<<"Coward"

				if("Cloud")
					world<<"<font color=blue><font size = 5><b>Cloud is gathering to defend.[usr]"
					for(var/mob/E in world)
						if(E&&E.Village=="Cloud"&&E.war==1)
							if(usr.jailed==1)
								return
							switch(input(E,"Join your village war?", text) in list ("Yes","No"))
								if("Yes")
									E.inthewar=1
									E.loc=locate(98,20,17)
									E.PK=1
									E.inwar2=1
									(E) << sound(null)

								if("No")
									E<<"Coward"
				if("Rock")
					world<<"<font color=blue><font size = 5><b>Rock is gathering to defend.[usr]"
					for(var/mob/E in world)
						if(E&&E.Village=="Rock"&&E.war==1)
							if(usr.jailed==1)
								return
							switch(input(E,"Join your village war?", text) in list ("Yes","No"))
								if("Yes")
									E.inthewar=1
									E.loc=locate(98,20,17)
									E.PK=1
									E.inwar2=1
									(E) << sound(null)

								if("No")
									E<<"Coward"
				if("Sand")
					world<<"<font color=blue><font size = 5><b>Sand is gathering to defend.[usr]"
					for(var/mob/E in world)
						if(E&&E.Village=="Sand"&&E.war==1)
							if(usr.jailed==1)
								return
							switch(input(E,"Join your village war?", text) in list ("Yes","No"))
								if("Yes")
									E.inthewar=1
									E.loc=locate(98,20,17)
									E.PK=1
									E.inwar2=1
									(E) << sound(null)

								if("No")
									E<<"Coward"

				if("Grass")
					world<<"<font color=blue><font size = 5><b>Grass is gathering to defend.[usr]"
					for(var/mob/E in world)
						if(E&&E.Village=="Grass"&&E.war==1)
							if(usr.jailed==1)
								return
							switch(input(E,"Join your village war?", text) in list ("Yes","No"))
								if("Yes")
									E.inthewar=1
									E.loc=locate(98,20,17)
									E.PK=1
									E.inwar2=1
									(E) << sound(null)

								if("No")
									E<<"Coward"
				if("Snow")
					world<<"<font color=blue><font size = 5><b>Snow is gathering to defend.[usr]"
					for(var/mob/E in world)
						if(E&&E.Village=="Snow"&&E.war==1)
							if(usr.jailed==1)
								return
							switch(input(E,"Join your village war?", text) in list ("Yes","No"))
								if("Yes")
									E.inthewar=1
									E.loc=locate(98,20,17)
									E.PK=1
									E.inwar2=1
									(E) << sound(null)

								if("No")
									E<<"Coward"
				if("Waterfall")
					world<<"<font color=blue><font size = 5><b>Waterfall is gathering to defend.[usr]"
					for(var/mob/E in world)
						if(E&&E.Village=="Waterfall"&&E.war==1)
							if(usr.jailed==1)
								return
							switch(input(E,"Join your village war?", text) in list ("Yes","No"))
								if("Yes")
									E.inthewar=1
									E.loc=locate(98,20,17)
									E.PK=1
									E.inwar2=1
									(E) << sound(null)

								if("No")
									E<<"Coward"
				if("SO")
					world<<"<font color=blue><font size = 5><b>Sound Organization is gathering to defend.[usr]"
					for(var/mob/E in world)
						if(E&&E.Village=="Sound Organization"&&E.war==1)
							if(usr.jailed==1)
								return
							switch(input(E,"Join your village war?", text) in list ("Yes","No"))
								if("Yes")
									E.inthewar=1
									E.loc=locate(98,20,17)
									E.PK=1
									E.inwar2=1
									(E) << sound(null)

								if("No")
									E<<"Coward"
				if("AKAT")
					world<<"<font color=blue><font size = 5><b>Akatsuki is gathering to defend.[usr]"
					for(var/mob/E in world)
						if(E&&E.Village=="Akatsuki"&&E.war==1)
							if(usr.jailed==1)
								return
							switch(input(E,"Join your village war?", text) in list ("Yes","No"))
								if("Yes")
									E.inthewar=1
									E.loc=locate(98,20,17)
									E.PK=1
									E.inwar2=1
									(E) << sound(null)

								if("No")
									E<<"Coward"
				if("Star")
					world<<"<font color=blue><font size = 5><b>Star is gathering to defend.[usr]"
					for(var/mob/E in world)
						if(E&&E.Village=="Star"&&E.war==1)
							if(usr.jailed==1)
								return
							switch(input(E,"Join your village war?", text) in list ("Yes","No"))
								if("Yes")
									E.inthewar=1
									E.loc=locate(98,20,17)
									E.PK=1
									E.inwar2=1
									(E) << sound(null)

								if("No")
									E<<"Coward"
				if("Sound")
					world<<"<font color=blue><font size = 5><b>Sound is gathering to defend.[usr]"
					for(var/mob/E in world)
						if(E&&E.Village=="Sound"&&E.war==1)
							if(usr.jailed==1)
								return
							switch(input(E,"Join your village war?", text) in list ("Yes","No"))
								if("Yes")
									E.inthewar=1
									E.loc=locate(98,20,17)
									E.PK=1
									E.inwar2=1
									(E) << sound(null)

								if("No")
									E<<"Coward"
				if("Dark")
					world<<"<font color=blue><font size = 5><b>Dark is gathering to defend.[usr]"
					for(var/mob/E in world)
						if(E&&E.Village=="Dark"&&E.war==1)
							if(usr.jailed==1)
								return
							switch(input(E,"Join your village war?", text) in list ("Yes","No"))
								if("Yes")
									E.inthewar=1
									E.loc=locate(98,20,17)
									E.PK=1
									E.inwar2=1
									(E) << sound(null)

								if("No")
									E<<"Coward"
				if("Sun")
					world<<"<font color=blue><font size = 5><b>Sun is gathering to defend.[usr]"
					for(var/mob/E in world)
						if(E&&E.Village=="Sun"&&E.war==1)
							if(usr.jailed==1)
								return
							switch(input(E,"Join your village war?", text) in list ("Yes","No"))
								if("Yes")
									E.inthewar=1
									E.loc=locate(98,20,17)
									E.PK=1
									E.inwar2=1
									(E) << sound(null)

								if("No")
									E<<"Coward"
				if("Moon")
					world<<"<font color=blue><font size = 5><b>Moon is gathering to defend.[usr]"
					for(var/mob/E in world)
						if(E&&E.Village=="Sun"&&E.war==1)
							if(usr.jailed==1)
								return
							switch(input(E,"Join your village war?", text) in list ("Yes","No"))
								if("Yes")
									E.inthewar=1
									E.loc=locate(98,20,17)
									E.PK=1
									E.inwar2=1
									(E) << sound(null)

								if("No")
									E<<"Coward"

		MakeSage(mob/M in world)
			set category = "Staff"
			if(M.Village == usr.Village)
				world<<"[M] is now [usr.Village]'s Sage"
				M.seals=100
				M.cap = Mcap
				M.rank="Sage"
				M.verbs += typesof(/mob/Sage/verb)

			else
				usr << "They are not from your Village!"

		MakeJounin(mob/M in world)
			set category = "Staff"
			if(M.Mtai>=0&&M.Mgen>=7500000&&M.Mnin>=7500000&&M.Mchakra>=7500000&&M.maxhealth>=7500000&&!M.jounin)
				world<<"[M] is now a jounin"
				M.seals=100
				M.cap = Jcap
				M.rank="Jounin"
				M.verbs+= new /mob/Buyou/verb/Kagebuyou
				M.jounin=1
				M.verbs -= new /mob/Enforcer/verb/Jail()
				M.verbs -= new /mob/Enforcer/verb/UnJail()
				if(M.Village=="Leaf")
					var/obj/LeafSuit/R = new/obj/LeafSuit
					R.loc=M
				if(M.Village =="Sand")
					var/obj/SandSuit/S = new/obj/SandSuit
					S.loc = M
				if(M.Village =="Sound")
					var/obj/SoundSuit/S = new/obj/SoundSuit
					S.loc = M
				if(M.Village =="Grass")
					var/obj/GrassSuit/S = new/obj/GrassSuit
					S.loc = M
				if(M.Village =="Rain")
					var/obj/RainSuit/S = new/obj/RainSuit
					S.loc = M
				if(M.Village =="Cloud")
					var/obj/CloudSuit/S = new/obj/CloudSuit
					S.loc = M
				if(M.Village =="Mist")
					var/obj/MistSuit/S = new/obj/MistSuit
					S.loc = M
				if(M.Village =="Rock")
					var/obj/RockSuit/S = new/obj/RockSuit
					S.loc = M
				if(M.Village =="Snow")
					var/obj/SnowSuit/S = new/obj/SnowSuit
					S.loc = M
				if(M.Village =="Waterfall")
					var/obj/WaterfallSuit/S = new/obj/WaterfallSuit
					S.loc = M

		MakeGenin(mob/M in world)
			set category = "Staff"
			world<<"[M] is now a genin"
			M.rank = "Genin"
			M.cap = Gcap
			M.verbs -= new /mob/Enforcer/verb/Jail()
			M.verbs -= new /mob/Enforcer/verb/UnJail()
			var/obj/Headband/B = new/obj/Headband
			B.loc = M

		MakeANBU(mob/M in world)
			set category = "Kage"
			if(M.rank == "ANBU")
				usr<<"There already an ANBU DONT BE GIVEING OUT FUCKING JUTSU!"
				return
			if(M.rank== "Kage")
				usr<<"You're a Kage, idiot."
				world<<"[usr] Just tried to abuse their Kage powers."
				del(usr)
			if(M.Village==usr.Village&&M.Mtai>=10000000&&M.Mnin>=10000000&&M.Mgen>=10000000&&M.maxhealth>=10000000&&M.Mchakra>=650000)
				switch(input("What Jutsu do you wish to give them?", text) in list("Focus","Homing Windmill","Homing Shuriken","Homing Kunai","Hunter","Missing","Zan No Jutsu","Bee Armor","Suiton No Jutsu","Kaiten","Ice Armor","Jyuuken","Hakke Kuushou","Katon Ryuuka","Rai No Jutsu","Katon Karyuu Endan","Sensatsu Suishou","Mist","Mirriors","Nikudan","Nikudan Hari","Bubun Baika","Kage Shibari","Kage Kubi Shibaru","Bone Sword","Bone Whip","Yanagi","Tsubaki","Karamatsu","Teshi Sendan","Tessenka","Sawarabi","Konchuu","Explode Bug","Tame","Tsuuga","Gatsuuga","Soutourou","Konoha Renpuu","Konoha Senpuu","Omote Renge","Ura Renge","Konoha Genuriki Senpuu","Suna Shuirken","Suna Shushin","Sand Sphere","Sand Armor","Fire Armor","Sabaku Kyuu","Sabaku Sousou","Bee Sabaku Kyuu","Bee Sabaku Sousou","Shousen","Chakra No Mesu","Konchuu","Screw Nerves","Slice Tendons","Teleport","Fly","Bug Armor","Bug Kyuu","Bug Sousou","Bees","Explode Bee","Bee Wings","Counter","Blind","Sexy","Kage Shuriken","Kage Kunai","Tajuu Bunshin","Nisen Rendan","Restore","Absorb","Cansel"))
					if("Restore")
						M.verbs += new /mob/medical/verb/Restore_Jutsu()
					if("Absorb")
						M.verbs += new /mob/medical/verb/ChakraAbsorb()
					if("Focus")
						M.verbs += new /mob/Tenten/verb/Focus()
					if("Homing Shuriken")
						M.verbs += new /mob/Tenten/verb/HomingShuriken()
					if("Homing Kunai")
						M.verbs += new /mob/Tenten/verb/HomingKunai()
					if("Homing Windmill")
						M.verbs += new /mob/Tenten/verb/HomingWindmill()
					if("Kaiten")
						M.verbs += new /mob/hyuuga/verb/HakkeshouKaiten()
					if("Bee Sabaku Kyuu")
						M.verbs += new /mob/Kamizuri/verb/BeeSabakuKyuu()
					if("Bee Sabaku Sousou")
						M.verbs += new /mob/Kamizuri/verb/BeeSabakuSousou()
					if("Jyuuken")
						M.verbs += new /mob/hyuuga/verb/Jyuken()
					if("Hakke Kuushou")
						M.verbs += new /mob/hyuuga/verb/HakkeKuusho()
					if("Katon Ryuuka")
						M.verbs += new /mob/katon/verb/KatonRyuukanoJutsu()
					if("Suiton No Jutsu")
						M.verbs += new /mob/mist/verb/MistArmor()
					if("Ice Armor")
						M.verbs += new /mob/ice/verb/IceArmor()
					if("Rai No Jutsu")
						M.verbs += new /mob/rai/verb/RaiArmor()
					if("Zan No Jutsu")
						M.verbs += new /mob/sound/verb/ZanArmor()
					if("Katon Karyuu Endan")
						M.verbs += new /mob/katon/verb/KatonKaryuuEndan()
					if("Sensatsu Suishou")
						M.verbs += new /mob/haku/verb/SensatsuSuishou()
					if("Mist")
						M.verbs += new /mob/mist/verb/KirigakurenoJutsu()
					if("Mirriors")
						M.verbs += new /mob/haku/verb/MakyouHyoushou()
					if("Nikudan")
						M.verbs += new /mob/Akimichi/verb/NikudanSensha()
					if("Nikudan Hari")
						M.verbs += new /mob/Akimichi/verb/NikudanHariSensha()
					if("Bubun Baika")
						M.verbs += new /mob/Akimichi/verb/BabunBaikaNoJutsu()
					if("Kage Shibari")
						M.verbs += new /mob/nara/verb/kageshibari()
						M.verbs += new /mob/nara/verb/ExtendShadow()
						M.verbs += new /mob/nara/verb/RetractShadow()
					if("Kage Kubi Shibaru")
						M.verbs += new /mob/nara/verb/KageKubiShibaru()
					if("Bone Sword")
						M.verbs += new /mob/kaguyajutsu/verb/CreateBoneSword()
					if("Bone Whip")
						M.verbs += new /mob/kaguyajutsu/verb/CreateSpineWhip()
					if("Yanagi")
						M.verbs += new /mob/kaguyajutsu/verb/YanagiNoMai()
					if("Tsubaki")
						M.verbs += new /mob/kaguyajutsu/verb/TsubakiNoMai()
					if("Karamatsu")
						M.verbs += new /mob/kaguyajutsu/verb/KaramatsuNoMai()
					if("Teshi Sendan")
						M.verbs += new /mob/kaguyajutsu/verb/TeshiSendan()
					if("Tessenka")
						M.verbs += new /mob/kaguyajutsu/verb/TessenkaNoMai()
					if("Sawarabi")
						M.verbs += new /mob/kaguyajutsu/verb/Sawarabi()
					if("Konchuu")
						M.verbs += new /mob/aburame/verb/summonkonchuu()
						M.verbs += new /mob/aburame/verb/Placekonchuu()
						M.verbs += new /mob/aburame/verb/DestroyKonchuu()
					if("Explode Bug")
						M.verbs += new /mob/aburame/verb/ExplodeKonchuu()
					if("Tame")
						M.verbs += new /mob/inuzuka/verb/Tame()
					if("Tsuuga")
						M.verbs += new /mob/Inuzuka/verb/Gatsuuga()
					if("Gatsuuga")
						M.verbs += new /mob/Inuzuka/verb/Gatsuuga1()
					if("Soutourou")
						M.verbs += new /mob/Inuzuka/verb/Soutourou()
					if("Konoha Renpuu")
						M.verbs += new /mob/Lee/verb/KonohaReppu()
					if("Konoha Senpuu")
						M.verbs += new /mob/Lee/verb/KonohaSenpuu()
					if("Omote Renge")
						M.verbs += new /mob/Lee/verb/OmoteRenge()
					if("Ura Renge")
						M.verbs += new /mob/Lee/verb/UraRenge()
					if("Konoha Genuriki Senpuu")
						M.verbs += new /mob/Lee/verb/KonohaGenkurikiSenpuu()
					if("Suna Shuirken")
						M.verbs += new /mob/gaara/verb/SunaShuriken()
					if("Suna Shushin")
						M.verbs += new /mob/gaara/verb/SunaShushinNoJutsu()
					if("Sand Sphere")
						M.verbs += new /mob/gaara/verb/SandSphere()
					if("Sand Armor")
						M.verbs += new /mob/gaara/verb/SandArmor()
					if("Sabaku Kyuu")
						M.verbs += new /mob/gaara/verb/SabakuKyuu()
					if("Sabaku Sousou")
						M.verbs += new /mob/gaara/verb/SabakuSousou()
					if("Shousen")
						M.verbs += new /mob/medical/verb/Shousen_Jutsu()
					if("Chakra No Mesu")
						M.verbs += new /mob/medical/verb/ChakraNoMesu()
					if("Slice Tendons")
						M.verbs += new /mob/medical/verb/SliceTendons()
					if("Screw Nerves")
						M.verbs += new /mob/medical/verb/ScrewNerves()
					if("Fire Armor")
						M.verbs += new /mob/uchiha/verb/FireArmor()
					if("Hunter")
						M.verbs += new /mob/jutsu/verb/JourouSenbon()
					if("Missing")
						M.verbs+= new /mob/jutsu/verb/BakuretsuBunshin()
					if("Teleport")
						M.verbs += new /mob/nara/verb/kageteleport()
					if("Bee Armor")
						M.verbs += new /mob/Kamizuri/verb/BeeArmor()
					if("Bug Armor")
						M.verbs += new /mob/aburame/verb/BugArmor()
					if("Bug Kyuu")
						M.verbs += new /mob/aburame/verb/KonchuuKyuu()
					if("Bug Sousou")
						M.verbs += new /mob/aburame/verb/KonchuuSousou()
					if("Bees")
						M.verbs += new /mob/Kamizuri/verb/summonbees()
						M.verbs += new /mob/Kamizuri/verb/Placebee()
						M.verbs += new /mob/Kamizuri/verb/Destroybee()
					if("Explode Bee")
						M.verbs += new /mob/Kamizuri/verb/ExplodeBee()
					if("Blind")
						M.verbs += new /mob/nara/verb/kageblind()
					if("Sexy")
						M.verbs += new /mob/jutsu/verb/Sexy()
					if("Kage Shuriken")
						M.verbs += new /mob/shuriken/verb/kageshuriken()
					if("Kage Kunai")
						M.verbs += new /mob/kunai/verb/kagekunai()
					if("Tajuu Bunshin")
						M.verbs += new /obj/bunshins/TajuuKageBunshinNoJutsu/verb/TajuuKageBunshinNoJutsu()
					if("Nisen Rendan")
						M.verbs += new /mob/jutsu/verb/NisenRendan()
					if("Cancel")
						return
				usr<<"They Picked Their Jutsu."
				M<<"You have been promoted to the rank of ANBU by the kage!"
				world<<"[M] is now a ANBU"
				M.rank = "ANBU"
				M.cap = Acap
				var/obj/Suit1/S = new/obj/Suit1
				S.loc = M
				if(src.Village=="Leaf")
					M.ChakraC=100
					M.squad="Leaf ANBU"
					M.squads=1
					var/obj/Ranbu/R = new/obj/Ranbu
					R.loc=M
				if(src.Village =="Sand")
					M.ChakraC=100
					M.squad="Sand ANBU"
					M.squads=1
					var/obj/Sanbu/R = new/obj/Sanbu
					R.loc = M
				if(src.Village =="Sound")
					M.ChakraC=100
					M.squad="Sound ANBU"
					M.squads=1
					var/obj/Danbu/R = new/obj/Danbu
					R.loc = M
				if(src.Village =="Grass")
					M.ChakraC=100
					M.squad="Grass ANBU"
					M.squads=1
					var/obj/Ganbu/R = new/obj/Ganbu
					R.loc = M
				if(src.Village =="Rain")
					M.ChakraC=100
					M.squad="Rain ANBU"
					M.squads=1
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = M
				if(src.Village =="Cloud")
					M.ChakraC=100
					M.squad="Cloud ANBU"
					M.squads=1
					var/obj/Yanbu/R = new/obj/Yanbu
					R.loc = M
				if(src.Village =="Mist")
					M.ChakraC=100
					M.squad="Mist ANBU"
					M.squads=1
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = M
				if(src.Village =="Rock")
					M.ChakraC=100
					M.squad="Rock ANBU"
					M.squads=1
					var/obj/Eanbu/R = new/obj/Eanbu
					R.loc = M
				if(src.Village =="Snow")
					M.ChakraC=100
					M.squad="Snow ANBU"
					M.squads=1
					var/obj/Panbu/R = new/obj/Panbu
					R.loc = M
				if(src.Village =="Waterfall")
					M.ChakraC=100
					M.squad="Waterfall ANBU"
					M.squads=1
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = M
					return


			else
				usr<<"They are not from your village or they are not strong enough for that rank."

		MakeANBUCAP(mob/M in world)
			set category = "Kage"
			if(M.rank == "ANBU-CAP")
				usr<<"There already a ANBU-CAP DONT BE GIVEING OUT FUCKING JUTSU!"
				return
			if(M.rank== "Kage")
				usr<<"Your a abusive dumb fuck GM."
				world<<"[usr] Just tried to abuse their GM HAHAHA point and laugh."
				del(usr)
			if(M.Village==usr.Village&&M.Mnin>=12500&&M.Mtai>=12500&&M.Mgen>=12500&&M.maxhealth>=1500000&&M.Mchakra>=800000)
				switch(input("What Jutsu do you wish to give them?", text) in list("Focus","Homing Windmill","Homing Shuriken","Homing Kunai","Hunter","Missing","Zan No Jutsu","Bee Armor","Suiton No Jutsu","Kaiten","Ice Armor","Jyuuken","Hakke Kuushou","Katon Ryuuka","Rai No Jutsu","Katon Karyuu Endan","Sensatsu Suishou","Mist","Mirriors","Nikudan","Nikudan Hari","Bubun Baika","Kage Shibari","Kage Kubi Shibaru","Bone Sword","Bone Whip","Yanagi","Tsubaki","Karamatsu","Teshi Sendan","Tessenka","Sawarabi","Konchuu","Explode Bug","Tame","Tsuuga","Gatsuuga","Soutourou","Konoha Renpuu","Konoha Senpuu","Omote Renge","Ura Renge","Konoha Genuriki Senpuu","Suna Shuirken","Suna Shushin","Sand Sphere","Sand Armor","Fire Armor","Sabaku Kyuu","Sabaku Sousou","Bee Sabaku Kyuu","Bee Sabaku Sousou","Shousen","Chakra No Mesu","Konchuu","Screw Nerves","Slice Tendons","Teleport","Fly","Bug Armor","Bug Kyuu","Bug Sousou","Bees","Explode Bee","Bee Wings","Counter","Blind","Sexy","Kage Shuriken","Kage Kunai","Tajuu Bunshin","Nisen Rendan","Restore","Absorb","Cansel"))
					if("Restore")
						M.verbs += new /mob/medical/verb/Restore_Jutsu()
					if("Absorb")
						M.verbs += new /mob/medical/verb/ChakraAbsorb()
					if("Focus")
						M.verbs += new /mob/Tenten/verb/Focus()
					if("Homing Shuriken")
						M.verbs += new /mob/Tenten/verb/HomingShuriken()
					if("Homing Kunai")
						M.verbs += new /mob/Tenten/verb/HomingKunai()
					if("Homing Windmill")
						M.verbs += new /mob/Tenten/verb/HomingWindmill()
					if("Kaiten")
						M.verbs += new /mob/hyuuga/verb/HakkeshouKaiten()
					if("Bee Sabaku Kyuu")
						M.verbs += new /mob/Kamizuri/verb/BeeSabakuKyuu()
					if("Bee Sabaku Sousou")
						M.verbs += new /mob/Kamizuri/verb/BeeSabakuSousou()
					if("Jyuuken")
						M.verbs += new /mob/hyuuga/verb/Jyuken()
					if("Hakke Kuushou")
						M.verbs += new /mob/hyuuga/verb/HakkeKuusho()
					if("Katon Ryuuka")
						M.verbs += new /mob/katon/verb/KatonRyuukanoJutsu()
					if("Suiton No Jutsu")
						M.verbs += new /mob/mist/verb/MistArmor()
					if("Ice Armor")
						M.verbs += new /mob/ice/verb/IceArmor()
					if("Rai No Jutsu")
						M.verbs += new /mob/rai/verb/RaiArmor()
					if("Zan No Jutsu")
						M.verbs += new /mob/sound/verb/ZanArmor()
					if("Katon Karyuu Endan")
						M.verbs += new /mob/katon/verb/KatonKaryuuEndan()
					if("Sensatsu Suishou")
						M.verbs += new /mob/haku/verb/SensatsuSuishou()
					if("Mist")
						M.verbs += new /mob/mist/verb/KirigakurenoJutsu()
					if("Mirriors")
						M.verbs += new /mob/haku/verb/MakyouHyoushou()
					if("Nikudan")
						M.verbs += new /mob/Akimichi/verb/NikudanSensha()
					if("Nikudan Hari")
						M.verbs += new /mob/Akimichi/verb/NikudanHariSensha()
					if("Bubun Baika")
						M.verbs += new /mob/Akimichi/verb/BabunBaikaNoJutsu()
					if("Kage Shibari")
						M.verbs += new /mob/nara/verb/kageshibari()
						M.verbs += new /mob/nara/verb/ExtendShadow()
						M.verbs += new /mob/nara/verb/RetractShadow()
					if("Kage Kubi Shibaru")
						M.verbs += new /mob/nara/verb/KageKubiShibaru()
					if("Bone Sword")
						M.verbs += new /mob/kaguyajutsu/verb/CreateBoneSword()
					if("Bone Whip")
						M.verbs += new /mob/kaguyajutsu/verb/CreateSpineWhip()
					if("Yanagi")
						M.verbs += new /mob/kaguyajutsu/verb/YanagiNoMai()
					if("Tsubaki")
						M.verbs += new /mob/kaguyajutsu/verb/TsubakiNoMai()
					if("Karamatsu")
						M.verbs += new /mob/kaguyajutsu/verb/KaramatsuNoMai()
					if("Teshi Sendan")
						M.verbs += new /mob/kaguyajutsu/verb/TeshiSendan()
					if("Tessenka")
						M.verbs += new /mob/kaguyajutsu/verb/TessenkaNoMai()
					if("Sawarabi")
						M.verbs += new /mob/kaguyajutsu/verb/Sawarabi()
					if("Konchuu")
						M.verbs += new /mob/aburame/verb/summonkonchuu()
						M.verbs += new /mob/aburame/verb/Placekonchuu()
						M.verbs += new /mob/aburame/verb/DestroyKonchuu()
					if("Explode Bug")
						M.verbs += new /mob/aburame/verb/ExplodeKonchuu()
					if("Tame")
						M.verbs += new /mob/inuzuka/verb/Tame()
					if("Tsuuga")
						M.verbs += new /mob/Inuzuka/verb/Gatsuuga()
					if("Gatsuuga")
						M.verbs += new /mob/Inuzuka/verb/Gatsuuga1()
					if("Soutourou")
						M.verbs += new /mob/Inuzuka/verb/Soutourou()
					if("Konoha Renpuu")
						M.verbs += new /mob/Lee/verb/KonohaReppu()
					if("Konoha Senpuu")
						M.verbs += new /mob/Lee/verb/KonohaSenpuu()
					if("Omote Renge")
						M.verbs += new /mob/Lee/verb/OmoteRenge()
					if("Ura Renge")
						M.verbs += new /mob/Lee/verb/UraRenge()
					if("Konoha Genuriki Senpuu")
						M.verbs += new /mob/Lee/verb/KonohaGenkurikiSenpuu()
					if("Suna Shuirken")
						M.verbs += new /mob/gaara/verb/SunaShuriken()
					if("Suna Shushin")
						M.verbs += new /mob/gaara/verb/SunaShushinNoJutsu()
					if("Sand Sphere")
						M.verbs += new /mob/gaara/verb/SandSphere()
					if("Sand Armor")
						M.verbs += new /mob/gaara/verb/SandArmor()
					if("Sabaku Kyuu")
						M.verbs += new /mob/gaara/verb/SabakuKyuu()
					if("Sabaku Sousou")
						M.verbs += new /mob/gaara/verb/SabakuSousou()
					if("Shousen")
						M.verbs += new /mob/medical/verb/Shousen_Jutsu()
					if("Chakra No Mesu")
						M.verbs += new /mob/medical/verb/ChakraNoMesu()
					if("Slice Tendons")
						M.verbs += new /mob/medical/verb/SliceTendons()
					if("Screw Nerves")
						M.verbs += new /mob/medical/verb/ScrewNerves()
					if("Fire Armor")
						M.verbs += new /mob/uchiha/verb/FireArmor()
					if("Hunter")
						M.verbs += new /mob/jutsu/verb/JourouSenbon()
					if("Missing")
						M.verbs+= new /mob/jutsu/verb/BakuretsuBunshin()
					if("Teleport")
						M.verbs += new /mob/nara/verb/kageteleport()
					if("Bee Armor")
						M.verbs += new /mob/Kamizuri/verb/BeeArmor()
					if("Bug Armor")
						M.verbs += new /mob/aburame/verb/BugArmor()
					if("Bug Kyuu")
						M.verbs += new /mob/aburame/verb/KonchuuKyuu()
					if("Bug Sousou")
						M.verbs += new /mob/aburame/verb/KonchuuSousou()
					if("Bees")
						M.verbs += new /mob/Kamizuri/verb/summonbees()
						M.verbs += new /mob/Kamizuri/verb/Placebee()
						M.verbs += new /mob/Kamizuri/verb/Destroybee()
					if("Explode Bee")
						M.verbs += new /mob/Kamizuri/verb/ExplodeBee()
					if("Blind")
						M.verbs += new /mob/nara/verb/kageblind()
					if("Sexy")
						M.verbs += new /mob/jutsu/verb/Sexy()
					if("Kage Shuriken")
						M.verbs += new /mob/shuriken/verb/kageshuriken()
					if("Kage Kunai")
						M.verbs += new /mob/kunai/verb/kagekunai()
					if("Tajuu Bunshin")
						M.verbs += new /obj/bunshins/TajuuKageBunshinNoJutsu/verb/TajuuKageBunshinNoJutsu()
					if("Nisen Rendan")
						M.verbs += new /mob/jutsu/verb/NisenRendan()
					if("Cancel")
						return
				usr<<"They Picked Their Jutsu."
				M<<"You have been promoted to the rank of ANBU-CAP by the kage!"
				world<<"[M] is now a ANBU-CAP"
				M.rank = "ANBU-CAP"
				M.cap = SDcap
				var/obj/Suit1/S = new/obj/Suit1
				S.loc = M
				var/obj/Vest2/V = new/obj/Vest2
				V.loc = M
				if(src.Village=="Leaf")
					M.ChakraC=100
					M.squad="Leaf ANBU"
					M.squads=1
					var/obj/Ranbu/R = new/obj/Ranbu
					R.loc=M
				if(src.Village =="Sand")
					M.ChakraC=100
					M.squad="Sand ANBU"
					M.squads=1
					var/obj/Sanbu/R = new/obj/Sanbu
					R.loc = M
				if(src.Village =="Sound")
					M.ChakraC=100
					M.squad="Sound ANBU"
					M.squads=1
					var/obj/Danbu/R = new/obj/Danbu
					R.loc = M
				if(src.Village =="Grass")
					M.ChakraC=100
					M.squad="Grass ANBU"
					M.squads=1
					var/obj/Ganbu/R = new/obj/Ganbu
					R.loc = M
				if(src.Village =="Rain")
					M.ChakraC=100
					M.squad="Rain ANBU"
					M.squads=1
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = M
				if(src.Village =="Cloud")
					M.ChakraC=100
					M.squad="Cloud ANBU"
					M.squads=1
					var/obj/Yanbu/R = new/obj/Yanbu
					R.loc = M
				if(src.Village =="Mist")
					M.ChakraC=100
					M.squad="Mist ANBU"
					M.squads=1
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = M
				if(src.Village =="Rock")
					M.ChakraC=100
					M.squad="Rock ANBU"
					M.squads=1
					var/obj/Eanbu/R = new/obj/Eanbu
					R.loc = M
				if(src.Village =="Snow")
					M.ChakraC=100
					M.squad="Snow ANBU"
					M.squads=1
					var/obj/Panbu/R = new/obj/Panbu
					R.loc = M
				if(src.Village =="Waterfall")
					M.ChakraC=100
					M.squad="Waterfall ANBU"
					M.squads=1
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = M
					return

			else
				usr<<"They are not from your village or they are not strong enough for that rank."

		MakeChuunin(mob/M in world)
			set category = "Kage"
			if(M.Mnin>=1000&&M.Mtai>=1000&&M.Mgen>=1000)
				M<<"You have been promoted to the rank of chuunin by the kage!"
				world<<"[M] is now a Chuunin"
				M.rank = "Chuunin"
				M.cap = Ccap
				M.verbs -= new /mob/Enforcer/verb/Jail()
				M.verbs -= new /mob/Enforcer/verb/UnJail()
				if(M.Village =="Snow")
					var/obj/Snowvest/B = new/obj/Snowvest
					B.loc = M
				if(M.Village =="Leaf")
					var/obj/ChuuninVest/B = new/obj/ChuuninVest
					B.loc = M
				if(M.Village =="Rain")
					var/obj/RChuuninVest/W = new/obj/RChuuninVest
					W.loc = M
				if(M.Village =="Sand")
					var/obj/SChuuninVest/S = new/obj/SChuuninVest
					S.loc = M
				if(M.Village =="Rock")
					var/obj/EChuuninVest/E = new/obj/EChuuninVest
					E.loc = M
				if(M.Village =="Mist")
					var/obj/MChuuninVest/W = new/obj/MChuuninVest
					W.loc = M
				if(M.Village =="Cloud")
					var/obj/LChuuninVest/L = new/obj/LChuuninVest
					L.loc = M
				if(M.Village == "Grass")
					var/obj/GChuuninVest/G = new/obj/GChuuninVest
					G.loc = M
				if(M.Village == "Sound")
					var/obj/SoundChuuninVest/G = new/obj/SoundChuuninVest
					G.loc = M
				if(M.Village =="Waterfall")
					var/obj/WChuuninVest/MM = new/obj/WChuuninVest
					MM.loc = M
			else
				usr<<"They are not from your village or they are not strong enough for that rank."


		VillageBoot(mob/M in world)
			set category="Kage"
			if(M.Village == usr.Village)
				M.Village="Missing"
				M.rank="Missing"
				M.soundleader=0
				M.soundmember=0
				M.akatsukimember=0
				M.akatsukileader=0
				M.cap = Jcap
				M.verbs+= new /mob/jutsu/verb/BakuretsuBunshin
				for(var/obj/AKAH/H in M.contents)
					del(H)
				for(var/obj/AKAS/S in M.contents)
					del(S)
				for(var/obj/SOSuit/S in M.contents)
					del(S)
			else
				usr<<"You can not edit some one's rank from another villages."
		Reward(mob/M in world)
			set category="Kage"
			if(usr.Yen>=100000)
				usr<<"They already have as much Yen as they can carry."
				return
			else
				M.Yen += 10000
				M<<"You receive 10k reward from [src]"
				src<<"You give [M] 10k reward"


		Jail(mob/M in world)
			set popup_menu = 0
			set category = "Enforcer"
			set desc="To jail a unrulely character"
			if(istype(M,/mob/npc))
				usr<<"You cant jail NPCs"
				return
			usr << "You have Jailed [M]"
			M << "You have been jailed by [usr]"
			M.loc = locate(19,94,29)
			M.OOC = 0
			M.jailed=1
			M.SaveK()


		UnJail(mob/M in world)
			set category = "Enforcer"
			set name = "Unjail"
			set desc="To jail a unrulely character"
			if(istype(M,/mob/npc))
				usr<<"You cant jail NPCs"
				return
			M.loc= locate(48,47,1)
			usr << "You have Unjailed [M]"
			M << "You have been Unjailed by [usr]"
			M.OOC = 1
			M.jailed=0
			M.SaveK()

		OverlaysFix(mob/M in world)
			set category="Staff"
			M.overlays=null
			if(usr.Village == "Leaf")
				usr.overlays += /obj/LeafIndicator
			if(usr.Village == "Sand")
				usr.overlays += /obj/SandIndicator
			if(usr.Village == "Sound")
				usr.overlays += /obj/SoundIndicator
			if(usr.Village == "Mist")
				usr.overlays += /obj/MistIndicator
			if(usr.Village == "Rain")
				usr.overlays += /obj/RainIndicator
			if(usr.Village == "Waterfall")
				usr.overlays += /obj/WaterfallIndicator
			if(usr.Village == "Cloud")
				usr.overlays += /obj/CloudIndicator
			if(usr.Village == "Grass")
				usr.overlays += /obj/GrassIndicator
			if(usr.Village == "Snow")
				usr.overlays += /obj/SnowIndicator
			if(usr.Village == "Star")
				usr.overlays += /obj/StarIndicator
			if(usr.Village == "Dark")
				usr.overlays += /obj/DarkIndicator
			if(usr.Village == "Sun")
				usr.overlays += /obj/SunIndicator
			if(usr.Village == "Moon")
				usr.overlays += /obj/SunIndicator
			if(usr.Village == "Akatsuki")
				usr.overlays += /obj/AkatsukiIndicator
			if(usr.Village == "SO")
				usr.overlays += /obj/SOIndicator
			if(usr.Village == "Missing")
				usr.overlays += /obj/MissingIndicator
			M.underlays=null
			M<<"Use the Fix Me option and Don't let anyone catch you like this again"
			M.SaveK()

		FixIcon(mob/M in world)
			set category="Staff"
			M.icon='Base white.dmi'
			M<<"Use the Fix Me option and Don't let anyone catch you like this again"
			M.SaveK()


		MakeSannin(mob/M in world)
			set category = "Kage"
			if(M.rank == "Sannin")
				usr<<"There already a Sannin DONT BE GIVEING OUT FUCKING JUTSU!"
				return
			if(M.rank== "Kage")
				usr<<"Your a abusive dumb fuck GM."
				world<<"[usr] Just tried to abuse their GM HAHAHA point and laugh."
				del(usr)
			if(M.Village == usr.Village&&M.Mnin>=100&&M.Mtai>=100&&M.Mgen>=100&&M.Mchakra>=100&&M.maxhealth>=200)
				switch(input("What Jutsu do you wish to give them?", text) in list("Focus","Homing Windmill","Homing Shuriken","Homing Kunai","Hunter","Missing","Zan No Jutsu","Bee Armor","Suiton No Jutsu","Kaiten","Ice Armor","Jyuuken","Hakke Kuushou","Katon Ryuuka","Rai No Jutsu","Katon Karyuu Endan","Sensatsu Suishou","Mist","Mirriors","Nikudan","Nikudan Hari","Bubun Baika","Kage Shibari","Kage Kubi Shibaru","Bone Sword","Bone Whip","Yanagi","Tsubaki","Karamatsu","Teshi Sendan","Tessenka","Sawarabi","Konchuu","Explode Bug","Tame","Tsuuga","Gatsuuga","Soutourou","Konoha Renpuu","Konoha Senpuu","Omote Renge","Ura Renge","Konoha Genuriki Senpuu","Suna Shuirken","Suna Shushin","Sand Sphere","Sand Armor","Fire Armor","Sabaku Kyuu","Sabaku Sousou","Bee Sabaku Kyuu","Bee Sabaku Sousou","Shousen","Chakra No Mesu","Konchuu","Screw Nerves","Slice Tendons","Teleport","Fly","Bug Armor","Bug Kyuu","Bug Sousou","Bees","Explode Bee","Bee Wings","Counter","Blind","Sexy","Kage Shuriken","Kage Kunai","Tajuu Bunshin","Nisen Rendan","Cansel"))
					if("Focus")
						M.verbs += new /mob/Tenten/verb/Focus()
					if("Homing Shuriken")
						M.verbs += new /mob/Tenten/verb/HomingShuriken()
					if("Homing Kunai")
						M.verbs += new /mob/Tenten/verb/HomingKunai()
					if("Homing Windmill")
						M.verbs += new /mob/Tenten/verb/HomingWindmill()
					if("Kaiten")
						M.verbs += new /mob/hyuuga/verb/HakkeshouKaiten()
					if("Bee Sabaku Kyuu")
						M.verbs += new /mob/Kamizuri/verb/BeeSabakuKyuu()
					if("Bee Sabaku Sousou")
						M.verbs += new /mob/Kamizuri/verb/BeeSabakuSousou()
					if("Jyuuken")
						M.verbs += new /mob/hyuuga/verb/Jyuken()
					if("Hakke Kuushou")
						M.verbs += new /mob/hyuuga/verb/HakkeKuusho()
					if("Katon Ryuuka")
						M.verbs += new /mob/katon/verb/KatonRyuukanoJutsu()
					if("Suiton No Jutsu")
						M.verbs += new /mob/mist/verb/MistArmor()
					if("Ice Armor")
						M.verbs += new /mob/ice/verb/IceArmor()
					if("Rai No Jutsu")
						M.verbs += new /mob/rai/verb/RaiArmor()
					if("Zan No Jutsu")
						M.verbs += new /mob/sound/verb/ZanArmor()
					if("Katon Karyuu Endan")
						M.verbs += new /mob/katon/verb/KatonKaryuuEndan()
					if("Sensatsu Suishou")
						M.verbs += new /mob/haku/verb/SensatsuSuishou()
					if("Mist")
						M.verbs += new /mob/mist/verb/KirigakurenoJutsu()
					if("Mirriors")
						M.verbs += new /mob/haku/verb/MakyouHyoushou()
					if("Nikudan")
						M.verbs += new /mob/Akimichi/verb/NikudanSensha()
					if("Nikudan Hari")
						M.verbs += new /mob/Akimichi/verb/NikudanHariSensha()
					if("Bubun Baika")
						M.verbs += new /mob/Akimichi/verb/BabunBaikaNoJutsu()
					if("Kage Shibari")
						M.verbs += new /mob/nara/verb/kageshibari()
						M.verbs += new /mob/nara/verb/ExtendShadow()
						M.verbs += new /mob/nara/verb/RetractShadow()
					if("Kage Kubi Shibaru")
						M.verbs += new /mob/nara/verb/KageKubiShibaru()
					if("Bone Sword")
						M.verbs += new /mob/kaguyajutsu/verb/CreateBoneSword()
					if("Bone Whip")
						M.verbs += new /mob/kaguyajutsu/verb/CreateSpineWhip()
					if("Yanagi")
						M.verbs += new /mob/kaguyajutsu/verb/YanagiNoMai()
					if("Tsubaki")
						M.verbs += new /mob/kaguyajutsu/verb/TsubakiNoMai()
					if("Karamatsu")
						M.verbs += new /mob/kaguyajutsu/verb/KaramatsuNoMai()
					if("Teshi Sendan")
						M.verbs += new /mob/kaguyajutsu/verb/TeshiSendan()
					if("Tessenka")
						M.verbs += new /mob/kaguyajutsu/verb/TessenkaNoMai()
					if("Sawarabi")
						M.verbs += new /mob/kaguyajutsu/verb/Sawarabi()
					if("Konchuu")
						M.verbs += new /mob/aburame/verb/summonkonchuu()
						M.verbs += new /mob/aburame/verb/Placekonchuu()
						M.verbs += new /mob/aburame/verb/DestroyKonchuu()
					if("Explode Bug")
						M.verbs += new /mob/aburame/verb/ExplodeKonchuu()
					if("Tame")
						M.verbs += new /mob/inuzuka/verb/Tame()
					if("Tsuuga")
						M.verbs += new /mob/Inuzuka/verb/Gatsuuga()
					if("Gatsuuga")
						M.verbs += new /mob/Inuzuka/verb/Gatsuuga1()
					if("Soutourou")
						M.verbs += new /mob/Inuzuka/verb/Soutourou()
					if("Konoha Renpuu")
						M.verbs += new /mob/Lee/verb/KonohaReppu()
					if("Konoha Senpuu")
						M.verbs += new /mob/Lee/verb/KonohaSenpuu()
					if("Omote Renge")
						M.verbs += new /mob/Lee/verb/OmoteRenge()
					if("Ura Renge")
						M.verbs += new /mob/Lee/verb/UraRenge()
					if("Konoha Genuriki Senpuu")
						M.verbs += new /mob/Lee/verb/KonohaGenkurikiSenpuu()
					if("Suna Shuirken")
						M.verbs += new /mob/gaara/verb/SunaShuriken()
					if("Suna Shushin")
						M.verbs += new /mob/gaara/verb/SunaShushinNoJutsu()
					if("Sand Sphere")
						M.verbs += new /mob/gaara/verb/SandSphere()
					if("Sand Armor")
						M.verbs += new /mob/gaara/verb/SandArmor()
					if("Sabaku Kyuu")
						M.verbs += new /mob/gaara/verb/SabakuKyuu()
					if("Sabaku Sousou")
						M.verbs += new /mob/gaara/verb/SabakuSousou()
					if("Shousen")
						M.verbs += new /mob/medical/verb/Shousen_Jutsu()
					if("Chakra No Mesu")
						M.verbs += new /mob/medical/verb/ChakraNoMesu()
					if("Slice Tendons")
						M.verbs += new /mob/medical/verb/SliceTendons()
					if("Screw Nerves")
						M.verbs += new /mob/medical/verb/ScrewNerves()
					if("Fire Armor")
						M.verbs += new /mob/uchiha/verb/FireArmor()
					if("Hunter")
						M.verbs += new /mob/jutsu/verb/JourouSenbon()
					if("Missing")
						M.verbs+= new /mob/jutsu/verb/BakuretsuBunshin()
					if("Teleport")
						M.verbs += new /mob/nara/verb/kageteleport()
					if("Bee Armor")
						M.verbs += new /mob/Kamizuri/verb/BeeArmor()
					if("Bug Armor")
						M.verbs += new /mob/aburame/verb/BugArmor()
					if("Bug Kyuu")
						M.verbs += new /mob/aburame/verb/KonchuuKyuu()
					if("Bug Sousou")
						M.verbs += new /mob/aburame/verb/KonchuuSousou()
					if("Bees")
						M.verbs += new /mob/Kamizuri/verb/summonbees()
						M.verbs += new /mob/Kamizuri/verb/Placebee()
						M.verbs += new /mob/Kamizuri/verb/Destroybee()
					if("Explode Bee")
						M.verbs += new /mob/Kamizuri/verb/ExplodeBee()
					if("Blind")
						M.verbs += new /mob/nara/verb/kageblind()
					if("Sexy")
						M.verbs += new /mob/jutsu/verb/Sexy()
					if("Kage Shuriken")
						M.verbs += new /mob/shuriken/verb/kageshuriken()
					if("Kage Kunai")
						M.verbs += new /mob/kunai/verb/kagekunai()
					if("Bee Wings")
						M.verbs += new /mob/Beeflight/verb/Fly()
					if("Fly")
						M.verbs += new /mob/flight/verb/Fly()
					if("Tajuu Bunshin")
						M.verbs += new /obj/bunshins/TajuuKageBunshinNoJutsu/verb/TajuuKageBunshinNoJutsu()
					if("Nisen Rendan")
						M.verbs += new /mob/jutsu/verb/NisenRendan()
					if("Cancel")
						return

				usr<<"THEY PICKED THERE JUTSU."
				M<<"You have been promoted to the rank of Sannin by the kage!"
				world<<"[M] is now a Sannin"
				M.rank = "Sannin"
				M.cap = SDcap
				M.verbs -= new /mob/Enforcer/verb/Jail()
				M.verbs -= new /mob/Enforcer/verb/UnJail()
				M.squads=1
				M.squad="[src.squad]"
				usr.recruits+=1
				var/obj/ANBUattacksuit/S = new/obj/ANBUattacksuit
				S.loc = M
				if(src.Village=="Leaf")
					src.ChakraC=100
					var/obj/Ranbu/R = new/obj/Ranbu
					R.loc=usr
				if(src.Village =="Sand")
					src.ChakraC=100
					var/obj/Sanbu/R = new/obj/Sanbu
					R.loc = src
				if(src.Village =="Sound")
					src.ChakraC=100
					var/obj/Danbu/R = new/obj/Danbu
					R.loc = src
				if(src.Village =="Grass")
					src.ChakraC=100
					var/obj/Ganbu/R = new/obj/Ganbu
					R.loc = src
				if(src.Village =="Rain")
					src.ChakraC=100
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = src
				if(src.Village =="Cloud")
					src.ChakraC=100
					var/obj/Yanbu/R = new/obj/Yanbu
					R.loc = src
				if(src.Village =="Mist")
					src.ChakraC=100
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = src
				if(src.Village =="Rock")
					src.ChakraC=100
					var/obj/Eanbu/R = new/obj/Eanbu
					R.loc = src
				if(src.Village =="Snow")
					src.ChakraC=100
					var/obj/Panbu/R = new/obj/Panbu
					R.loc = src
				if(src.Village =="Waterfall")
					src.ChakraC=100
					var/obj/Banbu/R = new/obj/Banbu
					R.loc = src
					return

			else
				usr<<"They are not from your village or they are not strong enough for that rank."

		GMOOC(msg as text)
			set category = "Staff"
			set name = "GM OOC"
			for(var/mob/M in world)
				if(usr.GM)
					M << "<font color=yellow><font size=2>(GM OOC)(([usr.Rank2])[usr]: [msg] )"

mob/Sage
	verb
		Reward(mob/M in world)
			set category="Sage"
			if(usr.Yen>=100000)
				usr<<"They already have as much Yen as they can carry."
				return
			else
				M.Yen += 10000
				M<<"You receive 10k reward from [src]"
				src<<"You give [M] 10k reward"


		Jail(mob/M in world)
			set popup_menu = 0
			set category = "Enforcer"
			set desc="To jail a unrulely character"
			if(istype(M,/mob/npc))
				usr<<"You cant jail NPCs"
				return
			usr << "You have Jailed [M]"
			M << "You have been jailed by [usr]"
			M.loc = locate(19,94,29)
			M.OOC = 0
			M.jailed=1
			M.SaveK()


		UnJail(mob/M in world)
			set category = "Enforcer"
			set name = "Unjail"
			set desc="To jail a unrulely character"
			if(istype(M,/mob/npc))
				usr<<"You cant jail NPCs"
				return
			M.loc= locate(48,47,1)
			usr << "You have Unjailed [M]"
			M << "You have been Unjailed by [usr]"
			M.OOC = 1
			M.jailed=0
			M.SaveK()


		OverlaysFix(mob/M in world)
			set category="Staff"
			M.overlays=null
			if(usr.Village == "Leaf")
				usr.overlays += /obj/LeafIndicator
			if(usr.Village == "Sand")
				usr.overlays += /obj/SandIndicator
			if(usr.Village == "Sound")
				usr.overlays += /obj/SoundIndicator
			if(usr.Village == "Mist")
				usr.overlays += /obj/MistIndicator
			if(usr.Village == "Rain")
				usr.overlays += /obj/RainIndicator
			if(usr.Village == "Waterfall")
				usr.overlays += /obj/WaterfallIndicator
			if(usr.Village == "Cloud")
				usr.overlays += /obj/CloudIndicator
			if(usr.Village == "Grass")
				usr.overlays += /obj/GrassIndicator
			if(usr.Village == "Snow")
				usr.overlays += /obj/SnowIndicator
			if(usr.Village == "Star")
				usr.overlays += /obj/StarIndicator
			if(usr.Village == "Dark")
				usr.overlays += /obj/DarkIndicator
			if(usr.Village == "Sun")
				usr.overlays += /obj/SunIndicator
			if(usr.Village == "Moon")
				usr.overlays += /obj/SunIndicator
			if(usr.Village == "Akatsuki")
				usr.overlays += /obj/AkatsukiIndicator
			if(usr.Village == "SO")
				usr.overlays += /obj/SOIndicator
			if(usr.Village == "Missing")
				usr.overlays += /obj/MissingIndicator
			M.underlays=null
			M<<"Use the Fix Me option and Don't let anyone catch you like this again"
			M.SaveK()

		FixIcon(mob/M in world)
			set category="Staff"
			M.icon='Base white.dmi'
			M<<"Use the Fix Me option and Don't let anyone catch you like this again"
			M.SaveK()



var
	warring=0
mob/var/inthewar=0
mob
	verb
		EscapeWar()
			if(usr.inthewar&&war==1)
				usr.loc=locate(6,58,20)
				usr.inthewar=0
				(usr) << sound(null)

obj
	KyuubiAuraT
		icon = 'Kyuubi Aura Top.dmi'
		pixel_y=32
obj
	CKyuubi4Tails
		icon = 'Kyuubi 4 Tails.dmi'
		icon_state = "C"
	TKyuubi4Tails
		icon = 'Kyuubi 4 Tails.dmi'
		icon_state = "T"
		pixel_y=32
	BLKyuubi4Tails
		icon = 'Kyuubi 4 Tails.dmi'
		icon_state = "BL"
		pixel_x=-32
	BRKyuubi4Tails
		icon = 'Kyuubi 4 Tails.dmi'
		icon_state = "BR"
		pixel_x=32
	TLKyuubi4Tails
		icon = 'Kyuubi 4 Tails.dmi'
		icon_state = "TL"
		pixel_y=32
		pixel_x=-32
	TRKyuubi4Tails
		icon = 'Kyuubi 4 Tails.dmi'
		icon_state = "TR"
		pixel_y=32
		pixel_x=32

mob/var/tmp/inkyuubi=0
mob/var
	kyuu2=0
	kyuu3=0
	InK3=0
	KASS=0
mob/proc/Kyuubi()
	if(src.kyuu3>=1)
		src.InK3=1
		src.overlays+='sharingan.dmi'
		src.overlays+='kyuubi.dmi'
		src.overlays+='Kyuubi Aura.dmi'
		src.overlays+=/obj/KyuubiAuraT
		src.overlays+=/obj/CKyuubi4Tails
		src.overlays+=/obj/TKyuubi4Tails
		src.overlays+=/obj/BLKyuubi4Tails
		src.overlays+=/obj/BRKyuubi4Tails
		src.overlays+=/obj/TLKyuubi4Tails
		src.overlays+=/obj/TRKyuubi4Tails
		src.health=src.maxhealth*2
		src.chakra=src.Mchakra*3
		src.tai = usr.Mtai*15
		src.gen = usr.Mgen*10
		src.nin = usr.Mnin*10
		src.verbs += typesof(/mob/Kyuubi3/verb/)
		src.inkyuubi=1
		src.KASS = 0
		sleep(600)
		src.verbs -= typesof(/mob/Kyuubi3/verb/)
		if(src&&src.inkyuubi)
			src<<"Your power rush comes to an end"
			src.overlays-='kyuubi.dmi'
			src.overlays-='kyuubi.dmi'
			src.overlays-='kyuubi.dmi'
			src.overlays-='sharingan.dmi'
			src.overlays-='sharingan.dmi'
			src.overlays-='sharingan.dmi'
			src.overlays-='Kyuubi Aura.dmi'
			src.overlays-=/obj/KyuubiAuraT
			src.overlays-=/obj/CKyuubi4Tails
			src.overlays-=/obj/TKyuubi4Tails
			src.overlays-=/obj/BLKyuubi4Tails
			src.overlays-=/obj/BRKyuubi4Tails
			src.overlays-=/obj/TLKyuubi4Tails
			src.overlays-=/obj/TRKyuubi4Tails
			src.overlays-='Kyuubi Aura.dmi'
			src.overlays-=/obj/KyuubiAuraT
			src.overlays-=/obj/CKyuubi4Tails
			src.overlays-=/obj/TKyuubi4Tails
			src.overlays-=/obj/BLKyuubi4Tails
			src.overlays-=/obj/BRKyuubi4Tails
			src.overlays-=/obj/TLKyuubi4Tails
			src.overlays-=/obj/TRKyuubi4Tails
			src.overlays-='Kyuubi Aura.dmi'
			src.overlays-=/obj/KyuubiAuraT
			src.overlays-=/obj/CKyuubi4Tails
			src.overlays-=/obj/TKyuubi4Tails
			src.overlays-=/obj/BLKyuubi4Tails
			src.overlays-=/obj/BRKyuubi4Tails
			src.overlays-=/obj/TLKyuubi4Tails
			src.overlays-=/obj/TRKyuubi4Tails
			src.nin=src.Mnin
			src.tai=src.Mtai
			src.gen=src.Mgen
			if(src.chakra>=src.Mchakra)
				src.chakra=src.Mchakra
				return
			src.Frozen = 0
			src.firing = 0
			src.InKASS = 0
			src.KAS_ONOFF = 0
			src.overlays-='Kyuubi Aura Shield.dmi'
			src.Kaiten =0
		else
			return
	if(src.kyuu2>=1)
		src.overlays+='sharingan.dmi'
		src.overlays+='kyuubi.dmi'
		src.health=src.maxhealth/2
		src.chakra=src.Mchakra*2
		src.tai = usr.Mtai*5
		src.gen = usr.Mgen*5
		src.nin = usr.Mnin*5
		src.inkyuubi=1
		sleep(600)
		if(src&&src.inkyuubi)
			src<<"Your power rush comes to an end"
			src.overlays-='kyuubi.dmi'
			src.overlays-='kyuubi.dmi'
			src.overlays-='kyuubi.dmi'
			src.overlays-='sharingan.dmi'
			src.overlays-='sharingan.dmi'
			src.overlays-='sharingan.dmi'
			src.nin=src.Mnin
			src.tai=src.Mtai
			src.gen=src.Mgen
			if(src.chakra>=src.Mchakra)
				src.chakra=src.Mchakra
				return
		else
			return

	else
		src.overlays+='sharingan.dmi'
		src.overlays+='kyuubi.dmi'
		src.health=src.maxhealth/2
		src.chakra=src.Mchakra*1.3
		src.tai = usr.Mtai*2
		src.gen = usr.Mgen*2
		src.nin = usr.Mnin*2
		src.inkyuubi=1
		sleep(600)
		if(src&&src.inkyuubi)
			src<<"Your power rush comes to an end"
			src.overlays-='kyuubi.dmi'
			src.overlays-='kyuubi.dmi'
			src.overlays-='kyuubi.dmi'
			src.overlays-='sharingan.dmi'
			src.overlays-='sharingan.dmi'
			src.overlays-='sharingan.dmi'
			src.nin=src.Mnin
			src.tai=src.Mtai
			src.gen=src.Mgen
			if(src.chakra>=src.Mchakra)
				src.chakra=src.Mchakra
				return
		else
			return
obj
	CCurseSeal3T
		icon = 'BaseT Wings.dmi'
		icon_state = "C"
	TCurseSeal3T
		icon = 'BaseT Wings.dmi'
		icon_state = "T"
		pixel_y=32
	BLCurseSeal3T
		icon = 'BaseT Wings.dmi'
		icon_state = "BL"
		pixel_x=-32
	BRCurseSeal3T
		icon = 'BaseT Wings.dmi'
		icon_state = "BR"
		pixel_x=32
	TLCurseSeal3T
		icon = 'BaseT Wings.dmi'
		icon_state = "TL"
		pixel_y=32
		pixel_x=-32
	TRCurseSeal3T
		icon = 'BaseT Wings.dmi'
		icon_state = "TR"
		pixel_y=32
		pixel_x=32
obj
	CCurseSeal3White
		icon = 'Base White Wings.dmi'
		icon_state = "C"
	TCurseSeal3White
		icon = 'Base White Wings.dmi'
		icon_state = "T"
		pixel_y=32
	BLCurseSeal3White
		icon = 'Base White Wings.dmi'
		icon_state = "BL"
		pixel_x=-32
	BRCurseSeal3White
		icon = 'Base White Wings.dmi'
		icon_state = "BR"
		pixel_x=32
	TLCurseSeal3White
		icon = 'Base White Wings.dmi'
		icon_state = "TL"
		pixel_y=32
		pixel_x=-32
	TRCurseSeal3White
		icon = 'Base White Wings.dmi'
		icon_state = "TR"
		pixel_y=32
		pixel_x=32
obj
	CCurseSeal3Black
		icon = 'Base Black Wings.dmi'
		icon_state = "C"
	TCurseSeal3Black
		icon = 'Base Black Wings.dmi'
		icon_state = "T"
		pixel_y=32
	BLCurseSeal3Black
		icon = 'Base Black Wings.dmi'
		icon_state = "BL"
		pixel_x=-32
	BRCurseSeal3Black
		icon = 'Base Black Wings.dmi'
		icon_state = "BR"
		pixel_x=32
	TLCurseSeal3Black
		icon = 'Base Black Wings.dmi'
		icon_state = "TL"
		pixel_y=32
		pixel_x=-32
	TRCurseSeal3Black
		icon = 'Base Black Wings.dmi'
		icon_state = "TR"
		pixel_y=32
		pixel_x=32
obj
	CCurseSeal3Blue
		icon = 'Base Blue Wings.dmi'
		icon_state = "C"
	TCurseSeal3Blue
		icon = 'Base Blue Wings.dmi'
		icon_state = "T"
		pixel_y=32
	BLCurseSeal3Blue
		icon = 'Base Blue Wings.dmi'
		icon_state = "BL"
		pixel_x=-32
	BRCurseSeal3Blue
		icon = 'Base Blue Wings.dmi'
		icon_state = "BR"
		pixel_x=32
	TLCurseSeal3Blue
		icon = 'Base Blue Wings.dmi'
		icon_state = "TL"
		pixel_y=32
		pixel_x=-32
	TRCurseSeal3Blue
		icon = 'Base Blue Wings.dmi'
		icon_state = "TR"
		pixel_y=32
		pixel_x=32
obj
	CCurseSeal3Red
		icon = 'Base Red Wings.dmi'
		icon_state = "C"
	TCurseSeal3Red
		icon = 'Base Red Wings.dmi'
		icon_state = "T"
		pixel_y=32
	BLCurseSeal3Red
		icon = 'Base Red Wings.dmi'
		icon_state = "BL"
		pixel_x=-32
	BRCurseSeal3Red
		icon = 'Base Red Wings.dmi'
		icon_state = "BR"
		pixel_x=32
	TLCurseSeal3Red
		icon = 'Base Red Wings.dmi'
		icon_state = "TL"
		pixel_y=32
		pixel_x=-32
	TRCurseSeal3Red
		icon = 'Base Red Wings.dmi'
		icon_state = "TR"
		pixel_y=32
		pixel_x=32
obj
	CCurseSeal3Vamp
		icon = 'Base Vamp Wings.dmi'
		icon_state = "C"
	TCurseSeal3Vamp
		icon = 'Base Vamp Wings.dmi'
		icon_state = "T"
		pixel_y=32
	BLCurseSeal3Vamp
		icon = 'Base Vamp Wings.dmi'
		icon_state = "BL"
		pixel_x=-32
	BRCurseSeal3Vamp
		icon = 'Base Vamp Wings.dmi'
		icon_state = "BR"
		pixel_x=32
	TLCurseSeal3Vamp
		icon = 'Base Vamp Wings.dmi'
		icon_state = "TL"
		pixel_y=32
		pixel_x=-32
	TRCurseSeal3Vamp
		icon = 'Base Vamp Wings.dmi'
		icon_state = "TR"
		pixel_y=32
		pixel_x=32
obj
	CCurseSeal3Yellow
		icon = 'Base Yellow Wings.dmi'
		icon_state = "C"
	TCurseSeal3Yellow
		icon = 'Base Yellow Wings.dmi'
		icon_state = "T"
		pixel_y=32
	BLCurseSeal3Yellow
		icon = 'Base Yellow Wings.dmi'
		icon_state = "BL"
		pixel_x=-32
	BRCurseSeal3Yellow
		icon = 'Base Yellow Wings.dmi'
		icon_state = "BR"
		pixel_x=32
	TLCurseSeal3Yellow
		icon = 'Base Yellow Wings.dmi'
		icon_state = "TL"
		pixel_y=32
		pixel_x=-32
	TRCurseSeal3Yellow
		icon = 'Base Yellow Wings.dmi'
		icon_state = "TR"
		pixel_y=32
		pixel_x=32

mob/var
	CS2=0
	CS3=0
	InCS3=0
	CSWS=0
mob/proc/Cursed_Seal()
	if(src.CS3>=1)
		src.InCS3=1
		src.overlays+='cs.dmi'
		src.overlays+='cs2.dmi'
		src.overlays+='cs3 Eyes.dmi'
		var/haircs3over = 'cs3 Hair.dmi'
		haircs3over += rgb(rhair,ghair,bhair)
		if(usr.icon=='BaseT.dmi'||usr.icon=='FemaleT.dmi')
			src.overlays+=/obj/CCurseSeal3T
			src.overlays+=/obj/TCurseSeal3T
			src.overlays+=/obj/BLCurseSeal3T
			src.overlays+=/obj/BRCurseSeal3T
			src.overlays+=/obj/TLCurseSeal3T
			src.overlays+=/obj/TRCurseSeal3T
		if(usr.icon=='Base white.dmi'||usr.icon=='Female white.dmi')
			src.overlays+=/obj/CCurseSeal3White
			src.overlays+=/obj/TCurseSeal3White
			src.overlays+=/obj/BLCurseSeal3White
			src.overlays+=/obj/BRCurseSeal3White
			src.overlays+=/obj/TLCurseSeal3White
			src.overlays+=/obj/TRCurseSeal3White
		if(usr.icon=='BaseBlack.dmi'||usr.icon=='FemaleBlack.dmi')
			src.overlays+=/obj/CCurseSeal3Black
			src.overlays+=/obj/TCurseSeal3Black
			src.overlays+=/obj/BLCurseSeal3Black
			src.overlays+=/obj/BRCurseSeal3Black
			src.overlays+=/obj/TLCurseSeal3Black
			src.overlays+=/obj/TRCurseSeal3Black
		if(usr.icon=='BaseBlue.dmi'||usr.icon=='FemaleBlue.dmi')
			src.overlays+=/obj/CCurseSeal3Blue
			src.overlays+=/obj/TCurseSeal3Blue
			src.overlays+=/obj/BLCurseSeal3Blue
			src.overlays+=/obj/BRCurseSeal3Blue
			src.overlays+=/obj/TLCurseSeal3Blue
			src.overlays+=/obj/TRCurseSeal3Blue
		if(usr.icon=='BaseRed.dmi'||usr.icon=='FemaleRed.dmi')
			src.overlays+=/obj/CCurseSeal3Red
			src.overlays+=/obj/TCurseSeal3Red
			src.overlays+=/obj/BLCurseSeal3Red
			src.overlays+=/obj/BRCurseSeal3Red
			src.overlays+=/obj/TLCurseSeal3Red
			src.overlays+=/obj/TRCurseSeal3Red
		if(usr.icon=='BaseVamp.dmi'||usr.icon=='FemaleVamp.dmi')
			src.overlays+=/obj/CCurseSeal3Vamp
			src.overlays+=/obj/TCurseSeal3Vamp
			src.overlays+=/obj/BLCurseSeal3Vamp
			src.overlays+=/obj/BRCurseSeal3Vamp
			src.overlays+=/obj/TLCurseSeal3Vamp
			src.overlays+=/obj/TRCurseSeal3Vamp
		if(usr.icon=='BaseYellow.dmi'||usr.icon=='FemaleYellow.dmi')
			src.overlays+=/obj/CCurseSeal3Yellow
			src.overlays+=/obj/TCurseSeal3Yellow
			src.overlays+=/obj/BLCurseSeal3Yellow
			src.overlays+=/obj/BRCurseSeal3Yellow
			src.overlays+=/obj/TLCurseSeal3Yellow
			src.overlays+=/obj/TRCurseSeal3Yellow
		src.overlays+=haircs3over
		src.health=src.maxhealth*2
		src.chakra=src.Mchakra*3
		src.tai = usr.Mtai*14
		src.gen = usr.Mgen*10
		src.nin = usr.Mnin*10
		src.verbs += typesof(/mob/Curse_Seal3/verb/)
		src.incs=1
		src.CSWS = 0
		sleep(600)
		src.verbs -= typesof(/mob/Curse_Seal3/verb/)
		if(src&&src.incs)
			src<<"Your power rush comes to an end"
			src.overlays-='cs.dmi'
			src.overlays-='cs.dmi'
			src.overlays-='cs.dmi'
			src.overlays-='cs2.dmi'
			src.overlays-='cs2.dmi'
			src.overlays-='cs2.dmi'
			src.overlays-='cs3 Eyes.dmi'
			src.overlays-='cs3 Eyes.dmi'
			src.overlays-='cs3 Eyes.dmi'
			src.overlays-=/obj/CCurseSeal3T
			src.overlays-=/obj/TCurseSeal3T
			src.overlays-=/obj/BLCurseSeal3T
			src.overlays-=/obj/BRCurseSeal3T
			src.overlays-=/obj/TLCurseSeal3T
			src.overlays-=/obj/TRCurseSeal3T
			src.overlays-=/obj/CCurseSeal3White
			src.overlays-=/obj/TCurseSeal3White
			src.overlays-=/obj/BLCurseSeal3White
			src.overlays-=/obj/BRCurseSeal3White
			src.overlays-=/obj/TLCurseSeal3White
			src.overlays-=/obj/TRCurseSeal3White
			src.overlays-=/obj/CCurseSeal3Black
			src.overlays-=/obj/TCurseSeal3Black
			src.overlays-=/obj/BLCurseSeal3Black
			src.overlays-=/obj/BRCurseSeal3Black
			src.overlays-=/obj/TLCurseSeal3Black
			src.overlays-=/obj/TRCurseSeal3Black
			src.overlays-=/obj/CCurseSeal3Blue
			src.overlays-=/obj/TCurseSeal3Blue
			src.overlays-=/obj/BLCurseSeal3Blue
			src.overlays-=/obj/BRCurseSeal3Blue
			src.overlays-=/obj/TLCurseSeal3Blue
			src.overlays-=/obj/TRCurseSeal3Blue
			src.overlays-=/obj/CCurseSeal3Red
			src.overlays-=/obj/TCurseSeal3Red
			src.overlays-=/obj/BLCurseSeal3Red
			src.overlays-=/obj/BRCurseSeal3Red
			src.overlays-=/obj/TLCurseSeal3Red
			src.overlays-=/obj/TRCurseSeal3Red
			src.overlays-=/obj/CCurseSeal3Vamp
			src.overlays-=/obj/TCurseSeal3Vamp
			src.overlays-=/obj/BLCurseSeal3Vamp
			src.overlays-=/obj/BRCurseSeal3Vamp
			src.overlays-=/obj/TLCurseSeal3Vamp
			src.overlays-=/obj/TRCurseSeal3Vamp
			src.overlays-=/obj/CCurseSeal3Yellow
			src.overlays-=/obj/TCurseSeal3Yellow
			src.overlays-=/obj/BLCurseSeal3Yellow
			src.overlays-=/obj/BRCurseSeal3Yellow
			src.overlays-=/obj/TLCurseSeal3Yellow
			src.overlays-=/obj/TRCurseSeal3Yellow
			src.overlays-=haircs3over
			src.nin=src.Mnin
			src.tai=src.Mtai
			src.gen=src.Mgen
			if(src.chakra>=src.Mchakra)
				src.chakra=src.Mchakra
				return
			src.Frozen = 0
			src.firing = 0
			src.InCSWS = 0
			src.CSWS_ONOFF = 0
			if(src.icon=='BaseT.dmi'||src.icon=='FemaleT.dmi')
				src.overlays -= 'BaseT Wing Shield.dmi'
			if(src.icon=='Base white.dmi'||src.icon=='Female white.dmi')
				src.overlays -= 'Base white Wing Shield.dmi'
			if(src.icon=='BaseBlack.dmi'||src.icon=='FemaleBlack.dmi')
				src.overlays -= 'BaseBlack Wing Shield.dmi'
			if(src.icon=='BaseBlue.dmi'||src.icon=='FemaleBlue.dmi')
				src.overlays -= 'BaseBlue Wing Shield.dmi'
			if(src.icon=='BaseRed.dmi'||src.icon=='FemaleRed.dmi')
				src.overlays -= 'BaseRed Wing Shield.dmi'
			if(src.icon=='BaseVamp.dmi'||src.icon=='FemaleVamp.dmi')
				src.overlays -= 'BaseVamp Wing Shield.dmi'
			if(src.icon=='BaseYellow.dmi'||src.icon=='FemaleYellow.dmi')
				src.overlays -= 'BaseYellow Wing Shield.dmi'
			src.Kaiten =0
		else
			return
	if(src.CS2>=1)
		src.overlays+='cs.dmi'
		src.overlays+='cs2.dmi'
		src.health=src.maxhealth/2
		src.chakra=src.Mchakra*1.6
		src.tai = usr.Mtai*4.5
		src.gen = usr.Mgen*4.5
		src.nin = usr.Mnin*4.5
		src.incs=1
		sleep(600)
		if(src&&src.incs)
			src<<"Your power rush comes to an end"
			src.overlays-='cs.dmi'
			src.overlays-='cs.dmi'
			src.overlays-='cs.dmi'
			src.overlays-='cs2.dmi'
			src.overlays-='cs2.dmi'
			src.overlays-='cs2.dmi'
			src.nin=src.Mnin
			src.tai=src.Mtai
			src.gen=src.Mgen
			if(src.chakra>=src.Mchakra)
				src.chakra=src.Mchakra
				return
		else
			return

	else
		src.overlays+='cs.dmi'
		src.health=src.maxhealth/2
		src.chakra=src.Mchakra*1.3
		src.tai = usr.Mtai*2
		src.gen = usr.Mgen*2
		src.nin = usr.Mnin*2
		src.incs=1
		src.InCS3=0
		src.CSWS=0
		sleep(600)
		if(src&&src.incs)
			src<<"Your power rush comes to an end"
			src.overlays-='cs.dmi'
			src.overlays-='cs.dmi'
			src.overlays-='cs.dmi'
			src.nin=src.Mnin
			src.tai=src.Mtai
			src.gen=src.Mgen
			if(src.chakra>=src.Mchakra)
				src.chakra=src.Mchakra
				return
		else
			return


mob/var/tmp/inkaku=0
mob/var
	kaku2=0
	kaku3=0
mob/proc/Kaku()
	if(src.kaku3>=1)
		src.overlays+='kakuA.dmi'
		src.overlays+='kaku3.dmi'
		src.health=src.maxhealth*2
		src.chakra=src.Mchakra*3
		src.tai = usr.Mtai*12
		src.gen = usr.Mgen*12
		src.nin = usr.Mnin*12
		src.inkaku=1
		sleep(600)
		if(src&&src.inkaku)
			src<<"Your power rush comes to an end"
			src.overlays-='kaku3.dmi'
			src.overlays-='kaku3.dmi'
			src.overlays-='kaku3.dmi'
			src.overlays-='kakuA.dmi'
			src.overlays-='kakuA.dmi'
			src.overlays-='kakuA.dmi'
			src.nin=src.Mnin
			src.tai=src.Mtai
			src.gen=src.Mgen
			if(src.chakra>=src.Mchakra)
				src.chakra=src.Mchakra
				return
		else
			return
	if(src.kaku2>=1)
		src.overlays+='kaku2.dmi'
		src.overlays+='kakuA.dmi'
		src.health=src.maxhealth/2
		src.chakra=src.Mchakra*2
		src.tai = usr.Mtai*5
		src.gen = usr.Mgen*5
		src.nin = usr.Mnin*5
		src.inkaku=1
		sleep(600)
		if(src&&src.inkaku)
			src<<"Your power rush comes to an end"
			src.overlays-='kaku2.dmi'
			src.overlays-='kaku2.dmi'
			src.overlays-='kaku2.dmi'
			src.overlays-='kakuA.dmi'
			src.overlays-='kakuA.dmi'
			src.overlays-='kakuA.dmi'
			src.nin=src.Mnin
			src.tai=src.Mtai
			src.gen=src.Mgen
			if(src.chakra>=src.Mchakra)
				src.chakra=src.Mchakra
				return
		else
			return

	else
		src.overlays+='kaku.dmi'
		src.overlays-='kakuA.dmi'
		src.health=src.maxhealth/2
		src.chakra=src.Mchakra*1.3
		src.tai = usr.Mtai*2
		src.gen = usr.Mgen*2
		src.nin = usr.Mnin*2
		src.inkaku=1
		sleep(600)
		if(src&&src.inkaku)
			src<<"Your power rush comes to an end"
			src.overlays-='kaku.dmi'
			src.overlays-='kaku.dmi'
			src.overlays-='kaku.dmi'
			src.overlays-='kakuA.dmi'
			src.overlays-='kakuA.dmi'
			src.overlays-='kakuA.dmi'
			src.nin=src.Mnin
			src.tai=src.Mtai
			src.gen=src.Mgen
			if(src.chakra>=src.Mchakra)
				src.chakra=src.Mchakra
				return
		else
			return


//------------------------------------------------//
var/list/Bans = list()
var/list/IPBans = list()
var/tmp/list/boots = list()

proc
	BanSave()
		if(length(Bans)||length(IPBans))
			var/savefile/F = new("Bans.sav")
			F["Bans"] << Bans
			F["IPBans"] << IPBans
proc
	BanLoad()
		if(fexists("Bans.sav"))
			var/savefile/F = new("Bans.sav")
			F["Bans"] >> Bans
			F["IPBans"] >> IPBans
client/New()
	..()
	if(Bans.Find(key))
		src.verbs-=src.verbs
		src<<"<font color = red><big>You're banned from [world.name].</font>"
		spawn() del(src)
	if(IPBans.Find(address))
		src.verbs-=src.verbs
		src<<"<font color = red><big>You're banned from [world.name].</font>"
		spawn() del(src)
world
	New()
		..()
		BanLoad()
world
	Del()
		..()
		BanSave()
proc/Boottime(T,K)
	set background = 1
	sleep(T)
	boots.Remove(K)






mob/Owner
	verb
		Start_Tourny()
			set category = "GM"
			set name = "Start Tournament"
			if(tournament == 1)
				usr<<"<font color=white><b><u>There is already a tournament being held!</font></b></u>"
				return
			else
				var/ID=input("You want to start a tournament? What is your prize going to be?")as text
				if(ID == "")
					return
				else
					world << "<center><font size=3><font color = Silver><b><center>[usr] has started a tournament, the prize is [ID]!<br><font size = 1>To join please go to tournament tab and select Enter Tournament."
					tournament = 1
					for(var/mob/M in world)
						M.verbs += new/mob/Tournament/verb/Enter_Tournament()
						M.verbs += new/mob/Tournament/verb/Leave_Tournament()
		Stop_Tourny_Entance()
			set category = "GM"
			set name = "Stop Tournament Entry"
			if(tournament == 1)
				world << "<center><font size=3><font color = Silver><b><center>The tournament entry has now ended."
				world << "<font size=1><font color = red><b>The following people are in the tournament"
				for(var/mob/M in world)
				 if(M.tourny)
				  world << "[M]"
				for(var/mob/M in world)
					M.verbs -= new/mob/Tournament/verb/Enter_Tournament()
					M.verbs -= new/mob/Tournament/verb/Leave_Tournament()
			else
				usr<<"<font color=white><b><u>There is no tournament being held!</font></b></u>"
				return
		End_Tourny()
			set category = "GM"
			set name = "End Tournament"
			if(tournament == 1)
				var/ID=input("You are now ending the tournament, who won?")as text
				if(ID == "")
					return
				else
					world << "<center><font size=3><font color = Silver><b><center>[usr] has ended the tournament, the winner is [ID] and they will recieve their prize shortly."
					tournament = 0
					for(var/mob/M in world)
						M.verbs -= new/mob/Tournament/verb/Enter_Tournament()
						M.verbs -= new/mob/Tournament/verb/Leave_Tournament()
			else
				usr<<"<font color=white><b><u>There is no tournament to end!</font></b></u>"
				return
		Tourny_Announce()
			set category = "GM"
			set name = "Tournament Announce"
			if(tournament == 1)
				var/ID=input("What do you wish to announce to the people in the tournament?")as text
				if(ID == "")
					return
				else
					for(var/mob/M in world)
						if(M.tourny == 1)
							M << "<center><font size=2><font color = Silver><b><center>[usr] would like to tournament announce!<center><br>[ID]"

			else
				usr<<"<font color=white><b><u>There is no tournament to announce to</font></b></u>"
				return

mob/MasterAdmin
	verb
		Listen()
			if(usr.Listen==0)
				usr<<"You listen in on the peons!"
				usr.Listen=1
			else
				usr<<"You stop listening to the idiots(darion cant stop listening lol!"
				usr.Listen=0
		ListenWhisper()
			if(usr.ListenW==0)
				usr<<"You listen to private conversations"
				usr.ListenW=1
			else
				usr<<"You stop listening"
				usr.ListenW=0
		ListenVS()
			if(usr.ListenVS==0)
				usr<<"you listen to village talk"
				usr.ListenVS=1
			else
				usr<<"You stop listenin to Village talk"
				usr.ListenVS=0
		Delete(M as mob|obj|turf in view(src))
			set name = "Delete"
			set category = "Staff"
			del(M)
		MakeChuunin(mob/M in world)
			set category = "Staff"
			world<<"<B><font color = green>[M] is now a Chuunin"
			M.rank = "Chuunin"
			M.cap = Ccap
			M.verbs -= new /mob/Enforcer/verb/Jail()
			M.verbs -= new /mob/Enforcer/verb/UnJail()
			if(M.Village =="Snow")
				var/obj/Snowvest/B = new/obj/Snowvest
				B.loc = M
			if(M.Village =="Leaf")
				var/obj/ChuuninVest/B = new/obj/ChuuninVest
				B.loc = M
			if(M.Village =="Rain")
				var/obj/RChuuninVest/B = new/obj/RChuuninVest
				B.loc = M
			if(M.Village =="Sand")
				var/obj/SChuuninVest/B = new/obj/SChuuninVest
				B.loc = M
			if(M.Village =="Rock")
				var/obj/EChuuninVest/B = new/obj/EChuuninVest
				B.loc = M
			if(M.Village =="Mist")
				var/obj/MChuuninVest/B = new/obj/MChuuninVest
				B.loc = M
			if(M.Village =="Cloud")
				var/obj/LChuuninVest/B = new/obj/LChuuninVest
				B.loc = M
			if(M.Village == "Grass")
				var/obj/GChuuninVest/B = new/obj/GChuuninVest
				B.loc = M
			if(M.Village == "Sound")
				var/obj/SoundChuuninVest/B = new/obj/SoundChuuninVest
				B.loc = M
			if(M.Village =="Waterfall")
				var/obj/WChuuninVest/B = new/obj/WChuuninVest
				B.loc = M
			if(M.Village =="Dark")
				var/obj/DarkChuuninVest/B = new/obj/DarkChuuninVest
				B.loc = M
			if(M.Village =="Moon")
				var/obj/MoonChuuninVest/B = new/obj/MoonChuuninVest
				B.loc = M
		Create()
			set name = "Create"
			set category = "Staff"
			var/varItem
			var/varType = input("What do you want to create?","Create") in list("Object","Mob","Turf","Cancel")
			if(varType == "Cancel")
				return
			if(varType == "Object")
				varItem = input("What do you want to make?","Create obj") in typesof(/obj) + list("Cancel")
			if(varType == "Mob")
				varItem = input("What do you want to make?","Create mob") in typesof(/mob) + list("Cancel")
			if(varType == "Turf")
				varItem = input("What do you want to make?","Create turf") in typesof(/turf) + list("Cancel")
			if(varItem == "Cancel")
				return
			new varItem(locate(src.x,src.y,src.z))


		GMOOC(msg as text)
			set category = "Staff"
			set name = "GM OOC"
			for(var/mob/M in world)
				if(usr.GM)
					M << "<font color=yellow><font size=2>(GM OOC)(([usr.Rank2])[usr]: [msg] )"
		IPBan(mob/M in world)
			set category = "Enforcer"
			set desc = "IP Ban Someone in the world."
			if(!M) return
			if(M==usr)
				usr<<"<font color = red>you cant ban yourself!</font>"
				return
			if(M.key=="Kenny34"||M.key=="Izanarchy")
				world << "[usr] tried to ban the owners"
				return
			if(M.client)
				IPBans:Add(M.client.address)//Adds the players key to the ban list.
				world<<"<font color = red>[M] has been IPBanned by [usr].</font>"
				del(M)// after adding the mobs key to the ban list they are then deleted from the world.
			else
				usr<<"<font color = red>You can only ban non-npc's."



		SetServerDelay()
			set name = "Set Delay"
			set category = "Host"
			set desc = "Set the delay for processing Other"
			var/nDelay = input(usr, "What do you want to set the tick_lag to?[ascii2text(10)]Current tick_lag is [world.tick_lag]","Set World Delay","1") as null|num
			if (nDelay == null)
				nDelay = 1
			else if (nDelay == 0)
				nDelay = 1
			else if (nDelay > 100)
				nDelay = 10
			else if (nDelay < 10)
				nDelay = 1
			world.tick_lag = nDelay
			text2file("[time2text(world.realtime)]: server delay was edited by [usr]<BR>","GMlog.html")
			world << "<font color=red><i>World delay set to [(nDelay/10)] second(s)</i></strong>"

		ForceNewName(M as mob in world)
			set name = "Force New Name"
			set category = "Enforcer"
			usr<<"TAKEN OUT USE RENAME!"
		Rename(mob/M as mob in world, ID as text)
			set category="Staff"
			set desc="Change A Mob's ID"
			if(length(ID) <= 2)
				src<<"<font color = red> Their name must be longer then 2 characters!"
			else
				src<<"[M]'s name is now [ID]"
				M.name=ID
				M.SaveK()


		Boot()
			set name = "Boot"
			set category = "Enforcer"
			var/varPeople = list()              // make a new var for the player list
			for(var/mob/T in world) // for each player in the world..
				varPeople += T         // add it to that list
			var/M = input("Who would you like to boot?","Boot") in varPeople + list("Cancel")
			if(M == "Cancel")
				return
			if(src.client)
				if(M == src)
					src << "You can't boot yourself!"
					return
				if(M:Rank2 == "Admin" || M:Rank2 == "Head Admin"||M:Rank2=="Owner"||M:Rank2=="Co-Owner")
					src << "Can't boot staff!"
				else
					if(M != null)     // make sure they havn't signed off any time soon.
						var/R = input("Why are you booting [M:name]?","Boot") as text|null
						if(R == "" || R == null)
							world << "A magical foot appears up [M:name]'s rear and and boots it off the server by [usr]!"
						else
							world << "A magical foot appears up [M:name]'s rear and and boots it off the server by [usr]"
						del(M)

		Reboot()
			set name = "Reboot"
			set category = "Host"
			world << "<font size=2>World Rebooting in 30 seconds. Save!</font>"
			sleep(300)
			world << "<font size=2>Reboot in 5</font>"
			sleep(10)
			world << "<font size=2>4</font>"
			sleep(10)
			world << "<font size=2>3</font>"
			sleep(10)
			world << "<font size=2>2</font>"
			sleep(10)
			world << "<font size=2>1</font>"
			sleep(10)
			world.Reboot()

		Announce(txt as text) // this isn't anything fancy so you can use your own html and do whatever you want.
			set name = "Announce"
			set category = "Staff"
			world << "<font face=Comic Sans MS><font size=3><b><center>[usr] would like to announce:<center><font color=silver>[txt]"

		LAnnounce(txt as text) // L for local...
			set name = "LAnnounce"
			set category = "Staff"
			world << "[txt]"

		Jail(mob/M in world)
			set popup_menu = 0
			set category = "Enforcer"
			set desc="To jail a unrulely character"
			if(istype(M,/mob/npc))
				usr<<"You cant jail NPCs"
				return
			usr << "You have Jailed [M]"
			M << "You have been jailed by [usr]"
			M.loc = locate(95,38,39)
			M.OOC = 0
			M.jailed=1
			M.SaveK()


		UnJail(mob/M in world)
			set category = "Enforcer"
			set name = "Unjail"
			set desc="To jail a unrulely character"
			if(istype(M,/mob/npc))
				usr<<"You cant jail NPCs"
				return
			M.loc= locate(48,47,1)
			usr << "You have Unjailed [M]"
			M << "You have been Unjailed by [usr]"
			M.OOC = 1
			M.jailed=0
			M.SaveK()


		World_Mute()
			set category = "Enforcer"
			set name = "World Mute"
			world << "<b><font size=1>[src] mutes the world!"
			worldC=0

		World_Unmute()
			set category = "Enforcer"
			set name = "World Unmute"
			world << "<b><font size=1>[src] unmutes the world!"
			worldC=1

		OverlaysFix(mob/M in world)
			set category="Staff"
			M.overlays=null
			M.underlays=null
			M<<"Use the Fix Me option and Don't let anyone catch you like this again"
			M.SaveK()

		FixIcon(mob/M in world)
			set category="Staff"
			M.icon='Base white.dmi'
			M<<"Use the Fix Me option and Don't let anyone catch you like this again"
			M.SaveK()


		Summon(mob/M in world)
			set name = "Summon"
			set category = "Staff"
			if(M != src) // so they cant summon themself
				M.loc = locate(usr.x,usr.y-1,usr.z)
				src.dir = SOUTH // face them
				M << "You have been summoned by [src.name]"

		Teleport(obj/M as obj|mob in world)
			set popup_menu = 0
			set category = "Staff"
			set desc = "Teleport to an obj or mob"
			M << "GM [usr] teleports next to you"
			usr << "You teleport next to [M]"
			usr.loc = locate(M.x,M.y-1,M.z)

		Restore(M as mob in world)
			set name = "Restore"
			set category = "Staff"
			M:health = M:maxhealth
			M:chakra = M:Mchakra
			M << "your restored happy?!?!"

		WorldRestore()
			set category="Host"
			world.Repop()

		Mute(mob/M as mob in world,msg as text)
			set category = "Enforcer"
			M.OOC = 0
			world << "<font color=silver><font size=1><B>[src] mutes [M] for [msg]"
			text2file("[time2text(world.realtime)]: [M] was muted by [usr] for [msg]<BR>","GMlog.html")
			M.SaveK()


		Unmute(mob/M as mob in world)
			set category = "Enforcer"
			M.OOC = 1
			world << "<font color=silver><font size=1><B>[src] unmutes [M]"
			text2file("[time2text(world.realtime)]: [M] was unmuted by [usr]<BR>","GMlog.html")
			M.SaveK()


		Chuuninexam()
			set category = "Staff"
			set name = "Chuunin Examination"
			if(!Chuunintime)
				usr<<"You will be teleported to the Chuunin host room when it starts"
				world<<"<font size=3><font color=red>There will be a Chuunin exam in 5 minutes - Go to the Chuunin room theres one in all Villages..."
				sleep(500)
				world<<"<font size=3><font color=red>There will be a Chuunin exam in 4 minutes..."
				sleep(500)
				world<<"<font size=3><font color=red>There will be a Chuunin exam in 3 minutes..."
				sleep(500)
				world<<"<font size=3><font color=red>There will be a Chuunin exam in 2 minutes..."
				sleep(500)
				world<<"<font size=3><font color=red>There will be a Chuunin exam in 1 minute..."
				sleep(500)
				world<<"<font size=3><font color=red>Chuunin exam has now started..."
				Chuunintime=1
				usr.loc=locate(52,40,13)
			else
				world<<"Chuunin Exam Part one over"
				Chuunintime=0

		Change_Icon(mob/M in world, arg as icon)
			set category = "Staff"
			set name = "Change Icon"
			M.icon = arg

		Change_Icon_State(mob/M in world, t as text)
			set category ="Staff"
			set name ="Change icon state"
			var/answer = input("change icon state to?(CASE SENSITIVE!!!!!!)") as text
			M.icon_state="[answer]"

		Force_Save(mob/M in world)
			set category = "Enforcer"
			SaveK()
		Edit(var/O as obj|mob|turf in world)
			set name = "Edit"
			set category = "Staff"
			var/variable = input("Which var?","Var") in O:vars + list("Cancel")
			if(variable == "Cancel")
				return
			var/default
			var/typeof = O:vars[variable]
			if(isnull(typeof))
				default = "Text"
			else if(isnum(typeof))
				default = "Num"
				dir = 1
			else if(istext(typeof))
				default = "Text"
			else if(isloc(typeof))
				default = "Reference"
			else if(isicon(typeof))
				typeof = "\icon[typeof]"
				default = "Icon"
			else if(istype(typeof,/atom) || istype(typeof,/datum))
				default = "Type"
			else if(istype(typeof,/list))
				default = "List"
			else if(istype(typeof,/client))
				default = "Cancel"
			else
				default = "File"
			var/class = input("What kind of variable?","Variable Type",default) in list("Text","Num","Type","Reference","Icon","File","Restore to default","List","Null","Cancel")
			switch(class)
				if("Cancel")
					return
				if("Restore to default")
					O:vars[variable] = initial(O:vars[variable])
					text2file("[time2text(world.realtime)]: [O] was restored to default by [usr]<BR>","GMlog.html")
				if("Text")
					O:vars[variable] = input("Enter new text:","Text",O:vars[variable]) as text
					text2file("[time2text(world.realtime)]: [O] had one of his [variable] edited with text by [usr]<BR>","GMlog.html")
				if("Num")
					O:vars[variable] = input("Enter new number:","Num",O:vars[variable]) as num
					text2file("[time2text(world.realtime)]: [O] had one of his [variable] edited with numbers by [usr]<BR>","GMlog.html")
				if("Type")
					O:vars[variable] = input("Enter type:","Type",O:vars[variable]) in typesof(/obj,/mob,/area,/turf)
				if("Reference")
					O:vars[variable] = input("Select reference:","Reference",O:vars[variable]) as mob|obj|turf|area in world
				if("File")
					O:vars[variable] = input("Pick file:","File",O:vars[variable]) as file
				if("Icon")
					O:vars[variable] = input("Pick icon:","Icon",O:vars[variable]) as icon
				if("List")
					input("This is what's in [variable]") in O:vars[variable] + list("Close")
				if("Null")
					if(alert("Are you sure you want to clear this variable?","Null","Yes","No") == "Yes")
						O:vars[variable] = null
		MakeKyuubi(mob/M in world)
			set category = "Staff"
			M.Kyuubi=1
			M<<"You feel a tingle but you don't pay any mind to it."
			usr<<"You have given [M] Kyuubi"
			return

		CurseSealSomeone(mob/M in world)
			set category = "Staff"
			if(!M.Kyuubi&&!M.bit)
				M.bit=1
				M<<"You feel a great urge to avenge the faults of the past."
				usr<<"You have given [M] a chance at Curse seal"
				return
			else
				usr<<"They have a destiny already"
				return

		Start_Tourny()
			set category = "GM"
			set name = "Start Tournament"
			if(tournament == 1)
				usr<<"<font color=white><b><u>There is already a tournament being held!</font></b></u>"
				return
			else
				var/ID=input("You want to start a tournament? What is your prize going to be?")as text
				if(ID == "")
					return
				else
					world << "<center><font size=3><font color = Silver><b><center>[usr] has started a tournament, the prize is [ID]!<br><font size = 1>To join please go to tournament tab and select Enter Tournament."
					tournament = 1
					for(var/mob/M in world)
						M.verbs += new/mob/Tournament/verb/Enter_Tournament()
						M.verbs += new/mob/Tournament/verb/Leave_Tournament()
		Stop_Tourny_Entance()
			set category = "GM"
			set name = "Stop Tournament Entry"
			if(tournament == 1)
				world << "<center><font size=3><font color = Silver><b><center>The tournament entry has now ended."
				world << "<font size=1><font color = red><b>The following people are in the tournament"
				for(var/mob/M in world)
				 if(M.tourny)
				  world << "[M]"
				for(var/mob/M in world)
					M.verbs -= new/mob/Tournament/verb/Enter_Tournament()
					M.verbs -= new/mob/Tournament/verb/Leave_Tournament()
			else
				usr<<"<font color=white><b><u>There is no tournament being held!</font></b></u>"
				return
		End_Tourny()
			set category = "GM"
			set name = "End Tournament"
			if(tournament == 1)
				var/ID=input("You are now ending the tournament, who won?")as text
				if(ID == "")
					return
				else
					world << "<center><font size=3><font color = Silver><b><center>[usr] has ended the tournament, the winner is [ID] and they will recieve their prize shortly."
					tournament = 0
					for(var/mob/M in world)
						M.verbs -= new/mob/Tournament/verb/Enter_Tournament()
						M.verbs -= new/mob/Tournament/verb/Leave_Tournament()
			else
				usr<<"<font color=white><b><u>There is no tournament to end!</font></b></u>"
				return
		Tourny_Announce()
			set category = "GM"
			set name = "Tournament Announce"
			if(tournament == 1)
				var/ID=input("What do you wish to announce to the people in the tournament?")as text
				if(ID == "")
					return
				else
					for(var/mob/M in world)
						if(M.tourny == 1)
							M << "<center><font size=2><font color = Silver><b><center>[usr] would like to tournament announce!<center><br>[ID]"

			else
				usr<<"<font color=white><b><u>There is no tournament to announce to</font></b></u>"
				return









//------------------------------------------------//