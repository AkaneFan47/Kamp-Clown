// Inherit the parent event
event_inherited();
startAngle = image_angle;
swngRange = 23
swngSpd = 5;
timer = 0;
drawTally = false;
instance_deactivate_object(obj_energyInitialize)
instance_deactivate_object(obj_turn)
audio_stop_all()
audio_play_sound(mus_jello,1,true)