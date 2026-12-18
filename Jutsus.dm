obj/var/tmp/kirin=0
obj
	kirin
		icon='kirin.dmi'
		layer = MOB_LAYER+1
mob/uchiha
	verb
		kirin()
			set category = "NinJutsu"
			set name = "Kirin"
			if(usr.firing) // If the mob's firing var is one...
				return
			if(usr.PK==0)
				usr<<"NON PK ZONE!"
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
			if(usr.chakra <= 9999)
				usr<<"You dont have enough chakra!"
				return
			else // If the firing var isn't 1...
				usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
				view()<<"[usr]: Kirin!"
				var/obj/kirin/F = new /obj/kirin/
				var/obj/kirin/G = new /obj/kirin/
				var/obj/kirin/H = new /obj/kirin/
				var/obj/kirin/I = new /obj/kirin/
				var/obj/kirin/J = new /obj/kirin/
				var/obj/kirin/L = new /obj/kirin/
				var/obj/kirin/A = new /obj/kirin/
				var/obj/kirin/B = new /obj/kirin/
				var/obj/kirin/M2 = new /obj/kirin/
				var/obj/kirin/N = new /obj/kirin/
				var/obj/kirin/O = new /obj/kirin/
				var/obj/kirin/P = new /obj/kirin/
				var/obj/kirin/D = new /obj/kirin/
				var/obj/kirin/E = new /obj/kirin/
				var/obj/kirin/C = new /obj/kirin/
				var/obj/kirin/K = new /obj/kirin/
				var/obj/kirin/Q = new /obj/kirin/
				var/obj/kirin/R = new /obj/kirin/
				var/obj/kirin/S = new /obj/kirin/
				var/obj/kirin/T = new /obj/kirin/
				var/obj/kirin/W = new /obj/kirin/
				var/obj/kirin/X = new /obj/kirin/
				var/obj/kirin/Y = new /obj/kirin/
				var/obj/kirin/Z = new /obj/kirin/
				var/obj/kirin/AB = new /obj/kirin/
				var/obj/kirin/AC = new /obj/kirin/
				var/obj/kirin/AD = new /obj/kirin/
				var/obj/kirin/AE = new /obj/kirin/
				var/obj/kirin/AF = new /obj/kirin/
				var/obj/kirin/AG = new /obj/kirin/
				var/obj/kirin/AH = new /obj/kirin/
				var/obj/kirin/AI = new /obj/kirin/
				var/obj/kirin/AJ = new /obj/kirin/
				var/obj/kirin/AK = new /obj/kirin/
				var/obj/kirin/AL = new /obj/kirin/
				var/obj/kirin/AM = new /obj/kirin/
				var/obj/kirin/AN = new /obj/kirin/
				var/obj/kirin/AO = new /obj/kirin/
				var/obj/kirin/AP = new /obj/kirin/
				var/obj/kirin/AQ = new /obj/kirin/
				var/obj/kirin/AR = new /obj/kirin/
				var/obj/kirin/AS = new /obj/kirin/
				var/obj/kirin/AT = new /obj/kirin/
				var/obj/kirin/AU = new /obj/kirin/
				var/obj/kirin/AV = new /obj/kirin/
				var/obj/kirin/AW = new /obj/kirin/
				var/obj/kirin/AX = new /obj/kirin/
				var/obj/kirin/AY = new /obj/kirin/
				var/obj/kirin/AZ = new /obj/kirin/
				usr.chakra -= 10000
				A.owner=usr
				B.owner=usr
				C.owner=usr
				D.owner=usr
				E.owner=usr
				F.owner=usr
				G.owner=usr
				H.owner=usr
				I.owner=usr
				J.owner=usr
				K.owner=usr
				L.owner=usr
				M2.owner=usr
				N.owner=usr
				O.owner=usr
				P.owner=usr
				Q.owner=usr
				R.owner=usr
				S.owner=usr
				T.owner=usr
				W.owner=usr
				X.owner=usr
				Y.owner=usr
				Z.owner=usr
				AB.owner=usr
				AC.owner=usr
				AD.owner=usr
				AE.owner=usr
				AF.owner=usr
				AG.owner=usr
				AH.owner=usr
				AI.owner=usr
				AJ.owner=usr
				AK.owner=usr
				AL.owner=usr
				AM.owner=usr
				AN.owner=usr
				AO.owner=usr
				AP.owner=usr
				AQ.owner=usr
				AR.owner=usr
				AS.owner=usr
				AV.owner=usr
				AW.owner=usr
				AX.owner=usr
				AY.owner=usr
				AZ.owner=usr
				AU.owner=usr
				AV.owner=usr
				A.tai=usr.tai
				B.tai=usr.tai
				C.tai=usr.tai
				D.tai=usr.tai
				E.tai=usr.tai
				F.tai=usr.tai
				G.tai=usr.tai
				H.tai=usr.tai
				I.tai=usr.tai
				J.tai=usr.tai
				K.tai=usr.tai
				L.tai=usr.tai
				M2.tai=usr.tai
				N.tai=usr.tai
				O.tai=usr.tai
				P.tai=usr.tai
				Q.tai=usr.tai
				R.tai=usr.tai
				S.tai=usr.tai
				T.tai=usr.tai
				W.tai=usr.tai
				X.tai=usr.tai
				Y.tai=usr.tai
				Z.tai=usr.tai
				AB.tai=usr.tai
				AC.tai=usr.tai
				AD.tai=usr.tai
				AE.tai=usr.tai
				AF.tai=usr.tai
				AG.tai=usr.tai
				AH.tai=usr.tai
				AI.tai=usr.tai
				AJ.tai=usr.tai
				AK.tai=usr.tai
				AL.tai=usr.tai
				AM.tai=usr.tai
				AN.tai=usr.tai
				AO.tai=usr.tai
				AP.tai=usr.tai
				AQ.tai=usr.tai
				AR.tai=usr.tai
				AS.tai=usr.tai
				AV.tai=usr.tai
				AW.tai=usr.tai
				AX.tai=usr.tai
				AY.tai=usr.tai
				AZ.tai=usr.tai
				AU.tai=usr.tai
				AV.tai=usr.tai
				K.loc = locate(usr.x,usr.y,usr.z)
				K.kirin=1
				A.loc = locate(usr.x+1,usr.y,usr.z)
				A.kirin=1
				C.loc = locate(usr.x-1,usr.y,usr.z)
				C.kirin=1
				B.loc = locate(usr.x,usr.y+1,usr.z)
				B.kirin=1
				D.loc = locate(usr.x,usr.y-1,usr.z)
				D.kirin=1
				E.loc = locate(usr.x+1,usr.y+1,usr.z)
				E.kirin=1
				F.loc = locate(usr.x-1,usr.y-1,usr.z)
				F.kirin=1
				G.loc = locate(usr.x-1,usr.y+1,usr.z)
				G.kirin=1
				H.loc = locate(usr.x+1,usr.y-1,usr.z)
				H.kirin=1
				I.loc = locate(usr.x+2,usr.y,usr.z)
				I.kirin=1
				J.loc = locate(usr.x-2,usr.y,usr.z)
				J.kirin=1
				L.loc = locate(usr.x,usr.y+2,usr.z)
				L.kirin=1
				M2.loc = locate(usr.x,usr.y-2,usr.z)
				M2.kirin=1
				N.loc = locate(usr.x+2,usr.y+2,usr.z)
				N.kirin=1
				O.loc = locate(usr.x-2,usr.y-2,usr.z)
				O.kirin=1
				P.loc = locate(usr.x-2,usr.y+2,usr.z)
				P.kirin=1
				Q.loc = locate(usr.x+2,usr.y-2,usr.z)
				Q.kirin=1
				R.loc = locate(usr.x+3,usr.y,usr.z)
				R.kirin=1
				S.loc = locate(usr.x-3,usr.y,usr.z)
				S.kirin=1
				T.loc = locate(usr.x,usr.y+3,usr.z)
				T.kirin=1
				W.loc = locate(usr.x,usr.y-3,usr.z)
				W.kirin=1
				X.loc = locate(usr.x+3,usr.y+3,usr.z)
				X.kirin=1
				Y.loc = locate(usr.x-3,usr.y-3,usr.z)
				Y.kirin=1
				Z.loc = locate(usr.x-3,usr.y+3,usr.z)
				Z.kirin=1
				AB.loc = locate(usr.x-3,usr.y-2,usr.z)
				AB.kirin=1
				AC.loc = locate(usr.x+3,usr.y+2,usr.z)
				AC.kirin=1
				AD.loc = locate(usr.x+3,usr.y-2,usr.z)
				AD.kirin=1
				AE.loc = locate(usr.x-3,usr.y+2,usr.z)
				AE.kirin=1
				AF.loc = locate(usr.x+2,usr.y+3,usr.z)
				AF.kirin=1
				AG.loc = locate(usr.x-2,usr.y-3,usr.z)
				AG.kirin=1
				AH.loc = locate(usr.x-2,usr.y+3,usr.z)
				AH.kirin=1
				AI.loc = locate(usr.x+2,usr.y-3,usr.z)
				AI.kirin=1
				AJ.loc = locate(usr.x-1,usr.y-2,usr.z)
				AJ.kirin=1
				AK.loc = locate(usr.x+1,usr.y+2,usr.z)
				AK.kirin=1
				AL.loc = locate(usr.x+1,usr.y-2,usr.z)
				AL.kirin=1
				AM.loc = locate(usr.x-1,usr.y+2,usr.z)
				AM.kirin=1
				AN.loc = locate(usr.x+2,usr.y+1,usr.z)
				AN.kirin=1
				AO.loc = locate(usr.x-2,usr.y-1,usr.z)
				AO.kirin=1
				AP.loc = locate(usr.x-2,usr.y+1,usr.z)
				AP.kirin=1
				AQ.loc = locate(usr.x+2,usr.y-1,usr.z)
				AQ.kirin=1
				AR.loc = locate(usr.x-1,usr.y-3,usr.z)
				AR.kirin=1
				AS.loc = locate(usr.x+1,usr.y+3,usr.z)
				AS.kirin=1
				AT.loc = locate(usr.x+1,usr.y-3,usr.z)
				AT.kirin=1
				AU.loc = locate(usr.x-1,usr.y+3,usr.z)
				AU.kirin=1
				AV.loc = locate(usr.x+3,usr.y+1,usr.z)
				AV.kirin=1
				AW.loc = locate(usr.x-3,usr.y-1,usr.z)
				AW.kirin=1
				AX.loc = locate(usr.x-3,usr.y+1,usr.z)
				AX.kirin=1
				AY.loc = locate(usr.x+3,usr.y-1,usr.z)
				AY.kirin=1
				AZ.loc = locate(usr.x+3,usr.y-3,usr.z)
				AZ.kirin=1
				flick("rise",A)
				flick("rise",B)
				flick("rise",C)
				flick("rise",D)
				flick("rise",E)
				flick("rise",F)
				flick("rise",G)
				flick("rise",H)
				flick("rise",I)
				flick("rise",J)
				flick("rise",K)
				flick("rise",L)
				flick("rise",M2)
				flick("rise",N)
				flick("rise",O)
				flick("rise",P)
				flick("rise",Q)
				flick("rise",R)
				flick("rise",S)
				flick("rise",T)
				flick("rise",W)
				flick("rise",X)
				flick("rise",Y)
				flick("rise",Z)
				flick("rise",AB)
				flick("rise",AC)
				flick("rise",AD)
				flick("rise",AE)
				flick("rise",AF)
				flick("rise",AG)
				flick("rise",AH)
				flick("rise",AI)
				flick("rise",AJ)
				flick("rise",AK)
				flick("rise",AL)
				flick("rise",AM)
				flick("rise",AN)
				flick("rise",AO)
				flick("rise",AP)
				flick("rise",AQ)
				flick("rise",AR)
				flick("rise",AS)
				flick("rise",AT)
				flick("rise",AU)
				flick("rise",AV)
				flick("rise",AW)
				flick("rise",AX)
				flick("rise",AY)
				flick("rise",AZ)
				for(var/mob/M in oview(3,usr))
					var/damage=round(usr.tai*5)
					view()<<"[M] has taken [damage] damage from [usr]'s Kirin"
					M.health-=damage
					if(M.health<=0)
						M.Death(usr)
				sleep(100)
				del(K)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				del(J)
				del(L)
				del(M2)
				del(N)
				del(O)
				del(P)
				del(Q)
				del(R)
				del(S)
				del(T)
				del(W)
				del(X)
				del(Y)
				del(Z)
				del(AB)
				del(AC)
				del(AD)
				del(AE)
				del(AF)
				del(AG)
				del(AH)
				del(AI)
				del(AJ)
				del(AK)
				del(AL)
				del(AM)
				del(AN)
				del(AO)
				del(AP)
				del(AQ)
				del(AR)
				del(AS)
				del(AT)
				del(AU)
				del(AV)
				del(AW)
				del(AX)
				del(AY)
				del(AZ)
				sleep(100)
				usr.firing=0

