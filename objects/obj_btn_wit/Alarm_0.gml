audio_stop_sound(snd_explosion);
rndNum = irandom(42)
failed = false;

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
	
	global.eventTime = true;
	global.energy = global.energy + 5
	//audio_play_sound(snd_explosion,1,false)
failed = true;
global.wit -=5
}



global.turn +=1

//Currently only on wit, add to other buttons once the events have been written
//These will be main story events. Figure out how to make it different per clown

if(global.turn == 2){
global.turnEvent = "RingEvent"
}/*else if (global.turn == 5){
global.turnEvent = "testing2"
}else if (global.turn == 8){
global.turnEvent = "testing2"
}else if (global.turn == 11){
global.turnEvent = "testing2"
}else if (global.turn == 18){
global.turnEvent = "testing2"
}else if (global.turn == 20){
global.turnEvent = "testing2"
}
*/
if failed{
instance_create_depth(0,0,-999,obj_failed)
}else{
instance_create_depth(0,0,-999,obj_loading)
}

