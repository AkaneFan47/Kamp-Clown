audio_stop_sound(snd_loading)
audio_sound_gain(mus_undisturbed, 0)
audio_play_sound(snd_loading,1,false)

instance_deactivate_object(obj_btn_agi);
instance_deactivate_object(obj_clown)
instance_deactivate_object(obj_btn_sta);
instance_deactivate_object(obj_exit_btnn)
instance_deactivate_object(obj_btn_str);
instance_deactivate_object(obj_btn_wit);
instance_deactivate_object(obj_rest_btn);
instance_deactivate_object(obj_exit_btn);
instance_deactivate_object(obj_contests);

//  instance_deactivate_all(true);
call_later(.5, time_source_units_seconds, function(){ 
	audio_stop_sound(snd_loading)
	
	if global.turn >= 24{
	room_goto(Finale);
	}else{
	room_goto(specificEventRoom);
	}
	
	instance_destroy() 
	
	//   instance_activate_all(true);
	});
