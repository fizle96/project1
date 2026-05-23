key_up = keyboard_check(vk_up);
key_down = keyboard_check(vk_down);
key_left = keyboard_check(vk_left);
key_right = keyboard_check(vk_right);
keyboard_set_map(ord("W"),vk_up);
keyboard_set_map(ord("A"),vk_left);
keyboard_set_map(ord("S"),vk_down);
keyboard_set_map(ord("D"),vk_right);
switch state{
		case "NORMAL":
		
	var hazard = instance_place(x,y,hazards);
	if place_meeting(x,y,hazards) and can_dmg=true{
		//nao sei como corrigir o dano, preciso pensar ainda
	//hp-=hazard.dmg;
	can_dmg=false;
	state="HURT"
	sprite_index=spr_player_hurt;
	var dir = point_direction(hazard.x,hazard.y,x,y); 
			hsp = lengthdir_x(5,dir);
			vsp = lengthdir_y(5,dir);
	}
	if (!place_meeting(x,y,hazards)){
hsp = (key_right-key_left)*max_spd;
vsp = (key_down-key_up)*max_spd;
	}

if (place_meeting(x+hsp,y,wall)){
	while (!place_meeting(x+sign(hsp),y,wall)){
		x+=sign(hsp);
	}
	hsp = 0;
}
if (place_meeting(x,y+vsp,wall)){
	while (!place_meeting(x,y+sign(vsp),wall)){
		y+=sign(vsp);
	}
	vsp=0;
}
if x !=mouse_x{
xscale = clamp(mouse_x-x,-1,1)
}
if hsp !=0 or vsp !=0{
	sprite_index=spr_player_walk
	timer++;
	rotation= 10*sin(0.5*timer+0);
	yscale= 0.1*sin(0.4*timer+90)+1;
}else{
	sprite_index=spr_player
	timer=0;
	rotation=0;
}


break;


case "CUTSCENE":

if hsp !=0{
	
	xscale = sign(hsp);
	
}
if cosm_hsp !=0 and obj_cutscene_manager.shake_target!=obj_player{

	xscale = sign(cosm_hsp);
}
if (place_meeting(x+hsp,y,wall)){
	while (!place_meeting(x+sign(hsp),y,wall)){
		x+=sign(hsp);
	}
	hsp = 0;
}
if (place_meeting(x,y+vsp,wall)){
	while (!place_meeting(x,y+sign(vsp),wall)){
		y+=sign(vsp);
	}
	vsp=0;
}
break;


case "HURT":
sprite_index=spr_player_hurt;
hsp=lerp(0,hsp,0.9);
		vsp = lerp(0,vsp,0.8);
		if abs(hsp)<.01 and abs(vsp)<.01{
			hsp=0;
			vsp=0;
			state="NORMAL"
			can_dmg = true;
			sprite_index=spr_player;

		}



if (place_meeting(x+hsp,y,wall)){
	while (!place_meeting(x+sign(hsp),y,wall)){
		x+=sign(hsp);
	}
	hsp = 0;
}
if (place_meeting(x,y+vsp,wall)){
	while (!place_meeting(x,y+sign(vsp),wall)){
		y+=sign(vsp);
	}
	vsp=0;
}
break;
}
if hp<=0{
	
}
x +=hsp
y+=vsp