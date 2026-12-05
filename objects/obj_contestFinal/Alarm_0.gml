// Inherit the parent event
event_inherited();
failFinal = false;
drawTally = true;
	call_later(2, time_source_units_seconds, function(){ 
		drawTally = false;
		});
rndNum = irandom(250)

if (rndNum < global.str){
audio_stop_sound(snd_confirm);
audio_play_sound(snd_confirm,1,false)
global.str+= 30;
rndNum = irandom(56)
global.str+= rndNum;

rndNum = irandom(250)

	if (rndNum < global.stm){
	audio_stop_sound(snd_confirm);
	audio_play_sound(snd_confirm,1,false)
	global.stm+= 30;
	rndNum = irandom(56)
	global.stm+= rndNum;
	} else{
	failFinal = true;
	}
	
	
		rndNum = irandom(350)

		if (rndNum < global.agi){
		audio_stop_sound(snd_confirm);
		audio_play_sound(snd_confirm,1,false)
		global.agi+= 30;
		rndNum = irandom(56)
		global.agi+= rndNum;
		} else{
		failFinal = true;
		}
		
			rndNum = irandom(200)

			if (rndNum < global.wit){
			audio_stop_sound(snd_confirm);
			audio_play_sound(snd_confirm,1,false)
			global.wit+= 30;
			rndNum = irandom(56)
			global.wit+= rndNum;
			} else{
			failFinal = true;
			}

} else{
failFinal = true;
}

global.eventTime = true
audio_stop_all()
if(failFinal){
	

	room_goto(FinalLoss);
}
else{
	room_goto(FinalWin);
}

