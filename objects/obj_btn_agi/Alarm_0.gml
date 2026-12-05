audio_stop_sound(snd_explosion);
rndNum = irandom(53)
failed = false;
if(rndNum<global.energy){

	global.agi += floor(rndNum)

	rndNum = irandom(14)
	global.energy = global.energy - 10
	global.energy -= rndNum
	
	if global.energy < 0 {
	global.energy = 0;
	}
	
	global.agi +=5
	
	global.eventTime = true;
	
}else{
	failed = true;
	global.eventTime = true;
	global.energy = global.energy + 5
	//audio_play_sound(snd_explosion,1,false)

global.agi -=5
}
global.turn +=1


if(global.turn == 2){
global.turnEvent = "RingEvent"
}

if failed{
instance_create_depth(0,0,-999,obj_failed)
}else{
instance_create_depth(0,0,-999,obj_loading)
}
