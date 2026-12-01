audio_stop_sound(snd_explosion);
rndNum = irandom(1)

if rndNum == 3{
	if (global.ring1 == false){
	room_goto(DeadShop)
global.ring1 = true;
	}
	

} else{
room_goto(Contests)
}
