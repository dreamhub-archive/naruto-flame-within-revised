turf/Raiga
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("Are you sure you would like to be a Raiga?", "Raiga") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"You now have to power to control the Thunder jutsus!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 0
				usr.Raiga = 1
				usr.Kisame = 0
				usr.Zetsu = 0
				usr.Clan = "Raiga"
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
turf/Pein
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("Are you sure you would like to be a Pein?", "Pein") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"You Can Now Use The Legendary Rinnegan"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 0
				usr.Raiga = 0
				usr.Pein = 1
				usr.Kisame = 0
				usr.Zetsu = 0
				usr.Clan = "Pein"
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
turf/Namikaze
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("Are you sure you would like to be a Namikaze?", "Namikaze") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"You Have The Blood Of The Hokage In Your Veins"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 0
				usr.Raiga = 0
				usr.Pein = 0
				usr.Namikaze = 1
				usr.Kisame = 0
				usr.Zetsu = 0
				usr.Clan = "Namikaze"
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

mob/npc/Raiga
	name = "Raiga"
	icon = 'Raigaclan.dmi'
	PK = 0
	health = 99999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Raiga"
			switch (input("Are You in my clan???","Raiga")in list ("Yes","No"))
				if("Yes")
					if(usr.Raiga&&usr.Mgen >= 1000)
						usr<<"<B><font color = blue>u learned Kirigakure"
						usr.verbs += new /mob/mist/verb/KirigakurenoJutsu()
					else
						usr<<"u need 1k gen to learn Kirigakure"
					if(usr.Raiga&&usr.Mgen >= 1100)
						usr<<"<B><font color = blue>u learned Suirou no jutsu"
						usr.verbs += new /mob/suiton/verb/SuirouNoJutsu()
					else
						usr<<"u need 1.1k de gen to learn Suirou no jutsu"
					if(usr.Raiga&&usr.Mnin >= 1000)
						usr<<"<B><font color = blue>u learned Raikyuu no Jutsu"
						usr.verbs += new /mob/rai/verb/Raikyuu()
					else
						usr<<"u need 1k de nin to learn Raikyuu no Jutsu"
					if(usr.Raiga&&usr.Mnin >= 1150)
						usr<<"<B><font color = blue>u learned Rairyuu no Tatsumaki"
						usr.verbs += new /mob/rai/verb/RairyuuNoTatsumaki()
					else
						usr<<"u need 1150k nin to learn Rairyuu no Tatsumaki"
					if(usr.Raiga&&usr.Mnin >= 1500)
						usr<<"<B><font color = blue>u learned Rai no Jutsu"
						usr.verbs += new /mob/rai/verb/RaiArmor()
					else
						usr<<"u need 1,5k de nin to learn Rai no Jutsu"
					if(usr.Raiga&&usr.Mnin >= 2000&&usr.Mgen >=2000&&usr.Mtai >=2000)
						usr<<"<B><font color = blue>u gained Ranmaru Doujutsu"
						usr.verbs += new /mob/ranmaru/verb/Ranmaru()
					else
						usr<<"u need 2k de nin, tai e gen to gain Ranmaru Doujutsu"
					if(usr.Raiga&&usr.Mgen >=1500)
						usr<<"<b><font color=blue>You learned Mizu Bunshin No Jutsu."
						usr.verbs += new /obj/bunshins/SuitonBunshinnojutsu/verb/SuitonBunshinNoJutsu()
					else
						usr<<"You need 1.5k de gen to learn Mizu Bunshin No Jutsu."
					if(usr.Raiga&&usr.Mtai >= 3000)
						usr<< "<B><font color = blue> u learned Raigeki no Yoroi!"
						usr.verbs += new /mob/raiga/verb/raigeki()
					else
						usr<<"u need 3k tai to learn Raigeki no Yoroi!"
				if("No")
					usr<<"Get away now!"
