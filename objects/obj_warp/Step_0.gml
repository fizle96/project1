var coord_key = string(obj_procedural_generation.current_room[0])+","+string(obj_procedural_generation.current_room[1])//get key of current room
if obj_procedural_generation.room_data[$ coord_key].completed{
		if array_contains(obj_player.wall,obj_warp){
			var index = array_get_index(obj_player.wall,obj_warp);
			array_delete(obj_player.wall,index,1);
		}
}
else{
	if !array_contains(obj_player.wall,obj_warp){
		array_push(obj_player.wall,obj_warp);
	}
}
								
	var enemy_count=instance_number(obj_enemy_par2);
		if enemy_count=0{
			obj_procedural_generation.room_data[$ coord_key].completed=true;
		}

if place_meeting(x,y,obj_player){
	if obj_procedural_generation.room_data[$ coord_key].completed{
		var xx=obj_procedural_generation.current_room[0]+dx;
		var yy=obj_procedural_generation.current_room[1]+dy;
		var key=string(xx) + "," + string(yy);
	
		var target_room=obj_procedural_generation.room_data[$ key];
		obj_procedural_generation.current_room=target_room.coords;
	
	
	
		room_goto(target_room.room_asset);
		if dx!=0{
			if dx=1{
				global.targetx=32;
				global.targety=room_height/2;
			}
			if dx=-1{
				global.targetx=room_width-32;
				global.targety=room_height/2;
			}
		}
		else{
			if dy=1{
				global.targetx=room_width/2;
				global.targety=32;
			}
			if dy=-1{
				global.targetx=room_width/2;
				global.targety=room_height-32;
			}
		}
	}
}
