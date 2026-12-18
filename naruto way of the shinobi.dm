client
	script = "<STYLE>BODY {background: black; color: white}  IMG.icon{width:48;height:48}</STYLE>"

mob/Login()
	src.loc = locate(7,7,20)
	src.client.view=6


	if(src.client.IsByondMember())
		//Closed_Testing()//here it is in the login
		world<<"<font size=2><b>><font color=green> [usr.key] Is A BYOND Member."
		src.client.command_prompt="Stat Bar---Level: ([usr.level]) Health: ([usr.health]) / ([usr.maxhealth]) Chakra: ([usr.chakra]) / ([usr.Mchakra])..."
		src.loc = locate(7,7,20)
		src<<"<font color=red><font size=1><font face=Arial>Help Support This Game By Voting."
		src<<"<font color=green><font size=1><font face=Arial>When You Make A New Character You Will Get Your Free Boost And Choice of Star,Dark!(Ask a GM)"
		src.client.view=6
	if(src.client.address == "66.117.225.246")//Hydrocrush
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Master matt tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.client.address == "71.225.71.97")//Nejimon
		del(src)

	if(src.client.address == "24.239.235.218")//Tac
		del(src)

	if(src.client.address == "24.160.246.67")//Strawgate
		del(src)

	if(src.client.address == "173.63.82.76")//Mr Cool 345
		del(src)

	if(src.key == "Guest")
		src<<"<b><font size=3>NO guest key Noob."
		del(src)
	if(src.key == "Edurapper")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Xx Dark Wizard xX tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Gotrax tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Look a FAG who fired me tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Look a Fag who fired  tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == " ")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Flamer tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Flamer tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Flamer tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Lasy tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Flamer tried logging in...ROFL Lets all point and laugh."
		del(src)


	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Jake tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Axerob tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Bustercannon tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"GhostAnime tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Acryptid tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Codymaster2 tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Diomedes tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == " ")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Majin Kenshin tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Testament tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Kakuzu tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"R3AV3R tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"SqueakDude tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Genjuro tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Cruxis Death Angel tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Zero7 tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Trohan7 tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Errola13 tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Chris395015 tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"<b><font size=3>For the last damn time, Terrorize your own game. Noob."
		world<<"Appledude tried logging in...ROFL Lets all point and laugh."
		del(src)
	if(src.key == "")
		src<<"Go play ur own game stop tring to rip mine."
		del(src)
	if(src.key == "")
		src<<"Go play ur own game stop tring to rip mine."
		del(src)
	if(src.key == "")
		src<<"Go play ur own game stop tring to rip mine."
		del(src)
	if(src.key == " ")
		src<<"Go play ur own game stop tring to rip mine."
		del(src)
	if(src.key == "")
		src<<"Go play ur own game stop tring to rip mine."
		del(src)
	if(src.key == "")
		src<<"Go play ur own game stop tring to rip mine."
		del(src)
	if(src.key == "t rasko g -")
		src<<"Go play ur own game stop tring to rip mine."
		del(src)
	if(src.key == "")
		src<<"Go play ur own game stop tring to rip mine."
		del(src)
	if(src.key == "")
		src<<"Go play ur own game stop tring to rip mine."
		del(src)
	if(src.key == "")
		src<<"YOU FAG."
		del(src)
	if(src.key=="")
		src<<"Fuck off fag"
		del(src)
	if(src.client.address == "24.239.235.218")//Tac
		del(src)
	if(src.key=="")
		world << ""
		src << ""
		del(src)
	if(src.key == "Kenny34")
		src.verbs += typesof(/mob/special/verb)
		src.verbs += typesof(/mob/Kenny/verb)
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/MasterAdmin/verb)
		src.verbs += typesof(/mob/Enforcer/verb)
		src.verbs += typesof(/mob/Seiya/verb)
		src.verbs += typesof(/mob/Senjutsu/verb)
		src.GM=1
		src.Rank2="<font color=white><b>Main Owner</font>"
		world << "<FONT SIZE=5><FONT COLOR=RED>Better change your attitudes, Kenny's here!!"
		return
	if(src.key == "Izanarchy")
		src.verbs += typesof(/mob/special/verb)
		src.verbs += typesof(/mob/Kenny/verb)
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/MasterAdmin/verb)
		src.verbs += typesof(/mob/Enforcer/verb)
		src.verbs += typesof(/mob/Seiya/verb)
		src.verbs += typesof(/mob/Senjutsu/verb)
		src.GM=1
		src.Rank2="<font color=white><b>Main Owner</font>"
		world << "<FONT SIZE=5><FONT COLOR=RED>Anarchy's here, run for the hills!"
		return
	if(src.key == "")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/MasterAdmin/verb)
		src.verbs += typesof(/mob/Enforcer/verb)
		src.verbs += typesof(/mob/Seiya/verb)
		src.Rank2="<font color=white><b>Player</font>"
		world << "<FONT SIZE=5><FONT COLOR=RED>Rasengan is here, bow down before his greatness!."
		return
	if(src.key == "")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/MasterAdmin/verb)
		src.verbs += typesof(/mob/Enforcer/verb)
		src.verbs += typesof(/mob/Seiya/verb)
		src.verbs += typesof(/mob/Senjutsu/verb)
		src.GM=1
		src.Rank2="<font color=white><b>Owner</font>"
		world << "<FONT SIZE=5><FONT COLOR=RED>Now the Party can start, Aiko/Mitsuki's here!"
		return
	if(src.key == "")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/MasterAdmin/verb)
		src.verbs += typesof(/mob/Enforcer/verb)
		src.verbs += typesof(/mob/Seiya/verb)
		src.GM=1
		src.Rank2="<font color=white><b>Owner</font>"
		return
	if(src.key == "")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/MasterAdmin/verb)
		src.verbs += typesof(/mob/Enforcer/verb)
		src.GM=1
		src.Rank2="<font color=white><b>Co-Owner</font>"
		return
	if(src.key =="")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/MasterAdmin/verb)
		src.verbs += typesof(/mob/Enforcer/verb)
		src.GM=1
		src.Rank2="<font color=white><b>Co-Owner</font>"
		return
	if(src.key =="")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/MasterAdmin/verb)
		src.verbs += typesof(/mob/Enforcer/verb)
		src.GM=1
		src.Rank2="<font color= white><b>Co-Owner</font></b>"
		return
	if(src.key =="")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/MasterAdmin/verb)
		src.verbs += typesof(/mob/Enforcer/verb)
		src.GM=1
		src.Rank2="<font color= white><b>Co-Owner</font></b>"
		return
	if(src.key =="")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/MasterAdmin/verb)
		src.verbs += typesof(/mob/Enforcer/verb)
		src.GM=1
		src.Rank2="<font color= white><b>Co-Owner</font></b>"
		return
	if(src.key == "")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.GM=1
		src.Rank2="<FONT COLOR=#6495ed>G</FONT><FONT COLOR=#5178e7>a</FONT><FONT COLOR=#3d5ae1>m</FONT><FONT COLOR=#283cda>e</FONT><FONT COLOR=#141ed4> </FONT><FONT COLOR=#0000cd>M</FONT><FONT COLOR=#232bd2>a</FONT><FONT COLOR=#4657d7>s</FONT><FONT COLOR=#6882dd>t</FONT><FONT COLOR=#8baee2>e</FONT><FONT COLOR=#add8e6>r</FONT>"
		return
	if(src.key == "")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.verbs += typesof(/mob/Admin/verb)
		src.GM=1
		src.Rank2="<FONT COLOR=#6495ed>G</FONT><FONT COLOR=#5178e7>a</FONT><FONT COLOR=#3d5ae1>m</FONT><FONT COLOR=#283cda>e</FONT><FONT COLOR=#141ed4> </FONT><FONT COLOR=#0000cd>M</FONT><FONT COLOR=#232bd2>a</FONT><FONT COLOR=#4657d7>s</FONT><FONT COLOR=#6882dd>t</FONT><FONT COLOR=#8baee2>e</FONT><FONT COLOR=#add8e6>r</FONT>"
		return
	if(src.key == "")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.GM=1
		src.Rank2="<FONT COLOR=#6495ed>G</FONT><FONT COLOR=#5178e7>a</FONT><FONT COLOR=#3d5ae1>m</FONT><FONT COLOR=#283cda>e</FONT><FONT COLOR=#141ed4> </FONT><FONT COLOR=#0000cd>M</FONT><FONT COLOR=#232bd2>a</FONT><FONT COLOR=#4657d7>s</FONT><FONT COLOR=#6882dd>t</FONT><FONT COLOR=#8baee2>e</FONT><FONT COLOR=#add8e6>r</FONT>"
		return
	if(src.key == "")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.GM=1
		src.Rank2="<FONT COLOR=#6495ed>G</FONT><FONT COLOR=#5178e7>a</FONT><FONT COLOR=#3d5ae1>m</FONT><FONT COLOR=#283cda>e</FONT><FONT COLOR=#141ed4> </FONT><FONT COLOR=#0000cd>M</FONT><FONT COLOR=#232bd2>a</FONT><FONT COLOR=#4657d7>s</FONT><FONT COLOR=#6882dd>t</FONT><FONT COLOR=#8baee2>e</FONT><FONT COLOR=#add8e6>r</FONT>"
		return
	if(src.key == "")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.GM=1
		src.Rank2="<FONT COLOR=#6495ed>G</FONT><FONT COLOR=#5178e7>a</FONT><FONT COLOR=#3d5ae1>m</FONT><FONT COLOR=#283cda>e</FONT><FONT COLOR=#141ed4> </FONT><FONT COLOR=#0000cd>M</FONT><FONT COLOR=#232bd2>a</FONT><FONT COLOR=#4657d7>s</FONT><FONT COLOR=#6882dd>t</FONT><FONT COLOR=#8baee2>e</FONT><FONT COLOR=#add8e6>r</FONT>"
		return
	if(src.key == "")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.GM=1
		src.Rank2="<FONT COLOR=#6495ed>G</FONT><FONT COLOR=#5178e7>a</FONT><FONT COLOR=#3d5ae1>m</FONT><FONT COLOR=#283cda>e</FONT><FONT COLOR=#141ed4> </FONT><FONT COLOR=#0000cd>M</FONT><FONT COLOR=#232bd2>a</FONT><FONT COLOR=#4657d7>s</FONT><FONT COLOR=#6882dd>t</FONT><FONT COLOR=#8baee2>e</FONT><FONT COLOR=#add8e6>r</FONT>"
		return
	if(src.key == "")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.verbs += typesof(/mob/Dark/verb)
		src.GM=1
		src.Rank2="<FONT COLOR=#6495ed>G</FONT><FONT COLOR=#5178e7>a</FONT><FONT COLOR=#3d5ae1>m</FONT><FONT COLOR=#283cda>e</FONT><FONT COLOR=#141ed4> </FONT><FONT COLOR=#0000cd>M</FONT><FONT COLOR=#232bd2>a</FONT><FONT COLOR=#4657d7>s</FONT><FONT COLOR=#6882dd>t</FONT><FONT COLOR=#8baee2>e</FONT><FONT COLOR=#add8e6>r</FONT>"
		return
	if(src.key == "")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.verbs += typesof(/mob/Dark/verb)
		src.GM=1
		src.Rank2="<FONT COLOR=#6495ed>G</FONT><FONT COLOR=#5178e7>a</FONT><FONT COLOR=#3d5ae1>m</FONT><FONT COLOR=#283cda>e</FONT><FONT COLOR=#141ed4> </FONT><FONT COLOR=#0000cd>M</FONT><FONT COLOR=#232bd2>a</FONT><FONT COLOR=#4657d7>s</FONT><FONT COLOR=#6882dd>t</FONT><FONT COLOR=#8baee2>e</FONT><FONT COLOR=#add8e6>r</FONT>"
		return
	if(src.key == "")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.verbs += typesof(/mob/Dark/verb)
		src.GM=1
		src.Rank2="<FONT COLOR=#6495ed>G</FONT><FONT COLOR=#5178e7>a</FONT><FONT COLOR=#3d5ae1>m</FONT><FONT COLOR=#283cda>e</FONT><FONT COLOR=#141ed4> </FONT><FONT COLOR=#0000cd>M</FONT><FONT COLOR=#232bd2>a</FONT><FONT COLOR=#4657d7>s</FONT><FONT COLOR=#6882dd>t</FONT><FONT COLOR=#8baee2>e</FONT><FONT COLOR=#add8e6>r</FONT>"
		return
	if(src.key == "")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.verbs += typesof(/mob/Dark/verb)
		src.GM=1
		src.Rank2="<FONT COLOR=#6495ed>G</FONT><FONT COLOR=#5178e7>a</FONT><FONT COLOR=#3d5ae1>m</FONT><FONT COLOR=#283cda>e</FONT><FONT COLOR=#141ed4> </FONT><FONT COLOR=#0000cd>M</FONT><FONT COLOR=#232bd2>a</FONT><FONT COLOR=#4657d7>s</FONT><FONT COLOR=#6882dd>t</FONT><FONT COLOR=#8baee2>e</FONT><FONT COLOR=#add8e6>r</FONT>"
		return
	if(src.key=="")
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/Dark/verb)
		src.GM=1
		src.rank="Kage"
		src.Village="Star"
		src.Rank2="Administrator"
		return
	if(src.key == "")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/Dark/verb)
		src.verbs += typesof(/mob/Sun/verb)
		src.verbs += typesof(/mob/Hatake/verb)
		src.verbs += typesof(/mob/Seiya/verb)
		src.GM=1
		src.rank="Kage"
		src.Village=""
		src.Rank2="Co-Owner"
		return
	if(src.key=="")
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/hokage/verb)
		src.GM=1
		src.rank="Kage"
		src.Village="Rock"
		return
	if(src.key=="")
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/hokage/verb)
		src.GM=1
		src.rank="Kage"
		src.Village="Mist"
		return
	if(src.key=="")
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/hokage/verb)
		src.GM=1
		src.rank="Kage"
		src.Village="Rain"
		return
	if(src.key=="")
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/Dark/verb)
		src.GM=1
		src.rank="Kage"
		src.Village="Snow"
		src.Rank2="Administrator"
		return
	if(src.key=="")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += typesof(/mob/owner/verb)
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/Dark/verb)
		src.GM=1
		src.rank="Kage"
		src.Village="Leaf"
		src.Rank2="Enforcer7"
		return
	if(src.key=="")
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/Dark/verb)
		src.GM=1
		src.rank="Kage"
		src.Village="Akat Leader"
		src.Rank2="Administrator"
		return
	if(src.key=="")
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/Dark/verb)
		src.GM=1
		src.rank="Kage"
		src.Village="Akat Leader"
		src.Rank2="Administrator"
		return
	if(src.key=="")
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/Dark/verb)
		src.GM=1
		src.rank="Kage"
		src.Village="Grass"
		src.Rank2="Administrator"
		return
	if(src.key=="")
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/Dark/verb)
		src.GM=1
		src.rank="Kage"
		src.Village="Mist"
		src.Rank2="Administrator"
		return
	if(src.key=="")
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/Dark/verb)
		src.GM=1
		src.rank="Kage"
		src.Village="Star"
		src.Rank2="Administrator"
		return
	if(src.key=="")
		src.verbs += typesof(/mob/Admin/verb)
		src.verbs += typesof(/mob/Dark/verb)
		src.GM=1
		src.rank="Kage"
		src.Village="Cloud"
		src.Rank2="Administrator"
		return








	if(src.key == "")
		world << "<Center><b><font face= Comic Sans MS><font size=1><b><font color=Green>Login Info:the co-owner is now on"


