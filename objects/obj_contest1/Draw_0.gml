// Inherit the parent event
event_inherited();

if (drawTally){
draw_sprite(spr_tallyer,-1,0,0)

}

if (won){

if (rndNum2 < global.agi){
sprite_index = spr_winner
} else {
sprite_index= spr_loser
}
}