obj/var/tmp/ikebana=0
obj
	ikebana
		icon='kurenaijutsu.dmi'
		layer = MOB_LAYER+1
mob/kurenai
	verb
		ikebana()
			set category = "NinJutsu"
			set name = "Ikebana no Imeeji Suru"
			if(usr.firing) // If the mob's firing var is one...
				return
			if(usr.PK==0)
				usr<<"NON PK ZONE!"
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
			if(usr.chakra <= 9999)
				usr<<"You dont have enough chakra!"
				return
			else // If the firing var isn't 1...
				usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
				view()<<"[usr]: Ikebana no Imeeji Suru!"
				var/obj/ikebana/F = new /obj/ikebana/
				var/obj/ikebana/G = new /obj/ikebana/
				var/obj/ikebana/H = new /obj/ikebana/
				var/obj/ikebana/I = new /obj/ikebana/
				var/obj/ikebana/J = new /obj/ikebana/
				var/obj/ikebana/L = new /obj/ikebana/
				var/obj/ikebana/A = new /obj/ikebana/
				var/obj/ikebana/B = new /obj/ikebana/
				var/obj/ikebana/M2 = new /obj/ikebana/
				var/obj/ikebana/N = new /obj/ikebana/
				var/obj/ikebana/O = new /obj/ikebana/
				var/obj/ikebana/P = new /obj/ikebana/
				var/obj/ikebana/D = new /obj/ikebana/
				var/obj/ikebana/E = new /obj/ikebana/
				var/obj/ikebana/C = new /obj/ikebana/
				var/obj/ikebana/K = new /obj/ikebana/
				var/obj/ikebana/Q = new /obj/ikebana/
				var/obj/ikebana/R = new /obj/ikebana/
				var/obj/ikebana/S = new /obj/ikebana/
				var/obj/ikebana/T = new /obj/ikebana/
				var/obj/ikebana/W = new /obj/ikebana/
				var/obj/ikebana/X = new /obj/ikebana/
				var/obj/ikebana/Y = new /obj/ikebana/
				var/obj/ikebana/Z = new /obj/ikebana/
				var/obj/ikebana/AB = new /obj/ikebana/
				var/obj/ikebana/AC = new /obj/ikebana/
				var/obj/ikebana/AD = new /obj/ikebana/
				var/obj/ikebana/AE = new /obj/ikebana/
				var/obj/ikebana/AF = new /obj/ikebana/
				var/obj/ikebana/AG = new /obj/ikebana/
				var/obj/ikebana/AH = new /obj/ikebana/
				var/obj/ikebana/AI = new /obj/ikebana/
				var/obj/ikebana/AJ = new /obj/ikebana/
				var/obj/ikebana/AK = new /obj/ikebana/
				var/obj/ikebana/AL = new /obj/ikebana/
				var/obj/ikebana/AM = new /obj/ikebana/
				var/obj/ikebana/AN = new /obj/ikebana/
				var/obj/ikebana/AO = new /obj/ikebana/
				var/obj/ikebana/AP = new /obj/ikebana/
				var/obj/ikebana/AQ = new /obj/ikebana/
				var/obj/ikebana/AR = new /obj/ikebana/
				var/obj/ikebana/AS = new /obj/ikebana/
				var/obj/ikebana/AT = new /obj/ikebana/
				var/obj/ikebana/AU = new /obj/ikebana/
				var/obj/ikebana/AV = new /obj/ikebana/
				var/obj/ikebana/AW = new /obj/ikebana/
				var/obj/ikebana/AX = new /obj/ikebana/
				var/obj/ikebana/AY = new /obj/ikebana/
				var/obj/ikebana/AZ = new /obj/ikebana/
				usr.chakra -= 10000
				A.owner=usr
				B.owner=usr
				C.owner=usr
				D.owner=usr
				E.owner=usr
				F.owner=usr
				G.owner=usr
				H.owner=usr
				I.owner=usr
				J.owner=usr
				K.owner=usr
				L.owner=usr
				M2.owner=usr
				N.owner=usr
				O.owner=usr
				P.owner=usr
				Q.owner=usr
				R.owner=usr
				S.owner=usr
				T.owner=usr
				W.owner=usr
				X.owner=usr
				Y.owner=usr
				Z.owner=usr
				AB.owner=usr
				AC.owner=usr
				AD.owner=usr
				AE.owner=usr
				AF.owner=usr
				AG.owner=usr
				AH.owner=usr
				AI.owner=usr
				AJ.owner=usr
				AK.owner=usr
				AL.owner=usr
				AM.owner=usr
				AN.owner=usr
				AO.owner=usr
				AP.owner=usr
				AQ.owner=usr
				AR.owner=usr
				AS.owner=usr
				AV.owner=usr
				AW.owner=usr
				AX.owner=usr
				AY.owner=usr
				AZ.owner=usr
				AU.owner=usr
				AV.owner=usr
				A.tai=usr.tai
				B.tai=usr.tai
				C.tai=usr.tai
				D.tai=usr.tai
				E.tai=usr.tai
				F.tai=usr.tai
				G.tai=usr.tai
				H.tai=usr.tai
				I.tai=usr.tai
				J.tai=usr.tai
				K.tai=usr.tai
				L.tai=usr.tai
				M2.tai=usr.tai
				N.tai=usr.tai
				O.tai=usr.tai
				P.tai=usr.tai
				Q.tai=usr.tai
				R.tai=usr.tai
				S.tai=usr.tai
				T.tai=usr.tai
				W.tai=usr.tai
				X.tai=usr.tai
				Y.tai=usr.tai
				Z.tai=usr.tai
				AB.tai=usr.tai
				AC.tai=usr.tai
				AD.tai=usr.tai
				AE.tai=usr.tai
				AF.tai=usr.tai
				AG.tai=usr.tai
				AH.tai=usr.tai
				AI.tai=usr.tai
				AJ.tai=usr.tai
				AK.tai=usr.tai
				AL.tai=usr.tai
				AM.tai=usr.tai
				AN.tai=usr.tai
				AO.tai=usr.tai
				AP.tai=usr.tai
				AQ.tai=usr.tai
				AR.tai=usr.tai
				AS.tai=usr.tai
				AV.tai=usr.tai
				AW.tai=usr.tai
				AX.tai=usr.tai
				AY.tai=usr.tai
				AZ.tai=usr.tai
				AU.tai=usr.tai
				AV.tai=usr.tai
				K.loc = locate(usr.x,usr.y,usr.z)
				K.ikebana=1
				A.loc = locate(usr.x+1,usr.y,usr.z)
				A.ikebana=1
				C.loc = locate(usr.x-1,usr.y,usr.z)
				C.ikebana=1
				B.loc = locate(usr.x,usr.y+1,usr.z)
				B.ikebana=1
				D.loc = locate(usr.x,usr.y-1,usr.z)
				D.ikebana=1
				E.loc = locate(usr.x+1,usr.y+1,usr.z)
				E.ikebana=1
				F.loc = locate(usr.x-1,usr.y-1,usr.z)
				F.ikebana=1
				G.loc = locate(usr.x-1,usr.y+1,usr.z)
				G.ikebana=1
				H.loc = locate(usr.x+1,usr.y-1,usr.z)
				H.ikebana=1
				I.loc = locate(usr.x+2,usr.y,usr.z)
				I.ikebana=1
				J.loc = locate(usr.x-2,usr.y,usr.z)
				J.ikebana=1
				L.loc = locate(usr.x,usr.y+2,usr.z)
				L.ikebana=1
				M2.loc = locate(usr.x,usr.y-2,usr.z)
				M2.ikebana=1
				N.loc = locate(usr.x+2,usr.y+2,usr.z)
				N.ikebana=1
				O.loc = locate(usr.x-2,usr.y-2,usr.z)
				O.ikebana=1
				P.loc = locate(usr.x-2,usr.y+2,usr.z)
				P.ikebana=1
				Q.loc = locate(usr.x+2,usr.y-2,usr.z)
				Q.ikebana=1
				R.loc = locate(usr.x+3,usr.y,usr.z)
				R.ikebana=1
				S.loc = locate(usr.x-3,usr.y,usr.z)
				S.ikebana=1
				T.loc = locate(usr.x,usr.y+3,usr.z)
				T.ikebana=1
				W.loc = locate(usr.x,usr.y-3,usr.z)
				W.ikebana=1
				X.loc = locate(usr.x+3,usr.y+3,usr.z)
				X.ikebana=1
				Y.loc = locate(usr.x-3,usr.y-3,usr.z)
				Y.ikebana=1
				Z.loc = locate(usr.x-3,usr.y+3,usr.z)
				Z.ikebana=1
				AB.loc = locate(usr.x-3,usr.y-2,usr.z)
				AB.ikebana=1
				AC.loc = locate(usr.x+3,usr.y+2,usr.z)
				AC.ikebana=1
				AD.loc = locate(usr.x+3,usr.y-2,usr.z)
				AD.ikebana=1
				AE.loc = locate(usr.x-3,usr.y+2,usr.z)
				AE.ikebana=1
				AF.loc = locate(usr.x+2,usr.y+3,usr.z)
				AF.ikebana=1
				AG.loc = locate(usr.x-2,usr.y-3,usr.z)
				AG.ikebana=1
				AH.loc = locate(usr.x-2,usr.y+3,usr.z)
				AH.ikebana=1
				AI.loc = locate(usr.x+2,usr.y-3,usr.z)
				AI.ikebana=1
				AJ.loc = locate(usr.x-1,usr.y-2,usr.z)
				AJ.ikebana=1
				AK.loc = locate(usr.x+1,usr.y+2,usr.z)
				AK.ikebana=1
				AL.loc = locate(usr.x+1,usr.y-2,usr.z)
				AL.ikebana=1
				AM.loc = locate(usr.x-1,usr.y+2,usr.z)
				AM.ikebana=1
				AN.loc = locate(usr.x+2,usr.y+1,usr.z)
				AN.ikebana=1
				AO.loc = locate(usr.x-2,usr.y-1,usr.z)
				AO.ikebana=1
				AP.loc = locate(usr.x-2,usr.y+1,usr.z)
				AP.ikebana=1
				AQ.loc = locate(usr.x+2,usr.y-1,usr.z)
				AQ.ikebana=1
				AR.loc = locate(usr.x-1,usr.y-3,usr.z)
				AR.ikebana=1
				AS.loc = locate(usr.x+1,usr.y+3,usr.z)
				AS.ikebana=1
				AT.loc = locate(usr.x+1,usr.y-3,usr.z)
				AT.ikebana=1
				AU.loc = locate(usr.x-1,usr.y+3,usr.z)
				AU.ikebana=1
				AV.loc = locate(usr.x+3,usr.y+1,usr.z)
				AV.ikebana=1
				AW.loc = locate(usr.x-3,usr.y-1,usr.z)
				AW.ikebana=1
				AX.loc = locate(usr.x-3,usr.y+1,usr.z)
				AX.ikebana=1
				AY.loc = locate(usr.x+3,usr.y-1,usr.z)
				AY.ikebana=1
				AZ.loc = locate(usr.x+3,usr.y-3,usr.z)
				AZ.ikebana=1
				flick("rise",A)
				flick("rise",B)
				flick("rise",C)
				flick("rise",D)
				flick("rise",E)
				flick("rise",F)
				flick("rise",G)
				flick("rise",H)
				flick("rise",I)
				flick("rise",J)
				flick("rise",K)
				flick("rise",L)
				flick("rise",M2)
				flick("rise",N)
				flick("rise",O)
				flick("rise",P)
				flick("rise",Q)
				flick("rise",R)
				flick("rise",S)
				flick("rise",T)
				flick("rise",W)
				flick("rise",X)
				flick("rise",Y)
				flick("rise",Z)
				flick("rise",AB)
				flick("rise",AC)
				flick("rise",AD)
				flick("rise",AE)
				flick("rise",AF)
				flick("rise",AG)
				flick("rise",AH)
				flick("rise",AI)
				flick("rise",AJ)
				flick("rise",AK)
				flick("rise",AL)
				flick("rise",AM)
				flick("rise",AN)
				flick("rise",AO)
				flick("rise",AP)
				flick("rise",AQ)
				flick("rise",AR)
				flick("rise",AS)
				flick("rise",AT)
				flick("rise",AU)
				flick("rise",AV)
				flick("rise",AW)
				flick("rise",AX)
				flick("rise",AY)
				flick("rise",AZ)
				for(var/mob/M in oview(3,usr))
					var/damage=round(usr.tai*5)
					view()<<"[M] has taken [damage] damage from [usr]'s Ikebana no Imeeji Suru"
					M.health-=damage
					if(M.health<=0)
						M.Death(usr)
				sleep(100)
				del(K)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				del(J)
				del(L)
				del(M2)
				del(N)
				del(O)
				del(P)
				del(Q)
				del(R)
				del(S)
				del(T)
				del(W)
				del(X)
				del(Y)
				del(Z)
				del(AB)
				del(AC)
				del(AD)
				del(AE)
				del(AF)
				del(AG)
				del(AH)
				del(AI)
				del(AJ)
				del(AK)
				del(AL)
				del(AM)
				del(AN)
				del(AO)
				del(AP)
				del(AQ)
				del(AR)
				del(AS)
				del(AT)
				del(AU)
				del(AV)
				del(AW)
				del(AX)
				del(AY)
				del(AZ)
				sleep(100)
				usr.firing=0