mob/npc/Pain
	name = "Pein"
	icon = 'Painclan.dmi'
	PK = 0
	health = 99999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Pein"
			switch (input("What Do You Want","Pein")in list ("Teach me Rinnegan","Forget It"))
				if("Teach me Rinnegan")
					if(usr.Pein&&usr.Mnin >= 3000&&usr.Mgen >=3000&&usr.Mtai >=10000)
						usr<<"<B><font color = blue>You learned Rinnegan"
						usr.verbs += new /mob/rinnegan/verb/Rinnegan()
					else
						usr<<"You need 3k nin, gen and tai to learn Rinnegan"
					if(usr.Pein&&usr.Mgen >= 1000)
						usr<<"<B><font color = blue>You learned Suirou no jutsu"
						usr.verbs += new /mob/suiton/verb/SuirouNoJutsu()
					else
						usr<<"You need 1k gen to learn Suirou no jutsu"
					if(usr.Pein&&usr.Mtai >= 1500)
						usr<<"<B><font color = blue>You learned Jouro Senban"
						usr.verbs += new /mob/rain/verb/JouroSenban()
					else
						usr<<"You need 1.5k tai to learn Jouro Senban"
					if(usr.Pein&&usr.Mnin >= 5000)
						usr<<"<B><font color = blue>You learned Summon Slug"
						usr.contents += new /obj/Slug_Summoning_Scroll
					else
						usr<<"You Need 5k nin to learn summon slug"
					if(usr.Pein&&usr.Mnin >= 5000)
						usr<<"<B><font color = blue>You Learned Summon Frog"
						usr.contents += new /obj/Frog_Summoning_Scroll
					else
						usr<<"You Need 5k nin to learn summon frog"
					if(usr.Pein&&usr.Mnin >= 10000)
						usr<<"<B><font color = blue>You Learned Summon Snake"
						usr.contents += new /obj/Big_Snake_Scroll
					else
						usr<<"You need 10k nin to learn Summon Snake"
					if(usr.Pein&&usr.Mnin >= 5000)
						usr<<"<B><font color = blue>You Learned Summon Bees"
						usr.contents += new /obj/Bee_Summoning_Scroll
					else
						usr<<"You Need 5k non to learn summon bee"
					if(usr.Pein&&usr.Mnin >= 5000)
						usr<<"<B><font color = blue>You Learned To summon dog"
						usr.contents += new /obj/Dog_Summoning_Scroll
					else
						usr<<"You need 5k nin to Summon dog"
					if(usr.Pein&&usr.Mnin >= 3000)
						usr<<"<B><font color = blue>You Learned Katon Karyuu Endan"
						usr.verbs += new /mob/katon/verb/KatonKaryuuEndan()
					else
						usr<<"You need 3k nin to learn Katon Karyuu Endan"
					if(usr.Pein&&usr.Mtai >= 5000)
						usr<<"<B><font color = blue>You Learn DoroDorno"
						usr.verbs += new /mob/doton/verb/Doroudorno()
					else
						usr<<"You need 5k tao to learn DoroDorno"
					if(usr.Pein&&usr.Mtai >= 7000)
						usr<<"<B><font color = blue>You learned chakra gates(lotus)"
						usr.verbs += new /mob/Lee/verb/Lotus()
					else
						usr<<" You need 7k tai to learn chakra gates"
					if(usr.Pein&&usr.Mnin >= 3000)
						usr<<"<B><font color = blue>You learned Shadow no Jutsu"
						usr.verbs += new /mob/nara/verb/ShadowNoJutsu()
					else
						usr<<" You need 3k nin to learn Shadow no Jutsu"
				if("Forget It")
					usr<<"Get out of my face!"
mob/npc/Namikaze
	name = "Namikaze"
	icon = 'clan_namikaze.dmi'
	PK = 0
	health = 9999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Namikaze"
			switch(input("Hello my friend",text) in list ("I'm Namikaze too!","Forget it"))
				if("I'm Namikaze too!")
					if(usr.Namikaze == 1)
						usr<<"Hello fellow clan memeber, welcome to our house."
						if(usr.Namikaze&&usr.Mgen >=4000)
							usr << "<B><font color = blue>You have learned Kage Blinding no jutsu!"
							usr.verbs += new /mob/nara/verb/kageblind()
						else
							usr<<"You need 4k gen to learn Kage blinding no jutsu!."
						if(usr.Namikaze&&usr.Mgen>=5000&&usr.Mtai>=5000&&usr.Mnin>=5000)
							usr<<"<b><font color=blue> You have learned Namikaze Bunshin!"
							usr.verbs += new /obj/bunshins/ultimatebunshin/verb/ultimatebunshin()
						else
							usr<<"You need 5k Tai, Nin and Gen to learn Namikaze Bunshin."
						if(usr.Namikaze&&usr.Mnin >= 3000)
							usr<<"<B><font color = blue>You learned Katon Karyuu Endan"
							usr.verbs += new /mob/katon/verb/KatonKaryuuEndan()
						else
							usr<<"You need 3k nin to learn Katon Karyuu Endan"
						if(usr.Namikaze&&usr.Mnin >=2500&&usr.Mgen >= 2500)
							usr << "<B><font color = blue>You learned Kage Teleport No Jutsu!!"
							usr.verbs += new /mob/nara/verb/kageteleport()
						else
							usr<<"You need 2,5k Ninand gen to learn Kage Teleport no Jutsu"
						if(usr.Namikaze&&usr.Mnin >=2000)
							usr << "<B><font color = blue>You learned  Suirou no jutsu!"
							usr.verbs += new /mob/suiton/verb/SuirouNoJutsu()
						else
							usr<<"You need 2k nin to learn Suirou no jutsu."
						if(usr.Namikaze&&usr.Mnin >=3000)
							usr << "<B><font color = blue>You learned Yami Teleport!"
							usr.verbs += new /mob/Dark/verb/YamiTeleport()
						else
							usr<<"You need 3k nin to learn Yami Teleport."
						if(usr.Namikaze&&usr.Mnin >=4000)
							usr << "<B><font color = blue>You learned Hokage Rasengan!"
							usr.verbs += new /mob/jutsu/verb/HokageRasengan()
						else
							usr<<"You need 4k nin to learn Hokage Rasengan."
						if(usr.Namikaze&&usr.Mnin >= 5000)
							usr << "<B><font color = blue>You have acquired Ultimate Rasengan!!"
							usr.verbs += new /mob/jutsu/verb/UltimateRasengan()
						else
							usr<<"You need 5k Nin to learn Ultimate Rasengan"
						if(usr.Namikaze&&usr.Mnin >=1000)
							usr << "<B><font color = blue>You Learned Fire Armor"
							usr.verbs += new /mob/uchiha/verb/FireArmor()
						else
							usr <<"You need 1k nin to learn Fire Armor"
						if(usr.Namikaze&&usr.Mnin>=5000)
							usr << "<B><font color = blue>You learned Frog Summons!!"
							usr.contents += new /obj/Frog_Summoning_Scroll
						else
							usr<<"You need 5k Nin to learn Frog Summons."
					else
						usr<<"Lier leave my house NOW!"
				if("Forget it")
					usr<<"You are a fool"

