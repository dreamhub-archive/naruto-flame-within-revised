mob
	proc
		makeChuunin()
			if(src.rank=="Chuunin")
				return
			if(src.rank=="Genin"&&src.Mtai>=100000&&src.Mgen>=100000&&src.Mnin>=100000)
				src.seals=100
				src.cap=Ccap
				src.rank="Chuunin"
				world<<"[src] is now a Chuunin"
				src.verbs -= new /mob/Enforcer/verb/Jail()
				src.verbs -= new /mob/Enforcer/verb/UnJail()
				if(src.Village =="Snow")
					var/obj/Snowvest/B = new/obj/Snowvest
					B.loc = src
				if(src.Village =="Leaf")
					var/obj/ChuuninVest/B = new/obj/ChuuninVest
					B.loc = src
				if(src.Village =="Rain")
					var/obj/RChuuninVest/B = new/obj/RChuuninVest
					B.loc = src
				if(src.Village =="Sand")
					var/obj/SChuuninVest/B = new/obj/SChuuninVest
					B.loc = src
				if(src.Village =="Rock")
					var/obj/EChuuninVest/B = new/obj/EChuuninVest
					B.loc = src
				if(src.Village =="Mist")
					var/obj/MChuuninVest/B = new/obj/MChuuninVest
					B.loc = src
				if(src.Village =="Cloud")
					var/obj/LChuuninVest/B = new/obj/LChuuninVest
					B.loc = src
				if(src.Village == "Grass")
					var/obj/GChuuninVest/B = new/obj/GChuuninVest
					B.loc = src
				if(src.Village == "Sound")
					var/obj/SoundChuuninVest/B = new/obj/SoundChuuninVest
					B.loc = src
				if(src.Village =="Waterfall")
					var/obj/WChuuninVest/B = new/obj/WChuuninVest
					B.loc = src
				if(src.Village =="Dark")
					var/obj/DarkChuuninVest/B = new/obj/DarkChuuninVest
					B.loc = src
				if(src.Village =="Star")
					var/obj/StarChuuninVest/B = new/obj/StarChuuninVest
					B.loc = src
				if(src.Village =="Sun")
					var/obj/SunChuuninVest/B = new/obj/SunChuuninVest
					B.loc = src
					B.loc = src
				if(src.Village =="Moon")
					var/obj/MoonChuuninVest/B = new/obj/MoonChuuninVest
					B.loc = src



mob
	proc
		makeJounin()
			if(src.jounin)
				return
			if(src.rank=="Chuunin"&&src.Mtai>=150000&&src.Mgen>=150000&&src.Mnin>=150000&&!src.jounin)
				src.seals=100
				src.cap = Jcap
				src.rank="Jounin"
				src.verbs+= new /mob/Buyou/verb/Kagebuyou
				src.jounin=1
				src.verbs -= new /mob/Enforcer/verb/Jail()
				src.verbs -= new /mob/Enforcer/verb/UnJail()
				if(src.Village=="Leaf")
					var/obj/LeafSuit/R = new/obj/LeafSuit
					R.loc=src

				if(src.Village =="Sand")
					var/obj/SandSuit/S = new/obj/SandSuit
					S.loc = src

				if(src.Village =="Sound")
					var/obj/SoundSuit/S = new/obj/SoundSuit
					S.loc = src

				if(src.Village =="Grass")
					var/obj/GrassSuit/S = new/obj/GrassSuit
					S.loc = src

				if(src.Village =="Rain")
					var/obj/RainSuit/S = new/obj/RainSuit
					S.loc = src

				if(src.Village =="Cloud")
					var/obj/CloudSuit/S = new/obj/CloudSuit
					S.loc = src

				if(src.Village =="Mist")
					var/obj/MistSuit/S = new/obj/MistSuit
					S.loc = src

				if(src.Village =="Rock")
					var/obj/RockSuit/S = new/obj/RockSuit
					S.loc = src

				if(src.Village =="Snow")
					var/obj/SnowSuit/S = new/obj/SnowSuit
					S.loc = src

				if(src.Village =="Waterfall")
					var/obj/WaterfallSuit/S = new/obj/WaterfallSuit
					S.loc = src



