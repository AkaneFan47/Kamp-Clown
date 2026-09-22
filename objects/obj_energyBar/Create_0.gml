global.energy = 100
//window_set_fullscreen(true)
global.failRate = 0;
 global.dialogueTime = false;
 global.str = 100;
 global.stm = 100;
 global.agi = 100;
 global.wit = 100;
 global.ring1 = false;
 global.events[0] = "";
 depth = -1000;
 
 if (global.clown == 0){
  global.str += 22;
 global.stm -= 8;
 global.agi += 21;
 global.wit += 12;
 global.events[0] = "shop1"
 array_push(global.events, "testing3", "test1", "testing2")
 }
 
 if (global.support ==0){
  array_push(global.events, "testing1")
 
 }

 room_goto(Test)