obj
	raigadoujutsu
		icon='Byavermelho.dmi'
mob/ranmaru
	verb
		Ranmaru()
			set category = "Doujutsu"
			set name = "Ranmaru"
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(!usr.bya&&usr.bya1) // If the mob's firing var is one...
				var/obj/raigadoujutsu/B = new /obj/raigadoujutsu
				usr.dir=SOUTH
				B.loc = usr.loc
				usr.overlays += 'Byavermelho.dmi'
				usr.overlays += 'ranmaruthing.dmi'
				flick("1",B)
				view()<<"<font size=1><font face=Comic Sans MS><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#f5f5f5>R</FONT><FONT COLOR=#e4eff2>a</FONT><FONT COLOR=#d2e7ee>n</FONT><FONT COLOR=#bfe0ea>m</FONT><FONT COLOR=#add8e6>a</FONT><FONT COLOR=#b1d4df>r</FONT><FONT COLOR=#b5cfd7>u</FONT>"
				view()<<"[usr]'s Eyes turn into red"
				usr.tai = usr.tai*2
				usr.nin = usr.nin*2
				usr.gen = usr.gen*2
				usr.bya=1
				usr.byaU += 1
				usr.verbs += /mob/ranmaru/verb/RanmaruSearch
				usr.verbs += /mob/raiga/verb/Illuminate
				usr.verbs += /mob/jutsu/verb/KAI
				usr.verbs += /mob/nara/verb/kageblind
				usr.verbs += /obj/bunshins/ultimatebunshin/verb/ultimatebunshin
				usr.overlays -= 'Byavermelho.dmi'
				sleep(13)
				del(B)
				return
			else
				if(usr.bya)
					usr<<"You release Ranmaru."
					usr.overlays -= 'ranmaruthing.dmi'
					usr.verbs -= /mob/ranmaru/verb/RanmaruSearch
					usr.verbs -= /mob/raiga/verb/Illuminate
					usr.verbs -= /mob/jutsu/verb/KAI
					usr.verbs -= /mob/nara/verb/kageblind
					usr.verbs -= /obj/bunshins/ultimatebunshin/verb/ultimatebunshin
					usr.tai = usr.Mtai
					usr.bya = 0
					usr.icon_state=""
					return

		RanmaruSearch()
			set category = "Doujutsu"
			set name = "Search"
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

obj
	paindoujutsu
		icon='Rinnegan.dmi'
mob/rinnegan
	verb
		Rinnegan()
			set category = "Doujutsu"
			set name = "Rinnegan"
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(!usr.bya&&usr.bya1) // If the mob's firing var is one...
				var/obj/paindoujutsu/B = new /obj/paindoujutsu
				usr.dir=SOUTH
				B.loc = usr.loc
				usr.overlays += 'Rinnegan.dmi'
				usr.overlays += 'rinneganthing.dmi'
				flick("1",B)
				view()<<"<font size=1><font face=Comic Sans MS><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#f5f5f5>R</FONT><FONT COLOR=#e4eff2>i</FONT><FONT COLOR=#d2e7ee>n</FONT><FONT COLOR=#bfe0ea>n</FONT><FONT COLOR=#add8e6>e</FONT><FONT COLOR=#b1d4df>g</FONT><FONT COLOR=#b5cfd7>a</FONT><FONT COLOR=#b5cfd7>n</FONT>"
				view()<<"[usr]'s pupils dialate to legendary doujutsu"
				usr.tai = usr.tai*3
				usr.nin = usr.nin*3
				usr.gen = usr.gen*3
				usr.bya=1
				usr.byaU += 1
				usr.verbs += /mob/pain/verb/RinneganSearch
				usr.verbs += /mob/pain/verb/Rinneganfreeze
				usr.verbs += /mob/pain/verb/Counter
				usr.verbs += /mob/pain/verb/Illuminate
				usr.verbs += /obj/bunshins/ultimatebunshin/verb/ultimatebunshin
				usr.overlays -= 'Rinnegan.dmi'
				sleep(13)
				del(B)
				usr.bya1=1
				return
			else
				if(usr.bya)
					usr<<"You release Rinnegan."
					usr.overlays -= 'Rinnegan.dmi'
					usr.overlays -= 'rinneganthing.dmi'
					usr.verbs -= /mob/pain/verb/RinneganSearch
					usr.verbs -= /mob/pain/verb/Rinneganfreeze
					usr.verbs -= /mob/pain/verb/Counter
					usr.verbs -= /mob/pain/verb/Illuminate
					usr.verbs -= /obj/bunshins/ultimatebunshin/verb/ultimatebunshin
					usr.tai = usr.Mtai
					usr.nin = usr.Mnin
					usr.gen = usr.Mgen
					usr.bya = 0
					usr.icon_state=""
					return
