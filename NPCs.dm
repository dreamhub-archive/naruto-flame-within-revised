mob/npc/Banker//the new banker!
	name = "Banker"
	icon = 'Banker.dmi'
	PK = 0
	health = 9999999999999999999999999999999999999999999999
	verb
		Deposit()
			set src in oview(3)
			set category = "Bank"
			var/heh = input("You have [usr.Yen] yen. How much do you wish to deposit?","Deposit") as num
			if (heh < 0)
				alert("Don't try cheating me!","Bank Keeper")
				return()
			if (heh > usr.Yen)
				alert("You don't have that much yen!", "Deposit")
				return()

			usr << "You deposit [heh] gold."
			usr.Yen -= heh
			usr.goldinbank += heh
			return()

		Withdraw()
			set src in oview(3)
			set category = "Bank"
			var/heh = input("You have [usr.goldinbank] gold in the bank. How much do you wish to withdraw?","Withdraw") as num
			if (heh < 0)
				alert("You can't withdraw less then 1 yen!","Bank Keeper")
				return()
			if (heh > usr.goldinbank)
				alert("You don't have that much yen in the bank!", "Bank Keeper")
				return()
			if(usr.Yen>=100000)
				alert("You already have as much Yen as you can carry.")
				return
			usr << "You withdraw [heh] gold."
			usr.Yen += heh
			usr.goldinbank -= heh
			return()

		CheckBalance()
			set src in oview(3)
			set category = "Bank"
			set name = "Check Balance"
			usr << "You have [usr.goldinbank] yen in the bank."
mob/npc/Vet
	name = "Vet"
	icon = 'Banker.dmi'
	PK = 0
	health = 9999999999999999999999999999999999999999999999
	verb
		Heal()
			set src in oview(3)
			set category = "Dog"
			if(usr.Yen <= 1999)
				usr<<"You need 2000 Yen to heal your dog!"
			else
				for(var/mob/pet/P in usr.contents)
					if(P.owner==usr&&usr.hasdog)
						usr.Yen-=2000
						P.health = P.maxhealth
						P.overlays=null
						usr<<"All done"
						return
					else
						usr<<"You don't own a dog OR It needs to be picked up."
						return
		DogRanAway()
			set src in oview(3)
			set category = "Dog"
			for(var/mob/pet/P in world)
				if(P.owner==usr)
					del(P)
			usr.hasdog=0
			usr<<"Go get a new pet."

mob
	var/tmp
		NPC = 0
		original
		moving=0
		getingready=0
		bowner
		hairPrefix
		enemy
		statePrefix
		lowner
		sowner
		wowner
mob
	npcs
		KBunshin
			human = 1
			NPC = 1

			proc/Die()
				flick("smoke2",src)
				del(src)
			Bump(atom/M)
				if(istype(M,/mob/)) // If they run into the player
					if(M == bowner||M == src.original||M.name==src.name)
						return
					else
						if(src.firing)
							return
						var/mob/P = M
						var/Damage = src.tai
						src.firing=1
						if(P.Kaiten)
							del(src)
						if(P.drunk&&P.NonClan)
							view()<<"[M] dodges [src]'s attack"
							sleep(13)
							src.firing=0
							return
						P.health -= Damage
						view() << "The [src] attacks [M] for [Damage]!"
						P.Death(src)
						sleep(10)
						src.firing=0
		KKBunshin
			proc/Die()
				flick("smoke2",src)
				del(src)
			Bump(atom/M)
				if(istype(M,/mob/)) // If they run into the player
					if(M == lowner||M == src.original||M.name==src.name)
						return
					else
						if(!src.firing)
							src.firing=1
							var/mob/P = M
							var/Damage = src.tai
							if(P.Kaiten)
								del(src)
							if(P.drunk&&P.NonClan)
								view()<<"[M] dodges [src]'s attack"
								sleep(13)
								src.firing=0
								return
							P.health -= Damage // Takes the players health
							view() << "<font size=1>The [src] attacks [M] for [Damage]!"
							P.Death(src)
						sleep(5)
						src.firing=0
		SBunshin
			human = 1
			NPC = 1

			proc/Die()
				flick("smoke2",src)
				del(src)
			Bump(atom/M)
				if(istype(M,/mob/)) // If they run into the player
					if(M == sowner||M == src.original||M.name==src.name)
						return
					else
						if(!src.firing)
							src.firing=1
							var/mob/P = M
							var/Damage = src.tai
							if(P.Kaiten)
								del(src)
							if(P.drunk&&P.NonClan)
								view()<<"[M] dodges [src]'s attack"
								sleep(13)
								src.firing=0
								return
							P.health -= Damage // Takes the players health
							view() << "<font size=1>The [src] attacks [M] for [Damage]!"
							P.Death(src)
						sleep(5)
						src.firing=0
		Bunshin
			human = 1
			NPC = 1

			proc/Die()
				flick("smoke2",src)
				del(src)



mob
	proc/CheckAction()
		return

proc/Name2Mob(var/mName as text)
	for(var/mob/i in world)
		if("[lowertext(i.name)]" == "[lowertext(mName)]")
			return i

obj
	var/tmp
		price

mob/npc
	Merchant2
		name = "Throwing Weapon Sales Person"
		icon = 'Banker.dmi'
		PK = 0
		health = 9999999999999999999999999999999999999999999999
		verb/Buy()
			set src in oview(3)
			switch(input("What would you like to buy today??")in list("Shuriken - 200","Kunai - 400","Exploding Tag - 1000","Windmill - 50000","Trikunai - 50000","Nothing"))
				if("Shuriken - 200")
					var/give = input("How many Shuriken do you wish to buy?")as num
					if(usr.Shurcounter<=99)
						if(usr.Yen >= give*200&&give>0)
							usr.Yen -= give*200
							for(var/obj/Shuriken/O in usr.contents)
								Shurcounter+=1
							if(Shurcounter<=0)
								var/obj/Shuriken/B = new/obj/Shuriken
								B.loc = usr
								B.ammount+=give
								B.name= "[B.name] ([B.ammount])"
							else
								for(var/obj/Shuriken/O in usr.contents)
									O.ammount+=give
									O.name= "[O.name] ([O.ammount])"
						else
							usr<<"Not enough money!"
					else
						usr<<"Your only surpose to have 100 at one time."
				if("Kunai - 400")
					var/give = input("How many Kunai do you wish to buy?")as num
					if(usr.Kucounter<=99)
						if(usr.Yen >= give*400&&give>0)
							usr.Yen -= give*400
							for(var/obj/Kunai/O in usr.contents)
								Kucounter+=1
							if(Kucounter<=0)
								var/obj/Kunai/B = new/obj/Kunai
								B.loc = usr
								B.ammount+=give
								B.name= "[B.name] ([B.ammount])"
							else
								for(var/obj/Kunai/O in usr.contents)
									O.ammount+=give
									O.name= "[O.name] ([O.ammount])"
						else
							usr<<"Not enough money!"
					else
						usr<<"Your only surpose to have 100 at one time."
				if("Exploding Tag - 1000")
					var/give = input("How many Exploding Tags do you wish to buy?")as num
					if(Tagcounter<=9)
						if(usr.Yen >= give*1000&&give>0)
							usr.Yen -= give*1000
							for(var/obj/ExplodingTag/O in usr.contents)
								Tagcounter+=1

							if(Tagcounter<=0)
								var/obj/ExplodingTag/B = new/obj/ExplodingTag
								B.loc = usr
								B.ammount+=give
								B.name= "[B.name] ([B.ammount])"
							else
								for(var/obj/ExplodingTag/O in usr.contents)
									O.ammount+=give
									O.name= "[O.name] ([O.ammount])"
						else
							usr<<"Not enough money!"
					else
						usr<<"Your only surpose to have 10 at one time."
				if("Windmill - 50000")
					if(usr.windmills<=1)
						if(usr.Yen >= 50000)
							usr.Yen -= 50000
							usr.windmills+=1
							var/obj/Windmill/R = new/obj/Windmill
							R.loc = usr
						else
							usr<<"Not enough money!"
					else
						usr<<"You can only carry 2 at a time."
				if("Trikunai - 50000")
					if(usr.trikunai<=1)
						if(usr.Yen >= 50000)
							usr.Yen -= 50000
							usr.trikunai+=1
							var/obj/Trikunai/R = new/obj/Trikunai
							R.loc = usr
						else
							usr<<"Not enough money!"
					else
						usr<<"You can only carry 2 at a time."
				if("Nothing")
					return
mob/npc
	Food_Vender
		name = "Chef"
		icon = 'Banker.dmi'
		PK = 0
		health = 9999999999999999999999999999999999999999999999
		verb
			Buy()
				set src in oview(3)
				switch(input("What would you like to buy today??")in list("Ramen - 350","Vegetable Soup - 320","Sake - 1500","Nothing"))
					if("Ramen - 350")
						if(usr.Yen >= 350)
							usr.Yen -= 350
							var/obj/Ramen/R = new/obj/Ramen
							R.loc = usr
						else
							usr<<"Not enough money!"
					if("Vegetable Soup - 320")
						if(usr.Yen >= 320)
							usr.Yen -= 320
							var/obj/Soup/S = new/obj/Soup
							S.loc = usr
						else
							usr<<"Not enough money!"
					if("Sake - 1500")
						if(usr.Yen >= 1500)
							usr.Yen -= 1500
							var/obj/Sake/L = new/obj/Sake
							L.loc = usr
						else
							usr<<"Not enough money!"
					if("Nothing")
						return

mob/npc
	Merchant3
		name = "Weapons Sales person"
		icon = 'salesmen.dmi'
		PK = 0
		health = 9999999999999999999999999999999999999999999999
		verb/Buy()
			set src in oview(3)
			switch(input("What would you like to buy today??")in list("Zabuza Sword - 100000","Mondai Sword - 100000","Kisame Sword - 100000","Nothing"))
				if("Zabuza Sword - 100000")
					if(usr.Yen >= 100000)
						usr.Yen -= 100000
						var/obj/Zabuzasword/B = new/obj/Zabuzasword
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Mondai Sword - 100000")
					if(usr.Yen >= 100000)
						usr.Yen -= 100000
						var/obj/Mondaisword/B = new/obj/Mondaisword
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Kunai Knife - 1000")
					if(usr.Yen >= 1000)
						usr.Yen -= 1000
						var/obj/KunaiKnife/B = new/obj/KunaiKnife
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Kisame Sword - 100000")
					if(usr.Yen >= 100000)
						usr.Yen -= 100000
						var/obj/Kisamesword/B = new/obj/Kisamesword
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Nothing")
					return


mob/npc
	tailor
		icon = 'Haircuter.dmi'
		PK = 0
		health = 9999999999999999999999999999999999999999999999
		verb
			Talk()
				set src in oview(2)
				set category ="Hair-cut"
				switch(input("Would you like me to work magic to that ragged hair??", text) in list ("Yes","No"))
					if("Yes")
						usr.overlays-=usr.hair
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
									if("Konan")
										usr.hair = "Konan Hair"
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
mob
	proc
		NPCAI() //name of proc
			var/mob/player/M //variable M has to be mob/usr
			while(src) //while src is stil kickin
				if(M in oview(5)) //if M is in oview(5)
					if(M.name in src.killlist) //now if M.name is in src.killlist, this has it only attack if attacked!
						walk_to(src,M,1,4) //src walks to M until 1 block away, moving 4/10ths of a second
						if(M in oview(1)) //if M is in oview(1)
							step_towards(src,M) //src steps toward M
					else //if usr.name isnt in src.killlist
						sleep(15)//pauses for 1 and 1/2 seconds
						step_rand(src) //step randomly on the field
						break //breaks out of the while loop
				else //if M isnt in oview(5)
					for(M in view(src)) //for all Ms in view(src)
						break //breaks out of the while loop
				sleep(5) //pauses 1/2 second before redoing loop
			spawn(2) // pauses 2/10 of second before redoing proc
				NPCAI()

mob
	proc
		MONATTACK(mob/M in get_step(src,src.dir))
			if(M.drunk&&M.NonClan)
				view(M)<<"[M] dodges [src]'s attack."
				return
			if(src.orochimaru&&src.canattack)
				if(!M.bit)
					var/damage = round(src.tai/1.6)
					if(damage <= 1)
						damage = 1
						view() << "[src] attacks [M] for [damage]!"
						M.health -= damage
						if(M.health <= 0)
							src.killlist = ""
							M.Death(src)
						if(istype(M,/mob/enemy))
							M.killlist += src.name
					else
						view() << "[src] attacks [M] for [damage]!"
						M.health -= damage
						if(M.health <= 0)
							src.killlist = ""
							M.Death(src)
						if(istype(M,/mob/enemy))
							M.killlist += src.name
				else
					if(M.CS==1&&!src.GOTCS)
						src.canattack=1
						view(src)<<"Orochimaru: You seem like an interesting subject."
						sleep(10)
						view(src)<<"Orochimaru: I will give you the gift of power young one."
						sleep(10)
						view(M)<<"Orochimaru bites the neck of [M]."
						M<<"You begin to feel an extreme amount of pain, Try to survive, your health is constantly draining!"
						M.firing=1
						M.GettingCurseSeal()
						sleep(40)
						view(M)<<"Orochimaru: I do not have any further business here."
						del(src)
						sleep(40)
						M.inmission=0
						M.loc=locate(6,58,20)
						M<<"You have been brought back to your village."
						M.verbs -= new /mob/mission/verb/Escape()
						M.verbs -= new /mob/mission/verb/Escape()
						M.verbs -= new /mob/mission/verb/Escape()
			else
				if(M.ingat||M.intank||M.NPC)				.
					return
				if(M.Kaiten)
					var/damage = round(usr.tai)
					if(damage <= 1)
						damage = 1
						M <<"You reflect [src]'s attack causing them to hurt themselfs."
						src.health -= damage
						if(src.health <= 0)
							src.killlist = ""
							src.Death(M)
						return
					else
						M <<"You reflect [src]'s attack causing them to hurt themselfs."
						src.health -= damage
						if(src.health <= 0)
							src.killlist = ""
							src.Death(M)
						return
				if (M.ingat == 1)
					return
				else					//otherwise...
					if(src.Tekken&&src.canattack)
						var/damage = round(src.tai)
						if(damage <= 1)
							damage = 1
							view() << "[src] attacks [M] for [damage]!"
							M.health -= damage
							if(M.health <= 0)
								src.killlist = ""
								M.Death(src)
							if(istype(M,/mob/enemy))
								M.killlist += src.name
						else
							view() << "[src] attacks [M] for [damage]!"
							M.health -= damage
							if(M.health <= 0)
								src.killlist = ""
								M.Death(src)
							if(istype(M,/mob/enemy))
								M.killlist += src.name
					else if(src.Jyuken == 1&&src.canattack == 1)
						if(src.chakra >= 2)
							src.canattack =0
							var/damage = round(src.tai)
							if(damage <= 1)
								damage = 1
								view() << "[src] attacks [M] for [damage]!"
								M.health -= damage
								src.chakra -= 2
								if(M.health <= 0)
									src.killlist = ""
									M.Death(src)
								if(istype(M,/mob/enemy))
									M.killlist += src.name
							else
								view() << "[src] attacks [M] for [damage]!"
								M.health -= damage
								src.chakra -= 2
								if(M.health <= 0)
									src.killlist = ""
									M.Death(src)
								if(istype(M,/mob/enemy))
									M.killlist += src.name
						else
							src.Jyuken = 0
							src.Tekken = 1
							return

mob/proc/GettingCurseSeal()
	XD
		if(src.CS)
			src.health-=150
			if(src.health<=0)
				src.Death(src)
			src.random=rand(1,20)
			if(src.random==3)
				src.GOTCS=1
				src.firing=0
				src<<"Your pain stops."
				return
			else
				sleep(12)
				goto XD
		else
			return
mob/var/waterfallS=0
mob/var
	bit=0
	CS=0
	GOTCS=0
mob/PARTYdude
   icon = 'Spawn.dmi'
   name = "PARTY"
   PK = 1
   health = 9999999999999999999999999999999999999999999999
   density = 1
