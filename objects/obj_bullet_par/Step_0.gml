
switch item.bullet{
	case "normal":{
		sprite_index=spr_bullet_normal;
		dmg=item.dmg;
	}
}
if place_meeting(x,y,_solid){
	
	instance_create_depth(x,y,depth,obj_explosion);
	image_alpha=0;
	alarm[0]=1;
	
}