mob/pain
	verb
		Rinneganfreeze(mob/M in oview(3)) // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Rinnegan Freeze"
			if(usr.firing)
				return
			if(M.PK==0)
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.PK==0)
				usr<<"NON PK ZONE!"
				return
			if(M)
				if(M.froze)
					usr << "Their already froze.."
					return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			else // If the firing var isn't 1...
				M<<"Your frozen by [usr]'s Rinnegan."
				usr<<"You froze [M] with your Rinnegan"
				var/Sleeptime = round(usr.gen/10)
				if(Sleeptime <= 1)
					Sleeptime = 55
					M.froze = 1
					M.Frozen = 1
					sleep(Sleeptime)
					if(M)
						M<<"You break out of [usr]'s Rinnegan freeze."
						usr<<"[M] is free from your Rinnegan!"
						M.froze = 0
						M.Frozen = 0
					sleep(8)
				else
					M.froze = 1
					M.Frozen = 1
					sleep(Sleeptime)
					if(M)
						M<<"You break out of [usr]'s Rinnegan freeze."
						usr<<"[M] is free from your Rinnegan!"
						M.froze = 0
						M.Frozen = 0
					sleep(8)
				sleep(100)
				if(M)
					M.froze=0
mob/pain
	verb
		Rinneganilluminate() // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Illuminate"
			if(usr.illuminating)
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			usr.illuminating=1
			for(var/mob/npcs/Bunshin/B in world)
				if(usr.Mnin <= 25&&usr.Mgen <= 15&&usr.Mtai <= 20)
					usr << "Sorry not strong enough......"
					return
mob/pain
	verb
		Counter() // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Rinnegan Counter"
			if(usr.firing)
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.counter==0)
				usr.counter=1
				view()<<"<font color=silver><b><font face=Comic Sans MS>[usr]: Counter!!"
				usr.overlays += 'Rinnegancounter.dmi'
				sleep(30)
				usr.counter=0
				usr.overlays -= 'Rinnegancounter.dmi'
			else
				usr<<"Counter is already active."

		RinneganSearch()
			set category = "Doujutsu"
			set name = "Search"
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
mob/pain
	verb
		Illuminate() // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Illuminate"
			if(usr.illuminating)
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			usr.illuminating=1
			for(var/mob/npcs/Bunshin/B in world)
				if(usr.Mnin <= 25&&usr.Mgen <= 15&&usr.Mtai <= 20)
					usr << "Sorry not strong enough......"
					return
				else
					var/image/I = image('Bun.dmi',B,"googa")
					src << I
					usr.illu = 1
			for(var/mob/npcs/KBunshin/K in world)
				if(usr.Mnin <= 100&&usr.Mgen <= 111&&usr.Mtai <= 100)
					usr << "no......"
					return
				else
					var/image/I = image('Bun.dmi',K,"googa")
					src << I
					usr.illu = 1
			for(var/mob/M in oview(10))
				M.invisibility = 0
				M.overlays += 'Bun.dmi'
				sleep(30)
				M.overlays -= 'Bun.dmi'
				if(M.kawa)
					M.overlays += 'Bun.dmi'
					sleep(30)
					M.overlays -= 'Bun.dmi'
			sleep(30)
			usr.illuminating=0
mob/raiga
	verb
		Illuminate() // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Illuminate"
			if(usr.illuminating)
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			usr.illuminating=1
			for(var/mob/npcs/Bunshin/B in world)
				if(usr.Mnin <= 25&&usr.Mgen <= 15&&usr.Mtai <= 20)
					usr << "Sorry not strong enough......"
					return
				else
					var/image/I = image('Bun.dmi',B,"googa")
					src << I
					usr.illu = 1
			for(var/mob/npcs/KBunshin/K in world)
				if(usr.Mnin <= 100&&usr.Mgen <= 111&&usr.Mtai <= 100)
					usr << "no......"
					return
				else
					var/image/I = image('Bun.dmi',K,"googa")
					src << I
					usr.illu = 1
			for(var/mob/M in oview(10))
				M.invisibility = 0
				M.overlays += 'Bun.dmi'
				sleep(30)
				M.overlays -= 'Bun.dmi'
				if(M.kawa)
					M.overlays += 'Bun.dmi'
					sleep(30)
					M.overlays -= 'Bun.dmi'
			sleep(30)
			usr.illuminating=0


