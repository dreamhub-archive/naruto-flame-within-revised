world/map_format=TILED_ICON_MAP
mob/proc/menu()
	if(src.menus)
		src.client.screen+=new/obj/tchat
		src.client.screen+=new/obj/trest
		src.client.screen+=new/obj/tsave

mob/proc/menu2()
	if(!src.menus)
		src.client.screen=null
turf/Final
	density = 1
	icon = 'Final.jpg'
turf/Full
	density = 1
	layer = 999
	icon = 'Login.bmp'
turf/Final2
	density = 1
	layer = 999
	icon = 'Final2.jpg'
turf/band1
	density = 1
	layer = 999
	icon = 'band1.jpg'
turf/Clans2
	density = 1
	layer = 999
	icon = 'Clans2.jpg'
turf/START
	density = 1
	layer = 999
	Click()
		usr.loc = locate(52,37,30)
		var/name = input("What Would You Like To Be Named?\nRules - \n-Must Be Atleast 2 Characters\n-Training is Slower..Meditate is fixed\n-","Name Of Character") as text|null
		alert("You Are Going To Pick Your Clan!\nClick Okay To Continue!","Clan","Okay!")
		if(length(name) < 2)
			alert("Your name must be longer than 2 letters!")
			return
		if(length(name) > 20)
			alert("Your name can not be longer then 20 letters!")
			return
		usr.name="[html_encode(name)]"
		if( usr.name== "Neiji")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if( usr.name== "neiji")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if( usr.name== "NEIJI")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "Jiraiya")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "jiraiya")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if( usr.name== "JIRAIYA")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "Naruto")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "naruto")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if( usr.name== "NARUTO")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "Sakura")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "sakura")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "SAKURA")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "Sasuke")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "sasuke")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "SASUKE")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "Lee")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "lee")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "LEE")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "Kakashi")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "kakashi")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "KAKASHI")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "Gaara")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "gaara")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "GAARA")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "Zabuza")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "zabuza")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "ZABUZA")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "Shino")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "shino")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "SHINO")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!!"
			return
		if(usr.name == "Itachi")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "itachi")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "ITACHI")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "Orochimaru")
			usr<<"Do not put names of NPC and stop now or else risk aIP BAN!"
			return
		if(usr.name == "orochimaru")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "OROCHIMARU")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "Dosu Kinuta")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "dosu kinuta")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "DOSU KINUTA")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "Shin")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "shin")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "SHIN")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "Iruka")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!!"
			return
		if(usr.name == "iruka")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name == "IRUKA")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if( usr.name== "Kiba")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if( usr.name== "KIBA")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if( usr.name== "kiba")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if( usr.name== "Gai")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if( usr.name== "GAI")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if( usr.name== "gai")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if( usr.name== "Choji")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if( usr.name== "CHOJI")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!!"
			return
		if( usr.name== "choji")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if( usr.name== "???")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if( usr.name== "Haku")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if( usr.name== "HAKU")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if( usr.name== "haku")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if( usr.name== "Shikamaru")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if( usr.name== "SHIKAMARU")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if( usr.name== "shikamaru")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name=="Anko")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name=="ANKO")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name=="anko")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!!"
			return
		if(usr.name=="Tenten")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name=="tenten")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!!"
			return
		if(usr.name=="TENTEN")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name=="KeNnY")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		if(usr.name=="kenny")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!!"
			return
		if(usr.name=="-Kenny-")
			usr<<"Do not put names of NPC and stop now or else risk a IP BAN!"
			return
		usr.loc = locate(94,94,20)
turf/Load
	density = 1
	layer = 999
	Click()
		usr.LoadPlayer()
		world<<"<font face = Comic Sans MS><font size = 2><font color = white>Info: <font color = red>[usr] Has logged in"
turf/Quit
	density = 1
	layer = 999
	Click()
		del(usr)
client
	Del()
		..()
		del(mob)
		return ..()