mob/HEBISpawndude
   icon = 'Spawn.dmi'
   name = "HEBI Spawn Helper"
   PK = 1
   health = 9999999999999999999999999999999999999999999999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hiddeout of HEBI!"
         usr.starS=0
         usr.akatS = 0
         usr.soS = 0
         usr.leafS = 0
         usr.grassS = 0
         usr.sandS = 0
         usr.snowS = 0
         usr.waterfallS=0
         usr.soundS = 0
         usr.rainS = 0
         usr.earthS = 0
         usr.lightningS = 0
         usr.mistS = 0
         usr.darkS = 0
         usr.sunS = 0
         usr.moonS= 0
         usr.raizS = 0
         usr.hebiS = 1

mob/StarSpawndude
   icon = 'Spawn.dmi'
   name = "Star Spawn Helper"
   PK = 1
   health = 9999999999999999999999999999999999999999999999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Village of Star!"
         usr.starS=1
         usr.akatS = 0
         usr.soS = 0
         usr.leafS = 0
         usr.grassS = 0
         usr.sandS = 0
         usr.snowS = 0
         usr.waterfallS=0
         usr.soundS = 0
         usr.rainS = 0
         usr.earthS = 0
         usr.lightningS = 0
         usr.mistS = 0
         usr.darkS = 0
         usr.sunS = 0
         usr.moonS= 0
         usr.raizS = 0
mob/SnowSpawndude
   icon = 'Spawn.dmi'
   name = "Snow Spawn Helper"
   PK = 1
   health = 9999999999999999999999999999999999999999999999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Village of Snow!"
         usr.akatS = 0
         usr.soS = 0
         usr.starS=0
         usr.leafS = 0
         usr.grassS = 0
         usr.sandS = 0
         usr.snowS = 1
         usr.waterfallS=0
         usr.soundS = 0
         usr.rainS = 0
         usr.earthS = 0
         usr.lightningS = 0
         usr.mistS = 0
         usr.darkS = 0
         usr.sunS = 0
         usr.moonS= 0
         usr.raizS = 0
mob
	var
		raizS = 0
mob/AKATSpawndude
   icon = 'Spawn.dmi'
   name = "AKAT Spawn Helper"
   PK = 0
   health = 9999999999999999999999999999999999999999999999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Akat base!"
         usr.akatS = 1
         usr.soS = 0
         usr.starS=0
         usr.leafS = 0
         usr.grassS = 0
         usr.sandS = 0
         usr.snowS = 0
         usr.waterfallS=0
         usr.soundS = 0
         usr.rainS = 0
         usr.earthS = 0
         usr.lightningS = 0
         usr.mistS = 0
         usr.darkS = 0
         usr.sunS = 0
         usr.raizS = 0
         usr.moonS= 0
mob/SOSpawndude
   icon = 'Spawn.dmi'
   name = "SO Spawn Helper"
   PK = 0
   health = 9999999999999999999999999999999999999999999999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The SO base!"
         usr.akatS = 0
         usr.soS = 1
         usr.leafS = 0
         usr.starS=0
         usr.grassS = 0
         usr.sandS = 0
         usr.snowS = 0
         usr.waterfallS=0
         usr.soundS = 0
         usr.rainS = 0
         usr.earthS = 0
         usr.lightningS = 0
         usr.mistS = 0
         usr.darkS = 0
         usr.raizS = 0
         usr.sunS = 0
         usr.moonS= 0
mob/LeafSpawndude
   icon = 'Spawn.dmi'
   name = "Leaf Spawn Helper"
   PK = 1
   health = 9000000000000000
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         set category = "Spawn Point"
         usr << "<b> You will now respawn in The Hidden Village of Leaf!"
         usr.akatS = 0
         usr.soS = 0
         usr.leafS = 1
         usr.starS=0
         usr.snowS = 0
         usr.grassS = 0
         usr.sandS = 0
         usr.soundS = 0
         usr.rainS = 0
         usr.raizS = 0
         usr.earthS = 0
         usr.waterfallS=0
         usr.mistS = 0
         usr.lightningS = 0
         usr.darkS = 0
         usr.sunS = 0
         usr.moonS= 0
mob/SoundSpawndude
   icon = 'Spawn.dmi'
   name = "Sound Spawn Helper"
   PK = 1
   health = 9999999999999999999999999999999999999999999999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Village of Sound!"
         usr.akatS = 0
         usr.soS = 0
         usr.leafS = 0
         usr.grassS = 0
         usr.sandS = 0
         usr.starS=0
         usr.snowS = 0
         usr.soundS = 1
         usr.rainS = 0
         usr.raizS = 0
         usr.waterfallS=0
         usr.earthS = 0
         usr.mistS = 0
         usr.lightningS = 0
         usr.darkS = 0
         usr.sunS = 0
         usr.moonS= 0
mob/WaterfallSpawndude
   icon = 'Spawn.dmi'
   name = "Waterfall Spawn Helper"
   PK = 1
   health = 9999999999999999999999999999999999999999999999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Village of Waterfall!"
         usr.akatS = 0
         usr.soS = 0
         usr.leafS = 0
         usr.grassS = 0
         usr.sandS = 0
         usr.snowS = 0
         usr.starS=0
         usr.soundS = 0
         usr.waterfallS=1
         usr.raizS = 0
         usr.rainS = 0
         usr.earthS = 0
         usr.mistS = 0
         usr.lightningS = 0
         usr.darkS = 0
         usr.sunS = 0
         usr.moonS= 0
mob/RainSpawndude
   icon = 'Spawn.dmi'
   name = "Rain Spawn Helper"
   PK = 1
   health = 9999999999999999999999999999999999999999999999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Village of Rain!"
         usr.akatS = 0
         usr.soS = 0
         usr.leafS = 0
         usr.grassS = 0
         usr.waterfallS=0
         usr.sandS = 0
         usr.snowS = 0
         usr.starS=0
         usr.soundS = 0
         usr.rainS = 1
         usr.earthS = 0
         usr.mistS = 0
         usr.raizS = 0
         usr.lightningS = 0
         usr.darkS = 0
         usr.sunS = 0
         usr.moonS= 0
mob/SandSpawndude
   icon = 'Spawn.dmi'
   name = "Sand Spawn Helper"
   PK = 1
   health = 9999999999999999999999999999999999999999999999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Village of Sand!"
         usr.akatS = 0
         usr.soS = 0
         usr.leafS = 0
         usr.grassS = 0
         usr.sandS = 1
         usr.starS=0
         usr.snowS = 0
         usr.waterfallS=0
         usr.soundS = 0
         usr.rainS = 0
         usr.earthS = 0
         usr.lightningS = 0
         usr.raizS = 0
         usr.mistS = 0
         usr.darkS = 0
         usr.sunS = 0
         usr.moonS= 0
mob/GrassSpawndude
   icon = 'Spawn.dmi'
   name = "Grass Spawn Helper"
   PK = 1
   health = 9999999999999999999999999999999999999999999999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Village of Grass!"
         usr.akatS = 0
         usr.soS = 0
         usr.leafS = 0
         usr.grassS = 1
         usr.sandS = 0
         usr.starS=0
         usr.snowS = 0
         usr.soundS = 0
         usr.rainS = 0
         usr.earthS = 0
         usr.lightningS = 0
         usr.waterfallS=0
         usr.raizS = 0
         usr.mistS = 0
         usr.darkS = 0
         usr.sunS = 0
         usr.moonS= 0
mob/EarthSpawndude
   icon = 'Spawn.dmi'
   name = "Rock Spawn Helper"
   PK = 1
   health = 9999999999999999999999999999999999999999999999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Village of Earth!"
         usr.akatS = 0
         usr.soS = 0
         usr.leafS = 0
         usr.starS=0
         usr.grassS = 0
         usr.waterfallS=0
         usr.sandS = 0
         usr.snowS = 0
         usr.soundS = 0
         usr.rainS = 0
         usr.earthS = 1
         usr.lightningS = 0
         usr.mistS = 0
         usr.darkS = 0
         usr.sunS = 0
         usr.raizS = 0
         usr.moonS= 0
mob/mistSpawndude
   icon = 'Spawn.dmi'
   name = "Mist Spawn Helper"
   PK = 1
   health = 9999999999999999999999999999999999999999999999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Village of Mist!"
         usr.akatS = 0
         usr.soS = 0
         usr.leafS = 0
         usr.grassS = 0
         usr.starS=0
         usr.sandS = 0
         usr.soundS = 0
         usr.waterfallS=0
         usr.rainS = 0
         usr.snowS = 0
         usr.earthS = 0
         usr.raizS = 0
         usr.lightningS = 0
         usr.mistS = 1
         usr.darkS = 0
         usr.sunS = 0
         usr.moonS= 0
mob/LightningSpawndude
   icon = 'Spawn.dmi'
   name = "Cloud Spawn Helper"
   PK = 1
   health = 9999999999999999999999999999999999999999999999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Village of Lightning!"
         usr.akatS = 0
         usr.soS = 0
         usr.starS=0
         usr.leafS = 0
         usr.grassS = 0
         usr.sandS = 0
         usr.waterfallS=0
         usr.soundS = 0
         usr.rainS = 0
         usr.snowS = 0
         usr.earthS = 0
         usr.lightningS = 1
         usr.mistS = 0
         usr.darkS = 0
         usr.sunS = 0
         usr.raizS = 0
         usr.moonS= 0
mob/DarkSpawndude
   icon = 'Spawn.dmi'
   name = "Dark Spawn Helper"
   PK = 1
   health = 9999999999999999999999999999999999999999999999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Village of Darkness!"
         usr.akatS = 0
         usr.soS = 0
         usr.starS=0
         usr.leafS = 0
         usr.grassS = 0
         usr.sandS = 0
         usr.waterfallS=0
         usr.soundS = 0
         usr.raizS = 0
         usr.rainS = 0
         usr.snowS = 0
         usr.earthS = 0
         usr.lightningS = 0
         usr.mistS = 0
         usr.darkS = 1
         usr.sunS = 0
         usr.moonS= 0

mob/SunSpawndude
   icon = 'Spawn.dmi'
   name = "Sun Spawn Helper"
   PK = 1
   health = 9999999999999999999999999999999999999999999999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Village of Sun!"
         usr.akatS = 0
         usr.soS = 0
         usr.starS=0
         usr.leafS = 0
         usr.grassS = 0
         usr.sandS = 0
         usr.waterfallS=0
         usr.raizS = 0
         usr.soundS = 0
         usr.rainS = 0
         usr.snowS = 0
         usr.earthS = 0
         usr.lightningS = 0
         usr.mistS = 0
         usr.darkS = 0
         usr.sunS = 1
         usr.moonS= 0
mob
	var
		sunS = 0
mob/MoonSpawndude
   icon = 'Spawn.dmi'
   name = "Moon Spawn Helper"
   PK = 1
   health = 9999999999999999999999999999999999999999999999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Village of Moon!"
         usr.akatS = 0
         usr.soS = 0
         usr.starS=0
         usr.leafS = 0
         usr.grassS = 0
         usr.sandS = 0
         usr.waterfallS=0
         usr.soundS = 0
         usr.rainS = 0
         usr.snowS = 0
         usr.earthS = 0
         usr.lightningS = 0
         usr.raizS = 0
         usr.mistS = 0
         usr.darkS = 0
         usr.sunS = 0
         usr.moonS= 1
mob
	var
		moonS = 0


mob/SwordsmenSpawndude
   icon = 'Spawn.dmi'
   name = "7swordsmen Spawn Helper"
   PK = 1
   health = 9999999999999999999999999999999999999999999999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Hidden Orginiztion House of 7swordsmen!"
         usr.akatS = 0
         usr.soS = 0
         usr.starS=0
         usr.leafS = 0
         usr.grassS = 0
         usr.sandS = 0
         usr.waterfallS=0
         usr.soundS = 0
         usr.rainS = 0
         usr.snowS = 0
         usr.earthS = 0
         usr.lightningS = 0
         usr.mistS = 0
         usr.darkS = 0
         usr.sunS = 0
         usr.moonS= 0
         usr.swordsmenS= 1
mob
	var
		swordsmenS = 0

mob/PoliceSpawndude
   icon = 'Spawn.dmi'
   name = "Police Spawn Helper"
   PK = 1
   health = 9999999999999999999999999999999999999999999999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in The Police Force!"
         usr.akatS = 0
         usr.soS = 0
         usr.starS=0
         usr.leafS = 0
         usr.grassS = 0
         usr.sandS = 0
         usr.waterfallS=0
         usr.soundS = 0
         usr.rainS = 0
         usr.snowS = 0
         usr.earthS = 0
         usr.lightningS = 0
         usr.mistS = 0
         usr.darkS = 0
         usr.sunS = 0
         usr.moonS= 0
         usr.swordsmenS= 0
         usr.policeS= 1
mob
	var
		policeS = 0
mob/KennysSpawndude
   icon = 'Spawn.dmi'
   name = "Kennys Spawn Helper"
   PK = 1
   health = 9999999999999999999999999999999999999999999999
   density = 1
   verb
      ChangeSpawnPoint()
         set src in oview(1)
         usr << "<b> You will now respawn in Kenny's GM room!"
         usr.akatS = 0
         usr.soS = 0
         usr.starS=0
         usr.leafS = 0
         usr.grassS = 0
         usr.sandS = 0
         usr.waterfallS=0
         usr.soundS = 0
         usr.rainS = 0
         usr.snowS = 0
         usr.earthS = 0
         usr.lightningS = 0
         usr.mistS = 0
         usr.darkS = 0
         usr.sunS = 0
         usr.moonS= 0
         usr.swordsmenS= 0
         usr.policeS= 0
         usr.kennyS= 1
mob
	var
		kennyS = 0
mob
	proc
		ShuriThrow()
			src.firing = 1
			var/obj/Shuriken/K = new /obj/Shuriken
			K.loc = src.loc
			K.tai=src.tai
			K.dir = src.dir
			K.name="[src]"
			K.Gowner=src
			walk(K,usr.dir)
			usr.firing = 0
			sleep(45)
			del(K)
mob
	proc
		KunaiThrow()
			src.firing = 1
			var/obj/Kunai/K = new /obj/Kunai
			K.loc = src.loc
			K.tai=src.tai
			K.dir = src.dir
			K.name="[src]"
			K.Gowner=src
			walk(K,usr.dir)
			usr.firing = 0
			sleep(45)
			del(K)

