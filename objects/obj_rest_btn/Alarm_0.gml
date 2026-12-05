// Inherit the parent event
event_inherited();

//audio_stop_sound(snd_sleep);
rndNum = random(5)
//audio_play_sound(snd_sleep,1,false)
if(2<rndNum<=5){
	global.energy = global.energy + 50
}else if (0<rndNum<=2){
global.energy = global.energy + 75

}else{
global.energy = global.energy + 20
}

if(global.energy>100){
global.energy = 100
}

global.eventTime = true;
global.turn +=1


if(global.turn == 2){
global.turnEvent = "RingEvent"
}

instance_create_depth(0,0,-999,obj_loading)
