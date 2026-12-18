mob/Akatsuki
	verb
		StealKyuubi(mob/M in oview(10))
			set category = "Sealing Jutsu: Illusionary Dragon Nine Seal"
			set name = "StealKyuubi"
			usr.Handseals()
			if(usr.konchdelay)
				return
			if(!usr.handseals)
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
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
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			M.Frozen = 1
			usr.Frozen = 1
			sleep(600)
			if(M.Kyuubi==0)
				usr<<"They don't have Kyyubi!"
			if(M.Kyuubi==1)
				M.Kyuubi=0
				usr.Kyuubi=1
			M<<"You We're Absorbed Of Your Kyuubi From [usr]"
			usr<<"You Have successfully Stolen The Kyuubi."
			M.Frozen = 1
			usr.Frozen = 1
			if(usr.firing)
				usr.firing=1
				view()<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Genryu Kyu Fujin!"
				usr.health -= usr.health/3
				usr.overlays += 'chakra.dmi'
				return

mob/Akatsuki
	verb
		StealCS(mob/M in oview(10))
			set category = "Sealing Jutsu: Illusionary Dragon Nine Seal"
			set name = "StealCS"
			usr.Handseals()
			if(usr.konchdelay)
				return
			if(!usr.handseals)
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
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
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			M.Frozen = 1
			usr.Frozen = 1
			sleep(600)
			M.bit=0
			usr.bit=1
			if(M.CS==0)
				usr<<"They don't have Curse Seal!"
			if(M.CS2==0)
				usr<<"They don't have Curse Seal level 2!"
			if(M.CS3==0)
				usr<<"They don't have Curse seal level 3!"
			if(M.CS==1)
				M.CS=0
				usr.CS=1
			if(M.CS2==1)
				M.CS2=0
				usr.CS2=1
			if(M.CS3==1)
				M.CS3=0
				usr.CS3=1
			M<<"Your Curse Mark Was Stolen From [usr]"
			usr<<"You Stole The Curse Mark And use it For Yourself."
			if(usr.firing)
				usr.firing=1
				usr.health -= usr.health/3
				usr.overlays += 'chakra.dmi'
				return

mob/Akatsuki
	verb
		StealShukkaku(mob/M in oview(10))
			set category = "Sealing Jutsu: Illusionary Dragon Nine Seal"
			set name = "StealShukkaku"
			usr.Handseals()
			if(!usr.handseals)
				return
			if(usr.konchdelay)
				return
			if(!usr.handseals)
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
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
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			M.Frozen = 1
			usr.Frozen = 1
			sleep(600)
			if(M.Shukkaku==0)
				usr<<"They don't have Shukkaku!"
			if(M.Shukkaku==1)
				M.Shukkaku=0
				usr.Shukkaku=1
			M<<"Your Shukkaku Was Stolen From [usr]"
			usr<<"You Stole Shukkaku And and you feel stronger."
			if(usr.firing)
				usr.firing=1
				return


mob/var
	NaturalEnergy=100//Treat it like a percentage
	MaxNaturalEnergy=100
	InSageMode=0
mob/Senjutsu/verb
	Sage_Mode()
		set category = "Senjutsu"
		set name = "Sage Mode"
		set desc = "Enter Sage Mode!"
		if(!usr.InSageMode)
			if(usr.NaturalEnergy<=99)//This is all to avoid making a new rest verb!
				usr<<"You need 100% Natural Energy to use Sage Mode..Please gather energy.."
				sleep(20)
				usr<<"You begin to gather natural energy to use Sage Mode"
				usr.overlays+='GatherEnergy.dmi'
				usr.overlays-='GatherEnergy.dmi'
				GATHER
					usr.NaturalEnergy+=20
					if(usr.NaturalEnergy<=usr.MaxNaturalEnergy)
						usr.NaturalEnergy=usr.MaxNaturalEnergy
						usr<<"You now have 100% Natural Energy"
						return
					else
						goto GATHER
			else
				usr.InSageMode=1
				usr<<"You begin to enter Sage Mode....."
				usr.overlays+='GatherEnergy.dmi'
				usr<<"You feel your Natural Energy double as you are overwhelmed by the power of the oil!"
				usr.NaturalEnergy=usr.NaturalEnergy*2
				usr.tai=usr.tai*10
				usr.gen=usr.gen*10
				usr.nin=usr.nin*10
				usr.verbs+=new/mob/SageModeJutsu/verb/UraRenge//you should know what to do!
				usr.overlays+='SageEyes.dmi'//Please use the right types of eyes \ a line of red next to the whites of the icons eyes
				usr.overlays+='Sage Art Suit.dmi'
				view()<<"[usr] enters Sage Mode"
				sleep(20)
				usr.overlays-='GatherEnergy.dmi'
		else
			usr<<"You revert from Sage Mode"
			view()<<"[usr] reverts Sage Mode.."
			usr.InSageMode=0
			usr.tai=usr.Mtai
			usr.gen=usr.Mgen
			usr.nin=usr.Mnin
			usr.NaturalEnergy=usr.MaxNaturalEnergy
			usr.verbs-=typesof(/mob/SageModeJutsu)
			usr.overlays-='SageEyes.dmi'
			usr.overlays-='Sage Art Suit.dmi'
			return

mob/SageModeJutsu
	verb
		UraRenge(mob/M in get_step(src,SOUTH))
			set name = "Ura Renge"
			set category = "TaiJutsu"
			if (M.ingat||M.intank)
				return
			if (M.inspike)
				return
			if(usr.PK==0)
				usr<<"NON PK ZONE!"
				return
			if(M.PK==0)
				usr<<"NON PK ZONE!"
				return
			if(usr.health <= 1000)
				usr<<"Not enough health"
				return
			else
				usr.firing=1
				usr.health -= usr.health/7
				var/obj/Uratrail/K = new /obj/Uratrail
				var/obj/Uratrail/F = new /obj/Uratrail
				view()<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#f5f5f5>U</FONT><FONT COLOR=#e9e9e9>r</FONT><FONT COLOR=#dbdbdb>a</FONT><FONT COLOR=#cecece> </FONT><FONT COLOR=#c0c0c0>R</FONT><FONT COLOR=#cbc6be>e</FONT><FONT COLOR=#d6ccbb>n</FONT><FONT COLOR=#e0d3b9>g</FONT><FONT COLOR=#ebd9b6>e</FONT><FONT COLOR=#f5deb3>!</FONT>"
				var/damage = round(usr.tai*14)
				M.overlays += 'ura.dmi'
				M.health -= damage
				view()<<"[usr] does [damage] to [M] with Ura Renge!"
				usr.firing=0
				if(M.health <= 0)
					M.Death(usr)
					if(M)
						M.overlays -= 'ura.dmi'
						usr.firing=0
					return
				M.Death(usr)
				sleep(3)
				K.loc = M.loc
				step(M,SOUTH)
				sleep(3)
				F.loc = M.loc
				step(M,SOUTH)
				sleep(5)
				del(F)
				step(M,NORTH)
				sleep(5)
				del(K)
				step(M,NORTH)
				if(M)
					M.health -= damage
					view()<<"[usr] does [damage] to [M] with Ura Renge!"
					M.Death(usr)
					M.overlays -= 'ura.dmi'
				usr.Move_Delay = 5
				usr.firing=0
				sleep(90)
				usr.Move_Delay=0
				return
