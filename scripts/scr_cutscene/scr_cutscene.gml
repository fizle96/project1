function cutscene_start(){
	obj_cutscene_manager.cutscene_active=true;
	obj_player.state="CUTSCENE";
}
function cutscene_add(_function){
	array_push(obj_cutscene_manager.queue,_function)
	
}
function cutscene_end(){
	obj_cutscene_manager.cutscene_active=false;
	obj_player.state="NORMAL";
	instance_destroy(obj_actor_par);
	obj_cutscene_manager.actors={};
	obj_cutscene_manager.queue=[];
}
function cutscene_placeholder(){
	
}
function cutscene_debug(){
	show_debug_message("debug")
}
function cutscene_proceed(){

		array_delete(obj_cutscene_manager.queue,0,1);

}
function set_speed(_hsp,_vsp,_obj){
	_obj.hsp=_hsp;
	_obj.vsp=_vsp;
	cutscene_proceed();
}
function set_pos(_x,_y,_obj){
	_obj.x=_x;
	_obj.y=_y;
	cutscene_proceed();
}
function set_sprite(_obj,_spr){
	_obj.sprite_index=_spr;
	if obj_cutscene_manager.cutscene_active{
		cutscene_proceed();
	} 
}
function cutscene_wait(_time){
	
	if obj_cutscene_manager.waiting = false{
	obj_cutscene_manager.alarm[0]=_time
	obj_cutscene_manager.waiting = true;
	}
}


function create_actor(_sprite,_identifier) constructor
{
	sprite=_sprite;
	identifier=_identifier;
};

function cutscene_create_actor(_sprite,_layerid,_x,_y,_id){
	var actor = instance_create_layer(_x,_y,_layerid,obj_actor_par);
	actor.sprite_index=_sprite;
	obj_cutscene_manager.actors[$ _id]=new create_actor(_sprite,actor);
	cutscene_proceed();
	return actor;
	
	
}
function move_to(_obj,_x,_y,_spd){
	if _obj.x>_x-2 and _obj.x<_x+2{

	if obj_cutscene_manager.cutscene_active{
			_obj.hsp = 0;
			_obj.vsp =0;
			cutscene_proceed();
		}
	}
	else{
	_obj.hsp = lengthdir_x(_spd,point_direction(_obj.x,_obj.y,_x,_y));
	_obj.vsp = lengthdir_y(_spd,point_direction(_obj.x,_obj.y,_x,_y));
	}
}

function pathfind(_obj,_spd,_x,_y,_finish){
	
	var path=path_add();
	
	

	
	if _finish=false{
	with _obj{
		if mp_grid_path(obj_game_manager.grid,path,_obj.x,_obj.y,_x,_y,true){
			path_start(path,_spd,path_action_stop,true);
		}
	}
	if obj_cutscene_manager.cutscene_active{		
		cutscene_proceed();
	} 
	}
	else{
		obj_game_manager.pathfinder=_obj;
		with _obj{

			if path_position=1{
				obj_game_manager.run_once=false;
				if obj_cutscene_manager.cutscene_active{
					cutscene_proceed();	
				}
			}

			if obj_game_manager.run_once=false{
				if mp_grid_path(obj_game_manager.grid,path,_obj.x,_obj.y,_x,_y,true){
				path_start(path,_spd,path_action_stop,true);
				obj_game_manager.run_once=true
				}
			}
		}
	}
	
}


//camera functions
function cutscene_camera_padding(_xto,_yto,_duration){
	obj_camera.padding=true;
	obj_camera.padding_duration=_duration;
	obj_camera.new_x=_xto-obj_camera.current_width/2;
	obj_camera.new_y=_yto-obj_camera.current_height/2;
	
}

function cutscene_camera_zoom(_amount,_duration){
	obj_camera.zooming=true;
	obj_camera.zoom_duration=_duration;
	obj_camera.new_height=obj_camera.cam_height*_amount;
	obj_camera.new_width=obj_camera.cam_width*_amount;
}

function cutscene_camera_set_pos(_xpos,_ypos){
	obj_camera.setting_pos=true;
	obj_camera.pos_x=_xpos;
	obj_camera.pos_y=_ypos;
	obj_camera.following=false;
}

function cutscene_camera_set_follow(_obj){
	obj_camera.following=true;
	obj_camera.follow=_obj;
	obj_camera.setting_pos=false;
	cutscene_proceed();
	
}

function cutscene_camera_unset_follow(){
	obj_camera.following=false;
	obj_camera.follow=noone;
	cutscene_proceed();
}




function cutscene_instance_set_variable(_obj,_name,_value){
variable_instance_set(_obj,_name,_value);
cutscene_proceed();
}

function cutscene_instance_shake(_strength,_duration,_target){
	obj_cutscene_manager.shaking=true;
	obj_cutscene_manager.shake_time=_duration;
	obj_cutscene_manager.strength=_strength;
	obj_cutscene_manager.shake_target=_target;
	obj_cutscene_manager.origin_x=_target.x;
	obj_cutscene_manager.origin_y=_target.y;
	if obj_cutscene_manager.cutscene_active{
		cutscene_proceed();
	} 
}
