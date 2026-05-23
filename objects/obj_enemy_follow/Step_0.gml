
switch state{
	case "IDLE":
		hsp=0;
		vsp=0;
		if distance_to_object(player)<=128{
			state="FOLLOW"
		}

		if (place_meeting(x,y,obj_bullet_par)){
			hp-= bullet.dmg;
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
			if hp>0{
				hsp=0;
				vsp=0;
				sprite_index=spr;
				state="IDLE"
			}
			else{
				instance_destroy();
			}
		}
	break;
	
	case "FOLLOW":

		if distance_to_object(player)>=128{
			state="IDLE"
		}
		if place_meeting(x,y,obj_bullet_par){
			hp-= bullet.dmg;
			var dir = point_direction(bullet.x,bullet.y,x,y); 
			hsp = lengthdir_x(3,dir);
			vsp = lengthdir_y(3,dir);
			state = "DAMAGE"
			sprite_index=hurt_spr;
		}
		else{
			if obj_player.state != "HURT"{
			hsp = lengthdir_x(spd,point_direction(x,y,player.x,player.y));
			vsp = lengthdir_y(spd,point_direction(x,y,player.x,player.y));
			}
			else{
				hsp=0
			}
		}
	break;
	

}

event_inherited();