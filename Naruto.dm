world
	New()
		..()
		spawn(2000) Geninexam()
		spawn(600) AutoRepop()

world
	hub = "Kenny34.NDS"
	name = "Naruto Darkened Souls"
	status = "<b><font size=1><font face=Comic Sans MS><font color=Green>Version 5.3.PvP"
	view=6
	loop_checks=0
obj
	Log
		icon = 'trainlogtai.dmi'
		density = 1
		verb
			Punch()
				set name = "Log Train"
				set category = "Training"
				set src in oview(1)
				if (usr.resting)
					usr<<"Cant train when your resting"
					return
				if (usr.meditating)
					usr<<"Cant train when your meditating"
					return
				if(usr.health<5)
					usr<<"Cant train, too tired - Rest."
					return
				if(usr.Mcap)
					usr<<"You have reached you Tai cap, step away from the log."
					return

				if(!usr.doing&&usr.health >= 1)
					usr.random = rand(103)
					if(usr.random == 1)
						usr.taiexp += rand(10,37)
						usr<<"You kick the log."
						usr.taiup()
						usr.makeJounin()
						usr.makeHunter()
						usr.Skills()
					if(usr.random == 2)
						usr.taiexp += rand(10,35)
						usr<<"You punch the log."
						usr.taiup()
						usr.makeJounin()
						usr.Skills()
						usr.makeHunter()
					else
						usr.exp += rand(10,30)
						usr.Levelup()
						usr.health -= 5
						usr.doing = 1
						usr.Skills()
						usr.makeJounin()
						usr.makeHunter()
						if(usr)
							usr.doing = 0
						else
							return


				if(!usr.doing&&usr.health >= 5&&usr.Weights)
					usr.random = rand(103)
					if(usr.random == 1)
						usr.taiexp += rand(10,43)
						usr<<"You kick the log."
						usr.taiup()
						usr.makeJounin()
						usr.makeHunter()
						usr.Skills()
					if(usr.random == 2)
						usr.taiexp += rand(10,40)
						usr<<"You punch the log."
						usr.taiup()
						usr.makeJounin()
						usr.Skills()
						usr.makeHunter()
					else
						usr.exp += rand(13,30)
						usr.Levelup()
						usr.health -= 10
						usr.doing = 1
						usr.Skills()
						usr.makeJounin()
						usr.makeHunter()
						if(usr)
							usr.doing = 0
						else
							return



