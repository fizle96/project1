display_set_gui_size(320,180);
current_level=1;
if room=rm_roomgen_grass1{
	instance_create_layer(0,0,"lyr_instances",obj_procedural_generation);
}
pathfinding=false;
pathfinder=noone;
path_spd=0;
origin_x=0;
origin_y=0;
target_x=0;
target_y=0;
grid=mp_grid_create(0,0,40,40,16,16);
mp_grid_add_instances(grid,obj_wall,false);
run_once=false;
path=path_add();
/*
if pathfinding{
	if mp_grid_path(grid,path,origin_x,origin_y,target_x,target_y,true){
		path_start(path,obj_game_manager.path_spd,path_action_stop,true);
	}
}