mob
	proc//core procs for the system


		ai_random_wander()//random wander if no mobs are in range to attack
			if(src.key)//if the source is human
				return//don't call the rest
			if(!src.weaknin&&!src.orochimaru&&!src.kyuubinpc&&!src.guard&&!src.Tayuya&&!src.Jiroubou&&!src.Kimimaro&&!src.Sakon&&!src.Kidomaru)
				return
			else
				walk_rand(src,10)//walk randomly with 5 lag
				src.ai_run_away()
				spawn(10)//delay for one tick
					ai_random_wander()//wander some more

		ai_run_away()//used for checking to see if it should run or attack
			if(src.client)
				return
			else
				for(var/mob/M in oview(7,src))//loops over all mobs within 5 tiles of the monster
					if(M.client)//if the mob is human
						if(get_dist(src,M) <= 5)//if the player is close
							if(src.weaknin||M.NPC)
								return
							else
								src:random = rand(1,5)
								if(src:random == 5)
									src.jutsu()
									src.ai_walk_to()
								else
									src.ai_walk_to()
						else
							src.jutsu()//calls the walk_to (for attacking) proc
					else
						return

		ai_walk_to()
			if(src.client)
				return 0
			else
				for(var/mob/M in oview(15,src))
					if(M.client)
						if(src.guard==1&&M.Village=="[src.Village]")
							return
						if(get_dist(src,M) <= 10)//within 10 tiles
							walk_to(src,M,1,10)//walk to the player
							ai_check_dist(src,M)//checks distance
							break//stops the loop
						else
							continue
					else
						continue

		ai_check_dist(mob/attacker,mob/defender)
			for(var/mob/M in oview(15,src))
				if(attacker.client)
					return
				else
					if(src.guard==1&&M.Village=="[src.Village]"||M.rank=="Acadamy Student"||M.rank=="Genin")
						return
					if(get_dist(attacker,defender) <= 1 && defender.NPC==0)//if the monster is one tile away from the player
						attacker.MONATTACK(defender)//attack!
					else
						return



		jutsu()
			for(var/mob/M in oview(10,src))
				if(src.weaknin&&get_dist(src,M) >= 10)
					src.firing = 1
					var/obj/Shuriken/K = new /obj/Shuriken
					K.loc = src.loc
					K.tai=src.tai
					K.dir = src.dir
					K.name="[src]"
					K.Move_Delay=1.5
					K.Gowner=src
					walk_towards(K,M)
					src.firing = 0
					sleep(10)
					del(K)
				if(src.orochimaru&&get_dist(src,M) >= 10)
					src.firing = 1
					view(src)<<"Orochimaru: Katon Karyuu Endan!"
					var/obj/katonEndan/K = new /obj/katonEndan
					K.loc = src.loc
					K.nin=src.nin
					K.dir = src.dir
					K.name="[src]"
					K.Move_Delay=1.7
					K.Gowner=src
					walk_towards(K,M)
					src.firing = 0
					sleep(10)
					del(K)
				if(src.guard==1&&M.Village=="[src.Village]"||M.rank=="Acadamy Student"||M.rank=="Genin")
					return
				if(src.guard)
					src.firing = 1
					var/obj/Windmill/K = new /obj/Windmill
					K.loc = src.loc
					K.nin=src.shurikenskill
					K.dir = src.dir
					K.name="[src]"
					K.Move_Delay=1.5
					K.Gowner=src
					walk_towards(K,M)
					src.firing = 0
					sleep(10)
					del(K)
				if(src.Tayuya&&get_dist(src,M) >= 10)
					src.firing = 1
					view(src)<<"Tayuya: KRyuuka!"
					var/obj/KRyuuka/K = new /obj/KRyuuka
					K.loc = src.loc
					K.nin=src.nin
					K.dir = src.dir
					K.name="[src]"
					K.Move_Delay=1.7
					K.Gowner=src
					walk_towards(K,M)
					src.firing = 0
					sleep(10)
					del(K)
				if(src.Tayuya==1&&M.Village=="[src.Village]"||M.rank=="Acadamy Student"||M.rank=="Genin")
					return
				if(src.Tayuya)
					src.firing = 1
					var/obj/KRyuuka/K = new /obj/KRyuuka
					K.loc = src.loc
					K.nin=src.shurikenskill
					K.dir = src.dir
					K.name="[src]"
					K.Move_Delay=1.5
					K.Gowner=src
					walk_towards(K,M)
					src.firing = 0
					sleep(10)
					del(K)
				if(src.Jiroubou&&get_dist(src,M) >= 10)
					src.firing = 1
					view(src)<<"Jiroubou: doryuuheki!"
					var/obj/doryuuheki/K = new /obj/doryuuheki
					K.loc = src.loc
					K.nin=src.nin
					K.dir = src.dir
					K.name="[src]"
					K.Move_Delay=1.7
					K.Gowner=src
					walk_towards(K,M)
					src.firing = 0
					sleep(10)
					del(K)
				if(src.Jiroubou==1&&M.Village=="[src.Village]"||M.rank=="Acadamy Student"||M.rank=="Genin")
					return
				if(src.Jiroubou)
					src.firing = 1
					var/obj/doryuuheki/K = new /obj/doryuuheki
					K.loc = src.loc
					K.nin=src.shurikenskill
					K.dir = src.dir
					K.name="[src]"
					K.Move_Delay=1.5
					K.Gowner=src
					walk_towards(K,M)
					src.firing = 0
					sleep(10)
					del(K)
				if(src.Sakon&&get_dist(src,M) >= 10)
					src.firing = 1
					view(src)<<"Sakon: YamiShuuha!"
					var/obj/YamiShuuha/K = new /obj/YamiShuuha
					K.loc = src.loc
					K.nin=src.nin
					K.dir = src.dir
					K.name="[src]"
					K.Move_Delay=1.7
					K.Gowner=src
					walk_towards(K,M)
					src.firing = 0
					sleep(10)
					del(K)
				if(src.Sakon==1&&M.Village=="[src.Village]"||M.rank=="Acadamy Student"||M.rank=="Genin")
					return
				if(src.Sakon)
					src.firing = 1
					var/obj/YamiShuuha/K = new /obj/YamiShuuha
					K.loc = src.loc
					K.nin=src.shurikenskill
					K.dir = src.dir
					K.name="[src]"
					K.Move_Delay=1.5
					K.Gowner=src
					walk_towards(K,M)
					src.firing = 0
					sleep(10)
					del(K)
				if(src.Kimimaro&&get_dist(src,M) >= 10)
					src.firing = 1
					view(src)<<"Kimimaro: Sawarabi!"
					var/obj/Sawarabi/K = new /obj/Sawarabi
					K.loc = src.loc
					K.nin=src.nin
					K.dir = src.dir
					K.name="[src]"
					K.Move_Delay=1.7
					K.Gowner=src
					walk_towards(K,M)
					src.firing = 0
					sleep(10)
					del(K)
				if(src.Kimimaro==1&&M.Village=="[src.Village]"||M.rank=="Acadamy Student"||M.rank=="Genin")
					return
				if(src.Kimimaro)
					src.firing = 1
					var/obj/Sawarabi/K = new /obj/Sawarabi
					K.loc = src.loc
					K.nin=src.shurikenskill
					K.dir = src.dir
					K.name="[src]"
					K.Move_Delay=1.5
					K.Gowner=src
					walk_towards(K,M)
					src.firing = 0
					sleep(10)
					del(K)
				if(src.Kidomaru&&get_dist(src,M) >= 10)
					src.firing = 1
					view(src)<<"Kidomaru: Web Aroows!"
					var/obj/SpiderArrow/K = new /obj/SpiderArrow
					K.loc = src.loc
					K.nin=src.nin
					K.dir = src.dir
					K.name="[src]"
					K.Move_Delay=1.7
					K.Gowner=src
					walk_towards(K,M)
					src.firing = 0
					sleep(10)
					del(K)
				if(src.==Kidomaru==1&&M.Village=="[src.Village]"||M.rank=="Acadamy Student"||M.rank=="Genin")
					return
				if(src.Kidomaru)
					src.firing = 1
					var/obj/SpiderArrow/K = new /obj/SpiderArrow
					K.loc = src.loc
					K.nin=src.shurikenskill
					K.dir = src.dir
					K.name="[src]"
					K.Move_Delay=1.5
					K.Gowner=src
					walk_towards(K,M)
					src.firing = 0
					sleep(10)
					del(K)

mob
	enemy//..attack
		Jiroubou
			name= "Jiroubou"
			icon = 'npcs.dmi'
			icon_state = "Jiroubou"
			Village="Sound Orginization"
			Jiroubou= 1
			Tekken = 1
			maxhealth=11500000
			health = 11500000
			tai = 115000
			nin = 110000
			gen = 110000
			shurikenskill=115000
			NPC=1
		Tayuya
			name= "Tayuya"
			icon = 'npcs.dmi'
			icon_state = "Tayuya"
			Village="Sound Orginization"
			Tayuya = 1
			Tekken = 1
			maxhealth=12500000
			health = 12500000
			tai = 215000
			nin = 210000
			gen = 210000
			shurikenskill=215000
			NPC=1
		Kyuubi
			name= "Kyuubi"
			icon='Kyuubi12.dmi'
			icon_state="2,1"
			density=1
			layer=FLY_LAYER
			Village="Dark"
			Tayuya = 1
			Tekken = 1
			maxhealth=50000000
			health = 50000000
			tai = 1000000
			nin = 1000000
			gen = 1000000
			shurikenskill=1000000
			NPC=1
		Sakon
			name= "Sakon"
			icon = 'npcs.dmi'
			icon_state = "Sakon"
			Village="Sound Orginization"
			Sakon = 1
			Tekken = 1
			maxhealth=13500000
			health = 13500000
			tai = 315000
			nin = 310000
			gen = 310000
			shurikenskill=315000
			NPC=1
		Kimimaro
			name= "Kimimaro"
			icon = 'npcs.dmi'
			icon_state = "Kimimaro"
			Village="Sound Orginization"
			Kimimaro = 1
			Tekken = 1
			maxhealth=15500000
			health = 15500000
			tai = 515000
			nin = 510000
			gen = 510000
			shurikenskill=415000
			NPC=1
		Kidomaru
			name= "Kidomaru"
			icon = 'npcs.dmi'
			icon_state = "Kido"
			Village="Sound Orginization"
			Kidomaru = 1
			Tekken = 1
			maxhealth=14500000
			health = 14500000
			tai = 415000
			nin = 410000
			gen = 410000
			shurikenskill=415000
			NPC=1
		rogueshinobi
			name= "Rogue Shinobi(Jounin Rank)"
			icon = 'sandnin.dmi'
			weaknin = 1
			Tekken = 1
			maxhealth=1000000
			health = 1000000
			tai = 800
			nin = 700
			gen = 400
			NPC=1
			rank="Missing"
		henchmen
			name= "Henchmen(Chuunin Rank)"
			icon = 'soundnin.dmi'
			weaknin = 1
			Tekken = 1
			maxhealth=4000
			health = 4000
			tai = 250
			nin = 200
			gen = 230
			shurikenskill=1000
			NPC=1
		bodyguards
			name= "BodyGuard(Tatsuma's)"
			icon = 'sandnin.dmi'
			Village="Sound Orginization"
			weaknin = 1
			Tekken = 1
			maxhealth=90000000000000
			health = 900000000000000
			tai = 9000000000000000
			nin = 9000000000000000
			gen = 90000000000000000
			shurikenskill=90000000000000
			NPC=1
		leader
			name= "Leader(Missing-NiN)"
			icon = 'waternin.dmi'
			weaknin = 1
			Tekken = 1
			maxhealth=20000
			health = 20000
			tai = 700
			nin = 800
			gen = 900
			shurikenskill=1000
			NPC=1
		orochimaru
			name= "Orochimaru"
			icon = 'orochimaru.dmi'
			orochimaru = 1
			Tekken = 1
			maxhealth=180000
			health = 180000
			tai = 6200
			nin = 7000
			gen = 4000
			shurikenskill=5000
			NPC=1
		DosuKinuta
			name= "Dosu Kinuta"
			icon = 'Dosu Kinuta.dmi'
			weaknin = 1
			Tekken = 1
			maxhealth=200000
			health = 200000
			tai = 15000
			nin = 15000
			gen = 15000
			shurikenskill=15000
			NPC=1

mob/var
	kyuubinpc=0
	orochimaru=0
	Tayuya=0
	Jiroubou=0
	Kimimaro=0
	Sakon=0
	Kidomaru=0
mob
	New()//when a mob is created
		..()
		sleep(20)
		if(isnull(src.client))//if it's not human
			ai_random_wander()//wander
			return..()//continue on with normal New() (create and whatnot)
		else
			return..()

mob/var/talkedto=0
mob/var/itachitalked=0
mob/npc/Naruto
	name = "Naruto"
	icon = 'npcs.dmi'
	icon_state = "Naruto"
	PK = 0
	health = 9999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category ="Naruto"
			switch(input("Hey will you do me a favor? I'll show you the Tiger sign it's really cool.") in list ("Yes","No","I'm Uzumaki too!","Get Lost"))
				if("Yes")
					if(usr.tiger==2)
						usr<<"Wow you really really did it? Thanks watch closely now."
						usr<<"You have learned how to do the Tiger sign"
						usr.Otiger=1
					if(usr.dogs==1)
						usr<<"What really? How mean. Fine tell her I won't write another one but don't think it's because she sent you see if I show you any more hand signs."
						usr.dogs=2
					else
						usr<<"Really thanks! Take this note to Sakura for me. I'll show you a hand sign when you return."
						usr.tiger=1
				if("No")
					usr<<"Fine then I didn't really need your help any ways."
				if("I'm Uzumaki too!")
					if(usr.Uzumaki == 1)
						usr<<"Hello fellow Uzumaki, welcome to our house."
						if(usr.rank == "Acadamy Student")
							return
						if(usr.Uzumaki&&usr.Mgen >=1000)
							usr << "<B><font color = blue>You Learned Oiroke No Jutsu!!"
							usr.verbs += new /mob/jutsu/verb/Sexy()
						else
							usr<<"You need 1k Gen to learn Oiroke No Jutsu."
						if(usr.Uzumaki&&usr.shurikenskill >=500&&usr.Mnin >= 5000)
							usr << "<B><font color = blue>You Learned Kage Shuriken!!"
							usr.verbs += new /mob/shuriken/verb/kageshuriken()
						else
							usr<<"You need 500 Shuriken Skill and 5k nin to learn Kage Shuriken."
						if(usr.Uzumaki&&usr.kunaiskill >=500&&usr.Mnin >= 2500)
							usr << "<B><font color = blue>You Learned Kage Kunai!!"
							usr.verbs += new /mob/kunai/verb/kagekunai()
						else
							usr<<"You need 500 Kunai Skill and 2,5k nin to learn Kage Kunai."
						if(usr.Uzumaki&&usr.Mnin >=5000)
							usr << "<B><font color = blue>You learned Tajuu Kage Bunshin No Jutsu!!"
							usr.verbs += new /obj/bunshins/TajuuKageBunshinNoJutsu/verb/TajuuKageBunshinNoJutsu()
						else
							usr<<"You need 5k Nin to learn Tajuu Kage Bunshin No Jutsu."
						if(usr.Uzumaki&&usr.Mnin>=3000)
							usr << "<B><font color = blue>You learned Nisen Rendan!!"
							usr.verbs += new /mob/jutsu/verb/NisenRendan()
						else
							usr<<"You need 3k Nin to learn Nisen Rendan."
						if(usr.Uzumaki&&usr.Mnin>=5000)
							usr << "<B><font color = blue>You learned Frog Summons!!"
							usr.contents += new /obj/Frog_Summoning_Scroll
						else
							usr<<"You need 5k Nin to learn Frog Summons."
						if(usr.Uzumaki&&usr.Mnin>=4000)
							usr<< "<B><font color = blue> your learned rasengan"
							usr.verbs += new /mob/jutsu/verb/Rasengan()
						else
							usr << "You need 4k Ninjutsu to learn rasengan"
						if(usr.Uzumaki&&usr.Mnin>=8000)
							usr<< "<B><font color = blue> You learned Futon Rasenshuriken"
							usr.verbs += new /mob/jutsu/verb/FuutonRasenshuriken()
						else
							usr << "You need 8k  nin to learn Fuuton Rasenshuriken"
						if(usr.Uzumaki&&usr.Mnin>=15000)
							usr<< "<B><font color = blue> You learned Oodama Rasengan!"
							usr.verbs += new /mob/jutsu/verb/OodamaRasengan()
						else
							usr << "you need 15k Nin to learn Oodama Rasengan"
						if(usr.Uzumaki&&usr.Mnin >= 500000)
							usr << "<B><font color = blue>You Learned Sage Mode!!"
							usr.verbs += new /mob/Senjutsu/verb/Sage_Mode()
						else
							usr << "You need 500k nin to learn Sage Mode."


					else
						usr<<"Lier leave the Uzumaki house NOW!"

mob/npc/Sakura
	name = "Sakura"
	icon = 'npcs.dmi'
	icon_state = "Sakura"
	PK = 0
	health = 9999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Sakura"
			switch(input("Hello how may I help you?") in list ("Can you show me a hand sign now?","Nevermind"))
				if("Can you show me a hand sign now?")
					if(usr.dogs==2)
						usr<<"Thank you I hope this time he listens. Herb Is the love of my life so dont get any dirty thoughts."
						usr<<"You have learned how to do the Dog sign"
						usr.Odog=1
					if(usr.tiger==1)
						usr<<"What you have a letter for me? Thank you."
						usr.tiger=2
					else
						usr<<"Take this letter back to Naruto and tell him never to even think about writeing another one and then I'll show the dog sign."
						usr.dogs=1