mob
	proc
		makeHunter()
			if(src.hunternin)
				return
			if(src.rank=="Jounin"&&src.Mtai>=200000&&src.Mgen>=200000&&src.Mnin>=200000&&src.missingkills>=50)
				src.cap=Hcap
				src.squad ="Hunter-Nins"
				src.squads=1
				src.verbs -= new /mob/Enforcer/verb/Jail()
				src.verbs -= new /mob/Enforcer/verb/UnJail()
				if(src.Village=="Leaf")
					src.ChakraC=100
					src.verbs+= new /mob/jutsu/verb/JourouSenbon
					var/obj/HSuit/B = new/obj/HSuit
					var/obj/Ranbu/R = new/obj/Ranbu
					B.loc=src
					R.loc=src
					src.cap = Hcap
					src.rank="Hunter-Nin"
					src.hunternin=1
				if(src.Village=="Star")
					src.ChakraC=100
					src.verbs+= new /mob/jutsu/verb/JourouSenbon
					var/obj/HSuit/B = new/obj/HSuit
					var/obj/Anbu/R = new/obj/Anbu
					B.loc=src
					R.loc=src
					src.cap = Hcap
					src.rank="Hunter-Nin"
					src.hunternin=1
				if(src.Village =="Sand")
					src.ChakraC=100
					src.verbs+= new /mob/jutsu/verb/JourouSenbon
					src.rank="Hunter-Nin"
					src.hunternin=1
					var/obj/Sanbu/R = new/obj/Sanbu
					var/obj/HSuit/S = new/obj/HSuit
					S.loc = src
					R.loc = src
					src.cap = Hcap
				if(src.Village =="Sound")
					src.ChakraC=100
					src.verbs+= new /mob/jutsu/verb/JourouSenbon
					src.rank="Hunter-Nin"
					src.hunternin=1
					var/obj/Danbu/R = new/obj/Danbu
					var/obj/HSuit/S = new/obj/HSuit
					S.loc = src
					R.loc = src
					src.cap = Hcap
				if(src.Village =="Grass")
					src.ChakraC=100
					src.verbs+= new /mob/jutsu/verb/JourouSenbon
					src.rank="Hunter-Nin"
					src.hunternin=1
					var/obj/Ganbu/R = new/obj/Ganbu
					var/obj/HSuit/S = new/obj/HSuit
					S.loc = src
					R.loc = src
					src.cap = Hcap
				if(src.Village =="Rain")
					src.ChakraC=100
					src.verbs+= new /mob/jutsu/verb/JourouSenbon
					src.rank="Hunter-Nin"
					src.hunternin=1
					var/obj/Banbu/R = new/obj/Banbu
					var/obj/HSuit/S = new/obj/HSuit
					S.loc = src
					R.loc = src
					src.cap = Hcap
				if(src.Village =="Cloud")
					src.ChakraC=100
					src.verbs+= new /mob/jutsu/verb/JourouSenbon
					src.rank="Hunter-Nin"
					src.hunternin=1
					var/obj/Yanbu/R = new/obj/Yanbu
					var/obj/HSuit/S = new/obj/HSuit
					S.loc = src
					R.loc = src
					src.cap = Hcap
				if(src.Village =="Mist")
					src.ChakraC=100
					src.verbs+= new /mob/jutsu/verb/JourouSenbon
					src.rank="Hunter-Nin"
					src.hunternin=1
					var/obj/Banbu/R = new/obj/Banbu
					var/obj/HSuit/S = new/obj/HSuit
					S.loc = src
					R.loc = src
					src.cap = Hcap
				if(src.Village =="Rock")
					src.ChakraC=100
					src.verbs+= new /mob/jutsu/verb/JourouSenbon
					src.rank="Hunter-Nin"
					src.hunternin=1
					var/obj/Eanbu/R = new/obj/Eanbu
					var/obj/HSuit/S = new/obj/HSuit
					S.loc = src
					R.loc = src
					src.cap = Hcap
				if(src.Village =="Snow")
					src.ChakraC=100
					src.verbs+= new /mob/jutsu/verb/JourouSenbon
					src.rank="Hunter-Nin"
					src.hunternin=1
					var/obj/Panbu/R = new/obj/Panbu
					var/obj/HSuit/S = new/obj/HSuit
					S.loc = src
					R.loc = src
					src.cap = Hcap
				if(src.Village =="Waterfall")
					src.ChakraC=100
					src.verbs+= new /mob/jutsu/verb/JourouSenbon
					src.rank="Hunter-Nin"
					src.hunternin=1
					var/obj/Banbu/R = new/obj/Banbu
					var/obj/HSuit/S = new/obj/HSuit
					S.loc = src
					R.loc = src
					src.cap = Hcap