mob/var/tmp/GM=0


mob/player/uchiha
	Uchiha=1
	Realplayer = 1
	human = 1
	Clan = "Uchiha"
	Inuzuka=0
	Gaaraclan=0
	Kaguya=0
	Hyuuga=0
	Nara=0
	NonClan=0
	Aburame=0
	Akimichi = 0
	Kamizuri=0
mob/player/nonclan
	NonClan=1
	Realplayer = 1
	human = 1
	Clan = "Non-Clan"
	Inuzuka=0
	Gaaraclan=0
	Kaguya=0
	Hyuuga=0
	Nara=0
	Uchiha=0
	Aburame=0
	Akimichi = 0
	Kamizuri=0
mob/player/nara
	Nara=1
	Realplayer = 1
	human = 1
	Clan = "Nara"
	Inuzuka=0
	Gaaraclan=0
	Kaguya=0
	Hyuuga=0
	NonClan=0
	Uchiha=0
	Aburame=0
	Akimichi = 0
	Kamizuri=0
mob/player/Hyuuga
	Hyuuga=1
	Realplayer = 1
	human = 1
	Clan = "Hyuuga"
	Inuzuka=0
	Gaaraclan=0
	Kaguya=0
	Nara=0
	NonClan=0
	Uchiha=0
	Aburame=0
	Akimichi = 0
	Kamizuri=0
