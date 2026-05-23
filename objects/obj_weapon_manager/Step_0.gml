
if array_length(inv)>0{
if array_length(inv)<2{
	selected_item=inv[0];
}

}



if (mouse_wheel_up()) {
	if array_length(inv)>1{
		start_i+=1
		if start_i >= array_length(inv){start_i=0;}
		selected_item=inv[start_i];
	}
}


if (mouse_wheel_down()) {
	if array_length(inv)>1{
		start_i-=1
		if start_i < 0{start_i=array_length(inv)-1;}
		selected_item=inv[start_i];
	}
}

var count = 0;

with (obj_weapon_par) {
    if (state == "WITH PLAYER") {
        count++;
    }
}

show_debug_message("Weapons with player: " + string(count));