var
	Chuunintime
	Chuuninexam
mob/var
	tmp/finals=0
	jounin=0
	missingnin=0
	hunternin=0
mob/owner
	verb
		Chuuninexam()
			set category = "GM"
			set name = "Sage Test"
			if(!Chuunintime)
				usr<<"You will be teleported to the Sage host room when it starts"
				world<<"<font size=1><font color=white><b>>Attention Jounins<:</b><font color=silver>There will be a <b>Sage Test</b> exam in 5 minutes."
				sleep(500)
				world<<"<font size=1><font color=white><b>>Attention Jounins<:</b><font color=silver>There will be a <b>Sage Test</b> exam in 4 minutes..."
				sleep(500)
				world<<"<font size=1><font color=white><b>>Attention Jounins<:</b><font color=silver>There will be a <b>Sage Test</b> exam in 3 minutes..."
				sleep(500)
				world<<"<font size=1><font color=white><b>>Attention Jounins<:</b><font color=silver>There will be a <b>Sage Test</b> exam in 2 minutes..."
				sleep(500)
				world<<"<font size=1><font color=white><b>>Attention Jounins<:</b><font color=silver>There will be a <b>Sage Test</b> exam in 1 minute..."
				sleep(500)
				world<<"<font size=1><font color=white><b>>Attention Jounins<:</b><font color=silver><b>Sage Test</b> exam has now started..."
				Chuunintime=1
				usr.loc=locate(52,40,13)
			else
				world<<"Sage Test Exam Over"
				Chuunintime=0

mob/var/tmp
	testing=0
	cantest=1
var
	Bmission=1