obj
	Log2
		icon = 'trainlogtai.dmi'
		density = 1
		verb
			Punch()
				set name = "Log Train"
				set category = "Training"
				set src in oview(1)
				if (usr.resting)
					usr<<"Cant train when your resting"
					return
				if (usr.meditating)
					usr<<"Cant train when your meditating"
					return
				if(usr.health<5)
					usr<<"Cant train, too tired - Rest."
					return
				if(!usr.doing&&usr.health >= 1000)
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.taiexp += rand(300,400)
						usr.ninexp += rand(300,400)
						usr.genexp += rand(300,400)
						usr<<"You kick the log."
						usr.taiup()
						usr.ninup()
						usr.genup()
						usr.makeChuunin()
						usr.makeJounin()
						usr.makeHunter()
						usr.Skills()
						if(usr.Village == "Leaf")
							usr.verbs += new /mob/katon/verb/KatonHousenka()
							usr.verbs += new /mob/uchiha/verb/FireArmor()
							usr.verbs += new /mob/katon/verb/KatonGoukakyuu()
							usr.verbs += new /mob/katon/verb/KatonKaryuuEndan()
							usr.verbs += new /mob/katon/verb/KatonRyuukanoJutsu()
						if(usr.Village == "Grass")
							usr.verbs += new /mob/katon/verb/Katonheki()
							usr.verbs += new /mob/katon/verb/Karyuudan()
							usr.verbs += new /mob/katon/verb/KatonGoukakyuu()
							usr.verbs += new /mob/katon/verb/KatonHousenka()
						if(usr.Village == "Mist")
							usr.verbs += new /mob/Suiton/verb/SuitonSuikoudannoJutsu()
							usr.verbs += new /mob/mist/verb/KirigakurenoJutsu()
							usr.verbs += new /mob/mist/verb/MistArmor()
							usr.verbs += new /mob/Suiton/verb/SuitonSuiryuudannoJutsu()
							usr.verbs += new /mob/suiton/verb/SuirouNoJutsu()
						if(usr.Village == "Cloud")
							usr.verbs += new /mob/rai/verb/Raikyuu()
							usr.verbs += new /mob/rai/verb/RaiArmor()
							usr.verbs += new /mob/rai/verb/RairyuuNoTatsumaki()
							usr.verbs += new /mob/rai/verb/Ikazuchi_No_Kiba()
						if(usr.Village == "Rock")
							usr.verbs += new /mob/doton/verb/Doroudorno()
							usr.verbs += new /mob/doton/verb/DotonSousou()
							usr.verbs += new /mob/doton/verb/DotonKyuu()
							usr.verbs += new /mob/doton/verb/DotonDoryuuheki()
							usr.verbs += new /mob/doton/verb/DotonDoryoDango()
						if(usr.Village == "Sand")
							usr.verbs += new /mob/fuuton/verb/FuutonKazeDangan()
							usr.verbs += new /mob/fuuton/verb/NinpouKamaitachi()
							usr.verbs += new /mob/fuuton/verb/FuutonRenkuudan()
							usr.verbs += new /mob/fuuton/verb/Fuuton_Daitoppa()
						if(usr.Village == "Rain")
							usr.verbs += new /mob/rain/verb/JouroSenban()
							usr.verbs += new /mob/Suiton/verb/SuitonDaibakufunoJutsu()
							usr.verbs += new /mob/suiton/verb/SuitonDoryuudan()
							usr.verbs += new /mob/suiton/verb/RainArmor()
							usr.verbs += new /obj/bunshins/SuitonBunshinnojutsu/verb/SuitonBunshinNoJutsu()
						if(usr.Village == "Sound")
							usr.verbs += new /mob/sound/verb/Zankuuha()
							usr.verbs += new /mob/sound/verb/Seneijashu()
							usr.verbs += new /mob/sound/verb/ZanArmor()
							usr.verbs += new /mob/sound/verb/Zankyokukuuha()
							usr.verbs += new /mob/sound/verb/Kyoumeisen()
						if(usr.Village == "Snow")
							usr.verbs += new /mob/ice/verb/IceArmor()
							usr.verbs += new /mob/haku/verb/MakyouHyoushou()
							usr.verbs += new /mob/Juvenile_Ice/verb/FutagozaNoJutsu()
							usr.verbs += new /mob/Makyou/verb/MakyouSuiryuudannoJutsu()
							usr.verbs += new /mob/Makyou/verb/MakyouSuikoudannoJutsu()
						if(usr.Village == "Waterfall")
							usr.verbs += new /mob/suiton/verb/SuitonArmor()
							usr.verbs += new /mob/suiton/verb/Suishouha()
							usr.verbs += new /mob/suiton/verb/SuitonSuishouha()
							usr.verbs += new /mob/suiton/verb/SuitonKyuu()
							usr.verbs += new /mob/suiton/verb/SuitonSousou()
						if(usr.Village == "Dark")
							usr.verbs += new /mob/Dark/verb/Aura()
							usr.verbs += new /mob/Dark/verb/YamiShuuha()
							usr.verbs += new /mob/Dark/verb/ShadowFists()
							usr.verbs += new /mob/Dark/verb/YamiTeleport()
							usr.verbs += new /mob/Dark/verb/YamiHeki()
							usr.verbs += new /mob/Dark/verb/YamiBlade()
						if(usr.Village == "Moon")
							usr.verbs += new /mob/Moon/verb/MAura()
							usr.verbs += new /mob/Moon/verb/TsukiShuuha()
							usr.verbs += new /mob/Moon/verb/MoonArmor()
							usr.verbs += new /mob/Moon/verb/Tsukimari()
							usr.verbs += new /mob/Moon/verb/MoonShield()
						if(usr.Village == "Sun")
							usr.verbs += new /mob/Sun/verb/Aura()
							usr.verbs += new /mob/Sun/verb/TaiyouFlare()
							usr.verbs += new /mob/Sun/verb/TaiyouryuuNoTatsumaki()
							usr.verbs += new /mob/Sun/verb/TaiyouGoukakyuu()
							usr.verbs += new /mob/Sun/verb/TaiyouCombustion()
						if(usr.Village == "Star")
							usr.verbs += new /mob/nara/verb/kageteleport()
							usr.verbs += new /mob/star/verb/Aura()
							usr.verbs += new /mob/star/verb/StarDragon()
							usr.verbs += new /mob/star/verb/Peacock()
						else
					if(usr.random == 2)
						usr.taiexp += rand(300,400)
						usr.ninexp += rand(300,400)
						usr.genexp += rand(300,400)
						usr<<"You punch the log."
						usr.taiup()
						usr.ninup()
						usr.genup()
						usr.makeJounin()
						usr.Skills()
						usr.makeHunter()
					else
						usr.exp += rand(100,300)
						usr.taiexp += rand(300,400)
						usr.ninexp += rand(300,400)
						usr.genexp += rand(300,400)
						usr.Levelup()
						usr.health -= 5
						usr.doing = 1
						usr.Skills()
						usr.makeChuunin()
						usr.makeJounin()
						usr.makeHunter()
						if(usr)
							usr.doing = 0
						else
							return


				if(!usr.doing&&usr.health >= 5&&usr.Weights)
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.taiexp += rand(100,500)
						usr.ninexp += rand(100,500)
						usr.genexp += rand(100,500)
						usr<<"You kick the log with weights on."
						usr.taiup()
						usr.ninup()
						usr.genup()
						usr.makeJounin()
						usr.makeHunter()
						usr.makeChuunin()
						usr.Skills()
					if(usr.random == 2)
						usr.taiexp += rand(100,500)
						usr.ninexp += rand(100,500)
						usr.genexp += rand(100,500)
						usr<<"You punch the log with weights on."
						usr.taiup()
						usr.ninup()
						usr.genup()
						usr.makeJounin()
						usr.Skills()
						usr.makeHunter()
						usr.makeChuunin()
					else
						usr.exp += rand(300,500)
						usr.Levelup()
						usr.health -= 100
						usr.doing = 1
						usr.Skills()
						usr.makeJounin()
						usr.makeHunter()
						usr.makeChuunin()
						if(usr)
							usr.doing = 0
						else
							return