mob/kurenai
	verb
		Yuuhiaki()
			set popup_menu = 0
			set category = "NinJutsu"
			set name = "Yuuhiaki no Jutsu"
			usr.Handseals()
			if(usr.resting)
				return
			if(usr.meditating)
				return
			if(usr.firing)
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
			if(!usr.handseals)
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
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.SHarmor==1)
				usr<<"Not now."
				return
			else
				var/list/O = usr.overlays.Copy()
				view()<<"<font color=silver><b><font face=Comic Sans MS>[usr]: Yuuhiaki no Jutsu!!"
				usr.icon = 'invis.dmi'
				usr.overlays = usr.overlays.Remove(usr.overlays)
				usr.SHarmor = 1
				usr.chakra -= 20
				usr.Chakragain()
				sleep(300)
				usr.nin = usr.Mnin
				usr<<"You take down the Yuuhiaki no Jutsu."
				usr.icon = usr.Oicon
				usr.overlays = O.Copy()
				usr.SHarmor =0

mob/kurenai
	verb
		Aura()
			set category ="NinJutsu"
			set name ="Yuuhi no jutsu"
			if(usr.aura==0)
				view<<"<font color = blue>Yuuhi no jutsu!"
				usr<<"You Power Up."
				usr.gen = usr.gen*3
				usr.aura=1
				usr.overlays += 'aurayuuhi.dmi'
				return
			else
				usr<<"You Power down."
				usr.gen = usr.Mgen
				usr.aura=0
				usr.overlays -= 'aurayuuhi.dmi'
				return