turf/Finished
	density=1
	Click()
		switch(input("What sex are you?", "Face Icon",text) in list("Male","Female"))
			if("Male")
				switch(input("What icon do you want to use?", "Icon Choose") in list ("Naruto","Sasuke","Lee","Neiji","Kakashi","Gaara","Zabuza","Haku","Shino","Choji","Kiba","Shikamaru","Jiraiya","Iruka","Orochimaru","Gai","Kubuto","Kimimaro","Akahosh","Obito","Asuma","Sasori","Sai","4th","1st Hokage","2nd Hokage","3rd Hokage","4th Hokage2","Asuma2","Choji2","Dosu","Gaara2","Haku","Neji2","Itachi","Kiba2","Jiraiya2","Kakashi2","Kimmomaro2","Lee Gates","Lee2","Shikamaru2","Orochimaru2","Sasuke2","Itachi2"))
					if("Sai")
						usr.faceicon = 'saiF.bmp'
					if("4th")
						usr.faceicon = 'FourthHokageF.bmp'
					if("Obito")
						usr.faceicon = 'obitoF.bmp'
					if("Akahosh")
						usr.faceicon = 'akahoshF.bmp'
					if("Kimimaro")
						usr.faceicon = 'kimiF.bmp'
					if("Naruto")
						usr.faceicon = 'narutoF.bmp'
					if("Sasuke")
						usr.faceicon = 'sasukeF.bmp'
					if("Lee")
						usr.faceicon = 'leeF.bmp'
					if("Neiji")
						usr.faceicon = 'neijiF.bmp'
					if("Kakashi")
						usr.faceicon = 'kakashiF.bmp'
					if("Gaara")
						usr.faceicon = 'gaaraF.bmp'
					if("Zabuza")
						usr.faceicon = 'zabuzaF.bmp'
					if("Shino")
						usr.faceicon = 'shinoF.bmp'
					if("Haku")
						usr.faceicon = 'hakuF.bmp'
					if("Shikamaru")
						usr.faceicon = 'ShikamaruF.bmp'
					if("Choji")
						usr.faceicon = 'ChojiF.bmp'
					if("Jiraiya")
						usr.faceicon = 'JirF.bmp'
					if("Orochimaru")
						usr.faceicon = 'OroF.bmp'
					if("Gai")
						usr.faceicon = 'GaiF.bmp'
					if("Kubuto")
						usr.faceicon = 'KubutoF.bmp'
					if("Kiba")
						usr.faceicon = 'KibaF.bmp'
					if("Iruka")
						usr.faceicon = 'IrukaF.bmp'
					if("Sasori")
						usr.faceicon = 'sasoriF.bmp'
					if("Asuma")
						usr.faceicon = 'asumaF.bmp'
					if("1st Hokage")
						usr.faceicon = '1st.bmp'
					if("2nd Hokage")
						usr.faceicon = '2nd.bmp'
					if("3rd Hokage")
						usr.faceicon = '3rd Hokage.bmp'
					if("4th Hokage2")
						usr.faceicon = '4th.bmp'
					if("Asuma2")
						usr.faceicon = 'Asuma.bmp'
					if("Choji2")
						usr.faceicon = 'Choji.bmp'
					if("Dosu")
						usr.faceicon = 'Dosu.bmp'
					if("Gaara2")
						usr.faceicon = 'Gaara.bmp'
					if("Haku")
						usr.faceicon = 'Haku.bmp'
					if("Neji2")
						usr.faceicon = 'Hyuuga 3456.bmp'
					if("Itachi")
						usr.faceicon = 'Itachi 45.bmp'
					if("Kiba2")
						usr.faceicon = 'Kiba.bmp'
					if("Jiraiya2")
						usr.faceicon = 'Jiraiya.bmp'
					if("Kakashi2")
						usr.faceicon = 'Kakashi45.bmp'
					if("Kimmomaro2")
						usr.faceicon = 'Kimimaro.bmp'
					if("Konohamaru")
						usr.faceicon = 'Konohamaru.bmp'
					if("Lee Gates")
						usr.faceicon = 'Lee Gate.bmp'
					if("Lee2")
						usr.faceicon = 'Lee.bmp'
					if("Shikamaru2")
						usr.faceicon = 'Nara.bmp'
					if("Orochimaru2")
						usr.faceicon = 'Oro.bmp'
					if("Sasuke2")
						usr.faceicon = 'Sasuke 21.bmp'
					if("Itachi2")
						usr.faceicon = 'ItachiF.png'

			if("Female")
				switch(input("What icon do you want to use?", "Icon Choose") in list ("Sakura","Hinata","Ino","Tenten","Anko","Anko3","Aoi","Tsunade","Tsunade2","Temari","Tayuya","Anko2","Hinata2","Ino","Sakura2","Temari2","Tenten2"))
					if("Tayuya")
						usr.faceicon = 'tayuyaF.bmp'
					if("Sakura")
						usr.faceicon = 'sakuraF.bmp'
					if("Anko")
						usr.faceicon = 'ankoF.bmp'
					if("Aoi")
						usr.faceicon = 'aoiF.bmp'
					if("Hinata")
						usr.faceicon = 'hinataF.bmp'
					if("Ino")
						usr.faceicon = 'inoF.bmp'
					if("Tenten")
						usr.faceicon = 'tentenF.bmp'
					if("Tsunade")
						usr.faceicon = 'tsunadeF.bmp'
					if("Tsunade2")
						usr.faceicon = 'tsunadeF2.png'
					if("Temari")
						usr.faceicon = 'TemariF.bmp'
					if("Anko2")
						usr.faceicon = 'Anko.bmp'
					if("Anko3")
						usr.faceicon = 'AnkoF2.png'
					if("Hinata2")
						usr.faceicon = 'Hinata.bmp'
					if("Ino2")
						usr.faceicon = 'Ino.bmp'
					if("Sakura2")
						usr.faceicon = 'Sakura.bmp'
					if("Temari2")
						usr.faceicon = 'Temari.bmp'
					if("Tenten2")
						usr.faceicon = 'Tenten.bmp'
		world<<"<font size = 3><font color = white><b>Info: <font color = red>[usr] has joined the world for the first time!!</font>"

		if(usr.villageselected&&usr.baseselected)
			usr.loc=locate(6,58,20)
			usr.cansave=1
			usr.OOC=1
			usr.random=rand(1,2)
			if(usr.Clan=="Gaara")
				return
			if(usr.Clan=="Uzumaki")
				return
			if(usr.random==1)
				usr.CS=1
				usr.bit=1
				return
			if(usr.random==1)
				usr.Kyuubi=1
				return

		else
			usr<<"You must choose a village and a base icon!"