obj
	bunshins
		ultimatebunshin
			verb/ultimatebunshin()
				set name = "Ultimate Bunshin no jutsu"
				set desc = "Create a clone of water that can attack"
				set category = "NinJutsu"
				usr.Handseals()
				if(usr.chakra <= 20000)
					usr << "Not enough chakra!"
					return
				if (usr.firing)
					return
				if(usr.froze)
					usr<<"Your frozen"
					return
				if(usr.resting)
					usr<<"Not while resting"
					return
				if(usr.meditating)
					usr<<"Not while meditating"
					return
				if(usr.Frozen)
					usr<<"Your frozen"
					return
				if(usr.caught)
					usr<<"Your captured"
					return
				if(usr.captured)
					usr<<"Your captured"
					return
				if(usr.PK==0)
					usr<<"NON PK ZONE!"
					return
				if(!usr.handseals)
					return
				else
					usr.KillBunshin()
					usr.firing=1
					view() << "<font color=silver><b><font face=Comic Sans MS>[usr] says:Ultimate Bunshin no Jutsu!!"
					var/mob/npcs/KBunshin/S = new /mob/npcs/KBunshin
					usr.sunaU += 1
					usr.Chakragain()
					usr.Sbunshin += 1
					if(S)
						S.original = usr
						S.name = "[usr.name]"
						S.icon = usr.icon
						S.overlays += usr.overlays
						S.loc = locate(usr.x, usr.y - 1, usr.z)
						S.tai = usr:tai*10
						S.health = 25000000
						usr.chakra -= 20000
					sleep(20)
					usr.firing=0
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
								else
									usr.ChakraC+=ccgain
									usr<<"[usr] you gained [ccgain] Chakra control..."
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
								else
									usr.ChakraC+=ccgain
									usr<<"[usr] you gained [ccgain] Chakra control..."
mob/jutsu
	verb
		HokageRasengan()
			set category = "NinJutsu"
			set name = "Hokage Rasengan"
			if (usr.ingat)
				return
			if(usr.PK==0)
				usr<<"NON PK ZONE!"
				return
			if (usr.intank)
				return
			if (usr.Kaiten)
				return
			if (usr.sphere)
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.inso)
				return
			if (usr.firing)
				return
			if(Rasenganon)
				usr <<"Your already using Hokage Rasengan!"
				return
			else
				var/damage = input("How much chakra would you like to put in?")as num
				if(usr.RasenganU >= 30)
					if(damage <= 9999)
						usr<<"You must put at least 10000 chakra into it!!"
						return
					if(damage >= usr.chakra)
						usr<<"You put to much energy into the rasengan and lose control of it!"
						return
					else
						view() << "<FONT SIZE=+1><FONT COLOR=#0000ff>H</FONT><FONT COLOR=#0000ef>o</FONT><FONT COLOR=#0000df>k</FONT><FONT COLOR=#0000ce>a</FONT><FONT COLOR=#0000bd>g</FONT><FONT COLOR=#0000ac>e</FONT><FONT COLOR=#00009c> </FONT><FONT COLOR=#00008b>R</FONT><FONT COLOR=#00259c>a</FONT><FONT COLOR=#0049ac>s</FONT><FONT COLOR=#006ebd>e</FONT><FONT COLOR=#0092ce>n</FONT><FONT COLOR=#00b7df>g</FONT><FONT COLOR=#00dbef>a</FONT><FONT COLOR=#00ffff>n</FONT></FONT> "
						usr.OodamaRasenganU += 1
						usr.chakra -= damage
						usr.RasenganD = damage*10.0
						usr.Rasenganon = 1
						usr.firing = 1
						usr.Chakragain()
						usr.overlays += 'hokagerasengan.dmi'
						usr.icon_state = ""
						RD
							if(!usr.battlingRC)
								RasenganD -= rand(1000,2000)
							if(usr.RasenganD <= 1&&!usr.battlingRC)
								usr << "Your Hokage Rasengan runs out of energy"
								usr.RasenganD = 0
								usr.Rasenganon = 0
								usr.overlays -= 'hokagerasengan.dmi'
								usr.overlays -= 'hokagerasengan.dmi'
								usr.overlays -= 'hokagerasengan.dmi'
								usr.overlays -= 'hokagerasengan.dmi'
								usr.overlays -= 'hokagerasengan.dmi'
								usr.firing = 0
								return
							else
								sleep(6)
								goto RD
				else
					usr.random = rand (1,3)
					if(usr.random == 1||usr.random == 2)
						if(damage <= 9999)
							usr<<"You must put at least 10000 chakra into it!!"
							return
						if(damage >= usr.chakra)
							usr<<"You put to much energy into the rasengan and lose control of it!"
							return
						else
							view() << "<FONT SIZE=+1><FONT COLOR=#0000ff>H</FONT><FONT COLOR=#0000ef>o</FONT><FONT COLOR=#0000df>k</FONT><FONT COLOR=#0000ce>a</FONT><FONT COLOR=#0000bd>g</FONT><FONT COLOR=#0000ac>a</FONT><FONT COLOR=#00009c> </FONT><FONT COLOR=#00008b>R</FONT><FONT COLOR=#00259c>a</FONT><FONT COLOR=#0049ac>s</FONT><FONT COLOR=#006ebd>e</FONT><FONT COLOR=#0092ce>n</FONT><FONT COLOR=#00b7df>g</FONT><FONT COLOR=#00dbef>a</FONT><FONT COLOR=#00ffff>n</FONT></FONT> "
							usr.Rasenganon = 1
							usr.OodamaRasenganU += 1
							usr.chakra -= damage
							usr.RasenganD = damage*10.0
							usr.Chakragain()
							usr.firing = 1
							usr.overlays += 'hokagerasengan.dmi'
							usr.icon_state = ""
							RD
								if(!usr.battlingRC)
									RasenganD -= rand(1000,2000)
								if(usr.RasenganD <= 1)
									usr << "Your Oodama Rasengan runs out of energy"
									usr.RasenganD = 0
									usr.overlays -= 'hokagerasengan.dmi'
									usr.overlays -= 'hokagerasengan.dmi'
									usr.overlays -= 'hokagerasengan.dmi'
									usr.overlays -= 'hokagerasengan.dmi'
									usr.overlays -= 'hokagerasengan.dmi'
									usr.Rasenganon = 0
									return
								else
									sleep(6)
									goto RD
					else
						usr<<"You fail to use Hokage Rasengan!"
						usr.chakra -= damage
						return
