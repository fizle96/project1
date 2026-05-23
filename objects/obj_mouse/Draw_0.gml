draw_self();
for (var i = 0; i < 4; ++i) {
	
    draw_sprite_ext(spr_mouse_thingy,-1,x+1*lengthdir_x(thing_offset,i*90-45),y+1*lengthdir_y(thing_offset,i*90-45),1,1,thing_angle+i*90,c_white,1);
	
}
