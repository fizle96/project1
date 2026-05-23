//chase(or approach) modules
function chase_mindless(spd){
	hsp=lengthdir_x(spd,point_direction(x,y,obj_player.x,obj_player.y))
	vsp=lengthdir_y(spd,point_direction(x,y,obj_player.x,obj_player.y))
	
}
function run_after(delay,func){
	if array_length(obj_enemy_manager.delay)=0{
		array_push(obj_enemy_manager.delay,[id,delay,func]);
	}
	else{
		
			
				if !array_contains(obj_enemy_manager.delay,[id,delay,func]){
					
						array_push(obj_enemy_manager.delay,[id,delay,func]);
				
				
				}
		
	}
}
//attack modules
function attack_tackle(delay,dmg,strength,spd){
	hsp=lerp(hsp,0,spd);
	vsp=lerp(vsp,0,spd);
	var attack=function(){
		hsp=lengthdir_x(5,point_direction(x,y,obj_player.x,obj_player.y))
		vsp=lengthdir_y(5,point_direction(x,y,obj_player.x,obj_player.y))
	}
	return [attack,delay];
	
}

//nothing module
function stand_still(){
	var nothing=function(){
		
	}
	return[nothing,0];
}