mob/player/kaguya
	Kaguya=1
	Realplayer = 1
	human = 1
	Clan = "Kaguya"
	Inuzuka=0
	Gaaraclan=0
	Hyuuga=0
	Nara=0
	NonClan=0
	Uchiha=0
	Aburame=0
	Akimichi = 0
	Kamizuri=0
mob/player/Gaara
	Gaaraclan=1
	Realplayer = 1
	human = 1
	Clan = "Gaara"
	Inuzuka=0
	Kaguya=0
	Hyuuga=0
	Nara=0
	NonClan=0
	Uchiha=0
	Aburame=0
	Akimichi = 0
	Kamizuri=0
mob/player/Inuzuka
	Inuzuka=1
	Realplayer = 1
	human = 1
	Clan = "Inuzuka"
	Gaaraclan=0
	Kaguya=0
	Hyuuga=0
	Nara=0
	NonClan=0
	Uchiha=0
	Aburame=0
	Akimichi = 0
	Kamizuri=0
mob/player/Akimichi
	Akimichi=1
	Realplayer = 1
	human = 1
	Clan = "Akimichi"
	Inuzuka=0
	Gaaraclan=0
	Kaguya=0
	Hyuuga=0
	Nara=0
	NonClan=0
	Uchiha=0
	Aburame=0
	Kamizuri=0
