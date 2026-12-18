mob
	Sdog
		icon = 'SDog.dmi'
		Move_Delay=1
		tai=500
		maxhealth = 100000
		density=1
		health = 1000
		isSDog=1
		Move()
			..()
			var/mob/O = src.owner
			if(src.Frozen)
				return
			src.random = rand(10,100)
			if(src.random==10)
				src.tai += 10
				src.maxhealth += rand(250,500)
				src.health += rand(250,500)
				O.Sdogmaxhealth=src.maxhealth
				O.Sdogtai=src.tai
		Bump(mob/M)
			..()
			var/mob/P = src
			if(istype(M,/mob/))
				if(M == SDowner||M.name == src.name||SDWfight==0||SDfighting)
					return
				if(M.PK==0)
					return
				if(src.PK==0)
					return
				else
					var/Damage = P.tai
					M.health -= Damage
					Death(M)
					view() << "[src] attacks [M] for [Damage]!"
					src.fighting = 1
					sleep(5)
					src.fighting = 0

mob/Hatake
	verb
		Tame(mob/Sdog/P in oview(1))
			set category = "Summoned Dog"
			if(P.cansave)
				usr<<"You can not tame players"
				return
			if(istype(P,/mob/npc))
				usr<<"You can not tame NPCs"
				return
			if(!usr.hasdog)
				if(usr.Clan == "Hatake")
					if(!P.SDnamed&&!P.owned)
						P.loc = usr
						P.SDowner = usr
						P.owned = 1
						P.tai = usr.Sdogtai
						P.maxhealth=usr.Sdogmaxhealth
						usr.hasdog=1
						usr.dog = P
						P.named = 1
						P.name = input("Please select a name for your new dog.") as text
						usr.dogname=P.name
						usr.Sdogtai=P.tai
						usr.Sdogmaxhealth=P.maxhealth
						usr.verbs += typesof(/mob/Sdogstuff/verb)
						usr.SaveK()
					else
						usr<<"This dog already belongs to someone."
						return
				else
					usr<<"Only members of the Hatake clan are able to tame these Dogs."
					return
			else
				usr<<"You already have a dog."
				return

mob/var
	Sdogmaxhealth
	SDowner
	SDWfight = 0
	SDnamed = 0
	SDfighting = 0
	SDsit = 0
	isSDog=0
	Sdogtai=0
	HasSDog=0
	SDogS=0
mob/Sdogstuff
	verb
		AggressiveSD()
			set category = "Summoned Dog"
			set name = "Aggressive"
			for(var/mob/Sdog/S in oview())
				if(S.SDowner == usr&&S.SDWfight == 0)
					S.SDWfight = 1
					usr<<"Your summoned dog will now attack anything it bumps into."
					return
				else if(S.SDowner == usr&&S.SDWfight == 1)
					usr<<"Your summoned dog will no longer attack anything."
					S.SDWfight = 0
					return
		SitSD(var/mob/Sdog/S in oview(1))
			set category = "Summoned Dog"
			set name = "Sit"
			if(S.SDowner==usr&&S.SDsit == 0)
				S.Frozen=1
				walk(src,0)
			else if(S.SDowner==usr&&S.SDsit == 1)
				S.Frozen=0
				walk(src,0)
				return
		ComeSD()
			set category = "Summoned Dog"
			set name = "Come"
			for(var/mob/Sdog/S in view())
				if(S.SDowner==usr)
					S.Frozen=0
					walk_towards(S,src)
		FollowSomeoneSD(mob/M in view())
			set category = "Summoned Dog"
			for(var/mob/Sdog/S in oview())
				if(S.SDowner == usr&&S.Frozen == 0)
					walk_towards(S,M)
mob
	var
		ADogAS = 1
		SDtai = 0
		SDhealth = 1000
