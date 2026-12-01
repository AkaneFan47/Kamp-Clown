// Inherit the parent event
event_inherited();

if(!global.item1 && global.selected1 == true ||global.selected2 == true || global.selected3 == true  ){

if(global.selected1 == true ){
global.item1 = true
obj_item1.sprite_index = spr_test_sta
ds_list_add(global.inv, new Sword())

}




global.selected1 = false;
global.selected2 = false;
global.selected3 = false;

audio_play_sound(snd_bell_C,1,false)

}