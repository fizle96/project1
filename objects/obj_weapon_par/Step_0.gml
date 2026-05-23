sprite_index = item.sprite;
key_shoot = mouse_check_button(mb_left);
key_get = mouse_check_button_pressed(mb_right);
depth=obj_player.depth-1;
switch state{
	case "WITH PLAYER":
	
		
		if item == obj_weapon_manager.selected_item{
		item=obj_weapon_manager.selected_item;
		}
		x=player.x;
		y=player.y;
		image_angle=point_direction(player.x,player.y,mouse_x,mouse_y);
		image_alpha=item == obj_weapon_manager.selected_item;
		if key_shoot and item == obj_weapon_manager.selected_item{
			x-= lengthdir_x(sprite_width/2,image_angle)
			y-= lengthdir_y(sprite_height/2,image_angle)
			state="SHOOTING"
			screen_shake(2,5);
			
			var dir = point_direction(player.x,player.y,mouse_x,mouse_y);
			var bulx = lengthdir_x(4,dir);
			var buly = lengthdir_x(4,dir);
			
			var bullet = instance_create_depth(x+bulx,y+buly,depth-300,obj_bullet_par);
			
			bullet.direction = irandom_range(dir-item.scatter,dir+item.scatter);
			bullet.speed=item.bulletspd;
			bullet.item= item;
			
			
			
			time = item.rate*60
		}
	break;
	case "SHOOTING":
		image_angle=point_direction(player.x,player.y,mouse_x,mouse_y);
		image_alpha=item == obj_weapon_manager.selected_item;
		time--;
		var frames = item.rate*60;
		var amount = 1 - power(0.01, 1/frames);
		x=lerp(x,obj_player.x,amount);
		y=lerp(y,obj_player.y,amount);
		if time ==0{
			x=player.x;
			y=player.y;
			state="WITH PLAYER"
		}
	break;
}
if place_meeting(x,y,player) and key_get and state == "IDLE" and array_length(obj_weapon_manager.inv)<3{
	item_add(item)
	state = "WITH PLAYER"
}