mob/kurenai
	verb
		magen(mob/M in oview(5)) // Verb used for firing the beam
			set category = "GenJutsu"
			set name = "Magen Jubaku Satsu"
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
				M<<"Your frozen by [usr]'s Magen Jubaku Satsu."
				usr<<"You froze [M] with your Magen Jubaku Satsu"
				var/Sleeptime = round(usr.gen/10)
				if(Sleeptime <= 1)
					Sleeptime = 55
					M.froze = 1
					M.Frozen = 1
					sleep(Sleeptime)
					if(M)
						M<<"You break out of [usr]'s Magen Jubaku Satsu."
						usr<<"[M] is free from your Magen Jubaku Satsu!"
						M.froze = 0
					sleep(8)
				else
					M.froze = 1
					M.Frozen = 1
					sleep(Sleeptime)
					if(M)
						M<<"You break out of [usr]'s Magen Jubaku Satsu."
						usr<<"[M] is free from your Magen Jubaku Satsu!"
						M.froze = 0
						M.Frozen = 0
					sleep(8)
				sleep(100)
				if(M)
					M.froze=0
					M.Frozen = 0


mob/kurenai
	verb
		petalas()
			set name ="Flower Circle"
			set category = "NinJutsu"
			if(usr.firing) // If the mob's firing var is one...
				return
			if(usr.PK==0)
				usr<<"NON PK ZONE!"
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
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.bya == 0)
				usr.underlays+='petalas.dmi'
				var/damage1 = round(src.tai*3.5)
				var/damage = round(src.tai*2.5)
				var/damage2 = round(src.tai*4.5)
				var/damage3 = round(src.tai*5.5)
				var/damage4 = round(src.tai*6.5)
				var/damage5 = round(src.tai*7.5)
				for(var/mob/M in oview(1))
					if(M.Kaiten||M.sphere||M.counter)
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					if(M.PK==0)
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					if(M.drunk&&M.NonClan)
						view()<<"[M] dodges [usr]'s attack"
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					view()<<"<font color=silver><center><b><font face=Comic Sans MS>[usr] says: FLOWER CIRCLE "
					view()<<"<center><B><font size=2><font color=blue>[usr]:2 strikes!"
					view()<<"<center><B><font size=2><font color=blue>[usr] hit [M] for [damage] damage!"
					M.health -= damage
					M.chakra -= damage
					M.Death(usr)
				sleep(5)
				for(var/mob/M in oview(1))
					if(M.Kaiten||M.sphere||M.counter)
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					if(M.PK==0)
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					if(M.drunk&&M.NonClan)
						view()<<"[M] dodges [usr]'s attack"
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					view()<<"<B><center><font size=2><font color=blue>[usr]:4 strikes!"
					M.health -= damage
					M.chakra -= damage
					view()<<"<B><center><font size=2><font color=blue>[usr] hit [M] for [damage] damage!"
					M.Death(usr)
				sleep(5)
				for(var/mob/M in oview(1))
					if(M.Kaiten||M.sphere||M.counter)
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					if(M.PK==0)
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					if(M.drunk&&M.NonClan)
						view()<<"[M] dodges [usr]'s attack"
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					view()<<"<B><font size=2><center><font color=blue>[usr]:8 strikes!"
					M.health -= damage1
					M.chakra -= damage1
					view()<<"<B><font size=2><center><font color=blue>[usr] hit [M] for [damage] damage!"
					M.Death(usr)
				sleep(5)
				for(var/mob/M in oview(1))
					if(M.Kaiten||M.sphere||M.counter)
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					if(M.PK==0)
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					if(M.drunk&&M.NonClan)
						view()<<"[M] dodges [usr]'s attack"
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					view()<<"<B><font size=2><center><font color=blue>[usr]:16 strikes!"
					M.health -= damage2
					M.chakra -= damage2
					view()<<"<B><font size=2><center><font color=blue>[usr] hit [M] for [damage] damage!"
					M.Death(usr)
				sleep(5)
				for(var/mob/M in oview(1))
					if(M.Kaiten||M.sphere||M.counter)
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					if(M.PK==0)
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					if(M.drunk&&M.NonClan)
						view()<<"[M] dodges [usr]'s attack"
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					view()<<"<B><font size=2><center><font color=blue>[usr]:32 strikes!"
					M.health -= damage3
					M.chakra -= damage3
					view()<<"<B><font size=2><center><font color=blue>[usr] hit [M] for [damage] damage!"
					M.Death(usr)
				sleep(5)
				for(var/mob/M in oview(1))
					if(M.Kaiten||M.sphere||M.counter)
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					if(M.PK==0)
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					if(M.drunk&&M.NonClan)
						view()<<"[M] dodges [usr]'s attack"
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					view()<<"<B><font size=2><center><font color=blue>[usr]:64 strikes!"
					M.health -= damage4
					M.chakra -= damage4
					view()<<"<B><font size=2><center><font color=blue>[usr] hit [M] for [damage] damage!"
					M.Death(usr)
				sleep(5)
				for(var/mob/M in oview(1))
					if(M.Kaiten||M.sphere||M.counter)
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					if(M.PK==0)
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					if(M.drunk&&M.NonClan)
						view()<<"[M] dodges [usr]'s attack"
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					view()<<"<B><font size=2><center><font color=blue>[usr]:128 strikes!"
					M.health -= damage5
					M.chakra -= damage5
					view()<<"<B><font size=2><center><font color=blue>[usr] hit [M] for [damage] damage!"
					M.Death(usr)
				sleep(5)
				for(var/mob/M in oview(1))
					if(M.Kaiten||M.sphere||M.counter)
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					if(M.PK==0)
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					if(M.drunk&&M.NonClan)
						view()<<"[M] dodges [usr]'s attack"
						usr.underlays-='petalas.dmi'
						usr.firing = 0
						return
					view()<<"<B><font size=2><center><font color=blue>[usr]:256 strikes!"
					M.health -= damage2
					view()<<"<B><font size=2><center><font color=blue>[usr] hit [M] for [damage] damage!"
					M.Death(usr)
					usr.firing = 0
					usr.icon_state = ""
				usr.underlays-='petalas.dmi'
				usr.firing = 0

