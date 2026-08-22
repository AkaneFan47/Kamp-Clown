audio_stop_sound(snd_explosion);
rndNum = random(42)

if(rndNum<global.energy){
	
	global.wit += floor(rndNum)
	rndNum = random(14)
	global.energy = global.energy - 10
	global.energy -= rndNum
	
	global.wit +=5
}else{
	
	global.energy = global.energy + 5
	audio_play_sound(snd_explosion,1,false)

global.wit -=5
}
global.turn +=1