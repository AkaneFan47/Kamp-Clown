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
		
		
	case "Intro":
	audio_stop_all()
	audio_play_sound(mus_KampClown,1,true)
	scr_text("Kamp Clown... One of the most prestigious Clown Camps in America... Many clowns come here to train and learn from some of the best ringmasters in the world.")
	scr_text("Today marks your very first day as a Ringmaster. What kinds of exciting adventures will you go through? The people you'll meet? As your mind is racing for the exciting day that's about to come, you take your first step into Kamp Clown...")
	scr_text("After getting situated with the staff, you are assigned a clown to train.")
	scr_text("So... Are you the new Ringmaster I've been hearing about?","jello")
	scr_text("I think so? Are you the clown I've been assigned to?","ringJ")
	scr_text("Did you know the turnover rate is quite high for Ringmasters? They realize how draining it is to take care of so many clowns that they quit after only a month usually?","jello",5)
	scr_text("Is there a reason why? People don't just leave for no reason.","ringJ")
	scr_text("Oh yeah, It's because of me.","jello",6)
	scr_text("...Huh?","ringJ")
	scr_text("Also to answer your question from earlier: No. I'm not the clown you've been assigned. I have come here for ulterior motives!","jello", 4)
	scr_text("She raises her hands and points them at you.")
	scr_text("Nothing personal, kiddo! But a deal's a deal!","jello",2)
	
	scr_options("What are you doing?!","Intro2")
	break;
	
	case "Intro2":
	audio_stop_all()
	audio_play_sound(mus_highOctane,1,true)
	scr_text("There! Much better!","jello",4)
	scr_text("I couldn't stand seeing you in this miserable pathetic state... So I turned you into a pile of rings!","jello",4)
	scr_text("W-What?!","ringJ",4)
	scr_text("There's a conveniently placed mirror to your left. You gaze into it... only to see that what this clown told you is true. Your once human head is now a bunch of floating rings.")
	scr_text("Beautiful Work Jello! I can't believe you effortlessly destroyed them!","emma",9)
	scr_text("I know right? I didn't think I could even do something like this!","jello",2)
	scr_text("By the way, I've gathered all of them like you requested. They'll be coming shortly.","emma",9)
	scr_text("Perfect. Then my plans for world domination can truly come to fruition!","jello",5)
	scr_text("Jello! What are you doing?!","toccata",8)
	scr_text("What did you do this time Jello?!","genesis",6)
	scr_text("You still owe me twenty bucks!","abbey",6)
	scr_text("Ahh! They're all here! Ahem, ahem!","jello")
	scr_text("The ground below Jello starts moving up in a surreal and almost cartoony way. Almost as if reality was being mended at her will.")
	scr_text("To all the Clowns of Kamp Clown, I have come to make an announcement.","jello",7)
	scr_text("Due to the aggressions you all have cast upon me, I have come with an ultimatum, one last chance to save the world. In six months, I plan on turning the entire world and everyone in it into Gelatin (or Aspic whichever tickles your fancy more)!","jello",2)
	scr_text("Wait but what's the downside? I want to turn into gelatin...","abbey",4)
	scr_text("Sorry what?","jello",6)
	scr_text("Uh... I didn't think anyone would want to actually turn into gelatin...","jello",6)
	scr_text("Okayeth! Everyone turns into EVIL gelatin (or Aspic whichever you fancy more). ","jello",6)
	scr_text("Evil Gelatin, that is evil, and are also my minions...! Is that better?","jello",7)
	scr_text("Anyways, if no one can defeat me in a clown competition in those six months then you can say goodbye to your planet!","jello")
	scr_text("I'm quite confident I'll win so I'm giving you all lots of prep time.","jello")
	scr_text("And as a warning for what's to come! I turned your precious new Ringmaster into a pile of rings! Haha!","jello")
	scr_text("Jello... You're terrible...","ringJ")
	scr_text("Yeah I know! That's the point, I'm the villain... I'm supposed to be like evil, you know?","jello",6)
	scr_text("Can you at least bring them back to normal?","toccata",10)
	scr_text("Hmm... Only if the clown they trained defeats me in said competition. Something which is never going to happen in the first place! Mwahaha!","jello",2)
	scr_text("That is all measly little peanut munchers! I'll uh... leave now!","jello",4)
	scr_text("The ground below her moves back down to its original state.")
	scr_text("Beautiful speech Jello! No one could have done it better than you!","emma",1)
	scr_text("Thank you Emma, now if you'll excuse us... where's the exit?","jello")
	scr_text("Oh it's right over there, keep walking and take a right and you'll be at the parking lot.","abbey")
	scr_text("Ok cool thanks...","jello")
	scr_text("Until next time, future evil gelatin (or aspic whichever you fancy more) minions! Mwahahaha!","jello",7)
	scr_text("She runs away.")
	scr_text("You stare at where Jello was standing... Having to live as a pile of rings for six months... or worse, for the rest of your life... You contemplate what to do now...")
	scr_text("Well, there's no other option but to continue. I will train the best clown the world has ever seen and defeat Jello!", "ring")
	break;


	case "RingEvent":
	
	audio_play_sound(mus_chillTime,3,true)
	
	scr_text("So uhm... Ringmaster...","abbey",1,3,"genesis",0,2)
	scr_text("Yes Abbey?","ringA",1,3,"genesis",0,2)
	scr_text("So now that you're a bunch of rings... how are you supposed to... you know...","abbey",6,3,"genesis",0,2)
	scr_text("How do you eat?! How do you see or hear?! Are you really a pile of rings?","genesis",1,2,"abbey",1,3)
	scr_text("Genesis!","abbey",4,3,"genesis",1,2)
	scr_text("That's what you wanted to ask Abbey wasn't it?","genesis",44,2,"abbey",4,3)
	scr_text("No! I wanted to ask how they can even walk?!","abbey",2,3,"genesis",44,2)
	scr_text("If they're rings then why do they have such a human-like body... It's just curiosity.","abbey",1,3,"genesis",44,2)
	scr_text("Honestly... I'm not so sure myself... I have hands and legs, I can walk, I can talk, I can eat.","ringA",1,3,"genesis",0,2)
	scr_text("How can you eat though? You don't have a mouth!","genesis",9,2,"abbey",1,3)
	scr_text("I don't know!","ringA",1,3,"genesis",9,2)
	scr_text("How can you even see us? Perhaps we have to perform some experiments.","abbey",0,3,"genesis",1,2)
	scr_text("You are NOT experimenting on me! I don't consent!","ringA",0,3,"genesis",1,2)
	scr_text("Oh c'mon, if you let us experiment on you maybe we'll find a way to turn you back!","genesis",31,2,"abbey",1,3)
	scr_text("No!!","ringA",1,3,"genesis",31,2)
	scr_text("*Creak*")
	
	scr_text("Uhm... Abbey? C-Can I speak with you?","pink",1)
	scr_text("(Oh thank you Pink for distracting them...)","ringP",1)
	scr_text("I don't know... Can you?","genesis",11,3,"pink",1,2)
	scr_text("I-I'm sorry...","pink",0,2,"genesis",11,3)
	scr_text("What is it Pink?","abbey",1,3,"pink",0,2)
	scr_text("I need help moving some stuff out of the closet in the Clown Alley.","pink",3,2,"abbey",1,3)
	scr_text("I'll come and help then! I'll experiment on you later Ringmaster!","abbey",5,3,"pink",1,2)
	scr_text("Experiment?","pink",4)
	scr_text("No one wants you to help us Pink. All we were going to do is see where the Ringmaster's eyes and mouth are.","genesis",4)
	scr_text("I-I was curious as well... If they don't mind then...","pink",2)
	scr_text("NOOO!!!","ringP",2)
	scr_text("(I ended up having them poke at my body. I still don't understand how it works... I really am just a pile of rings floating here.)")
	break;
	
	
	case "Poop":
	
	scr_text("It seems that you have made it to my lair... Now, if you've made it this far that means you must be challenging me to a duel correct?","jello",1);
	scr_text("That is correct, Jello. Me and my trainee have been working hard these past couple of months. We will defeat you!","ringJ")
	
	break;
	
	case "extraT":
	
	audio_play_sound(mus_sillyRhythm,3,true)
	scr_text("Ringmaster, I'm still raring to go! Let's keep training 'till our legs break out!","toccata",3)
	scr_options("Let's run two more miles!","extraTY")
	scr_options("Rest is important as well.","extraTN")
	break;
	
	case "extraTY":
	scr_text("If you insist, then let's go out on a run.","ringT",32)

	global.stm+=10;
	global.str+=8;
	global.agi+=5;
	break;
	
	case "extraTN":
	scr_text("Rest is important and it's getting late. Let's have dinner with the other clowns.","ringT",13)
	global.energy+=20;
	
	if(global.energy>100){
	global.energy = 100
	}

	break;
	
	case "extraG":
	audio_play_sound(mus_sillyRhythm,3,true)
	scr_text("I got some ideas for another comedy routine! Can I stay a little longer to work on it?","genesis")
	scr_options("Keep at it!","extraGY")
	scr_options("Let's go take a break.","extraGN")
	break;
	
	case "extraGY":
	scr_text("Of course, just don't overwork yourself.","ringG")
	scr_text("I wasn't going to...","genesis",5)
	global.wit+=15;
	global.stm+=10;
	break;
	
	case "extraGN":
	scr_text("You've been working hard today, let's take a break.","ringG")
	scr_text("...Fine.","genesis",42)
	global.energy+=20;
	
	if(global.energy>100){
	global.energy = 100
	}

	break;
}


}