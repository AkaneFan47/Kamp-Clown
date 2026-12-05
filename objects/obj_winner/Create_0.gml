
startAngle = image_angle;
swngRange = 5
swngSpd = .8;
timer = 0;

won = false;
image_speed = 1
drawTally = false;
rndNum2 = 0;



	drawTally = true;



call_later(1, time_source_units_seconds, function(){ 
won = true
	drawTally = false;
	sprite_delete(spr_tally)
	
rndNum = irandom(150 * ((global.turn/4) + 1) )
rndNum2 = rndNum
if (rndNum < global.agi){
audio_stop_sound(snd_tadah);
audio_play_sound(snd_tadah,1,false)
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
audio_stop_sound(snd_lose);
audio_play_sound(snd_lose,1,false)
	rndNum = irandom(14)
	global.energy -= 15
	global.energy -= rndNum
	
	if global.energy < 0 {
	global.energy = 0;
	}
}




	});

call_later(2, time_source_units_seconds, function(){ 
	instance_activate_object(obj_exit_btn);
	global.eventTime = true
global.turn +=1

	
	if global.turn >= 24{
	room_goto(Finale);
	}else{
		
		if(global.turn == 2){
			audio_stop_sound(snd_lose)
			audio_pause_sound(mus_undisturbed)
		global.turnEvent = "RingEvent"
		}
	room_goto(specificEventRoom);
	}

	//   instance_activate_all(true);
	});