obj/GT2
	chuunintest
	name = "Sage Test"
	icon = 'Test.dmi'
	verb
		TakeTest()
			set src in oview(1)
			if(Chuunintime&&usr.cantest)
				usr.testing=1
				usr.cantest=0
				switch(input(" Why did Zabuza take the job to kill Tazuna",) in list("to gain power in Mist","To prove he was the strongest in all mist","Cause he was Evil ","To achieve a second attempt to kill the mizukage"))
					if("To achieve a second attempt to kill the mizukage")
						usr.points += 1
					else
						usr.points += 0
				switch(input("Who was Konoha's White Fang?",) in list("Hatake Kakashi","Hatake Sakumo","Minato Namikaze","Asuma Sarutobi"))
					if("Hatake Sakumo")
						usr.points += 1
					else
						usr.points += 0
				switch(input("Who killed killer Bee") in list("Sasuke","Suigutsu","Kiran","None of the above"))
					if("None of the above")
						usr.points += 1
					else
						usr.points += 0
				switch(input("What does Akatsuki stand for") in list("Blood Moon","Daybreak","Death","Destruction"))
					if("Daybreak")
						usr.points += 1
					else
						usr.points += 0
				switch(input("Who is the creator of Naruto") in list("Ema Kogure","Isabel Martinon","Heroshi Honojomi","Masahi Kishmoto"))
					if("Masahi Kishmoto")
						usr.points += 1
					else
						usr.points += 0
				switch(input("What is the jutsu Kyuubi Naruto used against Curse-seal Sasuke?") in list("Katon Rasengan","Fuuton Rasegan","Yoko Rasengan","Hermit Rasengan","Oodama Rasengan"))
					if("Yoko Rasengan")
						usr.points += 1
					else
						usr.points += 0
				switch(input("What does Hokage stand for?","Hokage",) in list("Fire Emperor","Head Ruler","Fire Shadow","Head Honcho","Fire Guardian"))
					if("Fire Shadow")
						usr.points += 1
					else
						usr.points += 0
				switch(input("What can the shinobi in Byakugan do?") in list("See people among Bunshins","Sight of Opponents Chakra flow","Eyes pop out","Strength","Agility"))
					if("Sight of Opponents Chakra flow")
						usr.points += 1
					else
						usr.points += 0
				switch(input("Which Ninja wasn't from leaf in the Twelve Guardian Ninja") in list("Seito","Asuma","Chiruku","None of the above"))
					if("None of the above")
						usr.points += 1
					else
						usr.points += 0
				switch(input("What are the Kaguya clan known for?") in list("Katon Goukakyuu No Jutsu","Hakke","Tsuuga","5 Dances","Their size"))
					if("5 Dances")
						usr.points+= 1
					else
						usr.points += 0
				switch(input("who is Tsuade's Brother",) in list("Nawaki","Hashirama","Tobirama","Dan"))
					if("Nawaki")
						usr.points += 1
				if(usr.points>=9&&Chuunintime)
					usr.testing=0
					usr.cantest=1
					usr.deathforest=1
					usr.random=rand(1,2)
					if(usr.random==1)
						usr.heavenscroll=1
						var/obj/heavenscroll/B = new/obj/heavenscroll
						B.loc = usr
						usr<<"You have been given a Heaven Scroll. DO NOT ENTER THE TOWER WITHOUT BOTH SCROLLS OR YOU FORFIT!!!"
						usr<<"You have passed the first part of the exam! Good luck in the Forest of Death."
						usr<<"There are 16 gates and 1 tower in the middle of the map. You must kill someone who has the scroll you need. Then make your way to the tower doors as fast as possbile."
						usr<<"Even if you have both scrolls and die before makeing it to the tower you FAIL!"
					if(usr.random==2)
						usr.earthscroll=1
						var/obj/earthscroll/B = new/obj/earthscroll
						B.loc = usr
						usr<<"You have been given a Earth Scroll. DO NOT ENTER THE TOWER WITHOUT BOTH SCROLLS OR YOU FORFIT!!!"
						usr<<"You have passed the first part of the exam! Good luck in the Forest of Death."
						usr<<"There are 16 gates and 1 tower in the middle of the map. You must kill someone who has the scroll you need. Then make your way to the tower doors as fast as possbile."
						usr<<"Even if you have both scrolls and die before makeing it to the tower you FAIL!"
					usr.PK=1
					usr.random=rand(1,16)
					if(usr.random==1)
						usr.loc=locate(1,100,30)
						return
					if(usr.random==2)
						usr.loc=locate(25,100,30)
						return
					if(usr.random==3)
						usr.loc=locate(52,100,30)
						return
					if(usr.random==4)
						usr.loc=locate(78,100,30)
						return
					if(usr.random==5)
						usr.loc=locate(100,100,30)
						return
					if(usr.random==6)
						usr.loc=locate(100,80,30)
						return
					if(usr.random==7)
						usr.loc=locate(100,52,30)
						return
					if(usr.random==8)
						usr.loc=locate(100,28,30)
						return
					if(usr.random==9)
						usr.loc=locate(100,1,30)
						return
					if(usr.random==10)
						usr.loc=locate(81,1,30)
						return
					if(usr.random==11)
						usr.loc=locate(53,1,30)
						return
					if(usr.random==12)
						usr.loc=locate(24,1,30)
						return
					if(usr.random==13)
						usr.loc=locate(1,1,30)
						return
					if(usr.random==14)
						usr.loc=locate(1,26,30)
						return
					if(usr.random==15)
						usr.loc=locate(1,51,30)
						return
					if(usr.random==16)
						usr.loc=locate(1,79,30)
						return
				else
					usr<<"You have failed, Try again next time."
					return
			else
				usr<<"You must wait for the Exam to start."
				return



obj
	earthscroll
		name = "Earth Scroll"
		icon = 'Earth.dmi'
		verb
			Get()
				set src in oview(1)
				if(usr.earthscroll >= 1)
					usr<<"You already have this scroll"
				else
					src.loc = usr
					usr<<"You picked up a [src]"
					usr.earthscroll = 1
			Drop()
				src.loc=locate(usr.x,usr.y-1,usr.z)
				usr.earthscroll = 0
			Destroy()
			 set hidden = 1
			 del(src)
obj
	heavenscroll
		name = "Scroll Of Heaven"
		icon = 'Heaven.dmi'
		verb
			Get()
				set src in oview(1)
				if(usr.heavenscroll >= 1)
					usr<<"You already have this scroll"
				else
					src.loc = usr
					usr<<"You picked up a [src]"
					usr.heavenscroll = 1
			Drop()
				src.loc=locate(usr.x,usr.y-1,usr.z)
				usr.heavenscroll = 0
			Destroy()
			 set hidden = 1
			 del(src)