mob/npc/Sasuke
	name = "Sasuke"
	icon = 'npcs.dmi'
	icon_state = "Sasuke"
	PK = 0
	health = 9999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Sasuke"
			switch(input("What? Can't you see I'm busy training? Let me guess you want to learn a jutsu hand sign right?",text) in list ("Yes","No","I'm Uchiha too!","Forget it"))
				if("Yes")
					if(usr.dragon == 2)
						usr<<"It's about time I was almost out. Now watch I don't have time to waste showing you this twice."
						usr<<"You have learned how to do the Dragon sign"
						usr.Odragon=1
					else
						usr<<"I thought so. I'm running low on shurikens and I left some at the shop. Just grab them for me and bring them too me and I'll show you the Dragon sign."
						usr.dragon=1
				if("No")
					usr<<"Then stop bothering me your interrupting my training."
				if("I'm Uchiha too!")
					if(usr.Uchiha == 1)
						usr<<"Hello fellow Uchiha, welcome to our house."
						if(usr.rank == "Acadamy Student")
							return
						if(usr.Uchiha&&usr.Mnin >=2000&&usr.Mgen >= 2000)
							usr << "<B><font color = blue>Your sharingan has activated!!"
							usr.verbs += new /mob/uchiha/verb/Sharingan()
						else
							usr<<"You need 2k Nin & Gen to activate Sharingan."
						if(usr.Uchiha&&usr.Mnin >=20000&&usr.Mgen>=20000&&usr.Mtai >= 20000&&usr.kills>=150&&usr.Suses>=100)
							usr << "<B><font color = blue>You learned Mangekyou Sharingan!"
							usr.verbs += new /mob/uchiha/verb/MangekyouPrep()
						else
							usr<<"You need 20k all stats and 150 kills along with 100 Uses to activate Mangekyou."
						if(usr.Uchiha&&usr.Mnin >=10000&&usr.Mtai>=1500)
							usr << "<B><font color = blue>you learned Chidori!"
							usr.verbs += new /mob/jutsu/verb/Chidori()
						else
							usr<<"you need 10k  nin and tai to learn Chidori"
						if(usr.Uchiha&&usr.Mnin >=2500)
							usr << "<B><font color = blue>you learned Fire Armor"
							usr.verbs += new /mob/uchiha/verb/FireArmor()
						else
							usr <<"you need 2,5k  nin to learn FireArmor"
						if(usr.Uchiha&&usr.Mnin>= 3000&&usr.Mtai >= 3000)
							usr <<"<B><font color = blue>you learned Black Chidori"
							usr.verbs += new /mob/jutsu/verb/BlackChidori()
						else
							usr <<"you need 3k NIN and tai to learn Black chidori"
						if(usr.Uchiha&&usr.Mnin>=7000)
							usr.verbs += new /mob/uchiha/verb/ChidoriNagashi()
							usr<<"<B><font color = blue>you learned Chidori Nagashi"
						else
							usr<<"you need 7k nin chidori nagashi"
						if(usr.Uchiha&&usr.Mnin>=2500&&usr.Mtai>=2500)
							usr.verbs += new /mob/Uchiha/verb/ChidoriSenban()
							usr <<"<B><font color = blue>You learned Chidori Senban!"
						else
							usr<<"You need 2,5k nin and gen to learn Chidori Senban!"
						if(usr.Uchiha&&usr.Mnin>=7000&&usr.Mchakra>=30000)
							usr.verbs += new /mob/uchiha/verb/kirin()
							usr <<"<B><font color = blue>You learned Kirin!"
						else
							usr <<"you need 7k nin and 30k chakra to learn Kirin!"

					else
						usr<<"Lier leave the Uchiha house NOW!"


mob/npc/Haku
	name = "Haku"
	icon = 'haku.dmi'
	PK = 0
	health = 9999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Haku"
			switch(input("Hello *smiles* are you from my clan?",text) in list ("Yes","Forget it"))
				if("Yes")
					if(usr.Haku == 1)
						usr<<"Hello fellow clan memeber, welcome to our house."
						if(usr.Haku&&usr.Mnin >=3000&&usr.Mtai>=3000)
							usr << "<B><font color = blue>You have learned Sensatsu Suishou!"
							usr.verbs += new /mob/haku/verb/SensatsuSuishou()
						else
							usr<<"You need 3k Nin & Tai to learn Sensatsu Suishou."
						if(usr.Haku&&usr.Mnin >=5000)
							usr<<"<b><font color=blue> You have learned Kage Needle No Jutsu!"
							usr.verbs += new /mob/needle/verb/Needle_Jutsu()
						else
							usr<<"You need 5k Nin to learn Kage Needle No Jutsu."
						if(usr.Haku&&usr.Mnin >=7000)
							usr << "<B><font color = blue>You learned Makyou Hyoushou!"
							usr.verbs += new /mob/haku/verb/MakyouHyoushou()
						else
							usr<<"You need 7k Nin to learn Mirrors."
						if(usr.Haku&&usr.Mnin>=2500)
							usr<<"<b><font color=blue> You have learned Ice Armor!"
							usr.verbs += new /mob/ice/verb/IceArmor()
						else
							usr<<"You need 2,5k Nin to learn Ice Armor."
						if(usr.Haku&&usr.Mgen >=2500&&usr.Mnin>=2500)
							usr<<"<b><font color=blue>You have learned Teleport!"
							usr.verbs += new /mob/nara/verb/kageteleport()
						else
							usr<<"You need 2,5k Nin & Gen to learn Teleport."
					else
						usr<<"Lier leave my house NOW!"
				if("Forget it")
					usr<<"Ohh ok do you have a dream?"

mob/npc/Kido
	name = "Kido"
	icon = 'npcs.dmi'
	icon_state = "Kido"
	PK = 0
	health = 9999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Kido"
			switch(input("Did Orochimaru tell you to come",text) in list ("Yes","Forget it"))
				if("Yes")
					if(usr.Spiderclan == 1)
						usr<<"Hello fellow clan memeber, welcome to our house."
						if(usr.Spiderclan&&usr.Mnin >=1500&&usr.Mtai>=1500)
							usr << "<B><font color = blue>You have learned CreateBows!"
							usr.verbs += new /mob/Spiderclan/verb/CreateSpiderBow()
						else
							usr<<"You need 1,5k Nin & Tai to learn Create Arrow."
						if(usr.Spiderclan&&usr.Mnin >=4000)
							usr<<"<b><font color=blue> You have learned Create Arrows!"
							usr.verbs += new /mob/Spiderclan/verb/CreateSpiderArrows()
						else
							usr<<"You need 4k Nin to learn Homing Arrows."
						if(usr.Spiderclan&&usr.Mnin >=3000)
							usr << "<B><font color = blue>You learned Homing Arrows!"
							usr.verbs += new /mob/Spiderclan/verb/HomingArrows()
						else
							usr<<"You need 3k Nin to learn throw arrows."
						if(usr.Spiderclan&&usr.Mchakra >=20000&&usr.Mnin>=7000)
							usr<<"<b><font color=blue>You have learned Web Kyuu!"
							usr<<"<b><font color=blue> You have learned Web Sousou!"
							usr.verbs += new /mob/Spiderclan/verb/WebSabakuSousou()
							usr.verbs += new /mob/Spiderclan/verb/WebSabakuKyuu()
						else
							usr<<"You need 7k Nin and 20k chakra to learn Web Kyuu."
							usr<<"You need 7k Nin and 20k chakra to learn Web Sousou."
						if(usr.Spiderclan&&usr.Mnin>=10000)
							usr<<"<b><font color=blue>You have learned Spiders Web!"
							usr.verbs += new /mob/Spiderclan/verb/Spiderweb()
						else
							usr<<"You need 10k Nin to learn SpiderWeb."
						if(usr.Spiderclan&&usr.Mnin>=2500)
							usr<<"<b><font color=blue>You have learned Create Spikes!"
							usr.verbs += new /mob/Spiderclan/verb/CreateSpiderSpikes()
						else
							usr<<"You need 2,5k Nin to learn Create Spikes."
						if(usr.Spiderclan&&usr.Mnin>=2500)
							usr<<"<b><font color=blue>You have learned Homing Spikes!"
							usr.verbs += new /mob/Spiderclan/verb/HomingSpikes()
						else
							usr<<"You need 2,5k Nin to learn Homing Spikes."
					else
						usr<<"Lier leave my house NOW!"
				if("Forget it")
					usr<<"You are nothing but a puppet"



mob/npc/Choji
	name = "Choji"
	icon = 'Choji.dmi'
	PK = 0
	health = 9999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Choji"
			switch(input("Hello this is the Akimichi house",text) in list ("I'm Akimichi too!","Forget it"))
				if("I'm Akimichi too!")
					if(usr.Akimichi == 1)
						usr<<"Hello, welcome to our house."
						if(usr.Akimichi&&usr.Mtai >=2000)
							usr << "<B><font color = blue>You learned Nikudan Sensha!!"
							usr.verbs += new /mob/Akimichi/verb/NikudanSensha()
						else
							usr<<"You need 2k Tai to learn Nikudan Sensha."
						if(usr.Akimichi&&usr.Mnin >=3000)
							usr << "<B><font color = blue>You learned Baika No Jutsu!"
							usr.verbs += new /mob/Akimichi/verb/BaikaNoJutsu()
						else
							usr<<"You need 3k Nin to learn Baika No Jutsu."
						if(usr.Akimichi&&usr.Mtai >=2500)
							usr << "<B><font color = blue>You learned Nikudan Hari Sensha!"
							usr.verbs += new /mob/Akimichi/verb/NikudanHariSensha()
						else
							usr<<"You need 2,5k tai to learn Nikudan Hari Sensha."
						if(usr.Akimichi&&usr.Mnin >=750&&usr.calories>=750&&usr.Mtai>=750)
							usr << "<B><font color = blue>You learned Babun Baika No Jutsu!"
							usr.verbs += new /mob/Akimichi/verb/BabunBaikaNoJutsu()
						else
							usr<<"You need 750 Tai & Nin & Calories to learn Babun Baika No Jutsu."

					else
						usr<<"Lier leave the Akimichi house NOW!"
						return
				if("Forget it")
					usr<<"Ohh ok do you have some food?"
mob/npc/Nara
	name = "Shikamaru"
	icon = 'Nara.dmi'
	PK = 0
	health = 9999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Shikamaru"
			switch(input("How boring this is, this is the Nara house",text) in list ("I'm Nara too!","Forget it"))
				if("I'm Nara too!")
					if(usr.Nara == 1)
						usr<<"Hello, welcome to our house."
						if(usr.Nara&&usr.Mgen >=5000)
							usr << "<B><font color = blue>You learned Kage Shibari No Jutsu!"
							usr.verbs += new /mob/nara/verb/kageshibari()
							usr.verbs += new /mob/nara/verb/ExtendShadow()
							usr.verbs += new /mob/nara/verb/RetractShadow()
						else
							usr<<"You need 5k Gen to learn Kage Shibari No Jutsu."
						if(usr.Nara&&usr.Mnin>=7000)
							usr << "<B><font color = blue>You learned Kage Kubi Shibaru!"
							usr.verbs += new /mob/nara/verb/KageKubiShibaru()
						else
							usr<<"You need 7k Nin to learn Kage Kubi Shibaru."
						if(usr.Nara&&usr.Mgen >=3000&&usr.Mnin>=3000)
							usr<<"<b><font color=blue>You have learned Kage Blinding No Jutsu!"
							usr.verbs += new /mob/nara/verb/kageblind()
						else
							usr<<"You need 3k Nin & Gen to learn Kage Blinding No Jutsu."
						if(usr.Nara&&usr.Mgen >=2500&&usr.Mnin>=2500)
							usr<<"<b><font color=blue>You have learned Teleport!"
							usr.verbs += new /mob/nara/verb/kageteleport()
						else
							usr<<"You need 2,5k Nin & Gen to learn Teleport."
						if(usr.Nara&&usr.Mnin>=3000)
							usr<<"<b><font color=blue>You learned Shadow No Jutsu"
							usr.verbs += new /mob/nara/verb/ShadowNoJutsu()
						else
							usr<<"You need 3k Nin to learn Shadow No Jutsu."
					else
						usr<<"Lier leave the Nara house NOW!"
						return
				if("Forget it")
					usr<<"What a drag"

mob/npc/Kamizuri
	name = "Bee Keeper"
	icon = 'BeeArmor.dmi'
	PK = 0
	health = 9999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Bee Keeper"
			switch(input("What do you want I'm beezy.",text) in list ("I'm Kamizuri too!","Forget it"))
				if("I'm Kamizuri too!")
					if(usr.Kamizuri == 1)
						usr<<"Hello, welcome to our house."
						if(usr.Kamizuri&&usr.Mnin >=5000)
							usr << "<B><font color = blue>You learned your Bee options!"
							usr.verbs += new /mob/Kamizuri/verb/summonbees()
							usr.verbs += new /mob/Kamizuri/verb/Placebee()
							usr.verbs += new /mob/Kamizuri/verb/Destroybee()
						else
							usr<<"You need 5k Nin to learn how to use Bees."
						if(usr.Kamizuri&&usr.Mnin >=7000)
							usr << "<B><font color = blue>You learned how to explode your Bees!"
							usr.verbs += new /mob/Kamizuri/verb/ExplodeBee()
						else
							usr<<"You need 7k Nin to learn how to Explode Bees"
						if(usr.Kamizuri&&usr.Mnin >=2500)
							usr << "<B><font color = blue>You learned Bee Armor!"
							usr.verbs += new /mob/Kamizuri/verb/BeeArmor()
						else
							usr<<"You need 2,5k Nin to learn Bee Armor."
						if(usr.Kamizuri&&usr.Mnin >=7000&&usr.Mchakra>=20000)
							usr << "<B><font color = blue>You learned Bee Kyuu!"
							usr.verbs += new /mob/Kamizuri/verb/BeeSabakuKyuu()
						else
							usr<<"You need 750 Nin & 10000 Chakra to learn Bee Kyuu."
						if(usr.Kamizuri&&usr.Mnin >=1000&&usr.Mchakra>=11000)
							usr << "<B><font color = blue>You learned Bee Sousou!"
							usr.verbs += new /mob/Kamizuri/verb/BeeSabakuSousou()
						if(usr.Kamizuri&&usr.Mnin >=5000&&usr.Mchakra>=10000)
							usr << "<B><font color = blue>You learned Bee summons!"
							usr.contents += new /obj/Bee_Summoning_Scroll
						else
							usr<<"You need 5000 Nin & 10000 Chakra to learn Bee summons."
					else
						usr<<"Lier leave the Kamizuri house NOW!"
						return
				if("Forget it")
					usr<<"Bee gone!"

mob/npc/Kabuto
	name = "Kubuto"
	icon = 'Kabuto.dmi'
	PK = 0
	health = 9999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Kubuto"
			switch(input("What do you want I'm working on my cards.",text) in list ("Can you heal me?","INFO Cards","Give me a pill","I'm a Medic too!","Forget it"))
				if("I'm a Medic too!")
					if(usr.Medical == 1)
						usr<<"Hello, welcome to our house."
						if(usr.Medical&&usr.Mgen >=2500)
							usr << "<B><font color = blue>You have acquired Shousen Jutsu!!"
							usr.verbs += new /mob/medical/verb/Shousen_Jutsu()
						else
							usr<<"You need 2,5k Gen to learn Shousen Jutsu."
						if(usr.Medical&&usr.Mnin >=5000)
							usr << "<B><font color = blue>You have acquired Chakra No Mesu!!"
							usr.verbs += new /mob/medical/verb/ChakraNoMesu()
						else
							usr<<"You need 5k Nin to learn Chakra No Mesu."
						if(usr.Medical&&usr.Mnin >=2500)
							usr.verbs += new /mob/medical/verb/SliceTendons()
							usr<<"You have learned Slice Tendons."
						else
							usr<<"You need 2,5k Nin to learn Slice Tendons."
						if(usr.Medical&&usr.Mnin >=2500)
							usr.verbs += new /mob/medical/verb/ScrewNerves()
							usr<<"You have learned Screw Nerves."
						else
							usr<<"You need 2,5k Nin to learn Screw Nerves."
						if(usr.Medical&&usr.Mgen >= 100)
							usr.verbs += /mob/medical/verb/InfoCards
							usr<<"You have learned Info Cards."
						else
							usr<<"Hit a log noob."
						if(usr.Medical&&usr.Mgen >= 2500)
							usr << "<B><font color = blue>You have acquired Restore!!"
							usr.verbs += new /mob/medical/verb/Restore_Jutsu()
						else
							usr<<"You need 2,5k Gen to learn Restore."
						if(usr.Medical&&usr.Mnin >= 7000)
							usr << "<B><font color = blue>You have acquired Chakra Absorb!!"
							usr.verbs += new /mob/medical/verb/ChakraAbsorb()
						else
							usr<<"You need 7k Nin to learn Chakra Absorb."
					else
						usr<<"Lier leave the Medic house NOW!"
						return
				if("Can you heal me?")
					usr<<"Ok then."
					usr.health=usr.maxhealth
					usr.chakra=usr.Mchakra
					usr<<"There you go good as new."
				if("Give me a pill")
					switch(input("That will be 2000 Yen.", text) in list("Yes","No"))
						if("Yes")
							if(usr.Yen >= 2000)
								usr.Yen -= 2000
								var/obj/Pill/P = new/obj/Pill
								P.loc = usr
								usr<<"Here you go."
							else
								usr<<"Not enough money!"
						else
							usr<<"Ok."
				if("INFO Cards")
					for(var/mob/M in world)
						if(M.client&&M.z==usr.z)
							usr<<"{\icon[M][M.name],Rank - [M.rank], health - [M.health],Chakra - [M.chakra]"
							usr<<"Tai - [M.tai],Nin - [M.nin],Gen - [M.gen]"
							usr<<"Location; [M.x],[M.y]"
				if("Forget it")
					usr<<"Ok then back to my cards."

