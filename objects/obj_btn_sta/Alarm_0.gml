audio_stop_sound(snd_explosion);
rndNum = irandom(49)

if(rndNum<global.energy){
	global.stm += floor(rndNum)
	rndNum = irandom(14)
	global.energy = global.energy - 10
	global.energy -= rndNum
	
	if global.energy < 0 {
	global.energy = 0;
	}
	
	global.stm +=5
	global.eventTime = true;
	
}else{
	
	global.energy = global.energy + 5
	audio_play_sound(snd_explosion,1,false)

global.stm -=5
}

global.turn +=1
room_goto(EventROom);