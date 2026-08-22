
audio_stop_sound(snd_explosion);
rndNum = random(54)

if(rndNum<global.energy){
	global.str += floor(rndNum)
	rndNum = random(14)
	global.energy = global.energy - 20
	global.energy -= rndNum
	global.str +=5
}else{
	
	global.energy = global.energy + 5
	audio_play_sound(snd_explosion,1,false)
	global.str -=5
}
global.turn +=1