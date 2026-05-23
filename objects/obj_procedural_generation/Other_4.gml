
var coord_key = string(current_room[0])+","+string(current_room[1])//get key of current room
random_set_seed(room_data[$ coord_key].seed);
		if room_amt = room_max{
					build_room();
			
		}
		
var layid = layer_get_id("lyr_solids"); 
var mapid = layer_tilemap_get_id(layid); 

var mapWidth = tilemap_get_width(mapid);
var mapHeight = tilemap_get_height(mapid);
var env_spawned=false;
var enemy_spawned=false;
for (var _y = 0; _y < mapHeight; _y ++) { // _y = 0 ; 0 < 11 ; 0 +=1 - in theory every loop, _y will increment by 1 until reaching mapHeight value which = 12;
    for (var _x = 0; _x < mapWidth; _x ++) { // in principle same as above but 0<19 for _x.
        var tile = tilemap_get(mapid,_x,_y);
        if (tile !=-0) { 
			var dx=[1,-1,0,0];
			var dy=[0,0,1,-1];
			for (var i = 0; i < 4; ++i) {
			    
				var nx=_x+dx[i]
				var ny=_y+dy[i]
				if (nx>=0 and nx<mapWidth and ny>=0 and ny<mapHeight){
					
				var neighbor=tilemap_get(mapid,nx,ny);
				if tile !=0{
				if neighbor==0{
					var solid_layid=layer_get_id("lyr_solids2");
					var solid_mapid = layer_tilemap_get_id(solid_layid); 
					
					tilemap_set(solid_mapid,1,_x,_y); 
					show_debug_message("wall")
				}
				}
				}
				
				
			}
        }
		if  !((current_room[0] == boss[0]) && (current_room[1] == boss[1])) {
		if tile ==0{
			if (irandom(5)==0){
			var env_type=biome_current.environment[irandom_range(0,array_length(biome_current.environment)-1)]
			for (var i = 0; i < array_length(biome_current.environment); ++i) {

				if env_spawned==false{
					instance_create_layer(_x*16,_y*16,"lyr_instances",env_type);
					env_spawned=true;
				}else{
					var nearest = instance_nearest(_x*16,_y*16,biome_current.environment[i]);
					if nearest !=noone{
							if point_distance(_x*16,_y*16,nearest.x,nearest.y)>128{
								var env = instance_create_layer(_x*16,_y*16,"lyr_instances",env_type)
								with env{
									if (irandom(3)!=0){
										instance_destroy();
									}
									if place_meeting(x,y,obj_procedural_generation.biome_current.environment){
										instance_destroy()
									}
									if place_meeting(x,y,[mapid,obj_wall,obj_warp]){
										instance_destroy()
									}
								}
							}
					}
				}
			}

			
		}
		}
    }
	}
}
if obj_procedural_generation.room_data[$ coord_key].completed = false{
	if  !((current_room[0] == boss[0]) && (current_room[1] == boss[1])) {
for (var _y = 0; _y < mapHeight; _y +=3) { // _y = 0 ; 0 < 11 ; 0 +=1 - in theory every loop, _y will increment by 1 until reaching mapHeight value which = 12;
    for (var _x = 0; _x < mapWidth; _x +=3) { // in principle same as above but 0<19 for _x.
		var tile = tilemap_get(mapid,_x,_y);
		var enemy_type=biome_current.enemies[irandom_range(0,array_length(biome_current.enemies)-1)]
		if tile ==0{
			if (irandom(5)==0){
		for (var i = 0; i < array_length(biome_current.enemies); ++i) {

				if enemy_spawned==false{
					var env = instance_create_layer(_x*16,_y*16,"lyr_instances",obj_enemy_par2);
					env.enemy_type=enemy_type;
					enemy_spawned=true;
				}else{
					var nearest = instance_nearest(_x*16,_y*16,obj_enemy_par2);
					if nearest !=noone{
						
						var enemy_count=instance_number(obj_enemy_par2)
							if point_distance(_x*16,_y*16,nearest.x,nearest.y)>128 and enemy_count<obj_procedural_generation.biome_current.exemiesmax{
								var env = instance_create_layer(_x*16,_y*16,"lyr_instances",obj_enemy_par2);
								env.enemy_type=enemy_type;
								with env{
									if (irandom(3)!=0){
										instance_destroy();
									}
									if place_meeting(x,y,obj_enemy_par2){
										instance_destroy()
									}
									if place_meeting(x,y,[mapid,obj_wall,obj_warp]){
										instance_destroy()
									}
									if x<0 or x>room_width-16{
										instance_destroy()
									}
									if y<0 or y>room_height-16{
										instance_destroy()
									}
								}
							}
					}
				}
		}
	}
}
	}
}
}
}

obj_player.x=global.targetx;
obj_player.y=global.targety
