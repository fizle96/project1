

for (var i = 0; i < instance_number(obj_weapon_par); ++i) {
	var weapon=instance_find(obj_weapon_par,i);
	if weapon.state="WITH PLAYER"{
	count++
	}
	if count=0{
		thing_angle=lerp(thing_angle,0,0.4);
		thing_offset=lerp(thing_offset,4,0.4)	
	}
		if weapon.item=obj_weapon_manager.selected_item{
		var use_weapon = weapon
		

		switch use_weapon.state{
	
			case "WITH PLAYER":
				thing_angle+=rot_spd;
	
				thing_offset=lerp(thing_offset,0,0.4)
				run_once=true;
		
			break;
	
			//tudo errado ajeitar dps
			case "SHOOTING":
				thing_angle+=rot_spd;
	
				thing_offset=lerp(thing_offset,0,0.4);
				if run_once=true{
					rot_spd*=-1
					thing_offset=-9
					run_once=false;
				}
		
			break;
		}
	}
}
x=mouse_x;
y=mouse_y;