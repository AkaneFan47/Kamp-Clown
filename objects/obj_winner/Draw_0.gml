
if (drawTally){
draw_sprite(spr_tallyer,-1,0,0)

}

if (won){

if (rndNum2 < global.agi){
draw_sprite(spr_winner,1,x,y)
} else {
draw_sprite(spr_loser,1,x,y)
}
}