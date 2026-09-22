global.energy = 100
//window_set_fullscreen(true)
global.failRate = 0;
 global.dialogueTime = false;
 global.str = 100;
 global.stm = 100;
 global.agi = 100;
 global.wit = 100;

 global.events[0] = "";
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
 array_push(global.events, "testing3", "test1", "testing2")
 }
 
 
 audio_stop_all()
// audio_play_sound(mus_undisturbed,1,true);
 
 if (global.support ==0){
  array_push(global.events, "testing1")
 
 }

 room_goto(Test)