mob/ebisu
	verb
		freeze(mob/M in oview(5)) // Verb used for firing the beam
			set category = "GenJutsu"
			set name = "Freeze no Jutsu"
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
				M<<"Your frozen by [usr]'s Freeze no jutsu."
				usr<<"You froze [M] with your Freeze no jutsu"
				var/Sleeptime = round(usr.gen/10)
				if(Sleeptime <= 1)
					Sleeptime = 55
					M.froze = 1
					M.Frozen = 1
					sleep(Sleeptime)
					if(M)
						M<<"You break out of [usr]'s Freeze no jutsu."
						usr<<"[M] is free from your Freeze no jutsu!"
						M.froze = 0
					sleep(8)
				else
					M.froze = 1
					M.Frozen = 1
					sleep(Sleeptime)
					if(M)
						M<<"You break out of [usr]'s Freeze no jutsu."
						usr<<"[M] is free from your Freeze no jutsu!"
						M.froze = 0
						M.Frozen =0
					sleep(8)
				sleep(100)
				if(M)
					M.froze=0
					M.Frozen=0

mob/kurenai
	verb
		shinu(mob/M in oview(10))
			set category = "GenJutsu"
			set name = "Shinu no Genjutsu"
			usr.Handseals()
			if(usr.resting)
				return
			if(usr.meditating)
				return
			if(usr.firing)
				return
			if(!usr.handseals)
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
			if(usr.PK==0)
				usr<<"NON PK ZONE!"
				return
			if(M.PK==0)
				usr<<"NON PK ZONE!"
				return
			if(M.inMei == 1)
				usr<<"[M] está usano MEI-MEI no jutsu"
				return
			if(usr.chakra <= 1)
				usr<<"Not enough Chakra!"
				return
			else
				var/Sleeptime = round(usr.gen/10)
				if(Sleeptime <= 1)
					Sleeptime = 55
					M:sight |= BLIND
					usr << "Haha! [M:name] got blinded by [src.name]!"
					M << "Haha! [M:name] got blinded by [src.name]!"
					sleep(Sleeptime)
					M:sight &= ~BLIND
					usr << "It's a miracle! [M:name] can see again"
					M << "It's a miracle! [M:name] can see again"
				else
					M:sight |= BLIND
					usr << "Haha! [M:name] got blinded by [src.name]!"
					M << "Haha! [M:name] got blinded by [src.name]!"
					sleep(Sleeptime)
					M:sight &= ~BLIND
					usr << "It's a miracle! [M:name] can see again"
					M << "It's a miracle! [M:name] can see again"