turf/Skincolorselect
	density=1
	Click()
		usr.baseselected=0
		switch(input("What Sex are you?", text) in list ("Male","Female"))
			if("Male")
				switch(input("Choose a skin color", text) in list ("Pale","Tan","Vamp","Black","Red","Blue","Yellow","Ghost"))
					if("Pale")
						usr.icon='Base white.dmi'
						usr.Oicon='Base white.dmi'
						usr.baseselected=1
					if("Tan")
						usr.icon='BaseT.dmi'
						usr.Oicon='BaseT.dmi'
						usr.baseselected=1
					if("Vamp")
						usr.icon='BaseVamp.dmi'
						usr.Oicon='BaseVamp.dmi'
						usr.baseselected=1
					if("Black")
						usr.icon='BaseBlack.dmi'
						usr.Oicon='BaseBlack.dmi'
						usr.baseselected=1
					if("Red")
						usr.icon='BaseRed.dmi'
						usr.Oicon='BaseRed.dmi'
						usr.baseselected=1
					if("Blue")
						usr.icon='BaseBlue.dmi'
						usr.Oicon='BaseBlue.dmi'
						usr.baseselected=1
					if("Yellow")
						usr.icon='BaseYellow.dmi'
						usr.Oicon='BaseYellow.dmi'
						usr.baseselected=1
					if("Ghost")
						usr.icon='Ghost Base.dmi'
						usr.Oicon='Ghost Base.dmi'
						usr.baseselected=1
			if("Female")
				switch(input("Choose a skin color", text) in list ("Pale","Tan","Vamp","Black","Red","Blue","Yellow"))
					if("Pale")
						usr.icon='Female white.dmi'
						usr.Oicon='Female white.dmi'
						usr.baseselected=1
					if("Tan")
						usr.icon='FemaleT.dmi'
						usr.Oicon='FemaleT.dmi'
						usr.baseselected=1
					if("Vamp")
						usr.icon='FemaleVamp.dmi'
						usr.Oicon='FemaleVamp.dmi'
						usr.baseselected=1
					if("Black")
						usr.icon='FemaleBlack.dmi'
						usr.Oicon='FemaleBlack.dmi'
						usr.baseselected=1
					if("Red")
						usr.icon='FemaleRed.dmi'
						usr.Oicon='FemaleRed.dmi'
						usr.baseselected=1
					if("Blue")
						usr.icon='FemaleBlue.dmi'
						usr.Oicon='FemaleBlue.dmi'
						usr.baseselected=1
					if("Yellow")
						usr.icon='FemaleYellow.dmi'
						usr.Oicon='FemaleYellow.dmi'
						usr.baseselected=1
					if("Ghost")
						usr.icon='Ghost Base.dmi'
						usr.Oicon='Ghost Base.dmi'
						usr.baseselected=1

turf/Delete
	density = 1
	layer=999
	Click()
		usr.DeleteChar()

mob
	proc
		DeleteChar()
			if(fexists("players/[src.key].sav"))
				var/sure=alert(src,"Are you sure you want to delete your character?","Confirmation","Yes","No")
				if(sure=="Yes")
					sleep(0)
					fdel("players/[src.key].sav")
					src << "Character Deleted"
				else
					src << "Canceled deleting '[src.key].sav'"
			else
				src << "You do not have a character saved on this server."
obj
	LeafIndicator
		icon = 'Village Indicators.dmi'
		icon_state = "Leaf"
	SandIndicator
		icon = 'Village Indicators.dmi'
		icon_state = "Sand"
	SoundIndicator
		icon = 'Village Indicators.dmi'
		icon_state = "Sound"
	MistIndicator
		icon = 'Village Indicators.dmi'
		icon_state = "Mist"
	RainIndicator
		icon = 'Village Indicators.dmi'
		icon_state = "Rain"
	WaterfallIndicator
		icon = 'Village Indicators.dmi'
		icon_state = "Waterfall"
	RockIndicator
		icon = 'Village Indicators.dmi'
		icon_state = "Rock"
	GrassIndicator
		icon = 'Village Indicators.dmi'
		icon_state = "Grass"
	CloudIndicator
		icon = 'Village Indicators.dmi'
		icon_state = "Cloud"
	SnowIndicator
		icon = 'Village Indicators.dmi'
		icon_state = "Snow"
	StarIndicator
		icon = 'Village Indicators.dmi'
		icon_state = "Star"
	DarkIndicator
		icon = 'Village Indicators.dmi'
		icon_state = "Dark"
	SunIndicator
		icon = 'Village Indicators.dmi'
		icon_state = "Sun"
	MoonIndicator
		icon = 'Village Indicators.dmi'
		icon_state = "Moon"
	AkatsukiIndicator
		icon = 'Village Indicators.dmi'
		icon_state = "Akatsuki"
	SOIndicator
		icon = 'Village Indicators.dmi'
		icon_state = "SO"
	swordsmenIndicator
		icon = 'Village Indicators.dmi'
		icon_state = "swordsmen"
	MissingIndicator
		icon = 'Village Indicators.dmi'
		icon_state = "Missing"
	PoliceIndicator
		icon = 'Village Indicators.dmi'
		icon_state = "<FONT COLOR=white><FONT COLOR=white>PoliceForce</FONT></FONT>"
mob/var
	hairselected=0
	villageselected=0
	baseselected=0
