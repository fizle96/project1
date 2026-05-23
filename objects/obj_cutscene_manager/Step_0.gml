 if cutscene_active and array_length(queue)!=0{
	
	queue[0]();
	
}

	
if array_length(queue)!=0{
show_debug_message(queue);
show_debug_message(queue[0]);
}

if shaking=true{
	var start_x = origin_x;
	var start_y = origin_y;
	shake_time--;
	if shake_time%2=0{
	shake_target.x=irandom_range(start_x-strength,start_x+strength)
	shake_target.y=irandom_range(start_y-strength,start_y+strength);
	}
	if shake_time<=0{
		
	shaking=false;
	shake_target.x=origin_x;
	shake_target.y=origin_y;
	shake_target=noone;
}
}
