switch state{
	case "IDLE":

		if place_meeting(x,y,obj_bullet_par){
			
			var dir = point_direction(bullet.x,bullet.y,x,y); 
			hsp = lengthdir_x(3,dir);
			vsp = lengthdir_y(3,dir);
			state = "DAMAGE";

			sprite_index=hurt_spr;
		}
	break;
	case "DAMAGE":
		hsp=lerp(0,hsp,0.7);
		vsp = lerp(0,vsp,0.7);
		if abs(hsp)<.01 and abs(vsp)<.01{
			hsp=0;
			vsp=0;
			sprite_index=spr;
			state="IDLE"
		}
	break;
}
event_inherited();