turf/Villageselect
	density=1
	Click()
		usr.Village=""
		usr.leafS=0
		usr.mistS=0
		usr.soundS=0
		usr.earthS=0
		usr.sandS=0
		usr.darkS=0
		usr.snowS=0
		usr.rainS=0
		usr.grassS=0
		usr.lightningS=0
		usr.starS=0
		usr.snowS=0
		usr.missingS=0
		usr.villageselected=0
		switch(input("Which Village would you like to be born in?", text) in list ("Leaf","Sand","Dark","Sound","Grass","Rain","Cloud","Mist","Rock","Star","Waterfall","Snow","Sun","Moon"))
			if("Leaf")
				usr.leafS=1
				usr.mistS=0
				usr.soundS=0
				usr.earthS=0
				usr.sandS=0
				usr.rainS=0
				usr.grassS=0
				usr.lightningS=0
				usr.snowS=0
				usr.darkS=0
				usr.starS=0
				usr.moonS=0
				usr.sunS=0
				usr.missingS=0
				usr.villageselected=1
				usr.Village="Leaf"
				usr.waterfallS=0
				usr.overlays += /obj/LeafIndicator
			if("Sand")
				usr.leafS=0
				usr.mistS=0
				usr.sandS=1
				usr.soundS=0
				usr.earthS=0
				usr.waterfallS=0
				usr.rainS=0
				usr.grassS=0
				usr.lightningS=0
				usr.snowS=0
				usr.darkS=0
				usr.starS=0
				usr.moonS=0
				usr.sunS=0
				usr.missingS=0
				usr.villageselected=1
				usr.Village="Sand"
				usr.overlays += /obj/SandIndicator
			if("Dark")
				usr.leafS=0
				usr.mistS=0
				usr.waterfallS=0
				usr.sandS=0
				usr.snowS=0
				usr.soundS=0
				usr.earthS=0
				usr.rainS=0
				usr.grassS=0
				usr.lightningS=0
				usr.snowS=0
				usr.darkS=1
				usr.starS=0
				usr.sunS=0
				usr.moonS=0
				usr.missingS=0
				usr.villageselected=1
				usr.Village="Dark"
				usr.overlays += /obj/DarkIndicator
			if("Sound")
				usr.leafS=0
				usr.mistS=0
				usr.sandS=0
				usr.soundS=1
				usr.earthS=0
				usr.waterfallS=0
				usr.rainS=0
				usr.grassS=0
				usr.lightningS=0
				usr.snowS=0
				usr.darkS=0
				usr.starS=0
				usr.sunS=0
				usr.moonS=0
				usr.missingS=0
				usr.villageselected=1
				usr.Village="Sound"
				usr.overlays += /obj/SoundIndicator
			if("Rain")
				usr.leafS=0
				usr.mistS=0
				usr.soundS=0
				usr.sandS=0
				usr.earthS=0
				usr.rainS=1
				usr.waterfallS=0
				usr.grassS=0
				usr.lightningS=0
				usr.snowS=0
				usr.darkS=0
				usr.starS=0
				usr.sunS=0
				usr.moonS=0
				usr.missingS=0
				usr.villageselected=1
				usr.Village="Rain"
				usr.overlays += /obj/RainIndicator
			if("Grass")
				usr.leafS=0
				usr.mistS=0
				usr.soundS=0
				usr.earthS=0
				usr.sandS=0
				usr.waterfallS=0
				usr.rainS=0
				usr.grassS=1
				usr.lightningS=0
				usr.snowS=0
				usr.darkS=0
				usr.starS=0
				usr.sunS=0
				usr.moonS=0
				usr.missingS=0
				usr.villageselected=1
				usr.Village="Grass"
				usr.overlays += /obj/GrassIndicator
			if("Rock")
				usr.leafS=0
				usr.mistS=0
				usr.soundS=0
				usr.sandS=0
				usr.earthS=1
				usr.rainS=0
				usr.waterfallS=0
				usr.grassS=0
				usr.lightningS=0
				usr.snowS=0
				usr.darkS=0
				usr.starS=0
				usr.moonS=0
				usr.sunS=0
				usr.missingS=0
				usr.villageselected=1
				usr.Village="Rock"
				usr.overlays += /obj/RockIndicator
			if("Cloud")
				usr.leafS=0
				usr.mistS=0
				usr.soundS=0
				usr.earthS=0
				usr.sandS=0
				usr.rainS=0
				usr.waterfallS=0
				usr.grassS=0
				usr.lightningS=1
				usr.snowS=0
				usr.darkS=0
				usr.starS=0
				usr.sunS=0
				usr.moonS=0
				usr.missingS=0
				usr.villageselected=1
				usr.Village="Cloud"
				usr.overlays += /obj/CloudIndicator
			if("Mist")
				usr.leafS=0
				usr.mistS=1
				usr.sandS=0
				usr.soundS=0
				usr.earthS=0
				usr.rainS=0
				usr.grassS=0
				usr.waterfallS=0
				usr.lightningS=0
				usr.snowS=0
				usr.darkS=0
				usr.starS=0
				usr.sunS=0
				usr.moonS=0
				usr.missingS=0
				usr.villageselected=1
				usr.Village="Mist"
				usr.overlays += /obj/MistIndicator
			if("Waterfall")
				usr.leafS=0
				usr.mistS=0
				usr.waterfallS=1
				usr.sandS=0
				usr.soundS=0
				usr.earthS=0
				usr.rainS=0
				usr.grassS=0
				usr.lightningS=0
				usr.snowS=0
				usr.darkS=0
				usr.starS=0
				usr.sunS=0
				usr.moonS=0
				usr.missingS=0
				usr.villageselected=1
				usr.Village="Waterfall"
				usr.overlays += /obj/WaterfallIndicator
			if("Snow")
				usr.leafS=0
				usr.mistS=0
				usr.waterfallS=0
				usr.sandS=0
				usr.snowS=1
				usr.soundS=0
				usr.earthS=0
				usr.rainS=0
				usr.grassS=0
				usr.lightningS=0
				usr.snowS=1
				usr.darkS=0
				usr.starS=0
				usr.sunS=0
				usr.moonS=0
				usr.missingS=0
				usr.villageselected=1
				usr.Village="Snow"
				usr.overlays += /obj/SnowIndicator
			if("Star")
				usr.leafS=0
				usr.mistS=0
				usr.waterfallS=0
				usr.sandS=0
				usr.snowS=0
				usr.soundS=0
				usr.earthS=0
				usr.rainS=0
				usr.grassS=0
				usr.lightningS=0
				usr.snowS=0
				usr.darkS=0
				usr.starS=1
				usr.sunS=0
				usr.moonS=0
				usr.missingS=0
				usr.villageselected=1
				usr.Village="Star"
				usr.overlays += /obj/StarIndicator
				usr.verbs += new /mob/Star/verb/Star_Jutsu_Check()
			if("Sun")
				usr.leafS=0
				usr.mistS=0
				usr.waterfallS=0
				usr.sandS=0
				usr.snowS=0
				usr.soundS=0
				usr.earthS=0
				usr.rainS=0
				usr.grassS=0
				usr.lightningS=0
				usr.snowS=0
				usr.darkS=0
				usr.starS=0
				usr.sunS=1
				usr.moonS=0
				usr.missingS=0
				usr.villageselected=1
				usr.Village="Sun"
				usr.overlays += /obj/SunIndicator
			if("Moon")
				usr.leafS=0
				usr.mistS=0
				usr.waterfallS=0
				usr.sandS=0
				usr.snowS=0
				usr.soundS=0
				usr.earthS=0
				usr.rainS=0
				usr.grassS=0
				usr.lightningS=0
				usr.snowS=0
				usr.darkS=0
				usr.starS=0
				usr.sunS=0
				usr.moonS=1
				usr.missingS=0
				usr.villageselected=1
				usr.Village="Moon"
				usr.overlays += /obj/MoonIndicator
			if("Swordsmen")
				usr.leafS=0
				usr.mistS=0
				usr.waterfallS=0
				usr.sandS=0
				usr.snowS=0
				usr.soundS=0
				usr.earthS=0
				usr.rainS=0
				usr.grassS=0
				usr.lightningS=0
				usr.snowS=0
				usr.darkS=0
				usr.starS=0
				usr.sunS=0
				usr.moonS=1
				usr.missingS=0
				usr.villageselected=1
				usr.Village="Swordsmen"
				usr.overlays += /obj/MoonIndicator


	Moon
		layer = MOB_LAYER+1
		Entered()
			if(usr.Village == "Moon")
				usr << "You feel stronger..."
				usr.tai = usr.tai*1.5
				usr.nin = usr.nin*1.5
				usr.gen = usr.gen*1.5
				usr.missingS=0
				usr.villageselected=1
				usr.Village="Moon"
				usr.overlays += /obj/MoonIndicator