mob/npc/Kaguya
	name = "???"
	icon = 'Kaguya.dmi'
	PK = 0
	health = 9999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "???"
			switch(input("What, this is the Kaguya house",text) in list ("I'm Kaguya too!","Forget it"))
				if("I'm Kaguya too!")
					if(usr.Kaguya == 1)
						usr<<"Hello."
						if(usr.Kaguya&&src.Mtai >=2000)
							usr << "<B><font color = blue>You learned how to develop a sword out of your arm bone!"
							usr.verbs += new /mob/kaguyajutsu/verb/CreateBoneSword()
						else
							usr<<"You need 2k Tai to learn Bone Sword No Jutsu."
						if(usr.Kaguya&&usr.Mtai >=2000)
							usr << "<B><font color = blue>You learned how to develop a whip out of your spinal column!"
							usr.verbs += new /mob/kaguyajutsu/verb/CreateSpineWhip()
						else
							usr<<"You need 2k Tai to learn Spine Wipe."
						if(usr.Kaguya&&usr.Mtai >=1000)
							usr << "<B><font color = blue>You learned Yanagi No Mai!"
							usr.verbs += new /mob/kaguyajutsu/verb/YanagiNoMai()
						else
							usr<<"You need 1k Tai to learn Yanagi No Mai."
						if(usr.Kaguya&&usr.Mtai >=2500)
							usr << "<B><font color = blue>You learned Tsubaki No Mai!"
							usr.verbs += new /mob/kaguyajutsu/verb/TsubakiNoMai()
						else
							usr<<"You need 2,5k Tai to learn Tsubaki No Mai."
						if(usr.Kaguya&&usr.Mtai >=2000)
							usr << "<B><font color = blue>You learned Karamatsu No Mai!"
							usr.verbs += new /mob/kaguyajutsu/verb/KaramatsuNoMai()
						else
							usr<<"You need 2k Tai to learn Karamatsu No Mai."
						if(usr.Kaguya&&usr.Mtai >=6000)
							usr << "<B><font color = blue>You learned Tessenka No Mai!"
							usr.verbs += new /mob/kaguyajutsu/verb/TessenkaNoMai()
						else
							usr<<"You need 6k Tai to learn Tessenka No Mai."
						if(usr.Kaguya&&usr.Mtai >=1000)
							usr << "<B><font color = blue>You learned Teshi Sendan!"
							usr.verbs += new /mob/kaguyajutsu/verb/TeshiSendan()
						else
							usr<<"You need 1k Tai to learn Teshi Sendan."
						if(usr.Kaguya&&usr.Mtai >=7000&&usr.Mchakra>=10000)
							usr << "<B><font color = blue>You learned Sawarabi No Mai!"
							usr.verbs += new /mob/kaguyajutsu/verb/Sawarabi()
						else
							usr<<"You need 7k Tai & 10k Chakra to learn Sawarabi No Mai."
						if(usr.Kaguya&&usr.Mtai>=5000)
							usr<<"<B><font color = blue>Você aprendeu O Bone Defense"
							usr.verbs += new/mob/Kaguya/verb/BoneDefense()
						else
							usr<<"Você necessita de 5k tai para aprende a Bone Defense"
					else
						usr<<"Lier leave the Kaguya house NOW!"
						return
				if("Forget it")
					usr<<"Fine"
					return

mob/npc/Kiba
	name = "Kiba"
	icon = 'Kiba.dmi'
	PK = 0
	health = 9999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "???"
			switch(input("Ya, this is the Inuzuka house what do you want?",text) in list ("I'm Inuzuka too!","Forget it"))
				if("I'm Inuzuka too!")
					if(usr.Inuzuka == 1)
						usr<<"Hello."
						if(usr.Mtai >=50&&usr.Clan=="Inuzuka")
							usr << "<B><font color = blue>You learned how to Tame Dogs!"
							usr.verbs += new /mob/inuzuka/verb/Tame()
						else
							usr<<"Hit a log noob."
						if(usr.Inuzuka&&usr.Mtai >=3000)
							usr << "<B><font color = blue>You learned Tsuuga!!"
							usr.verbs += new /mob/Inuzuka/verb/Gatsuuga()
						else
							usr<<"You need 3k Tai to learn Tsuuga."
						if(usr.Inuzuka&&usr.Mgen >=2500)
							usr << "<B><font color = blue>You learned Juujin Bunshin!!"
							usr.verbs += new /mob/Inuzuka/verb/JuujinBunshin()
						else
							usr<<"You need 2,5k gen to learn Juujin Bunshin."
						if(usr.Inuzuka&&usr.Mtai >=5000&&usr.Mnin >= 5000)
							usr << "<B><font color = blue>You learned Soutourou!!"
							usr.verbs += new /mob/Inuzuka/verb/Soutourou()
						else
							usr<<"You need 5k nin and tai to learn Soutourou."
						if(usr.Inuzuka&&usr.Mtai >=5000)
							usr << "<B><font color = blue>You learned Garouga!!"
							usr.verbs += new /mob/Inuzuka/verb/Garouga()
						else
							usr<<"You need 5k tai to learn Garouga."
						if(usr.Inuzuka&&usr.Mtai >=2500)
							usr << "<B><font color = blue>You learned Gatsuuga!"
							usr.verbs += new /mob/Inuzuka/verb/Gatsuuga1()
						else
							usr<<"You need 2,5k Tai to learn Gatsuuga."
					else
						usr<<"Lier leave the Inuzuka house NOW!"
				if("Forget it")
					usr<<"Forgoten"
					return
mob/npc/Lee
	name = "Lee"
	icon = 'npcs.dmi'
	icon_state ="Lee"
	PK = 0
	health = 99999999999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Lee"
			switch(input("Hello you enjoy climbing too I see. Hey would you do me a huge favor?",text) in list ("Yes","No"))
				if("Yes")
					if(usr.horse == 2)
						usr<<"Thanks man I hope they weren't too heavy. Here let me show you that sign."
						usr<<"You have learned how to do the Horse sign"
						usr.Ohorse=1
					else
						usr<<"I left my weights by a tree at the bottom of the mountain. If you get them for me and bring them to me I'll show you the Horse sign."
						usr.horse=1
				if("No")
					usr<<"Ok your loss"

mob/npc/Neiji
	name = "Neiji"
	icon = 'npcs.dmi'
	icon_state = "Neiji"
	PK = 0
	health = 99999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Neiji"
			switch(input("What is it?",text) in list ("Can you show me a hand sign?","I am weaker then you","Nothen","I'm hyuuga too!"))
				if("Can you show me a hand sign?")
					usr<<"Admit that you are weaker then me"
					return
				if("I am weaker then you")
					usr<<"That's right and you can never change who you are. Now watch weak one."
					usr.Oram=1
					usr<<"You have learned the Ram sign"
				if("I'm hyuuga too!")
					if(usr.Hyuuga == 1)
						usr<<"Hello fellow Hyuuga, welcome to our house."
						if(usr.rank == "Acadamy Student")
							return
						if(usr.knowK == 0&&usr.Mtai >=5000)
							usr<<"You have become very strong [usr]..I think it is time to teach you Hakkeshou Kaiten,the Hyuuga ultimate defense jutsu. Use it wisely."
							usr.knowK = 1
							usr.verbs += new /mob/hyuuga/verb/HakkeshouKaiten()
						else
							usr<<"You need 5k tai to learn hakkeshou kaiten"
						if(usr.knowJ == 0&&usr.Mtai >=1000)
							usr<<"It is time that you learn our clan's fighting style, Jyuuken."
							usr.knowJ = 1
							usr.verbs += new /mob/hyuuga/verb/Jyuken()
						if(usr.knowKK == 0&&usr.Mtai >=3500)
							usr<<"I will now teach you Hakke Kuushou."
							usr.knowJ = 1
							usr.verbs += new /mob/hyuuga/verb/HakkeKuusho()
						if(usr.Hyuuga&&usr.Mtai >=5000&&usr.Mgen >= 5000)
							usr << "<B><font color = blue>Your byakugan has activated!!"
							usr.verbs += new /mob/hyuuga/verb/Byakugan()
						else
							usr<<"You need 5k tai and gen to activate your Byakugan."
					else
						usr<<"Lier leave the Hyuuga house NOW!"
						return

mob/npc/Kakashi
	name = "Kakashi"
	icon = 'npcs.dmi'
	icon_state = "Kakashi"
	PK = 0
	health = 999999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Kakashi"
			switch(input("Come to the great copy ninja to learn a hand sign have we?",text) in list ("Yes","No","I'm Hatake too.","I wanna learn new jutsus"))
				if("Yes")
					if(usr.ox == 2)
						usr<<"Good job to be honest I didn't think you had what it takes."
						usr.Oox=1
						usr<<"You have learned the Ox sign."
					else
						usr<<"Climb to the top of this tree to prove you can control your chakra and not blow yourself up and I shall think about it."
						usr.ox=1
				if("No")
					usr<<"You are even more foolish then I thought."
				if("I'm Hatake too.")
					if(usr.Hatake)
						usr<<"Really...?"
						if(usr.Hatake&&usr.Mtai >=2500)
							usr << "<B><font color = blue>You learned how to open the First Gate!"
							usr.verbs += new /mob/Hatake/verb/OpenFirstGate()
						else
							usr<<"<B><font color = blue>You need 2,5k Taijutsu to learn how to open the First Gate!."
						if(usr.Hatake&&usr.Mnin >= 2500)
							usr << "Hmm... You seem ready... Now, I'll teach you the basics of controlling your Sharingan!"
							usr << "<B><font color = blue>You learned to control your Sharingan!!"
							usr.verbs += new /mob/Hatake/verb/Sharingan()
						else
							usr<<"<B><font color = blue>You need 2,5k nin to Learn to control your Sharingan."
						if(usr.Hatake&&usr.Mnin >= 2500&&usr.Mtai >=2500&&usr.Mchakra >= 5000)
							usr << "<B><font color = blue>You learned Raikiri!!"
							usr.verbs += new /mob/Hatake/verb/Raikiri()
						else
							usr<<"<B><font color = blue>You need 2500 Taijutsu and Ninjutsu and 5k chakra to learn Raikiri."
						if(usr.Hatake&&usr.Mnin >= 5000&&usr.Mtai >=5000&&usr.kills >= 250&&usr.HSuses >= 300)
							usr << "<B><font color = blue>You learned how to for your Sharingan from normal to the Legendary Mangekyou form!!!"
							usr.verbs += new /mob/Hatake/verb/HatakeMangekyouPrep()
						else
							usr<<"<B><font color = blue>You need 5k Taijutsu and Ninjutsu and you also need to have 250 kills and used your Sharingan more than 300 times to be able to learn how to get Mangekyou Sharingan."
						if(usr.Hatake&&usr.Mnin>=2500)
							usr << "<B><font color = blue>You learned Dog Summons!!"
							usr.contents += new /obj/Dog_Summoning_Scroll
						else
							usr<<"You need 2,5k Nin to learn Dog Summons."
						if(usr.Hatake&&usr.Mtai>=1000&&usr.maxhealth >= 10000)
							usr <<"<B><font color = blue>You learned how to tame your dogs!!"
							usr.verbs += new /mob/Hatake/verb/Tame()

					else
						usr << "Your not a Hatake... You can not learn anything from me!"
				if("I wanna learn new jutsus")
					if(usr.Orabbit >=1&&usr.ChakraC>=100&&usr.Mnin>=100000&&usr.maxhealth>=500000&&usr.Mtai>=100000)
						usr<<"<b><font color = green> I thing this can be good for you..and i going to teach you the Chidori!!!"
						usr.verbs += new /mob/jutsu/verb/Chidori()
					else
						usr<<"You are weak...when you become more strong i teach you"

mob/npc/Jiraiya
	name = "Jiraiya"
	icon = 'npcs.dmi'
	icon_state = "Jiraiya"
	PK = 0
	health = 99999999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Jiraiya"
			switch(input("Hey have you seen my wolf?",text) in list ("Yes","No","Im part of your clan","Got any Summon scrolls?","Redo my Seals","I wanna learn jutsus"))
				if("Yes")
					if(usr.rat == 2)
						usr<<"Ohh thank you so much you saved his life watch this."
						usr.Orat=1
						usr<<"You have learned the Rat."
					else
						usr<<"Don't tease me."
						usr.rat=1
				if("No")
					usr<<"Damn. Well if you find him let me know I'll show you the Rat sign."
					usr.rat=1
				if("Im part of your clan")
					if(usr.Jiraya)
						usr << "Welcome to the clan"
					if(usr.Jiraya&&usr.Mtai>=5000)
						usr <<"<B><font color = blue>You learn Ninpou: Hari Jizou"
						usr.verbs += new /mob/jiraya/verb/Peacock()
					else
						usr<<"you need 5k tai to learn Ninpou Hari Jizou"
					if(usr.Jiraya&&usr.Mgen>=3500)
						usr<<"<B><font color = blue>You Learn Doton Yomi"
						usr.verbs += new /mob/jiraya/verb/DotonYomi()
					else
						usr<<"you need 3,5k  gen to learn Doton Yomi"
					if(usr.Jiraya&&usr.Mnin>=5000&&usr.Mchakra>=10000)
						usr.verbs += new /mob/Sun/verb/TaiyouGoukakyuu()
						usr<<"<B><font color = blue> You learn Tayou Goukakyuu"
					else
						usr<<"you need 5k nin and 10k chakra to learn Tayou Goukakyuu"
					if(usr.Jiraya&&usr.Mnin>=1500)
						usr<< "<B><font color = blue>You learn rasengan"
						usr.verbs += new /mob/jutsu/verb/Rasengan()
					else
						usr << "You need 1,5k Ninjutsu to learn rasengan"
					if(usr.Jiraya&&usr.Mnin >=6000)
						usr << "<B><font color = blue>You Learn Chou Oodama Rasengan!"
						usr.verbs += new /mob/jutsu/verb/chouoodama()
					else
						usr << "you need 6k nin to learn chou oodama rasengan!"
					if(usr.Jiraya&&usr.Mnin>=1500)
						usr << "<B><font color = blue>You learned Frog Summons!!"
						usr.contents += new /obj/Frog_Summoning_Scroll
					else
						usr<<"You need 1,5k Nin to learn Frog Summons."
				if("Got any Summon scrolls?")
					if(!usr.talkedto&&usr.Mnin>=500&&usr.Mgen>=500&&usr.Mchakra>=10000)
						usr<<"You seem to have a great potential."
						usr.talkedto=1
						usr.random=rand(1,3)
						if(usr.random==3)
							usr.random=rand(1,3)
							if(usr.random==2)
								var/obj/Frog_Summoning_Scroll/F = new()
								F.loc=usr
								usr<<"To Summon your frog you must do the required seals and give a blood sacrifice"
								usr<<"Good luck in training Kuchiyose!"
							if(usr.random==1)
								var/obj/Slug_Summoning_Scroll/F = new()
								F.loc=usr
								usr<<"To Summon your Slug you must do the required seals and give a blood sacrifice"
								usr<<"Good luck in training Kuchiyose!"
							if(usr.random==3)
								var/obj/Big_Snake_Scroll/F = new()
								F.loc=usr
								usr<<"To Summon your Snake you must do the required seals and give a blood sacrifice"
								usr<<"Good luck in training Kuchiyose!"
						else
							usr<<"But I'm too busy to play with you, I must finish my research *Follows a pretty girl*."
					else
						if(usr.talkedto)
							usr<<"Didn't I say I don't have the time to play?"
						else
							usr<<"You are weak. Talk to me when your worth the time to train."
				if("Redo my Seals")
					if(usr.rank=="Acadamy Student"||usr.rank=="Genin"||usr.rank=="Chuunin")
						usr<<"You must be a Jounin or higher."
						return
					if(usr.Kyuubi)
						if(usr.kyuu2>=1)
							if(usr.kyuu2>=1&&usr.kills>=250)
								usr<<"Wow you have become the practiced killer, ok now relax this is a trust test."
								usr.kyuu3=1
								sleep(30)
								usr<<"There you go you should receive a bigger boost now."
								return
							else
								usr<<"You have not killed enough."
								return
						else
							if(usr.Kyuubi==1)
								usr<<"Wow you have ranked up some, ok now relax this is a trust test."
								usr.kyuu2=1
								sleep(30)
								usr<<"There you go you should receive a bigger boost now."
								return
							else
								usr<<"Your rank is to low."
								return
					else
						usr<<"You do not have tails."
					if(usr.bit==1)
						if(usr.CS2>=1)
							if(usr.CS2>=1&&usr.kills>=250)
								usr<<"Wow you have become the practiced killer, ok now relax this is a trust test."
								usr.CS3=1
								sleep(30)
								usr<<"There you go you should receive a bigger boost now."
								return
							else
								usr<<"You have not killed enough."
								return
						else
							if(usr.bit==1)
								usr<<"Wow you have ranked up some, ok now relax this is a trust test."
								usr.CS2=1
								sleep(30)
								usr<<"There you go you should receive a bigger boost now."
								return
							else
								usr<<"Your rank is to low."
								return

					else
						usr<<"You do not have Cursed Seal."
				if("I wanna learn jutsus")
					if(usr.Orabbit>=1&&usr.ChakraC>=100&&usr.maxhealth>=50000&&usr.Mnin>=15000)
						usr<<"<b><font color = blue>Hmmm....i think this can help you...I will teach you the Rasengan!"
						usr.verbs += new /mob/jutsu/verb/Rasengan()
					else
						usr<<"Don't tease me...you are weak...go train!!"
