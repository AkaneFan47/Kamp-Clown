// Inherit the parent event
event_inherited();


rndNum = irandom(150 * ((global.turn/4) + 1) )

if (rndNum < global.agi){
audio_stop_sound(snd_confirm);
audio_play_sound(snd_confirm,1,false)
global.agi+= 7;
rndNum = irandom(56)
global.agi+= rndNum;

	rndNum = irandom(14)
	global.energy -= 15
	global.energy -= rndNum
	
	rndNum = irandom(24)
	global.str += rndNum
	rndNum = irandom(24)
	global.stm += rndNum
	rndNum = irandom(24)
	global.wit += rndNum
	
	if global.energy < 0 {
	global.energy = 0;
	}

} else{
audio_stop_sound(snd_explosion);
audio_play_sound(snd_explosion,1,false)
	rndNum = irandom(14)
	global.energy -= 15
	global.energy -= rndNum
	
	if global.energy < 0 {
	global.energy = 0;
	}
}
global.eventTime = true
global.turn +=1
room_goto(EventROom);