turf/Hairselect
	density=1
	Click()
		usr.overlays=null
		usr.hairselected=0
		switch(input("Male or Female? or Ithcigo's customs styles?", text)in list ("Male","Female","Ithcigo's Customs"))
			if("Male")
				switch(input("Which hair style would you like?", text) in list ("Naruto","Sasuke","Gaara","Shikamaru","Kakashi","Kabuto","Rock Lee","Itachi","Neiji","Kimimaro","Yondaime","Orochimaru","Jiraiya","Madara","Bald"))
					if("Jiraiya")
						usr.hair = "Jiraiya"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'jiraiyaH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
						usr.hairselected=1
					if("Kabuto")
						usr.hair = "Kabuto"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'KabutoH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
						usr.hairselected=1
					if("Orochimaru")
						usr.hair = "Orochimaru"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'OrochimaruH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
						usr.hairselected=1
					if("Kimimaro")
						usr.hair = "Kimimaro"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'KimimaroH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
						usr.hairselected=1
					if("Yondaime")
						usr.hair = "Yondaime"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'YondaimeH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
						usr.hairselected=1
					if("Bald")
						usr.hair = "Bald"
						usr.hairselected=1
					if("Naruto")
						usr.hair = "Naruto"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'narutoH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
						usr.hairselected=1
					if("Neiji")
						usr.hair = "Neiji"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'neijih.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
						usr.hairselected=1
					if("Itachi")
						usr.hair = "Itachi"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'itachiH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
						usr.hairselected=1
					if("Shikamaru")
						usr.hair = "Shikamaru"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'ShikaH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
						usr.hairselected=1
					if("Gaara")
						usr.hair = "Gaara"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'gaaraH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
						usr.hairselected=1
					if("Kakashi")
						usr.hair = "Kakashi"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'KakashiH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
						usr.hairselected=1
					if("Sasuke")
						usr.hair = "Sasuke Hair"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'SasukeH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
						usr.hairselected=1
					if("Rock Lee")
						usr.hair = "Lee Hair"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'leeH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
						usr.hairselected=1
					if("Madara")
						usr.hair = "Madara"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'KamaroH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
						usr.hairselected=1

			if("Female")
				switch(input("Which hair style would you like?", text) in list ("Sakura","Hinata","Ino","Temari","Bald"))
					if("Temari")
						usr.hair = "Temari Hair"
						var/hairred = input("How much red do you want in your hair?") as num
						var/hairblue = input("How much blue do you want in your hair?") as num
						var/hairgreen = input("How much green do you want in your hair?") as num
						var/hairover = 'temariH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
						usr.hairselected=1
					if("Sakura")
						usr.hair = "Sakura Hair"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'SakuraH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
						usr.hairselected=1
					if("Ino")
						usr.hair = "Ino"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'inoH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
						usr.hairselected=1
					if("Hinata")
						usr.hair = "Hinata"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'Hinata Hair.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
						usr.hairselected=1
					if("Konan")
						usr.hair = "Konan"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'KonanH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
						usr.hairselected=1
					if("Bald")
						usr.hair = "Bald"
						usr.hairselected=1
			if("Ithcigo's Customs")
				switch(input("Which hair style would you like?", text) in list ("Style1","Bald"))
					if("Style1")
						usr.hair = "Style1"
						var/hairred = input("How much red do you want to put into your hair?") as num
						var/hairblue = input("How much blue do you want to put into your hair?") as num
						var/hairgreen = input("How much green do you want to put into your hair?") as num
						var/hairover = 'IthcigoH.dmi'
						hairover += rgb(hairred,hairgreen,hairblue)
						usr.rhair = hairred
						usr.ghair = hairgreen
						usr.bhair = hairblue
						usr.Ohair = hairover
						usr.hair = usr.Ohair
						usr.overlays += usr.hair
						usr.hairselected=1
					if("Bald")
						usr.hair = "Bald"
						usr.hairselected=1
