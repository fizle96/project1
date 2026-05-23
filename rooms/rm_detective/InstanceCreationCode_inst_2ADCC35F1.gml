func = function(){
	cutscene_start();
	cutscene_add(function(){cutscene_camera_set_follow(obj_player)});
	cutscene_add(function(){move_to(obj_player,500,500,2)});
	cutscene_add(function(){cutscene_end()});
}