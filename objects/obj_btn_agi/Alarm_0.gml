audio_stop_sound(snd_explosion);
rndNum = random(49)

if(rndNum<global.energy){
	global.energy = global.energy - 20
	global.agi += floor(rndNum)
global.agi +=5
}else{
	
	global.energy = global.energy + 5
	audio_play_sound(snd_explosion,1,false)

global.agi -=5
}
global.turn +=1