mob/player/Haku
	Haku=1
	Realplayer = 1
	human = 1
	Clan = "Haku"
	Akimichi=0
	Inuzuka=0
	Gaaraclan=0
	Kaguya=0
	Hyuuga=0
	Nara=0
	NonClan=0
	Uchiha=0
	Aburame=0
	Kamizuri=0
mob/player/Aburame
	Aburame=1
	Realplayer = 1
	Konchuu = 10
	human = 1
	Clan = "Aburame"
	Haku = 0
	Akimichi=0
	Inuzuka=0
	Gaaraclan=0
	Kaguya=0
	Hyuuga=0
	Nara=0
	NonClan=0
	Uchiha=0
	Kamizuri=0
mob/player/Kamizuri
	Kamizuri=1
	Aburame=0
	Realplayer = 1
	Konchuu = 10
	human = 1
	Clan = "Kamizuri"
	Haku = 0
	Akimichi=0
	Inuzuka=0
	Gaaraclan=0
	Kaguya=0
	Hyuuga=0
	Nara=0
	NonClan=0
	Uchiha=0
mob/player/Hatake
	Hatake=1
	Realplayer = 1
	Konchuu = 10
	human = 1
	Clan = "Hatake"
	Haku = 0
	Akimichi=0
	Inuzuka=0
	Gaaraclan=0
	Kaguya=0
	Hyuuga=0
	Nara=0
	NonClan=0
	Uchiha=0
	Kamizuri=0
	Aburame=0
