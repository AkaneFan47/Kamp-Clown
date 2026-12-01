global.energy = 100
//window_set_fullscreen(true)
global.failRate = 0;
 global.dialogueTime = false;
 global.str = 100;
 global.stm = 100;
 global.agi = 100;
 global.wit = 100;
 
 global.item1 = false;
 global.item2 = false;
 global.item3 = false;
 global.selected1 = false;
 global.selected2 = false;
 global.selected3 = false;
 
 global.itemId1 = 0;
 global.itemId2 = 0;
 global.itemId3 = 0;
 global.items[0] = 0;
 global.inv = ds_list_create();
 
 ds_list_add(global.inv, new Sword())
 ds_list_add(global.inv, new Pie())
 ds_list_add(global.inv, new Sword())
 ds_list_add(global.inv, new Pie())
 ds_list_add(global.inv, new Sword())
 ds_list_add(global.inv, new Sword())
 ds_list_add(global.inv, new Pie())
 ds_list_add(global.inv, new Sword())
 ds_list_add(global.inv, new Sword())
 ds_list_add(global.inv, new Pie())
  ds_list_add(global.inv, new Pie())
  
  global.itemList = ds_list_create();
  ds_list_add(global.itemList, new Sword());
  ds_list_add(global.itemList, new Pie());
  //Create a DS List titled ItemList that contains all possible items in the list. 
  //Item Id is the index in the list
  global.itemCount = ds_list_size(global.itemList)
  
 global.money = 100;
 
 global.events[0] = "";
 global.turnEvent = "";
 depth = -1000;
 
 
 // Toccata
 if (global.clown == 0){
  global.str += 12;
 global.stm -= 8;
 global.agi += 11;
 global.wit += 12;
  global.hover = snd_bell_C
 global.sprite = spr_toccata_sprites
  global.honk = snd_toccataHonk
 global.events[0] = "shop1"
 
 global.hover1 = 1.33483955699
 global.hover2 = 1.68179260745
 global.hover3 = 1.99999961777
 global.hover4 = 2.51984171274
 array_push(global.events, "testing3", "test1", "testing2")
 }
 
 // Genesis
  if (global.clown == 1){
  global.str += 26;
 global.stm -= 14;
 global.agi -= 4;
 global.wit += 22;
 global.events[0] = "shop1"
 global.hover = snd_banjo_C
 global.sprite = spr_genesisSprites
   global.honk = snd_genesisHonk
   
 global.hover1 = 1.49830722
 global.hover2 = 1.2599211
 global.hover3 = 1.18920725
 global.hover4 = 0.943874365
 array_push(global.events, "testing3", "test1", "testing2")
 }
 
 
 audio_stop_all()
// audio_play_sound(mus_undisturbed,1,true);
 
 
 
 
  // Abbey
  if (global.clown == 2){
  global.str += 6;
 global.stm += 4;
 global.agi -= 4;
 global.wit += 32;
 global.events[0] = "shop1"
 global.hover = snd_nesC
 global.sprite = spr_abbey_Sprites
   global.honk = snd_abbeyHonk
   
 global.hover1 = 1.68179293
 global.hover2 = 1.88774873
 global.hover3 = 2.51984181
 global.hover4 = 2.24492409
 array_push(global.events, "testing3", "test1", "testing2")
 }
 
 
 if (global.support ==0){
  array_push(global.events, "testing1")
 
 
}


if !audio_is_playing(mus_undisturbed){
audio_play_sound(mus_undisturbed,2,true)
} else{
audio_sound_gain(mus_undisturbed, 1,1)
}




 room_goto(Test)