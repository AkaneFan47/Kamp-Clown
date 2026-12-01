/// @param text_id
function scr_gameText(_text_id){

switch(_text_id){

	case"test1":
		scr_text("I'm gonna kill myself...", "pink");
			scr_textShake(10,14)
			scr_text("Your Jordans... are fake as fuck.", "genesis",1,1);
			scr_textFloat(20,32);scr_textColor(20,32,c_red,c_red,c_orange,c_orange);
		scr_text("i like porn! especially gay porn! #fujoshi4life", "sarmy",19);
		scr_text("Hi, Im jello! I speak for da trees!", "jello",1);
		scr_textFloat(2,6);
		scr_text("Hi, Im Emma...!", "emma");
		scr_text("By the way, you're ugly.", "emma",4);
			scr_textFloat(12,23);
			scr_textColor(12,23,c_red,c_red,c_maroon,c_maroon);
			scr_text("But I'm a creeeeep... Im a weeeirdooooo.....", "radio");
		scr_text("Do you. like. fortnite?", "toccata", 12,4);
		
			scr_options("Yeah","npc1 - yes")
			scr_options("No","npc1 - no")
		break;
		
		case "npc1 - yes":
			scr_text("Fortnite Yay! Yay! Yay? Yay ayay", "toccata",1,1);
			scr_text("I love...fortnite!", "toccata", 4,5);
			scr_textFloat(2,6);
			scr_textColor(2,6,c_red,c_red,c_white,c_white);scr_textColor(9,17,c_blue,c_blue,c_white,c_white)
			scr_text("I love fortnite again!", "toccata", 5,3);
			scr_text("Fortnite2wdasfahg Fortnite2 Fortnite2 Faslkdhadgsajkdahigutfvyhbj guftyghortnite2 Fortnite2Fortnite2Fortnite2 ortnite2Fortnite2Fortnite2 Fortnite2 Fortnite2Fortnite2 Fortnite2", "toccata")
			scr_textFloat(7,14); scr_textShake(20,29);scr_textColor(2,20,c_red,c_red,c_white,c_white);
			//global.eventTime = false;
			break;
		
		case "npc1 - no":
			scr_text("Fortnite2wdasfahg Fortnite2 Fortnite2 Fortnite2 Fortnite2 ?>??");
			scr_text("Fortnite2wdasfahg Fortnite2 Fortnite2 Fortnite2 Fortnite2 ?>??");
			scr_text("Fortnite2wdasfahg Fortnite2 Fortnite2 Fortnite2 Fortnite2 ?>??");
		
			break;		
			
		
	case"test2":
		scr_text("Fortnite 2. lol!! thats... good");
		scr_text("Fortnite is a pretty good gamelol", "jello");
		scr_text("Fortnite is a pretty goo.d gamelol", "copper");
		scr_text("Fortnite is a pretty good gamel.ol", "plum");
		scr_text("Fortnite is a pre.tty good gamelol", "emma");
		scr_text("Fortnite is a pretty goo.d gamelol", "radio");
		scr_text("Fortnite is a pretty goo.d gamelol", "genesis");
		scr_text("Fortnite is a pretty. good gamelol", "pink");
		scr_text("Fortnite is a pretty good gamelol", "abbey");
		scr_text("Fortnite 2wdasfahg Fo Fortnite2 ?>??2 Fortnite2 Fortnite2", "ring");
	
		break;
		
	case "testing1":
	draw_sprite(spr_backgrounds,sprite_index,0,0)
	drawSprite = true;
	
	scr_text("Event 1");
	drawSprite = false;
	
	break;
	
	case "shop1":
	draw_sprite(spr_backgrounds,sprite_index,0,0)
	scr_text("Sup", "sarmy",2)
	scr_text("buy my stuff","sarmy",1)
	scr_text("Woah there's two of us!","sarmy",11,2, "sarmy2",11,3)
	break;
	
	case "testing2":
	draw_sprite(spr_backgrounds,sprite_index,0,0)
	//scr_showSprite(2,"radio",2,4)
	scr_text("Holy shit this actually works", "toccata", 12, 2,"emma",0,3);
	//scr_showSprite(2,"radio",5,4)
	scr_text("Event 2");
	
	scr_text("test2", "toccata", 4,3)
	//scr_showSprite(2,"radio",5,4)
	
	
	
	break;
	
	case "testing3":
	
	draw_sprite(spr_backgrounds,sprite_index,0,0)
	
	scr_text("Event 3");
	break;
	
	case "toccata1":
	scr_text("Today marks the start of my training with Toccata.","ring")
	scr_text("Howdy! My name is Toccata Concertata! I’m the leader of the Gentle Giants!... or... well, Was the leader. ","toccata")
	scr_text("Since you're here, you're sort of the new de facto leader of our group huh? I’ll be listening to your orders to make sure we have a safe and comfortable time!","toccata")
	scr_text("It’s a pleasure to meetcha!","toccata")
	scr_text("She extends her hand.")
	
	scr_options("Shake her hand","toccata1 - shake")
	scr_options("Bow instead","toccata1 - bow")
	
	break;
	
	case "musicTest":
	
	audio_play_sound(mus_question1,1,true)
	audio_play_sound(mus_question2,2,true,0)
	audio_play_sound(mus_question3,3,true,0)
	audio_play_sound(mus_question4,4,true,0)
	audio_play_sound(mus_question5,5,true,0)
	
	scr_text("Testing")
	scr_options("Test","musicTest2")

	
	break;
	
	case "musicTest2":
		audio_stop_all()
	audio_play_sound(mus_question6,1,true)
		scr_text("Testin2g")

	
	scr_options("Test","musicTest3")
	break;
	
	case "musicTest3":
	audio_play_sound(mus_question7,1,true)
		audio_sound_gain(mus_question6, 0)
	scr_text("Testing4")
	
	break;
	
	case "stat":
	
	scr_text("Increased stat.");
	break;
	
	case "toccata1 - shake":
		scr_text("You reach out to shake her hand.")
		scr_text("*BZZT!!*")
		scr_textShake(0,8); scr_textColor(0,8,c_yellow,c_yellow,c_orange,c_orange); scr_textFloat(0,8);
		scr_text("Fahahaha! You fell for the oldest trick in the book!","toccata")
		scr_text("Joy Buzzer!","toccata")
		global.stm += 10
		scr_text("Gained 10 Stamina.")
		
		
		break;
		case "toccata1 - bow":
		scr_text("You bow instead.")
		scr_text("It's a pleasure to meet you too.","ringT")
		scr_text(".....","toccata")
		scr_text("Looks like you got me.... Here I was thinking I could get you… Curses!","toccata")
		scr_text("Then again, you are the Ringmaster. I shouldn't have overlooked that… But I’ll get you next time!","toccata")
		scr_text("She reveals that she was wearing a Joy Buzzer.")
		
		
		
		scr_text("Fun fact about Joy Buzzers, they don't actually administer an electrical shock! It’s just a spring vibrating really fast. Pretty neat stuff huh?","toccata")
		scr_text("Maybe I should get one with real electricity...","toccata")
		scr_text("P-Please don't.","ringT")
		scr_text("Yeah you're right. It could be catastrophic if used when wet. Water is thrown everywhere around here.","toccata")
		scr_text("You better get used to the water works! One wrong flower and you're drenched.","toccata")
		scr_text("Oh, that reminds me. Since you’re my Ringmaster, I should show off my sideshow.","toccata")
		scr_text("I call it, Karn Evil. Originally our clown troupe was named the Karn Evil 9, but it got confusing having to yell it out every so often…","toccata",4)
		//show sprite of karnevil
		scr_text("Puu Puu!")
		scr_text("There’s also not nine of you....","ringT")
		scr_text("Y-Yeah… I was hoping we could get nine…. But it’s just us six. With you, it's seven! (I’m glad Abbey was not here for that one…)","toccata")
		scr_text("With Karn Evil I can create portals to a pocket world, a vacuum between time and space. I store a lot of stuff in there. Works wonders with my gags.","toccata")
		scr_text("I’ve gotten pretty dextrous with it too, I can use it to launch myself,,,, not very far.","toccata")
		scr_text("But that’s besides the point.","toccata")
		scr_text("I hope we can get along!","toccata")
		scr_text("Likewise","ringT")
		scr_text("By the way, you're not from here right?","toccata")
		scr_text("That is correct.","ringT")
		scr_text("I'm hungry, you want to grab a bite to eat? My treat! I’ll show you around the place, c'mon!","toccata")
		
		scr_text("Toccata grabbed me by the arm and toured the areas around the Camp.")
		
		global.wit += 10
		scr_text("Gained 10 Wit.")
		break;
		

}

}