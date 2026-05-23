//shared variables
vsp = 0;
hsp=0;
enemy=global.enemies.dummy;
chase=method(self,enemy.modules.chase);
attacks=enemy.modules.attacks;
attack_delay=0;
randomize();
attack=method(self,attacks[irandom_range(0,array_length(attacks)-1)]);
function state_attack(){
	var returned = attack();
	attack_delay++;
	if attack_delay = returned[1]{
		attack_delay=0;
		returned[0]();
		attack=method(self,attacks[irandom_range(0,array_length(attacks)-1)]);
		
	}
	if distance_to_object(obj_player)>enemy.attack_range{
			state=state_chase;
	}
	if place_meeting(x,y,obj_bullet_par){
		state = state_hurt;
		state_hurt();
	}
	
}
function state_chase(){
	
	chase();
	if distance_to_object(obj_player)>enemy.view_range{
		state=state_idle;
	}
	if distance_to_object(obj_player)<enemy.attack_range{
			state=state_attack;
	}
	if place_meeting(x,y,obj_bullet_par){
		state = state_hurt;
		state_hurt();
	}
	
}
function state_idle(){
	hsp=0;
	vsp=0;
	if distance_to_object(obj_player)<enemy.view_range{
		state=state_chase;
	}
	if place_meeting(x,y,obj_bullet_par){
		state = state_hurt;
		state_hurt();
	}
} 
function state_hurt(){

	if place_meeting(x,y,obj_bullet_par){
		var inst=instance_place(x,y,obj_bullet_par)
		var dir = point_direction(x,y,inst.x,inst.y)
		hsp=-lengthdir_x(inst.item.knockback,dir);
		vsp=-lengthdir_y(inst.item.knockback,dir);
	}
	else{
		hsp=lerp(hsp,0,0.2);
		vsp=lerp(vsp,0,0.2);
		if -0.01>hsp<0.01 and -0.01>vsp<0.01{
			hsp=0;
			vsp=0;
			state=state_idle;
		}
	}
	
	
}
state=state_idle;