mob/npc
	Merchant
		name = "Sales person"
		icon = 'Banker.dmi'
		PK = 0
		health = 9999999999999999999999999999999999999999999999
		verb/Buy()
			set src in oview(3)
			switch(input("What would you like to buy today??")in list("Sakura Suit - 5000","Cloak - 4500","Ino Suit - 5000","Hinata Shippuuden Suit - 4500","Weights - 7000","Orochimaru suit - 5000","Gaara Suit - 5000","Big Hat - 5000","YondaimeCloak - 9000","Shino Coat - 1000","Nara Shirt - 4500","Sasuke Suit - 4500","Kabuto Suit - 4500","Kankuoru Suit - 4500","Kiba Sweater - 2000","Backshuriken - 8000","Pants - 600","Shirt - 1000","Shoes - 150","Sandles - 150","Shades - 390","Sasuke Shirt - 4500","Naruto Suit - 4500","Neiji Suit - 4500","RockLee Suit - 4500","Zabuza Suit - 4500","Kurenai Suit - 5000","Nothing"))
				if("Big Hat - 5000")
					if(usr.Yen >= 5000)
						usr.Yen -= 5000
						var/obj/BigHat/B = new/obj/BigHat
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Sakura Suit - 5000")
					if(usr.Yen >= 5000)
						usr.Yen -= 5000
						var/obj/sakura/B = new/obj/sakura
						B.loc = usr
					else
				if("Ino Suit - 5000")
					if(usr.Yen >= 5000)
						usr.Yen -= 5000
						var/obj/inosuit/B = new/obj/inosuit
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("YondaimeCloak - 9000")
					if(usr.Yen >= 5000)
						usr.Yen -= 5000
						var/obj/YondaimeJ/B = new/obj/YondaimeJ
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Weights - 7000")
					if(usr.Yen >= 7000)
						usr.Yen -= 7000
						var/obj/Weights/B = new/obj/Weights
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Orochimaru suit - 5000")
					if(usr.Yen >= 5000)
						usr.Yen -= 5000
						var/obj/orochimarusuit/B = new/obj/orochimarusuit
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Sasuke Shirt - 4500")
					if(usr.Yen >= 4500)
						usr.Yen -= 4500
						var/obj/SasukeShirt/B = new/obj/SasukeShirt
						B.loc = usr
					else
				if("Hinata Shippuuden Suit - 4500")
					if(usr.Yen >= 4500)
						usr.Yen -= 4500
						var/obj/hinatashippuuden/B = new/obj/hinatashippuuden
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Kankuoru Suit - 4500")
					if(usr.Yen >= 4500)
						usr.Yen -= 4500
						var/obj/Kankuorusuit/B = new/obj/Kankuorusuit
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Sasuke Suit - 4500")
					if(usr.Yen >= 4500)
						usr.Yen -= 4500
						var/obj/SasukeSuit/B = new/obj/SasukeSuit
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Kurenai Suit - 5000")
					if(usr.Yen >= 5000)
						usr.Yen -= 5000
						var/obj/Kurenaisuit/B = new/obj/Kurenaisuit
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Gaara Suit - 5000")
					if(usr.Yen >= 5000)
						usr.Yen -= 5000
						var/obj/Gaarasuit/B = new/obj/Gaarasuit
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Kabuto Suit - 4500")
					if(usr.Yen >= 4500)
						usr.Yen -= 4500
						var/obj/KabutoSuit/B = new/obj/KabutoSuit
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Nara Shirt - 4500")
					if(usr.Yen >= 4500)
						usr.Yen -= 4500
						var/obj/NaraS/B = new/obj/NaraS
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Naruto Suit - 4500")
					if(usr.Yen >= 4500)
						usr.Yen -= 4500
						var/obj/Narutosuit/B = new/obj/Narutosuit
						B.loc = usr
					else
				if("Neiji Suit - 4500")
					if(usr.Yen >= 4500)
						usr.Yen -= 4500
						var/obj/Narutosuit/B = new/obj/Neijisuit
						B.loc = usr
					else
				if("RockLee Suit - 4500")
					if(usr.Yen >= 4500)
						usr.Yen -= 4500
						var/obj/RockLeesuit/B = new/obj/RockLeesuit
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Zabuza Suit - 4500")
					if(usr.Yen >= 4500)
						usr.Yen -= 4500
						var/obj/Zabuzasuit/B = new/obj/Zabuzasuit
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Haku Suit - 4500")
					if(usr.Yen >= 4500)
						usr.Yen -= 4500
						var/obj/HakuS/B = new/obj/HakuS
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Pants - 600")
					if(usr.Yen >= 600)
						usr.Yen -= 600
						var/obj/Pants/B = new/obj/Pants
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Shirt - 1000")
					if(usr.Yen >= 1000)
						usr.Yen -= 1000
						var/obj/Shirt/B = new/obj/Shirt
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Shades - 390")
					if(usr.Yen >= 390)
						usr.Yen -= 390
						var/obj/Shades/B = new/obj/Shades
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Backshuriken - 8000")
					if(usr.Yen >= 8000)
						usr.Yen -= 8000
						var/obj/BackShuriken/B = new/obj/BackShuriken
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Shino Coat - 1000")
					if(usr.Yen >= 1000)
						usr.Yen -= 1000
						var/obj/ShinoS/B = new/obj/ShinoS
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Kiba Sweater - 2000")
					if(usr.Yen >= 2000)
						usr.Yen -= 2000
						var/obj/KibaS/B = new/obj/KibaS
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Shoes - 150")
					if(usr.Yen >= 150)
						usr.Yen -= 150
						var/obj/Shoes/B = new/obj/Shoes
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Sandles - 150")
					if(usr.Yen >= 150)
						usr.Yen -= 150
						var/obj/Sandles/B = new/obj/Sandles
						B.loc = usr
					else
						usr<<"Not enough money!"
				if("Cloak - 4500")
					if(usr.Yen >= 4500)
						usr.Yen -= 4500
						var/obj/cloak/B = new/obj/cloak
						B.loc = usr
					else
						usr<<"Not enough money!"

				if("Nothing")
					return