obj
	bunshins
		SakuraBunshin
			verb/SakuraBunshin()
				set name = "Sakura Bunshin no jutsu"
				set desc = "Create a clone of water that can attack"
				set category = "NinJutsu"
				usr.Handseals()
				if(usr.chakra <= 17)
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
					view() << "<font color=silver><b><font face=Comic Sans MS>[usr] says:Sakura Bunshin No Jutsu!!"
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
						S.tai = usr:tai/8
						S.health = 1
						usr.chakra -= 17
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

mob/kurenai
	verb
		KAIspecial(mob/M in oview (10))
			set name = "Flowers KAI"
			set category = "GenJutsu"
			if(M.Frozen||M.froze)
				M << "The genjutsu is broken"
				usr << "The genjutsu is broke"
				M.overlays += 'petalas.dmi'
				sleep(20)
				M <<"The genjutsu was broken"
				usr << "The genjutsu was broken"
				M.overlays -= 'petalas.dmi'
				M.froze = 0
				M.Frozen = 0
			else
				usr <<"It is not genjutsu"
				return

mob/kurenai
	verb
		kokohi(mob/M in oview (10))
			set name = "Kokohi no Jutsu"
			set category = "GenJutsu"
			usr.Handseals()
			if(usr.resting)
				return
			if(usr.meditating)
				return
			if(usr.firing)
				return
			if(!usr.handseals)
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(M.PK ==0)
				usr<<"NON PK ZONE"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			else
				if(usr.hengeN>=100)
					view() << "<font size=1><font face=Comic Sans MS><b><font color=white>[usr]<font color=green> Says: Kokohi no Jutsu!"
					var/list/O = M.overlays.Copy()
					M.firing = 1
					M.move = 0
					usr.chakra -= 10
					M.Henge=1
					usr.Chakragain()
					usr.hengeN += 1
					M.firing = 0
					M.overlays = M.overlays.Remove(M.overlays)
					M.icon = usr.icon
					flick("smoke2",M)
					M.overlays += usr.overlays
					XD
						sleep(500)
						switch(input("Do you wish to revert him from Kokohi?","Kokohi",) in list("Yes","No"))
							if("Yes")
								M.overlays = null
								M.Henge = 0
								M.firing= 0
								M.overlays = O.Copy()
								M.icon = M.Oicon
								usr.genup()
								usr.Skills()
								return
							if("No")
								usr.chakra-=20
								usr.genup()
								usr.Chakragain()
								usr.Skills()
								goto XD