/* obj/GT
	Genintest
	name = "Genin Test"
	icon = 'Test.dmi'
	verb
		TakeExam()
			set src in oview(1)
			set category = "Commands"
			set name = "Genin Test"
			if(usr.dir!=NORTH)
				usr<<"Sorry you need to be turned to the test..."
				return
			if(!Genintime||Genintime==null)
				usr<<"Sorry there´s no Genin exam going at the moment..."
				return
			if(usr.rank=="Genin"||usr.rank=="Chuunin"||usr.rank=="Jounin"||usr.rank=="Kage")
				usr<<"Sorry you already have done the test and already passed..."
				return
			if(usr.Genintest)
				usr<<"Sorry you are already doing the test..."
				return
			if(usr.Geninmade)
				usr<<"Sorry you just made the test you can´t do it until this one finishes and another start..."
				return
			usr.Frozen=1
			usr.Genintest=1
			usr.score=1
			if(usr.cantest&&usr.rank=="Acadamy Student")
				usr.cantest=0
				switch(input("Who did Itachi kill to gain the Mangekyou Sharingan?","Itachis Mangekyou",) in list("His Family","Shisui Uchiha","Sandaime","Sasuke Uchiha"))
					if("Shisui Uchiha")
						usr.score += 1
					else
						usr.score += 0
				switch(input("How many Bijuu (tailed demons) are in Naruto?","Bijuu Count",) in list("9","13","10","18"))
					if("9")
						usr.score += 1
					else
						usr.score += 0
				switch(input("How many Great Shinobi Nations are there?","Great Shinobi Nations",) in list("7","4","1","5"))
					if("5")
						usr.score += 1
					else
						usr.score += 0
				switch(input("In which Naruto episode do Naruto and Sasuke fight?","Naruto Episode",) in list("135","136","132","130"))
					if("135")
						usr.score += 1
					else
						usr.score += 0
				switch(input("Does Sasuke ever unlock the Eternal Mangekyou Sharingan?","Mangekyou",) in list("Yes","No"))
					if("No")
						usr.score += 1
					else
						usr.score += 0
				switch(input("Which two villages were the two female ninja that killed Sasori from?","Villages",) in list("Leaf and Sand","Sand and Rock","Cloud and Sun","Mist and Rain","Dark and Star"))
					if("Leaf and Sand")
						usr.score += 1
					else
						usr.score += 0
				switch(input("How did Obito Uchiha die?","Obito Uchiha",) in list("Eaten by wolves","Burned by Fire jutsu","Crushed by Rocks","Stabbed in the Heart"))
					if("Crushed by Rocks")
						usr.score += 1
					else
						usr.score += 0
				switch(input("Who summoned the Kyuubi to the Leaf Village before right when Naruto was born?","Kyuubi",) in list("Tsunade","Madara Uchiha","Orochimaru","Danzou"))
					if("Madara Uchiha")
						usr.score += 1
					else
						usr.score += 0
				switch(input("Who is the leader of the Akatsuki?","Akatsuki",) in list("Pein","Tobi","Gaara","Naruto"))
					if("Tobi")
						usr.score += 1
					else
						usr.score += 0
				switch(input("How many episodes are there in Naruto and Shippuuden put together?","Episodes",) in list("315","290","305","341"))
					if("The ability to control their bones")
						usr.score += 1
					else
						usr.score += 0
				switch(input("Who is the best person in the game?","Me",) in list("Kenny","Kohta","Nexlz","Jushiro","Sand Demon"))
					if("Kenny")
						usr.score += 1
					if("Kohta")
						usr.score += 1
					if("Nexlz")
						usr.score += 1
					if("Jushiro")
						usr.score += 1
					if("Sand Demon")
						usr.score += 1
						if(usr.score >= 9)
							usr<<"Congratulations, you have passed the genin exam see the teacher!"
							usr.testing=0
							usr.Frozen=0
							usr.tested=1
							return
						else
							usr<<"You have failed the genin exam! Better luck next time."
							usr.testing=0
							usr.cantest=1
							usr.Frozen=0
							usr.tested=0
							return
					else
						usr.score += 0
						if(usr.score >= 9)
							usr<<"Congratulations, you have passed the genin exam see the teacher!"
							usr.testing=0
							usr.cantest=1
							usr.Frozen=0
							usr.tested=1
							return
						else
							usr<<"You have failed the genin exam! Better luck next time."
							usr.testing=0
							usr.cantest=1
							usr.Frozen=0
							usr.tested=0
*/