mob
	Move()
		if(src.Moveing || src.Frozen )
			return
		else
			src.Moveing = 1
			..()
			if(src.onwater)
				src.WATER()
			sleep(src.Move_Delay)
			src.Moveing = 0
			if(!src.Mountain)
				if(src.Weights)
					usr.Move_Delay=10
					if(src.health<2)
						src<<"You cannot move you are too tired... Rest please!!!"
						src.Frozen=1
						return
					src.health -= 2
					src.Skills()
					if(src.maxhealth<=5000000)
						src<<"Your stamina increased!"
						src.maxhealth += rand(1,5)
					else
						usr<<"You have reached your Stam cap."
					if(src.health <= 0)
						src.Death(src)
						src.dead=1

mob/var/Kyuubiget=0

mob
	var{L2=0;L3=0;L4=0;L5=0;L6=0;L7=0;L8=0;L9=0;L10=0;L11=0;L12=0;L13=0;L14=0;L15=0;L16=0}
	proc
		Skills()
			src.SE()




		SE()
			if(!src.L8)
				if(src.rank == "Student")
					return
				if(src.Mtai >=5000)
					src << "<B><font color = blue>You learned Sennen Goroshi!"
					src.verbs += new /mob/pain/verb/SennenGoroshi()
					src.L8 = 1
			else ..()



mob/var/list
	V