mob/jutsu
	verb
		UltimateRasengan()
			set category = "NinJutsu"
			set name = "Ultimate Rasengan"
			if (usr.ingat)
				return
			if(usr.PK==0)
				usr<<"NON PK ZONE!"
				return
			if (usr.intank)
				return
			if (usr.Kaiten)
				return
			if (usr.sphere)
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.inso)
				return
			if (usr.firing)
				return
			if(Rasenganon)
				usr <<"Your already using Ultimate Rasengan!"
				return
			else
				var/damage = input("How much chakra would you like to put in?")as num
				if(usr.RasenganU >= 30)
					if(damage <= 9999)
						usr<<"You must put at least 10000 chakra into it!!"
						return
					if(damage >= usr.chakra)
						usr<<"You put to much energy into the rasengan and lose control of it!"
						return
					else
						view() << "<FONT SIZE=+1><FONT COLOR=#0000ff>U</FONT><FONT COLOR=#0000ef>l</FONT><FONT COLOR=#0000df>t</FONT><FONT COLOR=#0000ce>i</FONT><FONT COLOR=#0000bd>m</FONT><FONT COLOR=#0000ac>a</FONT><FONT COLOR=#00009c>t</FONT><FONT COLOR=#00009c>e</FONT><FONT COLOR=#00009c> </FONT><FONT COLOR=#00008b>R</FONT><FONT COLOR=#00259c>a</FONT><FONT COLOR=#0049ac>s</FONT><FONT COLOR=#006ebd>e</FONT><FONT COLOR=#0092ce>n</FONT><FONT COLOR=#00b7df>g</FONT><FONT COLOR=#00dbef>a</FONT><FONT COLOR=#00ffff>n</FONT></FONT> "
						usr.OodamaRasenganU += 1
						usr.chakra -= damage
						usr.RasenganD = damage*20.0
						usr.Rasenganon = 1
						usr.firing = 1
						usr.Chakragain()
						usr.overlays += 'ultimaterasengan.dmi'
						usr.icon_state = ""
						RD
							if(!usr.battlingRC)
								RasenganD -= rand(1000,2000)
							if(usr.RasenganD <= 1&&!usr.battlingRC)
								usr << "Your Ultimate Rasengan runs out of energy"
								usr.RasenganD = 0
								usr.Rasenganon = 0
								usr.overlays -= 'ultimaterasengan.dmi'
								usr.overlays -= 'ultimaterasengan.dmi'
								usr.overlays -= 'ultimaterasengan.dmi'
								usr.overlays -= 'ultimaterasengan.dmi'
								usr.overlays -= 'ultimaterasengan.dmi'
								usr.firing = 0
								return
							else
								sleep(6)
								goto RD
				else
					usr.random = rand (1,3)
					if(usr.random == 1||usr.random == 2)
						if(damage <= 9999)
							usr<<"You must put at least 10000 chakra into it!!"
							return
						if(damage >= usr.chakra)
							usr<<"You put to much energy into the rasengan and lose control of it!"
							return
						else
							view() << "<FONT SIZE=+1><FONT COLOR=#0000ff>U</FONT><FONT COLOR=#0000ef>l</FONT><FONT COLOR=#0000df>t</FONT><FONT COLOR=#0000ce>i</FONT><FONT COLOR=#0000bd>m</FONT><FONT COLOR=#0000ac>a</FONT><FONT COLOR=#00009c>t</FONT><FONT COLOR=#00009c>e</FONT><FONT COLOR=#00009c> </FONT><FONT COLOR=#00008b>R</FONT><FONT COLOR=#00259c>a</FONT><FONT COLOR=#0049ac>s</FONT><FONT COLOR=#006ebd>e</FONT><FONT COLOR=#0092ce>n</FONT><FONT COLOR=#00b7df>g</FONT><FONT COLOR=#00dbef>a</FONT><FONT COLOR=#00ffff>n</FONT></FONT> "
							usr.Rasenganon = 1
							usr.OodamaRasenganU += 1
							usr.chakra -= damage
							usr.RasenganD = damage*20.0
							usr.Chakragain()
							usr.firing = 1
							usr.overlays += 'ultimaterasengan.dmi'
							usr.icon_state = ""
							RD
								if(!usr.battlingRC)
									RasenganD -= rand(1000,2000)
								if(usr.RasenganD <= 1)
									usr << "Your Ultimate Rasengan runs out of energy"
									usr.RasenganD = 0
									usr.overlays -= 'ultimaterasengan.dmi'
									usr.overlays -= 'ultimaterasengan.dmi'
									usr.overlays -= 'ultimaterasengan.dmi'
									usr.overlays -= 'ultimaterasengan.dmi'
									usr.overlays -= 'ultimaterasengan.dmi'
									usr.Rasenganon = 0
									return
								else
									sleep(6)
									goto RD
					else
						usr<<"You fail to use Ultimate Rasengan!"
						usr.chakra -= damage
						return