mob/player/SPIDERCLAN
	Spiderclan=1
	Realplayer = 1
	Konchuu = 10
	human = 1
	Clan = "Spiderclan"
	Haku = 0
	Akimichi=0
	Inuzuka=0
	Gaaraclan=0
	Kaguya=0
	Hyuuga=0
	Nara=0
	NonClan=0
	Uchiha=0
	Kamizuri=0
	Aburame=0

mob
	Logout()
		world<<"<font color = white>Info: <font color = red> [src]([src.key]) Has logged out"
		src.inkaku=0
		src.overlays -='kaku.dmi'
		src.earthscroll=0
		src.heavenscroll=0
		src.overlays -= 'peacock.dmi'
		src.overlays -='Rainarmor.dmi'
		src.Rainarmor=0
		src.overlays -= 'cloud.dmi'
		src.overlays -= 'flight.dmi'
		src.overlays-='staraura.dmi'
		src.overlays-='darkaura.dmi'
		src.overlays-='sunaura.dmi'
		src.overlays-='WaterStrom.dmi'
		src.overlays-='rockball.dmi'
		src.captured=0
		src.caught=0
		src.froze=0
		src.Frozen=0
		src.aura=0
		src.Warmor=0
		src.overlays -= 'Wprison.dmi'
		src.counter=0
		src.overlays-='counter.dmi'
		src:sight &= ~BLIND
		if(src.Mchakra>=1#INF)
			src.Mchakra=1#INF
		if(src.maxhealth>=1#INF)
			src.maxhealth=1#INF
		if(src.ttexp>=100)
			src.ttexp=0
		if(src.nnexp>=100)
			src.nnexp=0
		if(src.ggexp>=100)
			src.ggexp=0
		if(src.chakra<=src.Mchakra)
			src.chakra=src.Mchakra
		if(src.health<=src.maxhealth)
			src.health=src.maxhealth
		src.buoyu=0
		src.tagset=0
		src.Flight=0
		src.density = 1
		src.overlays -= 'Flight.dmi'
		src.overlays -= 'wings.dmi'
		src.verbs -= new /mob/tag/verb/Explode
		src.verbs -= new /mob/tag/verb/Explode
		src.verbs -= new /mob/tag/verb/Explode
		src.verbs -= new /mob/tag/verb/Explode
		src.verbs -= new /mob/tag/verb/Explode
		src.stop = 0
		src.dead=0
		src.resting = 0
		src.doing = 0
		src.Frozen = 0
		src.Moveing = 0
		src.firing = 0
		src.doing = 0
		src.Mountain=0
		src.onwater=0
		src.makeHunter()
		src.Skills()
		src.makeJounin()
		src.tagset=0
		src.tai = src.Mtai
		src.nin = src.Mnin
		src.gen = src.Mgen
		src.focusing =0
		src.shurikenskill=src.Mshurikenskill
		src.kunaiskill=src.Mkunaiskill
		src.trapskill=src.Mtrapskill
		src.icon = src.Oicon
		src.overlays -= 'Bun.dmi'
		src.Kshibari = 0
		src.kubi = 0
		src.firing = 0
		src.overlays -= 'meattank.dmi'
		src.inspike = 0
		src.overlays -= 'hakkeshou.dmi'
		src.Kaiten = 0
		src.overlays -= 'gatsuuga.dmi'
		src.ingat = 0
		src.overlays -= 'lotus.dmi'
		src.gate1 = 0
		src.overlays -= 'lotus.dmi'
		src.gate2 = 0
		src.overlays -= 'lotus.dmi'
		src.gate3 = 0
		src.overlays -= 'lotus.dmi'
		src.gate4 = 0
		src.overlays -= 'lotus.dmi'
		src.gate5 = 0
		src.overlays -= 'lotus.dmi'
		src.gate6 = 0
		src.overlays -= 'lotus.dmi'
		src.gate7 = 0
		src.overlays -= 'lotus.dmi'
		src.gate8 = 0
		src.overlays -= 'Marmor.dmi'
		src.overlays -= 'mist.dmi'
		src.Marmor = 0
		src.overlays -= 'Larmor.dmi'
		src.Larmor = 0
		src.overlays -= 'Iarmor.dmi'
		src.Iarmor = 0
		src.overlays -= 'BeeArmor.dmi'
		src.Barmor = 0
		src.overlays -= 'Farmor.dmi'
		src.Farmor = 0
		src.overlays -= 'Zarmor.dmi'
		src.Zarmor = 0
		src.SHarmor = 0
		src.overlays -= 'sharingan.dmi'
		src.overlays -= 'Bun.dmi'
		src.overlays -= 'Chidori.dmi'
		src.overlays -= 'Rasengan.dmi'
		src.overlays -= 'electricity.dmi'
		src.overlays -= 'byakugan.dmi'
		src.overlays -= /obj/Sphere
		src.sphere = 0
		src.overlays -= 'Sarmor.dmi'
		src.Sarmor = 0
		src.overlays -= 'uzaroo.dmi'
		src.inbaika = 0
		src.overlays -= 'MTS.dmi'
		src.intank = 0
		src.overlays -= 'Tan.dmi'
		src.overlays -= 'white.dmi'
		src.overlays -= 'black.dmi'
		src.overlays -= 'blue.dmi'
		src.overlays -= 'red.dmi'
		src.overlays -= 'yellow.dmi'
		src.overlays -= 'vamp.dmi'
		src.overlays -= 'omote.dmi'
		src.overlays -= 'ura.dmi'
		src.overlays -= 'karasu.dmi'
		src.doton = 0
		src.screwed=0
		src.points =0
		src.deaths+=1
		src.finals=0
		src.inmission=0
		src.deathforest=0
		src.inkyuubi=0
		src.overlays -='kyuubi.dmi'
		src.overlays-='sharingan.dmi'
		src.incs=0
		src.overlays-='cs.dmi'
		src.overlays-='cs.dmi'
		src.overlays-='cs.dmi'
		src.overlays-='cs2.dmi'
		src.overlays-='cs2.dmi'
		src.overlays-='cs2.dmi'
		src.overlays-='cs3.dmi'
		src.overlays-='cs3.dmi'
		src.overlays-='cs3.dmi'
		src.overlays-=/obj/CCurseSeal3T
		src.overlays-=/obj/CKyuubi4Tails
		src.overlays-=/obj/TKyuubi4Tails
		src.overlays-=/obj/BLKyuubi4Tails
		src.overlays-=/obj/BRKyuubi4Tails
		src.overlays-=/obj/TLKyuubi4Tails
		src.overlays-=/obj/TRKyuubi4Tails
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
		src.overlays -= 'BaseT Wing Shield.dmi'
		src.overlays -= 'Base white Wing Shield.dmi'
		src.overlays -= 'BaseBlack Wing Shield.dmi'
		src.overlays -= 'BaseBlue Wing Shield.dmi'
		src.overlays -= 'BaseRed Wing Shield.dmi'
		src.overlays -= 'BaseVamp Wing Shield.dmi'
		src.overlays -= 'BaseYellow Wing Shield.dmi'
		src.overlays-='Kyuubi Aura Shield.dmi'
		src.KASS=0
		src.CSWS=0
		src.inthewar=0
		for(var/mob/puppet/F in src.contents)
			del(F)
		for(var/obj/earthscroll/F in src.contents)
			del(F)
		for(var/obj/heavenscroll/F in src.contents)
			del(F)
		src.icon = src.Oicon
		src.icon_state = ""
		src.SaveK()