turf/UZUMAKI
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("Are you sure you would like to be Uzumaki?", "Uzumaki") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"You are now a Clone specialist!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Uzumaki"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Kamizuri=0
				usr.Nidaime = 0
				usr.Jiraya=0
				usr.Sandaime = 0
				usr.Orochimaru=0
				usr.Tenten=0
				usr.Shodaime = 0
				usr.Uzumaki=1
				usr.CS=0
				usr.bit=0
				usr.Kyuubi=1
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return

turf/TENTEN
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("Are you sure you would like to be Tenten?", "Tenten") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"You are now a Throwing specialist!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Tenten"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Shodaime = 0
				usr.Nidaime = 0
				usr.Orochimaru=0
				usr.Kaguya=0
				usr.Hyuuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Sandaime = 0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Kamizuri=0
				usr.Jiraya=0
				usr.Uzumaki=0
				usr.Tenten=1
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return
turf/LEE
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("Are you sure you would like to be Lee?", "Lee") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"You are now a Taijutsu specialist!"
				usr.NonClan=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Lee"
				usr.Nidaime = 0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Orochimaru=0
				usr.Kaguya=0
				usr.Sandaime = 0
				usr.Hyuuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Jiraya=0
				usr.Shodaime = 0
				usr.Kamizuri=0
				usr.Tenten=0
				usr.Uzumaki=0
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return
turf/GAARA
	density=1
	Click()
		if(usr.clany)
			return
		switch(input("Are you sure you would like to be Gaara?", "Gaara") in list ("Yes","No"))
			if("Yes")
				usr<<"You can now manipulate sand!"
				usr.Gaaraclan=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Gaara"
				usr.Inuzuka=0
				usr.Kaguya=0
				usr.Medical=0
				usr.Orochimaru=0
				usr.Nidaime = 0
				usr.Hyuuga=0
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Shodaime = 0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Jiraya=0
				usr.Kamizuri=0
				usr.Sandaime = 0
				usr.Tenten=0
				usr.Uzumaki=0
				usr.Shukkaku=1
				var/obj/Gourd/B = new/obj/Gourd
				B.loc = usr
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany=0
				return
turf/MEDIC
	density=1
	Click()
		if(usr.clany)
			return
		switch(input("Are you sure you would like to be a Medic?", "Medic") in list ("Yes","No"))
			if("Yes")
				usr<<"You are now a Medical jutsu specialist!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Medical"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Nidaime = 0
				usr.Kaguya=0
				usr.Shodaime = 0
				usr.Hyuuga=0
				usr.Nara=0
				usr.Sandaime = 0
				usr.Medical=1
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Kamizuri=0
				usr.Orochimaru=0
				usr.Jiraya=0
				usr.Tenten=0
				usr.Uzumaki=0
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany=0
				return

turf/KAMIZURI
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Kamizuri?", "Kamizuri") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Kamizuri clan"
				usr.Kamizuri= 1
				usr.Aburame=0
				usr.Realplayer = 1
				usr.Konchuu = 10
				usr.human = 1
				usr.Clan ="Kamizuri"
				usr.Haku = 0
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.chosen = 1
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuuga=0
				usr.Orochimaru=0
				usr.Nidaime = 0
				usr.Sandaime = 0
				usr.Nara=0
				usr.Jiraya=0
				usr.NonClan=0
				usr.Shodaime = 0
				usr.Uchiha=0
				usr.Tenten=0
				usr.Uzumaki=0
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return
turf/UCHIHA
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Uchiha?", "Uchiha") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Uchiha clan!"
				usr.Uchiha=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Uchiha"
				usr.Inuzuka=0
				usr.chosen = 1
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuuga=0
				usr.Kamizuri=0
				usr.Sandaime = 0
				usr.Nara=0
				usr.Nidaime = 0
				usr.Jiraya=0
				usr.NonClan=0
				usr.Aburame=0
				usr.Orochimaru=0
				usr.Akimichi = 0
				usr.Tenten=0
				usr.Shodaime = 0
				usr.Uzumaki=0
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return
turf/choosescreen
	icon = 'clans.jpg'
	density = 1

turf/KAGUYA

	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Kaguya?", "Kaguya") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Kaguya clan!"
				usr.Kaguya=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Kaguya"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Sandaime = 0
				usr.chosen = 1
				usr.Hyuuga=0
				usr.Orochimaru=0
				usr.Nidaime = 0
				usr.Kamizuri=0
				usr.Nara=0
				usr.NonClan=0
				usr.Jiraya=0
				usr.Uchiha=0
				usr.Shodaime = 0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Tenten=0
				usr.Uzumaki=0
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return



