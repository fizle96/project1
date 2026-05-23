function screen_shake(_strength,_duration){
	obj_camera.shaking=true;
	obj_camera.shake_time=_duration;
	obj_camera.strength=_strength;
	if obj_cutscene_manager.cutscene_active{
		cutscene_proceed();
	} 
}

function smoothstep(edge0,edge1,t){

   // Scale, and clamp t to 0..1 range
   t = ((t - edge0) / (edge1 - edge0));
   t= clamp(t, 0, 1)
   

   return t * t * (3 - 2 * t);
}