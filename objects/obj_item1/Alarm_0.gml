// Inherit the parent event
event_inherited();

if (!global.selected1 && !global.item1){
global.selected1 = true;
sprite_index = spr_highlight
}else if (global.selected1 && !global.item1){
global.selected1 = false;
sprite_index = spr_test_sta;
}

/*
if (global.selected1){
sprite_index = spr_test_sta;
}
if (!global.selected1){
sprite_index = spr_highlight
}