turf/Hyuuga
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Hyuuga?", "Hyuuga") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Hyuuga clan!"
				usr.Hyuuga=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Hyuuga"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.chosen = 1
				usr.Nara=0
				usr.Kamizuri=0
				usr.Shodaime = 0
				usr.Orochimaru=0
				usr.NonClan=0
				usr.Nidaime = 0
				usr.Sandaime = 0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Jiraya=0
				usr.Tenten=0
				usr.Uzumaki=0
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return
mob/var
	chosen=0
turf/Lee
	density = 1

	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Lee Non-Clan?", "Lee") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Rock Lee Non-Clan!"
				usr.NonClan=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Lee"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Shodaime = 0
				usr.Nidaime = 0
				usr.Kaguya=0
				usr.Uzumaki=0
				usr.Hyuuga=0
				usr.Orochimaru=0
				usr.Sandaime = 0
				usr.chosen = 1
				usr.Nara=0
				usr.Kamizuri=0
				usr.Jiraya=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Tenten=0
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return

turf/Akimichi
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Akimichi?", "Akimichi") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Akimichi clan!"
				usr.Akimichi=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Akimichi"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.chosen = 1
				usr.Kaguya=0
				usr.Uzumaki=0
				usr.Orochimaru=0
				usr.Shodaime = 0
				usr.Hyuuga=0
				usr.Nidaime = 0
				usr.Kamizuri=0
				usr.Nara=0
				usr.Sandaime = 0
				usr.NonClan=0
				usr.Jiraya=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Tenten=0
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return

turf/Aburame
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Aburame?", "Aburame") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Aburame clan"
				usr.Aburame=1
				usr.Realplayer = 1
				usr.Konchuu = 10
				usr.human = 1
				usr.Clan ="Aburame"
				usr.Nidaime = 0
				usr.Haku = 0
				usr.Akimichi=0
				usr.Inuzuka=0
				usr.Orochimaru=0
				usr.chosen = 1
				usr.Shodaime = 0
				usr.Sandaime = 0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Uzumaki=0
				usr.Kamizuri=0
				usr.Hyuuga=0
				usr.Nara=0
				usr.NonClan=0
				usr.Jiraya=0
				usr.Uchiha=0
				usr.Tenten=0
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return

turf/Inuzuka
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Inuzuka?", "Inuzuka") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Inuzuka clan!"
				usr.Inuzuka=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Inuzuka"
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuuga=0
				usr.Nara=0
				usr.NonClan=0
				usr.chosen = 1
				usr.Nidaime = 0
				usr.Jiraya=0
				usr.Kamizuri=0
				usr.Shodaime = 0
				usr.Orochimaru=0
				usr.Uchiha=0
				usr.Uzumaki=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Sandaime = 0
				usr.Tenten=0
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return

turf/Nara
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Nara?", "Nara") in list ("Yes","No"))
			if("Yes")
				usr<<"You have chosen the Nara clan!"
				usr.Nara=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Nara"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuuga=0
				usr.chosen = 1
				usr.Shodaime = 0
				usr.Kamizuri=0
				usr.Uzumaki=0
				usr.Jiraya=0
				usr.Orochimaru=0
				usr.Nidaime = 0
				usr.NonClan=0
				usr.Sandaime = 0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Tenten=0
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return
mob/var/tmp
	clany = 0
turf/Haku
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Haku?", "Haku") in list ("Yes","No"))
			if("Yes")
				usr<<"You now have inherited the bloodline of Haku!"
				usr.Haku=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Haku"
				usr.Akimichi=0
				usr.Uzumaki=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kamizuri=0
				usr.Kaguya=0
				usr.Hyuuga=0
				usr.chosen = 1
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Orochimaru=0
				usr.Shodaime = 0
				usr.Sandaime = 0
				usr.Nidaime = 0
				usr.Jiraya=0
				usr.Aburame=0
				usr.Tenten=0
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return
mov
	var
		Hatake = 0
turf/Hatake
	density = 1
	Click()
		if(usr.clany)
			return
		usr.clany = 1
		switch(input("Are you sure you would like to be Hatake?", "Hatake") in list ("Yes","No"))
			if("Yes")
				usr<<"You now have inherited the bloodline of the Hatake!"
				usr.Hatake=1
				usr.Realplayer = 1
				usr.human = 1
				usr.Clan = "Hatake"
				usr.Akimichi=0
				usr.Uzumaki=0
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kamizuri=0
				usr.Kaguya=0
				usr.Hyuuga=0
				usr.chosen = 1
				usr.Nidaime = 0
				usr.Nara=0
				usr.NonClan=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Sandaime = 0
				usr.Spiderclan=0
				usr.Temari=0
				usr.Tenten=0
				usr.Orochimaru=0
				usr.Shodaime = 0
				usr.Haku=0
				usr.Jiraya=0
				usr.overlays += 'Hatake Born.dmi'
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return