mob/npc/Gaara
	name = "Gaara"
	icon = 'npcs.dmi'
	icon_state = "Gaara"
	PK = 0
	health = 99999999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Gaara"
			switch(input("Help me awaken my demon shead your blood for me.",text) in list ("Yes","No","I'm Gaara too.","Unlock My Demon"))
				if("Yes")
					usr.maxhealth -= 1000
					usr<<"mmmmm That's it now watch closely and run before it's too late."
					usr.Oboar=1
					usr<<"You have learned the Boar sign."
				if("No")
					usr<<"Coward"
				if("I'm Gaara too.")
					if(usr.Gaaraclan)
						usr<<"Really."
						if(usr.Gaaraclan&&usr.shurikenskill >=500)
							usr << "<B><font color = blue>You learned Suna Shuriken No Jutsu!"
							usr.verbs += new /mob/gaara/verb/SunaShuriken()
						else
							usr<<"you need 500 shuriken skill to leaned suna shuriken."
						if(usr.Gaaraclan&&usr.Mgen >=2500&&usr.KawaN >= 30)
							usr << "<B><font color = blue>You learned Suna Shushin No Jutsu!!"
							usr.verbs += new /mob/gaara/verb/SunaShushinNoJutsu()
						else
							usr<<"You need 2,5k gen & 30 Kawarimi uses to learn Suna Shushin No Jutsu."
						if(usr.Gaaraclan&&usr.Mtai >=5000)
							usr << "<B><font color = blue>You learned Sand Sphere!"
							usr.verbs += new /mob/gaara/verb/SandSphere()
						else
							usr<<"You need 5k tai to learn Sand Sphere."
						if(usr.Gaaraclan&&usr.Mgen >=2500&&usr.Mnin >= 2500)
							usr << "<B><font color = blue>You learned Suna Bunshin No Jutsu!"
							usr.verbs += new /obj/bunshins/SunaBunshinnojutsu/verb/SunaBunshinNoJutsu()
						else
							usr<<"You need 2,5k gen and 2,5k nin to learn Suna Bunshin No Jutsu."
						if(usr.Gaaraclan&&usr.Mnin >=750&&usr.Mchakra>=10000)
							usr << "<B><font color = blue>You learned Sabaku Kyuu!"
							usr.verbs += new /mob/gaara/verb/SabakuKyuu()
						else
							usr<<"You need 7k Nin & 20k Chakra to learn Sabaku Kyuu."
						if(usr.Gaaraclan&&usr.Mnin >=7000&&usr.Mchakra>=20000)
							usr << "<B><font color = blue>You learned Sabaku Kyuu!"
							usr.verbs += new /mob/gaara/verb/SabakuSousou()
						else
							usr<<"You need 7k Nin & 20k Chakra to learn Sabaku Kyuu Finish."
						if(usr.Gaaraclan&&usr.Mnin>=2500)
							usr << "<B><font color = blue>You learned Sand Armor!"
							usr.verbs += new /mob/gaara/verb/SandArmor()
						else
							usr<<"You need 2,5k nin to learn Sand Armor."
				if("Unlock My Demon")
					if(usr.rank=="Acadamy Student"||usr.rank=="Genin"||usr.rank=="Chuunin")
						usr<<"You must be a Jounin or higher."
						return
					if(usr.Shukkaku==1&&usr.kaku2<=0)
						usr<<"You have ranked up some, your still a no body though."
						usr.kaku2=1
						sleep(30)
						usr<<"There you go you should receive a bigger boost now."
						return
					if(usr.kaku2>=1&&usr.kills>=250)
						usr<<"You have become the practiced killer but you are still nothing to me."
						usr.kaku3=1
						sleep(30)
						usr<<"There you go you should receive a bigger boost now."
						return
					else
						usr<<"You have not killed enough."
						return
				else
					usr<<"Lair leave now before I kill you."

mob/npc/Gai
	name = "Gai"
	icon = 'Guy.dmi'
	PK = 0
	health = 99999999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Gai"
			switch(input("Well hi there and welcome to the Lee house.",text) in list ("I'm Lee too.","Weirdo"))
				if("I'm Lee too.")
					if(usr.Clan=="Lee")
						usr<<"Hello."
						if(usr.NonClan&&usr.Mtai >=10000&&usr.maxhealth >= 50000)
							usr << "<B><font color = blue>You learned lotus!!"
							usr.verbs += new /mob/Lee/verb/Lotus()
						else
							usr<<"You need 10k Tai and 50k HP to start your hidden Lotus training."
						if(usr.NonClan&&usr.Mtai >=1500)
							usr << "<B><font color = blue>You learned Konoha Renpuu!!"
							usr.verbs += new /mob/Lee/verb/KonohaReppu()
						else
							usr<<"you need 1,5k tai to learn konoha renpuu."
						if(usr.NonClan&&usr.Mtai >=1000)
							usr << "<B><font color = blue>You learned Konoha Senpuu!!"
							usr.verbs += new /mob/Lee/verb/KonohaSenpuu()
						else
							usr<<"You need 1k Tai to learn Konoha Senpuu."
						if(usr.NonClan&&usr.Mtai >=5000)
							usr << "<B><font color = blue>You learned Omote Renge!!"
							usr.verbs += new /mob/Lee/verb/OmoteRenge()
						else
							usr<<"You need 5k Tai to learn Omote Renge."
						if(usr.NonClan&&usr.Mtai >=3500)
							usr << "<B><font color = blue>You learned Ura Renge!!"
							usr.verbs += new /mob/Lee/verb/UraRenge()
						else
							usr<<"You need 3,5k Tai to learn Ura Renge."
						if(usr.NonClan&&usr.Mtai>=4500)
							usr << "<B><font color = blue>You learned Konoha Genkuriki Senpuu!"
							usr.verbs += new /mob/Lee/verb/KonohaGenkurikiSenpuu()
						else
							usr<<"You need 4,5k Tai to learn Konoha Genkuriki Senpuu."
					else
						usr<<"It's not nice to lie you know."
				if("Weirdo")
					usr<<"Thats not nice ready for your punishment?"
					usr.health-=1000

mob/npc/Tenten
	name = "Tenten"
	icon = 'tenten.dmi'
	PK = 0
	health = 99999999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Tenten"
			switch(input("Well hi there cutie welcome to the Tenten house.",text) in list ("I'm Tenten too.","Well hello yourself cutie."))
				if("I'm Tenten too.")
					if(usr.Clan=="Tenten")
						usr<<"Hello."
						if(usr.Tenten&&usr.shurikenskill >=750)
							usr << "<B><font color = blue>You learned Homing Shuriken!!"
							usr.verbs += new /mob/Tenten/verb/HomingShuriken()
						else
							usr<<"You need 750 Shuriken skill to learn Homing Shuriken."
						if(usr.Tenten&&usr.kunaiskill >=500)
							usr << "<B><font color = blue>You learned Homing Kunai!!"
							usr.verbs += new /mob/Tenten/verb/HomingKunai()
						else
							usr<<"You need 500 Kunai skill to learn Homing Kunai."
						if(usr.Tenten&&usr.shurikenskill >=2500)
							usr << "<B><font color = blue>You learned Homing Windmill!!"
							usr.verbs += new /mob/Tenten/verb/HomingWindmill()
						else
							usr<<"You need 2,5k Shuriken skill to learn Homing Windmill."
						if(usr.Tenten&&usr.shurikenskill>=500&&usr.Mnin >= 5000)
							usr<<"<b><font color=blue>You learned Kage Shuriken."
							usr.verbs += new /mob/shuriken/verb/kageshuriken()
						else
							usr<<"You need 500 Shuriken skill and 5k nin to learn Kage Shuriken."
						if(usr.Tenten&&usr.kunaiskill >=500&&usr.Mnin >=2500)
							usr << "<B><font color = blue>You Learned Kage Kunai!!"
							usr.verbs += new /mob/kunai/verb/kagekunai()
						else
							usr<<"You need 500 Kunai Skill and 2,5k nin to learn Kage Kunai."
						if(usr.Tenten&&usr.Mnin >= 2500&&usr.Mtai >= 2500)
							usr << "<B><font color = blue>You learned Focus!!"
							usr.verbs += new /mob/Tenten/verb/Focus()
						else
							usr<<"You need 2,5k nin and 2,5k tai learn Focus."

					else
						usr<<"Don't lie to ME!"
				if("Well hello yourself cutie.")
					usr<<"Thank you wonderfull."


mob/npc/Zabuza
	name = "Zabuza"
	icon = 'npcs.dmi'
	icon_state = "Zabuza"
	PK = 0
	health = 999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Zabuza"
			switch(input("Argh I lost my sword have you seen it?",text) in list ("Yes","No","Im Momochi too"))
				if("Yes")
					if(usr.monkey == 2)
						usr<<"Thank you I don't need to lose another tool."
						usr.Omonkey=1
						usr<<"You have learned the Monkey sign."
					else
						usr<<"Then where is it bring it to me or else."
						usr.monkey=1
				if("No")
					usr<<"If you find it and bring it to me I'll show you the Monkey sign."
					usr.monkey=1
				if("Im Momochi too")
					if(usr.Clan=="Momochi")
						usr<<"Hello."
						if(usr.Momochi&&usr.Mnin >=5000)
							usr << "<B><font color = blue>You learned Suiton Armor!!"
							usr.verbs += new /mob/suiton/verb/SuitonArmor()
						else
							usr<<"You need 2,5k Ninjutsu to learn Suiton Armor."
						if(usr.Momochi&&usr.Mnin >=3500)
							usr << "<B><font color = blue>You learned Suiton Suiryuudan no Jutsu!!"
							usr.verbs += new /mob/Suiton/verb/SuitonSuiryuudannoJutsu()
						else
							usr<<"You need 3,5k Nin to learn Suiton Suiryuudan No Jutsu."
						if(usr.Momochi&&usr.Mnin >=4000)
							usr << "<B><font color = blue>You learned Kirigakure No Jutsu!!"
							usr.verbs += new /mob/mist/verb/KirigakurenoJutsu()
						else
							usr<<"You need 4k Ninjutsu to learn Kirigakure No Jutsu."
						if(usr.Momochi&&usr.Mnin>=3500)
							usr<<"<b><font color=blue>You learned Suiton Suikoudan No Jutsu."
							usr.verbs += new /mob/Suiton/verb/SuitonSuikoudannoJutsu()
						else
							usr<<"You need 3,5k nin to learn Suiton Suikoudan No Jutsu."
						if(usr.Momochi&&usr.Mgen >=5000)
							usr << "<B><font color = blue>You Learned Suirou No Jutsu!!"
							usr.verbs += new /mob/suiton/verb/SuirouNoJutsu()
						else
							usr<<"You need 5k gen to learn Suirou No Jutsu."

					else
						usr<<"Don't lie to ME!"
mob/npc/Zetsu
	name = "Zetsu"
	icon = 'Zetsu.dmi'
	icon_state = "sdf"
	PK = 0
	health = 9999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Zetsu"
			switch(input("Hello my friend",text) in list ("I'm Zetsu","Forget it"))
				if("I'm Zetsu")
					if(usr.Zetsu == 1)
						usr<<"Hello fellow clan memeber, welcome to our house."
						if(usr.Zetsu&&usr.Mtai >=1500)
							usr << "<B><font color = blue>You have learned Jyuken!"
							usr.verbs += new /mob/Zetsu/verb/ZJyuken()
						else
							usr<<"You need 1500 Tai to learn Jyuken."
						if(usr.Zetsu&&usr.Mtai >=5000)
							usr<<"<b><font color=blue> You have learned HakkeShouKaiten!"
							usr.verbs += new /mob/Zetsu/verb/ZHakkeshouKaiten()
						else
							usr<<"You need 5k Tai to learn HakkeShouKaiten."
						if(usr.Zetsu&&usr.Mtai >=7000&&usr.Mgen >= 7000)
							usr<<"<b><font color=blue>You have learned Golden Byakugan!"
							usr.verbs += new /mob/Zetsu/verb/Golden_Byakugan()
						else
							usr<<"You need 7k tai and gen to learn Golden Byakugan."
						if(usr.Zetsu&&usr.Mtai >=4500)
							usr<<"<b><font color=blue>You have learned HakkeRokujuuYonshou!"
							usr.verbs += new /mob/Zetsu/verb/ZHakkeRokujuuYonshou()
						else
							usr<<"You need 4,5k Tai to learn HakkeRokujuuYonshou."
						if(usr.Zetsu&&usr.Mtai >=5000)
							usr << "<B><font color = blue>You learned your HyakuNijuhaSho!"
							usr.verbs += new /mob/Zetsu/verb/ZHakkeHyakuNijuhaSho()
						else
							usr<<"You need 5k Tai to learn HyakuNijuhaSho."
						if(usr.Zetsu&&usr.Mtai >=6000)
							usr << "<B><font color = blue>You learned your HakkeKuusho!"
							usr.verbs += new /mob/Zetsu/verb/ZHakkeKuusho()
						else
							usr<<"You need 6k Tai to learn HakkeKuusho."
						if(usr.Zetsu&&usr.Mgen >= 5000)
							usr << "<B><font color = blue>You learned your FurusakiNoJutsu!"
							usr.verbs += new /mob/Zetsu/verb/FurusakiNoJutsu()
						else
							usr<<"You need 5k gen to learn how to use FurusakiNoJutsu."
					else
						usr<<"Lier leave my house NOW!"
				if("Forget it")
					usr<<"You are nothing but a puppet"
