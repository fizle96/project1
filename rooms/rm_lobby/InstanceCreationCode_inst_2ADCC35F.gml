func = function(){
	cutscene_start();
	
	cutscene_add(function(){cutscene_instance_set_variable(obj_player,"xscale",1)});
	cutscene_add(function(){cutscene_camera_set_follow(obj_player)});
	cutscene_add(function(){set_sprite(obj_player,spr_player_ground)});
	cutscene_add(function(){set_pos(obj_player.xstart+16,obj_player.ystart+16,obj_player)});
	cutscene_add(function(){cutscene_camera_zoom(0.5,120)});
	cutscene_add(function(){screen_shake(5,20)});
	cutscene_add(function(){start_dialog(["...??!"],spr_dialog_none)});
	cutscene_add(function(){cutscene_camera_zoom(0.7,60)});
	cutscene_add(function(){cutscene_camera_set_follow(obj_friend)});
	cutscene_add(function(){move_to(obj_friend,obj_player.x+32,obj_player.y,2)});
	cutscene_add(function(){cutscene_camera_zoom(1,60)});
	cutscene_add(function(){cutscene_wait(120)});
	cutscene_add(function(){start_dialog(["Oh my! Another one!","Great! You're gonna help me find the others!"],spr_dialog_none)});
	cutscene_add(function(){cutscene_instance_shake(1,20,obj_player)})
	cutscene_add(function(){cutscene_wait(120)});
	cutscene_add(function(){cutscene_instance_shake(1,10,obj_player)})
	cutscene_add(function(){set_sprite(obj_player,spr_player)});
	cutscene_add(function(){cutscene_wait(240)});
	cutscene_add(function(){start_dialog(["Damn, where are my manners?", "I'm R7B5-0001, and you?","...","That's weird, for sure... Imma call you dude for now then."],spr_dialog_none)});
	cutscene_add(function(){cutscene_wait(240)});
	cutscene_add(function(){start_dialog(["Uhh... this is kinda awkward...","Well, since you don't seem to know what's going on, lemme break it down to you."],spr_dialog_none)});
	cutscene_add(function(){start_dialog(["That same portal you came from. A guy opened it.","I don't really know what really happened, because the first thing he did was knock me and the other robots down.","What I know is, when I woke up, everything here had been turned into debris and every hero was in the wrong universe!","Every hero has its own universe, and it is my job to watch them and make sure everything's okay."],spr_dialog_none)});
	cutscene_add(function(){start_dialog(["That wasnt actually long ago... After all that, all sorts of different beasts appeared in between us and the heroes, and i'm too weak to go there and help them... ","You seem strong though! You're gonna help me, right?"],spr_dialog_none)});
	cutscene_add(function(){cutscene_wait(240)});
	cutscene_add(function(){start_dialog(["(Shoot, this guy doesnt talk...)Imma... take that as a yes...","Here, follow me!"],spr_dialog_none)});
	cutscene_add(function(){pathfind(obj_friend,2,500,500,false)});
	cutscene_add(function(){cutscene_wait(20)});
	cutscene_add(function(){set_sprite(obj_player,spr_player_walk)});
	cutscene_add(function(){pathfind(obj_player,2,468,500,true)});
	cutscene_add(function(){set_sprite(obj_player,spr_player)});
	cutscene_add(function(){cutscene_instance_set_variable(obj_player,"xscale",1)});
	cutscene_add(function(){cutscene_wait(20)});
	cutscene_add(function(){cutscene_camera_zoom(1.2,240)});
	cutscene_add(function(){start_dialog(["This is the lobby! It is the place I use to watch the heroes' universes!","Imma go ahead and open up a portal so you can try and bring one of them here."],spr_dialog_none)});
	cutscene_add(function(){cutscene_camera_zoom(0.5,240)});
	cutscene_add(function(){pathfind(obj_friend,2,416,192,true)});
	cutscene_add(function(){cutscene_wait(420)});
	cutscene_add(function(){start_dialog(["Done! You can go ahead and enter it! Good Luck!","...","......",".........","Sorry... I... don't really know if you WANT to do this or not... since, i dont know why but...","You don't really talk you know?","Lets make a deal then.","You help me with this, and I help yo understand what the hell are you doing here.","Is that okay?","Oh yeah, you don't talk...","Well, if you agree, just go to the portal I just opened and good luck!","If you don't, we can just keep waiting here 'till the end of times, I guess..."],spr_dialog_none)});
	cutscene_add(function(){cutscene_camera_zoom(1,60)});
	cutscene_add(function(){cutscene_camera_padding(obj_player.x,obj_player.y,420)});
	cutscene_add(function(){cutscene_end()});
	//cutscene_add(function(){});
}