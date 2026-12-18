var/tmp/def = 100 //Default CPU Usage, this is when the CPU reaches a certain maxpowerlevel, and goes into affect.
var/tmp/lagset = 0 //Custom Variable, if it is 0, default will be in affect, if 1 you will need to set the clag variable.
var/tmp/clag = 90 //Custom CPU Usage, this is when you select during you game play at what maxpowerlevel you want to put the Lag Guard into affect.
var/tmp/tick_mem = world.tick_lag //Your default tick lag

world
	proc
		Lag_Guard()
			spawn while(1)
				if(lagset == 0)
					if(world.cpu >= def)
						world.tick_lag += 1
						world.tick_lag = round(world.tick_lag)
					if(world.cpu < def)
						if(world.tick_lag == tick_mem)
							..()
						else
							world.tick_lag -= 1
							world.tick_lag = round(world.tick_lag)
				else
					if(world.cpu >= clag)
						world.tick_lag += 1
						world.tick_lag = round(world.tick_lag)
					if(world.cpu < clag)
						if(world.tick_lag == tick_mem)
							..()
						else
							world.tick_lag -= 1
							world.tick_lag = round(world.tick_lag)
				sleep(50) //Checks every 3 seconds

client/New()
	spawn(18)
		src << "<B><FONT SIZE = 1><FONT COLOR = red>Lag Protector by Kenny Loaded !!! (v3.1)"
		src << "<B><FONT SIZE = 2><FONT COLOR = green><B>Multi-Key Allowed"
		src << "<b><FONT SIZE = +4><FONT COLOR = red><b>TALK TO IRUKA TO GET GENIN! WE DONT WANT TO HEAR YOUR WHINING IF YOU DONT!"
	..()



world
	New()
		..()
		Lag_Guard()