turf/Anko
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("Are you sure you would like to be a Anko?", "Anko") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"You now have to power of the orochimaru experiences!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 0
				usr.Raiga = 0
				usr.Anko = 1
				usr.Kisame = 0
				usr.Zetsu = 0
				usr.Clan = "Anko"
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

turf/Asuma
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("Are you sure you would like to be a Asuma?", "Asuma") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"You now have abilities to control the power of asuma bloodline!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 0
				usr.Raiga = 0
				usr.Anko = 0
				usr.Asuma = 1
				usr.Kisame = 0
				usr.Zetsu = 0
				usr.Clan = "Asuma"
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

turf/Ebisu
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("Are you sure you would like to be a Ebisu?", "Ebisu") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"You now have to power of the ebisu bloodline!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 0
				usr.Raiga = 0
				usr.Anko = 0
				usr.Ebisu = 1
				usr.Kisame = 0
				usr.Zetsu = 0
				usr.Clan = "Ebisu"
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

turf/Kurenai
	density = 1
	Click()
		if(usr.clany)
			return
		switch(input("Are you sure you would like to be a Kurenai?", "kurenai") in list ("Yes","No"))
			if("Yes")
				usr.clany = 1
				usr<<"You now have power to control the genjutsus!"
				usr.NonClan=0
				usr.Realplayer = 1
				usr.human = 0
				usr.Raiga = 0
				usr.Anko = 0
				usr.Kurenai = 1
				usr.Kisame = 0
				usr.Zetsu = 0
				usr.Clan = "Kurenai"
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

mob/npc/Kurenai
	name = "Kurenai"
	icon = 'Kurenai.dmi'
	PK = 0
	health = 99999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Kurenai"
			switch (input("Are u of my clan???","Kurenai")in list ("ya","no"))
				if("ya")
					if(usr.Kurenai&&usr.Mgen >= 2000)
						usr<<"<B><font color = blue>u learned Magen Jubaku Satsu"
						usr.verbs += new /mob/kurenai/verb/magen()
					else
						usr<<"u need 2k de gen to learn Magen Jubaku Satsu"
					if(usr.Kurenai&&usr.Mgen >= 1200)
						usr<<"<B><font color = blue>u learned Yuuhi no jutsu"
						usr.verbs += new /mob/kurenai/verb/Aura()
					else
						usr<<"u need 1.2k de gen to learn Yuuhi no jutsu"
					if(usr.Kurenai&&usr.Mnin >= 2000)
						usr<<"<B><font color = blue>u learned Ikebana no Imeeji Suru"
						usr.verbs += new /mob/kurenai/verb/ikebana()
					else
						usr<<"u need 2k de nin to learn Ikebana no Imeeji Suru"
					if(usr.Kurenai&&usr.Mgen >=1000)
						usr<<"<b><font color=blue>You learned Yuuhiaki no Jutsu."
						usr.verbs += new /mob/kurenai/verb/Yuuhiaki()
					else
						usr<<"You need 1k de gen to Yuuhiaki no Jutsu."
					if(usr.Kurenai&&usr.Mtai >=1500)
						usr <<"<B><font color = blue> u learned Flower Circle!"
						usr.verbs += new /mob/kurenai/verb/petalas()
					else
						usr << "u learned 1,5k de tai to learn Flower Circle!"
					if(usr.Kurenai&&usr.Mgen >=1000&&usr.Mnin>=1000)
						usr<<"<b><font color=blue>You have learned Shinu No Genjutsu!"
						usr.verbs += new /mob/kurenai/verb/shinu()
					else
						usr<<"You need 1k Nin & Gen to learn Shinu no Genjutsu."
					if(usr.Kurenai&&usr.Mnin >=100&&usr.Mgen >= 100)
						usr<<"<b><font color=blue> You have learned Sakura Bunshin no Jutsu!"
						usr.verbs += new /obj/bunshins/SakuraBunshin/verb/SakuraBunshin()
					else
						usr<<"You need 100 nin and gen to learn Sakura Bunshin no Jutsu."
					if(usr.Kurenai&&usr.Mgen >= 5000)
						usr << "<b><font color = blue> You have learned Flowers Kai!"
						usr.verbs += new /mob/kurenai/verb/KAIspecial()
					else
						usr <<"You need 5k gen to learn Flowers KAI!"
					if(usr.Kurenai&&usr.Mnin >= 1000&&usr.Mgen >= 1000)
						usr <<"<b><font color = blue> You have learned Kokohi no Jutsu!"
						usr.verbs += new /mob/kurenai/verb/kokohi()
					else
						usr <<"You need 1k gen and nin to learn Kokohi no Jutsu!"
					if(usr.Kurenai&&usr.Mnin >= 10000)
						usr <<"<b><font color = blue> You have learned how to infect your enemy with poison and how to destroy the poison!"
						usr.verbs += new /mob/kurenai/verb/poison()
						usr.verbs += new /mob/kurenai/verb/destroypoison()
					else
						usr <<"You need 50k nin to learn Poison Flowers!"
				else
					usr<<"Baka!"

