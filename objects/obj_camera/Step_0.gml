


if obj_cutscene_manager.cutscene_active=false{
cam_x = ((mouse_x+obj_player.x)/2)-cam_width/2;
cam_y = ((mouse_y+obj_player.y)/2)-cam_height/2;
}
else{
	if padding==true{
		if run_once2=false{
			run_once2=true;
			
			following=false;
			start_x=camera_get_view_x(camera);
			start_y=camera_get_view_y(camera);
			
		}
		padding_timer++;
		
		cam_x=lerp(start_x,new_x,smoothstep(0,padding_duration,padding_timer))
		cam_y=lerp(start_y,new_y,smoothstep(0,padding_duration,padding_timer))

		if padding_timer==padding_duration{
			run_once2=false
			padding=false;
			cutscene_proceed();
			padding_timer=0;
		}
	}
	if zooming=true{
		if run_once=false{
			run_once=true;
			start_width=camera_get_view_width(camera);
			start_height=camera_get_view_height(camera);
		}
		zoom_timer++;
		current_width=lerp(start_width,new_width,smoothstep(0,zoom_duration,zoom_timer));
		current_height=lerp(start_height,new_height,smoothstep(0,zoom_duration,zoom_timer));
		if zoom_timer==zoom_duration{
			run_once=false;
			zooming=false;
			cutscene_proceed();
			zoom_timer=0;
		}
	}
	if setting_pos = true{
		cam_x=pos_x;
		cam_y=pos_y;
		if pos_x-1<cam_x and pos_x+1>cam_x{
			cam_x=pos_x;
			cam_y=pos_y;
			cutscene_proceed();
			setting_pos=false;
		}
	}
	if following=true{
		cam_x=follow.x-current_width/2;
		cam_y=follow.y-current_height/2;	
	}
}

if shaking=true{
	var _start_x = camera_get_view_x(camera);
	var _start_y = camera_get_view_y(camera);
	shake_time--;
	if shake_time%2=0{
	camera_set_view_pos(camera,irandom_range(_start_x-strength,_start_x+strength),irandom_range(_start_y-strength,_start_y+strength));
	}
}
if shake_time<=0{
	shaking=false;
}

int_x=lerp(camera_get_view_x(camera),cam_x,0.4);
int_y=lerp(camera_get_view_y(camera),cam_y,0.4);

with obj_player{
	if place_meeting(x,y,obj_room){
		obj_camera.current_room=instance_place(x,y,obj_room)
	}
	else{
		obj_camera.current_room=noone
	}
}


			if current_room!=noone{ 
xto = clamp(int_x,current_room.x,current_room.bbox_right-camera_get_view_width(camera));
yto = clamp(int_y,current_room.y,current_room.bbox_bottom-camera_get_view_height(camera));
			}
			else{
xto = clamp(int_x,0,room_width-camera_get_view_width(camera));
yto = clamp(int_y,0,room_height-camera_get_view_height(camera));
			}
		
var _x = clamp(int_x,0,room_width-camera_get_view_width(camera));
var _y = clamp(int_y,0,room_height-camera_get_view_height(camera));

camera_set_view_pos(camera,xto,yto);
camera_set_view_size(camera,current_width,current_height)

with(all){

depth=-y;	
}