turf/SPIDERCLAN
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("Are you sure you would like to be Spider Mutant?", "SpiderClan") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"You are now a creation of Orochimaru's power!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 0
				usr.Spiderclan = 1
				usr.Clan = "Spiderclan"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Sandaime = 0
				usr.Orochimaru=0
				usr.Nidaime = 0
				usr.Akimichi = 0
				usr.Shodaime = 0
				usr.Kamizuri=0
				usr.Tenten=0
				usr.Uzumaki=0
				usr.Jiraya=0
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return
turf/Temari
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("Are you sure you would like to be Temari?", "Temari") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"You now have to power to control Wind!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 0
				usr.Temari = 1
				usr.Clan = "Temari"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Shodaime = 0
				usr.Akimichi = 0
				usr.Kamizuri=0
				usr.Tenten=0
				usr.Sandaime = 0
				usr.Uzumaki=0
				usr.Nidaime = 0
				usr.Orochimaru=0
				usr.Jiraya=0
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return
turf/Jiraya
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("are u sure you want to be Jiraya clan?","Jiraya") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"u now are a decendant of the legendary sannin!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 0
				usr.Jiraya = 1
				usr.Temari = 0
				usr.Clan = "Jiraya"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuuga=0
				usr.Sandaime = 0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Kamizuri=0
				usr.Tenten=0
				usr.Shodaime = 0
				usr.Uzumaki=0
				usr.Nidaime = 0
				usr.Orochimaru=0
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return
turf/Orochi
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("are u sure you wanna be Orochimaru clan?","Orochi") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"you are a decendant of the evil legendary Sannin!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 0
				usr.Jiraya = 0
				usr.Temari = 0
				usr.Clan = "Orochimaru"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Kamizuri=0
				usr.Tenten=0
				usr.Uzumaki=0
				usr.Nidaime = 0
				usr.Shodaime = 0
				usr.Sandaime = 0
				usr.Orochimaru = 1
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return
turf/Shodaime
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("You sure you wanna be Shodaime clan?","Shodaime") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"You now a decendant of shodime!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 0
				usr.Jiraya = 0
				usr.Temari = 0
				usr.Clan = "Shodaime"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Kamizuri=0
				usr.Tenten=0
				usr.Nidaime = 0
				usr.Uzumaki=0
				usr.Sandaime = 0
				usr.Shodaime = 1
				usr.Orochimaru = 0
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return
turf/Sandaime
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("You wanna be Sandaime clan?","Sandaime") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"You are a decendant of Sandime!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 0
				usr.Jiraya = 0
				usr.Temari = 0
				usr.Clan = "Sandaime"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Kamizuri=0
				usr.Tenten=0
				usr.Nidaime = 0
				usr.Uzumaki=0
				usr.Sandaime = 1
				usr.Shodaime = 0
				usr.Orochimaru = 0
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return
turf/Nidaime
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("You wanna be Nidaime clan?","Nidaime") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"You are now a decendant of Nidaime!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 0
				usr.Jiraya = 0
				usr.Temari = 0
				usr.Clan = "Nidaime"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Kamizuri=0
				usr.Tenten=0
				usr.Nidaime = 1
				usr.Uzumaki=0
				usr.Sandaime = 0
				usr.Shodaime = 0
				usr.Orochimaru = 0
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return
turf/Hidan
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("Are you sure you would like to be Hidan?", "Hidan") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"You now have the power to control The Hidan Bloodline!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 0
				usr.Hidan = 1
				usr.Clan = "Hidan"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Kamizuri=0
				usr.Tenten=0
				usr.Uzumaki=0
				usr.CS=1
				usr.bit=0
				usr.Kyuubi=0
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return


turf/Momochi
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("Are you sure you would like to be Momochi?", "Momochi") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"You now have the power to control the Suiton jutsus!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 0
				usr.Momochi = 1
				usr.Clan = "Momochi"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Kamizuri=0
				usr.Tenten=0
				usr.Uzumaki=0
				usr.CS=1
				usr.bit=0
				usr.Kyuubi=0
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return


turf/Kugutsu
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("Are you sure you would like to be Sasori?", "Sasori") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"You now have to power to control Puppet!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 0
				usr.Kugutsu = 1
				usr.Clan = "Kugutsu"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Kamizuri=0
				usr.Tenten=0
				usr.Uzumaki=0
				usr.CS=0
				usr.bit=0
				usr.Kyuubi=1
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return

turf/Zetsu
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("Are you sure you would like to be Zetsu?", "Zetsu") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"You now have to power to control the Zetsu bloodline!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 0
				usr.Zetsu = 1
				usr.Clan = "Zetsu"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Kamizuri=0
				usr.Tenten=0
				usr.Uzumaki=0
				usr.CS=0
				usr.bit=0
				usr.Kyuubi=1
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return

turf/Kisame
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("Are you sure you would like to be Kisame?", "Kisame") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"You now have to power to control the Kisame bloodline!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 0
				usr.Kisame = 1
				usr.Zetsu = 0
				usr.Clan = "Kisame"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Kamizuri=0
				usr.Tenten=0
				usr.Uzumaki=0
				usr.CS=0
				usr.bit=0
				usr.Kyuubi=1
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return


turf/Deidara
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("Are you sure you would like to be a Deidara?", "Deidara") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"You now have to power to control the Deidara Bloodline!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 0
				usr.Deidara = 1
				usr.Kisame = 0
				usr.Zetsu = 0
				usr.Clan = "Deidara"
				usr.Inuzuka=0
				usr.Gaaraclan=0
				usr.Kaguya=0
				usr.Hyuuga=0
				usr.Nara=0
				usr.Medical=0
				usr.Uchiha=0
				usr.Aburame=0
				usr.Akimichi = 0
				usr.Kamizuri=0
				usr.Tenten=0
				usr.Uzumaki=0
				usr.CS=1
				usr.bit=0
				usr.Kyuubi=0
				usr.loc = locate(94,7,20)
			if("No")
				usr.clany = 0
				return