mob
	proc
		AutoSave()
			if(src.cansave)
				src.SaveK()
				spawn(3000)
					src.AutoSave()
mob
	proc
		SaveK()
			if(src.cansave)
				var/savefile/F = new("players/[src.key].sav")
				src.V = src.verbs
				src.xco = src.x
				src.yco = src.y
				src.zco = src.z
				Write(F)
				src << "<font color=red><b>Your game has been saved!"


mob
	verb
		Savenow()
			set name ="Save"
			if(usr.cansave)
				var/savefile/F = new("players/[usr.key].sav")
				usr.V = usr.verbs
				usr.xco = usr.x
				usr.yco = usr.y
				usr.zco = usr.z
				Write(F)
				spawn(10) usr << "<font color=red><b>Your game has been saved!"
mob
	proc
		LoadPlayer()
			if(fexists("players/[src.key].sav"))
				var/savefile/F = new("players/[src.key].sav")
				Read(F)
				for(var/stuff in src.V)
					src.verbs += stuff
				world<<"<font size=1><font color=red><B>Info: <font color=white>[src]([src.key]) has logged in..."
				src.loc = locate(xco,yco,zco)
				client.view=6
				src.OOC = 1
				src.cansave=1
				src.Frozen = 0
				src.AutoSave()
				src.logincrap()

mob
	proc
		logincrap()
			if(src.hasdog)
				for(var/mob/pet/P in src.contents)
					if(P)
						P.owner=src
						if(P.owner==src)
							P.owned=1
							P.name=src.dogname
							P.tai=src.dogtai
							P.maxhealth=src.dogmaxhealth
							P.health=P.maxhealth
							P.named=1
			for(var/obj/shibari/K in world)
				if(K.owner==src)
					del(K)
			for(var/obj/shibaritrail/T in world)
				if(T.owner==src)
					del(T)
			if(src.taiexp>=1000)
				src.taiexp=0
			if(src.ninexp>=100)
				src.ninexp=0
			if(src.genexp>=100)
				src.genexp=0
			if(src.Shukkaku==1)
				src.CS=0
				src.bit=0
				src.Kyuubi=0
			if(src.Kyuubi==1)
				src.CS=0
				src.bit=0
			src.overlays-='kyuu.dmi'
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
			if(src.Mchakra>=1000000)
				src.Mchakra=1000000
			if(src.maxhealth>=5000000)
				src.maxhealth=5000000
			if(src.taiexp>=101)
				src.taiup()
				src.taiexp=0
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

mob/var/tmp
	controling=0


