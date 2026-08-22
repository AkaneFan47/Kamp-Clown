audio_stop_sound(snd_explosion);
rndNum = random(49)

if(rndNum<global.energy){
	global.stm += floor(rndNum)
	rndNum = random(14)
	global.energy = global.energy - 20
	global.energy -= rndNum
	
	global.stm +=5
}else{
	
	global.energy = global.energy + 5
	audio_play_sound(snd_explosion,1,false)

global.stm -=5
}

global.turn +=1