// Inherit the parent event
event_inherited();
audio_stop_sound(snd_start1)
audio_stop_sound(snd_start2)
audio_stop_sound(snd_start3)
audio_stop_sound(snd_start4)
audio_stop_sound(snd_start5)
audio_stop_sound(snd_start6)
audio_stop_sound(snd_start7)
audio_stop_sound(snd_start8)
audio_stop_sound(snd_start9)
rndNum = irandom(8)

if rndNum == 1{
audio_play_sound(snd_start1,2,false,1,0,random_range(.9,1.2));
}
if rndNum == 2{
audio_play_sound(snd_start2,2,false,1,0,random_range(.9,1.2));
}
if rndNum == 3{
audio_play_sound(snd_start3,2,false,1,0,random_range(.9,1.2));
}
if rndNum == 4{
audio_play_sound(snd_start4,2,false,1,0,random_range(.9,1.2));
}
if rndNum == 5{
audio_play_sound(snd_start5,2,false,1,0,random_range(.9,1.2));
}
if rndNum == 6{
audio_play_sound(snd_start6,2,false,1,0,random_range(.9,1.2));
}if rndNum == 7{
audio_play_sound(snd_start7,2,false,1,0,random_range(.9,1.2));
}
if rndNum == 8{
audio_play_sound(snd_start8,2,false,1,0,random_range(.9,1.2));
}
if rndNum == 0{
audio_play_sound(snd_start9,2,false,1,0,random_range(.9,1.2));
}

image_yscale = 2.05
image_xscale = 2.05