client
	North()
		if(usr.controling)
			for(var/mob/puppet/P in view(25))
				if(!P.Frozen)
					step(P,NORTH)
					return
		if(!usr.Moveing)
			if(!usr.Frozen)
				if(usr.Mountain&&!usr.Weights)
					step(usr,NORTH)
				if(usr.screwed&&!usr.drunk)
					usr.random = rand(1,3)
					if(usr.random == 1)
						step(usr,EAST)
					if(usr.random == 2)
						step(usr,NORTHEAST)
					if(usr.random == 3)
						step(usr,SOUTHWEST)
				if(usr.drunk&&!usr.screwed)
					usr.random = rand(1,4)
					if(usr.random == 1)
						step(usr,NORTH)
					if(usr.random == 2)
						step(usr,NORTH)
					if(usr.random == 4)
						step(usr,NORTH)
					if(usr.random == 3)
						step(usr,NORTHWEST)
				else
					step(usr,NORTH)
			else
				..()

		else
			return 0
	South()
		if(usr.controling)
			for(var/mob/puppet/P in view(25))
				if(!P.Frozen)
					step(P,SOUTH)
					return
		if(!usr.Moveing)
			if(!usr.Frozen)
				if(usr.Mountain&&!usr.Weights)
					step(usr,SOUTH)
				if(usr.screwed&&!usr.drunk)
					usr.random = rand(1,3)
					if(usr.random == 1)
						step(usr,WEST)
					if(usr.random == 2)
						step(usr,SOUTHEAST)
					if(usr.random == 3)
						step(usr,NORTHWEST)
				if(usr.drunk&&!usr.screwed)
					usr.random = rand(1,4)
					if(usr.random == 1)
						step(usr,SOUTH)
					if(usr.random == 2)
						step(usr,SOUTH)
					if(usr.random == 4)
						step(usr,SOUTH)
					if(usr.random == 3)
						step(usr,SOUTHEAST)
				else
					step(usr,SOUTH)
			else
				..()

		else
			return 0
	East()
		if(usr.controling)
			for(var/mob/puppet/P in view(25))
				if(!P.Frozen)
					step(P,EAST)
					return
		if(!usr.Moveing)
			if(!usr.Frozen)
				if(usr.Mountain)
					return
				if(usr.screwed&&!usr.drunk)
					usr.random = rand(1,3)
					if(usr.random == 1)
						step(usr,WEST)
					if(usr.random == 2)
						step(usr,NORTHEAST)
					if(usr.random == 3)
						step(usr,SOUTHWEST)
				if(usr.drunk&&!usr.screwed)
					usr.random = rand(1,4)
					if(usr.random == 1)
						step(usr,EAST)
					if(usr.random == 2)
						step(usr,EAST)
					if(usr.random == 4)
						step(usr,EAST)
					if(usr.random == 3)
						step(usr,NORTHEAST)
				else
					step(usr,EAST)
			else
				..()

		else
			return 0
	West()
		if(usr.controling)
			for(var/mob/puppet/P in view(25))
				if(!P.Frozen)
					step(P,WEST)
					return
		if(!usr.Moveing)
			if(!usr.Frozen)
				if(usr.Mountain&&!usr.Weights)
					return
				if(usr.screwed&&!usr.drunk)
					usr.random = rand(1,3)
					if(usr.random == 1)
						step(usr,NORTH)
					if(usr.random == 2)
						step(usr,SOUTHEAST)
					if(usr.random == 3)
						step(usr,NORTHEAST)
				if(usr.drunk&&!usr.screwed)
					usr.random = rand(1,4)
					if(usr.random == 1)
						step(usr,WEST)
					if(usr.random == 2)
						step(usr,WEST)
					if(usr.random == 4)
						step(usr,WEST)
					if(usr.random == 3)
						step(usr,SOUTHWEST)
				else
					step(usr,WEST)
			else
				..()
		else
			return 0
	Northeast()
		if(usr.controling)
			for(var/mob/puppet/P in view(25))
				if(!P.Frozen)
					step(P,NORTHEAST)
					return
		if(!usr.Moveing)
			if(!usr.Frozen)
				if(usr.Mountain)
					return
				if(usr.screwed&&!usr.drunk)
					usr.random = rand(1,3)
					if(usr.random == 1)
						step(usr,EAST)
					if(usr.random == 2)
						step(usr,NORTH)
					if(usr.random == 3)
						step(usr,SOUTH)
				if(usr.drunk&&!usr.screwed)
					usr.random = rand(1,4)
					if(usr.random == 1)
						step(usr,NORTHEAST)
					if(usr.random == 2)
						step(usr,NORTHEAST)
					if(usr.random == 3)
						step(usr,NORTH)
					if(usr.random == 4)
						step(usr,NORTHEAST)
				else
					step(usr,NORTHEAST)
			else
				..()

		else
			return 0
	Northwest()
		if(usr.controling)
			for(var/mob/puppet/P in view(25))
				if(!P.Frozen)
					step(P,NORTHWEST)
					return
		if(!usr.Moveing)
			if(!usr.Frozen)
				if(usr.Mountain)
					return
				if(usr.screwed&&!usr.drunk)
					usr.random = rand(1,3)
					if(usr.random == 1)
						step(usr,EAST)
					if(usr.random == 2)
						step(usr,WEST)
					if(usr.random == 3)
						step(usr,NORTH)
				if(usr.drunk&&!usr.screwed)
					usr.random = rand(1,4)
					if(usr.random == 1)
						step(usr,NORTHWEST)
					if(usr.random == 2)
						step(usr,NORTHWEST)
					if(usr.random == 4)
						step(usr,NORTHWEST)
					if(usr.random == 3)
						step(usr,WEST)
				else
					step(usr,NORTHWEST)
			else
				..()

		else
			return 0
	Southeast()
		if(usr.controling)
			for(var/mob/puppet/P in view(25))
				if(!P.Frozen)
					step(P,SOUTHEAST)
					return
		if(!usr.Moveing)
			if(!usr.Frozen)
				if(usr.Mountain)
					return
				if(usr.screwed&&!usr.drunk)
					usr.random = rand(1,3)
					if(usr.random == 1)
						step(usr,EAST)
					if(usr.random == 2)
						step(usr,NORTHEAST)
					if(usr.random == 3)
						step(usr,SOUTHWEST)
				if(usr.drunk&&!usr.screwed)
					usr.random = rand(1,4)
					if(usr.random == 1)
						step(usr,SOUTHEAST)
					if(usr.random == 2)
						step(usr,SOUTHEAST)
					if(usr.random == 4)
						step(usr,SOUTHEAST)
					if(usr.random == 3)
						step(usr,SOUTH)
				else
					step(usr,SOUTHEAST)
			else
				..()

		else
			return 0
	Southwest()
		if(usr.controling)
			for(var/mob/puppet/P in view(25))
				if(!P.Frozen)
					step(P,SOUTHWEST)
					return
		if(!usr.Moveing)
			if(!usr.Frozen)
				if(usr.Mountain)
					return
				if(usr.screwed&&!usr.drunk)
					usr.random = rand(1,3)
					if(usr.random == 1)
						step(usr,EAST)
					if(usr.random == 2)
						step(usr,NORTHEAST)
					if(usr.random == 3)
						step(usr,WEST)
				if(usr.drunk&&!usr.screwed)
					usr.random = rand(1,4)
					if(usr.random == 1)
						step(usr,SOUTHWEST)
					if(usr.random == 2)
						step(usr,SOUTHWEST)
					if(usr.random == 4)
						step(usr,SOUTHWEST)
					if(usr.random == 3)
						step(usr,WEST)
				else
					step(usr,SOUTHWEST)
			else
				..()
		else
			return 0