mob/npc/Kisame
	name = "Kisame"
	icon = 'KisameNPC.dmi'
	PK = 0
	health = 9999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Kisame"
			switch(input("Hello my friend",text) in list ("I'm Kisame too!","Forget it"))
				if("I'm Kisame too!")
					if(usr.Kisame == 1)
						usr<<"Hello fellow clan memeber, welcome to our house."
						if(usr.Kisame&&usr.Mnin >= 4500)
							usr << "<B><font color = blue>You have learned Kirigakure no Jutsu!"
							usr.verbs += new /mob/mist/verb/KirigakurenoJutsu()
						else
							usr<<"You need 4,5k nin to learn Kirigakure no Jutsu!."
						if(usr.Kisame&&usr.Mnin >=2500&&usr.Mgen >= 2500)
							usr<<"<b><font color=blue> You have learned Suiton Bunshin no Jutsu!"
							usr.verbs += new /obj/bunshins/SuitonBunshinnojutsu/verb/SuitonBunshinNoJutsu()
						else
							usr<<"You need 2,5k nin and gen to learn Suiton Bunshin no Jutsu."
						if(usr.Kisame&&usr.Mnin >= 3500)
							usr<<"<b><font color=blue>You have learned Suiton Doryuudan!"
							usr.verbs += new /mob/suiton/verb/SuitonDoryuudan()
						else
							usr<<"You need 3,5k Nin to learn Suiton Doryuudan."
						if(usr.Kisame&&usr.Mnin >= 3000)
							usr<<"<b><font color=blue>You have learned Suiton Suikoudan!"
							usr.verbs += new /mob/Suiton/verb/SuitonSuikoudannoJutsu()
						else
							usr<<"You need 3k nin to learn Suiton Suikoudan."
						if(usr.Kisame&&usr.Mgen >=5000)
							usr << "<B><font color = blue>You learned your Suirou no jutsu!"
							usr.verbs += new /mob/suiton/verb/SuirouNoJutsu()
						else
							usr<<"You need 5k gen to learn Suirou."
						if(usr.Kisame&&usr.Mnin >= 7000&&usr.Mchakra >= 20000)
							usr << "<B><font color = blue>You learned your Suiton Kyuu!"
							usr.verbs += new /mob/suiton/verb/SuitonKyuu()
						else
							usr<<"You need 7k nin and 20k chakra to learn Suiton Kyuu."
						if(usr.Kisame&&usr.Mnin >=7000&&usr.Mchakra >= 20000)
							usr << "<B><font color = blue>You learned your Suiton Sousou!"
							usr.verbs += new /mob/suiton/verb/SuitonSousou()
						else
							usr<<"You need 7k nin and 20k chakra to learn Suiton Sousou."
						if(usr.Kisame&&usr.Mnin >= 10000)
							usr << "<B><font color = blue>You have acquired Chakra Absorb!!"
							usr.verbs += new /mob/medical/verb/ChakraAbsorb()
						else
							usr<<"You need 10k Nin to learn Chakra Absorb"
					else
						usr<<"Lier leave my house NOW!"
				if("Forget it")
					usr<<"You are a fool"



mob/npc/Shino
	name = "Shino"
	icon = 'npcs.dmi'
	icon_state = "Shino"
	PK = 0
	health = 9999999999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Shino"
			switch(input("You want to learn the Snake sign?",text) in list ("Yes","No","I'm Aburame too!"))
				if("Yes")
					if(usr.bugs >= 10)
						usr.Osnake=1
						usr<<"Good job now pay attention."
						usr<<"You have learned the Snake sign."
					else
						usr<<"Go outside and in the garden and catch me 10 bugs"
						usr.snake=1
				if("No")
					usr<<"Verywell."
				if("I'm Aburame too!")
					if(usr.Aburame)
						usr<<"Hello."
						if(usr.Aburame&&usr.Mnin >=2500&&usr.Mgen >= 2500)
							usr << "<B><font color = blue>You learned Kekkai Konchuu Bunshin No Jutsu!"
							usr.verbs += new /obj/bunshins/KekkaiKonchuuBunshinnoJutsu/verb/KekkaiKonchuuBunshinnoJutsu()
						else
							usr<<"You need 2,5k gen and 2,5k Nin to learn Kekkai Konchuu Bunshin No Jutsu"
						if(usr.Aburame&&usr.Mnin >=4000)
							usr << "<B><font color = blue>You learned your Konchuu options!"
							usr.verbs += new /mob/aburame/verb/summonkonchuu()
							usr.verbs += new /mob/aburame/verb/Placekonchuu()
							usr.verbs += new /mob/aburame/verb/DestroyKonchuu()
						else
							usr<<"You need 4k Nin to learn how to use Konchuu."
						if(usr.Aburame&&usr.Mnin >=2500)
							usr<<"<b><font color=blue>You learned Konchuu Armor."
							usr.verbs += new /mob/aburame/verb/BugArmor()
						else
							usr<<"You need 2,5k Nin to learn Konchuu Armor."
						if(usr.Aburame&&usr.Mnin >=5000)
							usr << "<B><font color = blue>You learned how to explode your Konchuu!"
							usr.verbs += new /mob/aburame/verb/ExplodeKonchuu()
						else
							usr<<"You need 5k Nin to learn how to Explode Konchuus"
						if(usr.Aburame&&usr.Mnin >=7000&&usr.Mchakra >= 20000)
							usr<<"<b><font color=blue>You learn Konchuu Kyuu"
							usr.verbs += new /mob/aburame/verb/KonchuuKyuu()
						else
							usr<<"You need 7k Nin and 20k chakra to learn Konchuu Kyuu."
						if(usr.Aburame&&usr.Mnin>=7000&&usr.Mchakra >= 20000)
							usr<<"<b><font color=blue>You learn Konchuu Sousou."
							usr.verbs += new /mob/aburame/verb/KonchuuSousou()
						else
							usr<<"You need 7k Nin and 20k chakra to learn Konchuu Sousou"
						if(usr.Aburame&&usr.Mnin>=1500&&usr.Mchakra>=20000)
							usr<<"<b><font color=blue>You learned Slug Summons."
							usr.contents += new /obj/Slug_Summoning_Scroll
						else
							usr<<"You need 1,5k Nin and 20k Chakra to learn Slug Summons."
					else
						usr<<"Liar leave the Aburame house now!"

mob/npc/Itachi
	name = "Itachi"
	icon = 'npcs.dmi'
	icon_state = "Itachi"
	PK = 0
	health = 9999999999999999999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Itachi"
			if(usr.itachitalked==1)
				usr<<"Get lost Loser."
				return
			switch(input("Will you give me you headband to learn a sign?",text) in list ("Yes","No"))
				if("Yes")
					usr<<"Loser."
					usr.itachitalked=1
					sleep(100)
					usr.itachitalked=0
				if("No")
					usr<<"Very wise that was a test, and you passed. Now watch."
					usr.Obird=1
					usr<<"You have learned the Bird sign."

mob/npc/Temari
	name = "Temari"
	icon = 'Temari NPC.dmi'
	icon_state = "Temari npc"
	PK = 0
	health = 99999999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Temari"
			switch(input("Well hi,I will show you how to weild the power of Wind.",text) in list ("Ok","No Thanks"))
				if("Ok")
					if(usr.Temari)
						usr<<"Lets Start."
						if(usr.Temari&&usr.Mgen >=5000)
							usr << "<B><font color = blue>You learned WindStorm!!"
							usr.verbs += new /mob/Temari/verb/WindStorm()
						else
							usr<<"You need 5k gen to start your hidden Wind training."
						if(usr.Temari&&usr.Mnin >=4000)
							usr << "<B><font color = blue>You learned WindStrike!!"
							usr.verbs += new /mob/Temari/verb/WindStrike()
						else
							usr<<"You need 4k nin to learn wind strike."
						if(usr.Temari&&usr.Mtai>=2000)
							usr << "<B><font color = blue>You Obtained a Fan!!"
							usr.contents += new /obj/Fan
						else
							usr<<"You need 2k tai to obtain a Fan."
					else
						usr<<"You arent good inof to Learn my jutsus."
				if("....")
					usr<<"You should leave now!"
					usr.health-=1000

mob/npc/Orochimaruclan
	name = "Orochimaru"
	icon = 'orochimaru.dmi'
	icon_state = "oro"
	PK = 0
	health = 99999999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Orochimaru"
			switch(input("Hello my friend.",text) in list ("I'm Orochimaru too.","Forget it.","I look for for being able"))
				if("I'm Orochimaru too.")
					if(usr.Orochimaru)
						usr<<"Hello."
					if(usr.Orochimaru&&usr.Mnin >=2500&&usr.Mgen >= 2500)
						usr << "<B><font color = blue>You learned Kage Teleport No Jutsu!!"
						usr.verbs += new /mob/Orochimaru/verb/Okageteleport()
					else
						usr<<"You need 2,5k Nin and 2,5k gen to learn Kage Teleport No Jutsu."
					if(usr.Orochimaru&&usr.Mnin >=4000)
						usr << "<B><font color = blue>You learned Onslaught Of The Snake!!"
						usr.verbs += new /mob/Orochimaru/verb/Onslaught()
					else
						usr<<"You need 4k Nin to learn Onslaught Of The Snake."
					if(usr.Orochimaru&&usr.Mnin >=1500&&usr.Mchakra >= 20000)
						usr<<"<b><font color=blue>You learned Kuchiyose No Jutsu."
						usr.verbs += new /mob/Orochimaru/verb/Summon_Snake_Orochimaru()
					else
						usr<<"You need 1,5k Nin and 20k de chakra to learn Kuchiyose No Jutsu."
					if(usr.Orochimaru&&usr.Mtai >=5000)
						usr << "<B><font color = blue>You learned Snake Shield!!"
						usr.verbs += new /mob/Orochimaru/verb/SnakeShield()
					else
						usr<<"You need 5k de tai to learn Snake Shield."
					if(usr.Orochimaru&&usr.Mgen>=5000)
						usr<<"<B><font color = blue> Você aprendeu Shikume no jutsu"
						usr.verbs += new /mob/Orochi/verb/ShikuminoJutsu()
					else
						usr<<"You need 5k gen to learn Shikume no jutsu"
					if(usr.Orochimaru&&usr.Mnin>=7000&&usr.Mchakra >= 20000)
						usr<<"You learn Snake Kyuu e Snake Sousou"
						usr.verbs += new /mob/Orochi/verb/SnakeKyuu()
						usr.verbs += new /mob/Orochi/verb/SnakeSousou()
					else
						usr<<"you need 7k nin and 20k chakra to learn Snake Kyuu and Snake Sousou"
					if(usr.Orochimaru&&usr.Mnin>=3000)
						usr<<"<B><font color = blue>You learn Tajuu Snake no Jutsu"
						usr.verbs += new /mob/Orochimaru/verb/Tajuusnake()
					else
						usr<<"You need 3k nin to learn Tajuu Snake no Jutsu"
				if("Forget it.")
					usr<<"Thank you Baka."
				if("I look for for being able")
					if(usr.rank=="Acadamy Student"||usr.rank=="Genin"||usr.rank=="Chuunin")
						usr<<"You must be a Jounin or higher."
						return
					if(usr.bit==1)
						if(usr.CS2>=1)
							if(usr.CS2>=1&&usr.kills>=250)
								usr<<"Wow you have become the practiced killer, ok now relax this is a trust test."
								usr.CS3=1
								sleep(30)
								usr<<"There you go you should receive a bigger boost now."
								return
							else
								usr<<"You have not killed enough."
								return
						else
							if(usr.bit==1)
								usr<<"Wow you have ranked up some, ok now relax this is a trust test."
								usr.CS2=1
								sleep(30)
								usr<<"There you go you should receive a bigger boost now."
								return
							else
								usr<<"Your rank is to low."
								return

					else
						usr<<"You do not have Cursed Seal."
mob/npc/Shodaime
	name = "Shodaime"
	icon = 'Shodaime.dmi'
	PK = 0
	health = 99999999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Shodaime"
			switch(input("Hello my friend.",text) in list ("I'm Shodaime too.","Forget it."))
				if("I'm Shodaime too.")
					if(usr.Clan=="Shodaime")
						if(usr.rank=="Acadamy Student")
							usr<<"You must be a Genin or higher."
							return
						usr<<"Hello."
						if(usr.Shodaime&&usr.Mnin >=1000&&usr.Mgen >= 1000)
							usr << "<B><font color = blue>You learned Kage Teleport No Jutsu!!"
							usr.verbs += new /mob/nara/verb/kageteleport()
						else
							usr<<"You need 1k Nin and 1k gen to learn Kage Teleport No Jutsu."
						if(usr.Shodaime&&usr.Mtai >=5000)
							usr << "<B><font color = blue>You learned PlantSphere!!"
							usr.verbs += new /mob/Shodaime/verb/PlantSphere()
						else
							usr<<"You need 5k de tai to learn PlantSphere."
						if(usr.Shodaime&&usr.Mnin >=4000)
							usr<<"<b><font color=blue>You learned Mokoton No Jutsu."
							usr.verbs += new /mob/Shodaime/verb/MokotonNoJutsu()
						else
							usr<<"You need 4k Nin to learn Mokoton No Jutsu."
						if(usr.Shodaime&&usr.Mnin >=7000&&usr.Mchakra >= 20000)
							usr << "<B><font color = blue>You Learned Mokoton Kyuu!!"
							usr.verbs += new /mob/Shodaime/verb/MokotonKyuu()
						else
							usr<<"You need 7k Nin and 20k Chakra to learn Mokoton Kyuu."
						if(usr.Shodaime&&usr.Mnin >= 7000&&usr.Mchakra >= 20000)
							usr << "<B><font color = blue>You learned Mokoton Sousou!!"
							usr.verbs += new /mob/Shodaime/verb/MokotonSousou()
						else
							usr<<"You need 7k Nin and 20k chakra to learn Mokoton Sousou."
						if(usr.Shodaime&&usr.Mtai >= 5000)
							usr<<"<B><font color = blue> You learned Mokuton Hijutsu Jaikai Koutan"
							usr.verbs += new /mob/Shodaime/verb/MokutonHijutsu()
						else
							usr<<"You need 5k tai to learn Mokuton Hijutsu Jukai Koutan"
						if(usr.Shodaime&&usr.Mnin>=2500&&usr.Mgen>=2500)
							usr<<"<B><font color = blue> You learned Mokuton Bushin no jutsu"
							usr.verbs += new /obj/bunshins/MokutonBunshinnojutsu/verb/MokutonBunshinnojutsu()
						else
							usr<<"You need 2,5k nin and 2,5k tai To learn Mokuton Bushin no Jutsu"

					else
						usr<<"Don't lie to ME!"
				if("Forget it.")
					usr<<"Thank you Baaka."
mob/npc/Sandaime
	name = "Sandaime"
	icon = '3Hokage.dmi'
	PK = 0
	health = 99999999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Sandaime"
			switch(input("Hello my friend.",text) in list ("I'm Sandaime too.","Forget it."))
				if("I'm Sandaime too.")
					if(usr.Clan=="Sandaime")
						if(usr.rank=="Acadamy Student")
							usr<<"You must be a Genin or higher."
							return
						usr<<"Hello."
						if(usr.Sandaime&&usr.Mnin >=1000&&usr.Mgen >= 1000)
							usr << "<B><font color = blue>You learned Kage Teleport No Jutsu!!"
							usr.verbs += new /mob/nara/verb/kageteleport()
						else
							usr<<"You need 1k Nin and 1k de gen to learn Kage Teleport No Jutsu."
						if(usr.Sandaime&&usr.Mnin >=2500&&usr.Mtai >= 2500)
							usr << "<B><font color = blue>You learned Doton Doryuuheki!!"
							usr.verbs += new /mob/doton/verb/DotonDoryuuheki()
						else
							usr<<"You need 2,5k Nin e 2,5k de tai to learn Doton Doryuuheki."
						if(usr.Sandaime&&usr.Mnin >=3500)
							usr << "<B><font color = blue>You learned Katon Housenka No Jutsu!!"
							usr.verbs += new /mob/katon/verb/KatonHousenka()
						else
							usr<<"You need 3,5k Nin to learn Katon Housenka No Jutsu."
						if(usr.Sandaime&&usr.Mnin >=4000)
							usr << "<B><font color = blue>You learned Katon Karyuu Endan!!"
							usr.verbs += new /mob/katon/verb/KatonKaryuuEndan()
						else
							usr<<"You need 4k Nin to learn Katon Karyuu Endan."
						if(usr.Sandaime&&usr.Mtai >=5000)
							usr<<"<b><font color=blue>You learned Doroudorno."
							usr.verbs += new /mob/doton/verb/Doroudorno()
						else
							usr<<"You need 5k de tai to learn Doroudorno."
						if(usr.Sandaime&&usr.Mnin >=7000&&usr.Mchakra >= 20000)
							usr << "<B><font color = blue>You Learned Doton Kyuu!!"
							usr.verbs += new /mob/doton/verb/DotonKyuu()
						else
							usr<<"You need 7k Nin and 20k Chakra to learn Doton Kyuu."
						if(usr.Sandaime&&usr.Mnin >= 7000&&usr.Mchakra >= 20000)
							usr << "<B><font color = blue>You learned Doton Sousou!!"
							usr.verbs += new /mob/doton/verb/DotonSousou()
						else
							usr<<"You need 7k Nin and 20k de chakra to learn Doton Sousou."
						if(usr.Sandaime&&usr.shurikenskill >= 500&&usr.Mnin >= 5000)
							usr <<"<B><font color = blue> You learn Kage shuriken no jutsu!"
							usr.verbs += new /mob/shuriken/verb/kageshuriken()
						else
							usr<<"You need 500 shuriken skill and 5k nin to learn kage shuriken!"
						if(usr.Sandaime&&usr.kunaiskill >= 500&&usr.Mnin >= 2500)
							usr <<"<B><font color = blue> You learn Kage Kunai no jutsu!"
							usr.verbs += new /mob/kunai/verb/kagekunai()
						else
							usr<<"You need 500 kunai skill and 2,5k nin to learn Kage kunai!"

					else
						usr<<"Don't lie to ME!"
				if("Forget it.")
					usr<<"Thank you Baka."
