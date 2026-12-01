
if(global.inv[| selected]){
	
	global.str += global.inv[| selected].strAdd
	global.stm += global.inv[| selected].stmAdd
	global.agi += global.inv[| selected].agiAdd
	global.wit += global.inv[| selected].witAdd
	global.money += global.inv[| selected].monAdd
	global.energy += global.inv[| selected].energyAdd
	
	//status = 0;

if (global.energy >= 100){
global.energy = 100
}

audio_stop_sound(snd_abbeyHonk)
ds_list_delete(global.inv,selected)
audio_play_sound(snd_abbeyHonk,1,false)
	
	
	}
