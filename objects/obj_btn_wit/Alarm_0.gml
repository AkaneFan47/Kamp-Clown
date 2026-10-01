audio_stop_sound(snd_explosion);
rndNum = irandom(42)

if(rndNum<global.energy){
	
	global.wit += floor(rndNum)
	rndNum = irandom(14)
	global.energy = global.energy - 7
	global.energy -= rndNum
	
	if global.energy < 0 {
	global.energy = 0;
	}
	
	
	global.wit +=5
	global.eventTime = true;
	
}else{
	
	global.energy = global.energy + 5
	audio_play_sound(snd_explosion,1,false)

global.wit -=5
}
global.turn +=1
room_goto(EventROom);