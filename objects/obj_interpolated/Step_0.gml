if interpolating = true{
x=smoothstep(x,mouse_x,amount);
y=smoothstep(y,mouse_y,amount);	
}
show_debug_message(string(x)+","+string(y))