mob/kurenai
	verb
		poison(mob/M in oview (3))
			set category ="NinJutsu"
			set name ="Poison Flowers"
			if(usr.resting)
				return
			if(usr.meditating)
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(M.PK ==0)
				usr<<"NON PK ZONE"
				return
			if(usr.PK==0)
				usr<<"NON PK ZONE"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(M)
				if(M.havekonchuu)
					usr<<"He's already infected."
					return
			if(M.Kaiten||M.sphere||M.counter)
				usr << "The poison doesn't afect him!"
				return
			else
				view<<"<font color = blue>Poison!"
				usr<<"[M] powers down."
				M<<"You feel weaker."
				M.tai = M.tai/10
				M.nin = M.nin/10
				M.gen = M.gen/10
				M.chakra = M.chakra - 500000
				M.health = M.health/10
				usr.health = usr.health + M.maxhealth - 500000
				usr.chakra = usr.chakra - 500000
				M.overlays += 'petalas.dmi'
				M.havekonchuu = 1
				M.konchuuperson="[usr]"
				M.placebug()
				return
mob/kurenai
	verb
		destroypoison()
			set category = "NinJutsu"
			set name = "Destroy Poison"
			for(var/mob/M in world)
				if(M.havekonchuu)
					M.havekonchuu=0
					M<<"A Poison has fallen off"
					usr<<"A Poison has fallen off [M]'s shoulder"
					M.tai = M.Mtai
					M.nin = M.Mnin
					M.gen = M.Mgen
					M.chakra = M.Mchakra
					M.health = M.maxhealth
					M.overlays -= 'petalas.dmi'