mob/npc/Anko2
	name = "Anko clan"
	icon = 'Anko.dmi'
	PK = 0
	health = 99999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(3)
			set category = "Anko"
			switch (input("r u of my clan???","Anko")in list ("ya","na"))
				if("ya")
					if(usr.Anko&&usr.Mnin >= 500)
						usr<<"<B><font color = blue>u learned Senei Jashu"
						usr.verbs += new /mob/sound/verb/Seneijashu()
					else
						usr<<"u need 500 tai to learn Senei Jashu"
					if(usr.Anko&&usr.Mgen>=1000)
						usr<<"<B><font color = blue> u learned Shikume no jutsu"
						usr.verbs += new /mob/Orochi/verb/ShikuminoJutsu()
					else
						usr<<"u need 1k em gen to learn Shikume no jutsu"
					if(usr.Anko&&usr.Mnin>=3000&&usr.Mchakra >= 10000)
						usr<<"u learned Snake Kyuu e Snake Sousou"
						usr.verbs += new /mob/Orochi/verb/SnakeKyuu()
						usr.verbs += new /mob/Orochi/verb/SnakeSousou()
					else
						usr<<"u need 3k nin e 10k de chakra to obtain Snake Kyuu e Snake Sousou"
					if(usr.Anko&&usr.Mnin >= 5000)
						usr<<"<B><font color = blue>u learned to Summon Snake"
						usr.contents += new /obj/Big_Snake_Scroll
					else
						usr<<"u need 5k de nin to learn Summon Snake"
					if(usr.Anko&&usr.Mnin >=1000)
						usr <<"<B><font color = blue> u learned Katon Ryuuka no Jutsu!"
						usr.verbs += new /mob/katon/verb/KatonRyuukanoJutsu()
					else
						usr << "u need 1k de nin to learn Katon Ryuuka no Jutsu!"
					if(usr.Anko&&usr.Mnin >=1500)
						usr.<<"<B><font color = blue> u learned Katon Karyuu Endan!"
						usr.verbs += new /mob/katon/verb/KatonKaryuuEndan()
					else
						usr << "u need 1.5k de nin to learn Katon Karyuu Endan!"
				else
					usr<<"Baka!"

mob/npc/Ebisu
	name = "Ebisu"
	icon = 'ebisu.dmi'
	PK = 0
	health = 99999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(3)
			set category = "Ebisu"
			switch (input("r u of my clan???","Ebisu")in list ("ya","na"))
				if("ya")
					if(usr.Ebisu&&usr.Mnin >= 2000)
						usr<<"<B><font color = blue>u learned Shadow no jutsu"
						usr.verbs += new /mob/nara/verb/ShadowNoJutsu()
					else
						usr<<"u need 2k de gen to learn Shadow no jutsu"
					if(usr.Ebisu&&usr.Mgen>=5000)
						usr<<"<B><font color = blue> u learned Freeze no jutsu"
						usr.verbs += new /mob/ebisu/verb/freeze()
					else
						usr<<"u need 5k em gen to learn Freeze no jutsu"
					if(usr.Ebisu&&usr.Mnin >= 1500)
						usr<<"<B><font color = blue>u learned Kage Teleport"
						usr.contents += new /mob/nara/verb/kageteleport()
					else
						usr<<"u need 1,5k de nin to learn Kage Teleport"
					if(usr.Ebisu&&usr.Mnin >=2500)
						usr <<"<B><font color = blue> u learned Katon Ryuuka no Jutsu!"
						usr.verbs += new /mob/katon/verb/KatonRyuukanoJutsu()
					else
						usr << "u need 2,5k de nin to learn Katon Ryuuka no Jutsu!"
					if(usr.Ebisu&&usr.Mnin >=2500)
						usr.<<"<B><font color = blue> u learned Katon Karyuu Endan!"
						usr.verbs += new /mob/katon/verb/KatonKaryuuEndan()
					else
						usr <<"u need 2,5k de nin to learn Katon Karyuu Endan!"
					if(usr.Ebisu&&usr.Mnin >=2500&&usr.Mgen >= 2500)
						usr <<"<B><font color = blue>You learned Kage Blind No Jutsu!!"
						usr.verbs += new /mob/nara/verb/kageblind()
					else
						usr<<"You need 2,5k de nin e 2,5k de gen to learn Kage Blind No Jutsu."
					if(usr.Ebisu&&usr.Mnin >=5000)
						usr <<"<B><font color = blue>You learned Tajuu Kage Bunshin No Jutsu!!"
						usr.verbs += new /obj/bunshins/TajuuKageBunshinNoJutsu/verb/TajuuKageBunshinNoJutsu()
					else
						usr<<"You need 5k Nin to learn Tajuu Kage Bunshin No Jutsu."
				else
					usr<<"Baka!"