mob/npc/Nidaime
	name = "Nidaime"
	icon = '1Hokages.dmi'
	icon_state = "Nindaime"
	PK = 0
	health = 99999999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Nidaime"
			switch(input("Hello my friend.",text) in list ("I'm Nidaime too.","Forget it."))
				if("I'm Nidaime too.")
					if(usr.Clan=="Nidaime")
						if(usr.rank=="Acadamy Student")
							usr<<"You must be a Genin or higher."
							return
						usr<<"Hello."
						if(usr.Nidaime&&usr.Mnin >=1500)
							usr << "<B><font color = blue>You learned Suiton Doryuudan No Jutsu!!"
							usr.verbs += new /mob/suiton/verb/SuitonDoryuudan()
						else
							usr<<"You need 1,5k de Nin to learn Suiton Doryuudan No Jutsu."
						if(usr.Nidaime&&usr.Mnin >=2500&&usr.Mgen >= 2500)
							usr << "<B><font color = blue>You learned Kage Blind No Jutsu!!"
							usr.verbs += new /mob/nara/verb/kageblind()
						else
							usr<<"You need 2,5k de nin e 2,5k de gen to learn Kage Blind No Jutsu."
						if(usr.Nidaime&&usr.Mgen >=5000)
							usr << "<B><font color = blue>You learned Suirou No Jutsu!!"
							usr.verbs += new /mob/suiton/verb/SuirouNoJutsu()
						else
							usr<<"You need 5k de gen to learn Suirou No Jutsu."
						if(usr.Nidaime&&usr.Mnin >=5000)
							usr<<"<b><font color=blue>You learned Mizu Kage Bunshin No Jutsu."
							usr.verbs += new /obj/bunshins/SuitonBunshinnojutsu/verb/SuitonBunshinNoJutsu()
						else
							usr<<"You need 5k Nin to learn Mizu Kage Bunshin No Jutsu."
						if(usr.Nidaime&&usr.Mnin >=7000&&usr.Mchakra >= 20000)
							usr << "<B><font color = blue>You Learned Suiton Kyuu!!"
							usr.verbs += new /mob/suiton/verb/SuitonKyuu()
						else
							usr<<"You need 7k Nin and 20k Chakra to learn Suiton Kyuu."
						if(usr.Nidaime&&usr.Mnin >= 7000&&usr.Mchakra >= 20000)
							usr << "<B><font color = blue>You learned Suiton Sousou!!"
							usr.verbs += new /mob/suiton/verb/SuitonSousou()
						else
							usr<<"You need 7k Nin and 20k chakra to learn Suiton Sousou."

					else
						usr<<"Don't lie to ME!"
				if("Forget it.")
					usr<<"Thank you Baka."


mob/npc/Squads
	name="Jounin Squad assignments."
	icon='Banker.dmi'
	PK = 0
	health=999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category="Squads"
			switch(input("Do you wish to form a squad of genin and train them to become chuunin?",text) in list ("Yes","No"))
				if("Yes")
					if(usr.squads==0)
						if(usr.rank=="Acadamy Student"||usr.rank=="Genin"||usr.rank=="Chuunin"||usr.rank=="Missing")
							usr<<"You need to be Jounin to make a squad, noob."
							return
						else
							alert("IF you change the font size YOUR BANNED!& if u use HTML remember to use the </font> at the end!")
							var/squad = input("","Squad") as text|null
							usr.squads=1
							usr.squad="[(squad)]"
							usr.verbs += typesof(/mob/Squads/verb)
					else
						usr<<"Your already in a squad."
				else
					usr<<"If you feel you are not ready it is best."

mob/npc/Genin
	name="Iruka"
	icon='Iruka.dmi'
	PK = 0
	health=999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(3)
			set category="Iruka"
			switch(input("What you want, dear pupil?", text) in list ("I am a Acadamy Student!","I want to learn new jutsus!","Nothing"))
				if("I am a Acadamy Student!")
					if(usr.rank=="Acadamy Student")
						usr<<"To become a genin... Just wait one second. lol!"
						if(usr.rank=="Acadamy Student")
							world<<"[usr] is now a Genin!"
							usr.rank = "Genin"
							usr.cap = Gcap
							var/obj/Headband/B = new/obj/Headband
							B.loc = usr
					else
						usr<<"You already a gennin or higher!"
				if("I want to learn new jutsus!")
					switch(input("What jutsu you want to learn?",text) in list ("Kai","Kage Bunshin no Jutsu","Sennen Goroshi","Katon Goukakyuu no Jutsu","Nothing"))
						if("Kai")
							if(usr.Mgen>=500)
								usr << "<B><font color = blue>You learned how to do KAI!"
								usr.verbs += new /mob/jutsu/verb/KAI()
							else
								usr<<"You need 500 gen to learn Kai!"
						if("Kage Bunshin no Jutsu")
							if(usr.Mnin>=100)
								usr << "<B><font color = blue>You Learned Kage Bunshin no jutsu!"
								usr.verbs += new /obj/bunshins/KageBunshinnojutsu/verb/KageBunshinNoJutsu()
							else
								usr << "You need 500 nin to learn kage bunshin no jutsu!"
						if("Teleport")
							if(usr.Mtai>=100)
								usr << "<B><font color = blue>You Acquired Teleport"
								usr.verbs += new /mob/nara/verb/kageteleport()
							else
								usr << "You need 100 tai to learn Teleport!"
						if("Katon Goukakyuu no Jutsu")
							if(usr.Mnin >= 1000)
								usr << "<B><font color = blue>You learned Katon Goukakyuu no jutsu!"
								usr.verbs += new /mob/katon/verb/KatonGoukakyuu()
							else
								usr << "You need 1k nin to learn Katon Goukakyuu no Jutsu!"
						if("Nothing")
							usr << "Thanks for the visit. Come here any day!"

				if("Nothing")
					usr <<" Bye come always if you can!"


mob/npc/Anko
	name="Anko"
	icon='Anko.dmi'
	PK = 0
	health=999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(3)
			set category="Forest Exit"
			switch(input("Giveing up already are we?",text) in list ("Yes","No"))
				if("Yes")
					for(var/obj/heavenscroll/H in usr.contents)
						del(H)
					for(var/obj/earthscroll/S in usr.contents)
						del(S)
					usr.deathforest=0
					usr.earthscroll=0
					usr.heavenscroll=0
					usr.health = 0
					usr.Death(usr)
					usr<<"You quit the exam!"
				else
					usr<<"That's the spirit."


mob/npc/Pawn
	name = "Pawn Shop"
	icon = 'Banker.dmi'
	PK = 0
	health = 9999999999999999999999999999999999999999999999
	verb
		Sell()
			var/varPackList = list()
			if(locate(/obj) in usr:contents)
				for(var/obj/O in usr:contents)
					varPackList += O
			else
				usr << "[usr:name] has an empty pack!"
				return
			var/varPackItem = input("Pick an item from [usr:name]'s pack","Sell") in varPackList + list("Cancel")
			if(varPackItem != "Cancel")
				if(alert("Would you like to Sell [varPackItem:name]?","[varPackItem:name]","Yes","No") == "Yes")

					del(varPackItem)
mob/npc/Akatsuki
	Sasori
		icon = 'Sasori.dmi'
		PK = 0
		health = 99999999999999999999999999999999999999999999999
		verb
			Talk()
				set src in oview(1)
				set category = "Sasori"
				usr << "Hello new one... You are not strong enough to train under me... BEGONE"
				switch (input("Are u part of my clan????","Kugutsu") in list ("Yes","???","leave...."))
					if("Yes")
						if(usr.ChakraC >= 50&&usr.Mtai >= 1500)
							usr<<"U learn a special move"
							usr.verbs += new /mob/puppet/verb/kugutsu()
						else
							usr<<"Your a dumb noob...hit a log"
					if("???")
						if(usr.Kugutsu&&usr.Mtai >= 5000)
							usr<<"<B><font color = blue>You learn Marionet Shield"
							usr.verbs += new /mob/Sasori/verb/MarioneteShield()
						else
							usr<<"You need 5k tai to learn Marionete Shield"
						if(usr.Kugutsu&&usr.Mtai >= 2000&&usr.Mnin >= 2000)
							usr<<"<B><font color = blue>You learn Marionetes"
							usr.verbs += new /obj/Sasori/Marionetes/verb/Marionetes()
						else
							usr<<"You 2k tai e 2k de nin to learn Marionetes"
						if(usr.Kugutsu&&usr.Mnin >= 1000)
							usr<<"<B><font color = blue>You learn Marionete Fogo"
							usr.verbs += new /mob/Sasori/verb/MarioneteFogo()
						else
							usr<<"You need 1k nin to learn Marionete de Fogo"
						if(usr.Kugutsu&&usr.Mnin >= 1000)
							usr<<"<B><font color = blue>You learn Marionete Agua"
							usr.verbs += new /mob/Sasori/verb/MarioneteAgua()
						else
							usr<<"You need 1k nin to learn Marionete de Agua"
						if(usr.Kugutsu&&usr.Mnin >= 2500&&usr.Mtai>=2500)
							usr<<"<B><font color = blue>you learn explodeing marinetes?"
							usr.verbs += new /mob/Sasori/verb/ExplodirMarionetes()
						else
							usr<<"You need 2,5k de nin e 2,5k de tai to learn to explode marionetes"
mob/npc/Hidan
	name = "Hidan"
	icon = 'Hidan.dmi'
	icon_state = "1"
	PK = 0
	health = 99999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Hidan"
			switch (input("U in my clan???","Hidan") in list ("I'm a part of your clan","Leave"))
				if("I'm a part of your clan")
					if(usr.Hidan&&usr.Mnin >= 2500)
						usr<<"<B><font color = blue>you learn Hidan Eskeleto"
						usr.verbs += new /mob/Hidan/verb/HidanEskeleto()
					else
						usr<<"You need 2,5k de nin to learn Hidan Eskeleto"
					if(usr.Hidan&&usr.Mnin >= 5000)
						usr<<"<B><font color = blue>you learn Hidan DEF"
						usr.verbs += new /mob/Hidan/verb/HidanDEF()
					else
						usr<<"You need 5k nin to learn Hidan DEF"
					if(usr.Hidan&&usr.Mnin >= 1000)
						usr<<"<B><font color = blue>you learn Hidan ATK"
						usr.verbs += new /mob/Hidan/verb/HidanATK()
					else
						usr<<"you need 1k nin to learn Hidan ATK"
mob/npc/Deidara
	name = "Deidara"
	icon = 'Deidaraclan.dmi'
	icon_state = "Deidara"
	PK = 0
	health = 99999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Deidara"
			switch (input("Are u in my clan???","Deidara") in list ("Yes i am","Leave"))
				if("Yes i am")
					if(usr.Deidara&&usr.Mnin >= 7000&&usr.Mchakra >= 20000)
						usr<<"<B><font color = blue>you learn Clay Kyuu"
						usr.verbs += new /mob/Matrix/verb/ClayKyuu()
					else
						usr<<"You need 7k nin and 20k chakra to learn Clay Kyuu"
					if(usr.Deidara&&usr.Mnin >= 7000&&usr.Mchakra >= 20000)
						usr<<"<B><font color = blue>you learn Clay Sousou"
						usr.verbs += new /mob/Matrix/verb/ClaySousou()
					else
						usr<<"You need 7k nin 20k chakra to learn Clay Sousou"
					if(usr.Deidara&&usr.Mnin >= 3000)
						usr<<"<B><font color = blue>you learn Clay Armor"
						usr.verbs += new /mob/Matrix/verb/ClayArmor()
					else
						usr<<"You need 3k  nin to learn Clay Armor"
					if(usr.Deidara&&usr.Mnin >= 2000)
						usr<<"<B><font color = blue>you learn to Summon Clay"
						usr.verbs += new /mob/Matrix/verb/summonclay()
					else
						usr<<"You need 2k nin to Summon Clay"
					if(usr.Deidara&&usr.Mnin >= 4000)
						usr<<"<B><font color = blue>you learn to Place Clay"
						usr.verbs += new /mob/Matrix/verb/Placeclay()
					else
						usr<<"You need 4k nin to learn to Place Clay"
					if(usr.Deidara&&usr.Mnin >= 5000)
						usr<<"<B><font color = blue>you learn to  Explode Clay"
						usr.verbs += new /mob/aburame/verb/ExplodeClay()
					else
						usr<<"You need 5k nin to learn to Explode Clay"
					if(usr.Deidara&&usr.Mnin >= 5000)
						usr<<"<B><font color = blue>you learn to Destroy Clay"
						usr.verbs += new /mob/Matrix/verb/DestroyClay()
					else
						usr<<"You need 5k nin to Destroy Clay"
				else
					usr<<"Fool!"




mob/npc/Jailman
	name = "Jailman"
	icon = 'Jailman.dmi'
	PK = 0
	health = 99999999999999999999999999999999999999999999999
	verb
		Talk()
			set src in oview(1)
			set category = "Talk"
			usr << "What are you in for?... Dont talk much do you?!"

mob/npc
	Scroll_Vender
		name = "Scroll Seller"
		icon = 'Banker.dmi'
		PK = 0
		health = 9999999999999999999999999999999999999999999999
		verb
			Buy()
				set src in oview(3)
				switch(input("What scroll would you like to buy today??")in list("Kaze Dangan No Jutsu - 50k","Kage Bunshin No Jutsu - 5k","Renkuudan No Jutsu - 60k","Daitoppa No Jutsu - 50k","Doton Doryo Dango - 40k","Doton Doryuuheki - 50k","Raikyuu No Jutsu - 40k","Rairyuu No Tatsumaki - 40k","Katon Goukakyuu - 40k","Katon Housenka no jutsu - 40k","Nothing"))
					if("Kaze Dangan No Jutsu - 50k")
						if(usr.Yen >= 50000)
							usr.Yen -= 50000
							usr.contents += new /obj/Scroll_Fuuton1
						else
							usr<<"Not enough money!"
					if("Renkuudan No Jutsu - 60k")
						if(usr.Yen >= 60000)
							usr.Yen -= 60000
							usr.contents += new /obj/Scroll_Fuuton2
						else
							usr<<"Not enough money!"
					if("Daitoppa No Jutsu - 50k")
						if(usr.Yen >= 50000)
							usr.Yen -= 50000
							usr.contents += new /obj/Scroll_Fuuton3
						else
							usr<<"Not enough money!"
					if("Doton Doryo Dango - 40k")
						if(usr.Yen >= 40000)
							usr.Yen -= 40000
							usr.contents += new /obj/Scroll_Doton1
						else
							usr<<"Not enough money!"
					if("Doton Doryuuheki - 50k")
						if(usr.Yen >= 50000)
							usr.Yen -= 50000
							usr.contents += new /obj/Scroll_Doton2
						else
							usr<<"Not enough money!"
					if("Raikyuu No Jutsu - 40k")
						if(usr.Yen >= 40000)
							usr.Yen -= 40000
							usr.contents += new /obj/Scroll_Rai1
						else
							usr<<"Not enough money!"
					if("Rairyuu No Tatsumaki - 40k")
						if(usr.Yen >= 40000)
							usr.Yen -= 40000
							usr.contents += new /obj/Scroll_Rai2
						else
							usr<<"Not enough money!"
					if("Katon Goukakyuu - 40k")
						if(usr.Yen >= 40000)
							usr.Yen -= 40000
							usr.contents += new /obj/Scroll_Katon1
						else
							usr<<"Not enough money!"
					if("Katon Housenka no jutsu - 40k")
						if(usr.Yen >= 40000)
							usr.Yen -= 40000
							usr.contents += new /obj/Scroll_Katon2
						else
							usr<<"Not enough money!"
					if("Nothing")
						return