world/proc
	AutoReboot()
		set background=1
		world << "<center><b><font size=3><font color=blue>World Auto Rebooting in 30 seconds. Save!"
		sleep(250)
		world << "<center><b><font size=3><font color=blue>Reboot in 5"
		sleep(10)
		world << "<center><b><font size=3><font color=blue>4"
		sleep(10)
		world << "<center><b><font size=3><font color=blue>3"
		sleep(10)
		world << "<center><b><font size=3><font color=blue>2"
		sleep(10)
		world << "<center><b><font size=3><font color=blue>1"
		sleep(10)
		world.Reboot()
		spawn(36000)
			src.AutoReboot()

world/proc
	AutoRepop()
		set background=1
		world.Repop()
		spawn(600)
			world.AutoRepop()
mob/var
	WarringV1=""
	WarringV2=""
world/proc
	WarCheck1()
		set background=1
		for(var/mob/E in world)
			if(E.war==1&&E.inwar1==1)
				E.WarringV1="[E.Village]"
			if(E.war==1&&E.inwar2==1)
				E.WarringV2="[E.Village]"
				world<<"<b><font size=2>[E.WarringV1] is fighting [E.WarringV1]"
				spawn(600)
					WarCheck1()

world/proc
	WarCheck2()
		set background=1
		for(var/mob/E in world)
			if(E.z==19&&E.WarringV1>>E.WarringV2)
				world<<"<b> <font size=2>[E.WarringV1] has defeated [E.WarringV2]"
				spawn(600)
					WarCheck2()
			if(E.z==19&&E.WarringV1<<E.WarringV2)
				world<<"<b><font size=2> [E.WarringV2] has defeated [E.WarringV1]"
				spawn(600)
					WarCheck2()