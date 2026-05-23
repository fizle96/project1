for (var i = 0; i < array_length(obj_weapon_manager.inv); ++i) {
	var _col = c_white;
	draw_set_valign(fa_top)
    draw_sprite(obj_weapon_manager.inv[i].sprite,-1,20,20+i*20);
	draw_set_valign(fa_middle)
	if array_get_index(obj_weapon_manager.inv,obj_weapon_manager.selected_item) ==i{
		_col=c_yellow;
	}
	draw_set_color(_col)
	draw_text(20+16,20+i*20,obj_weapon_manager.inv[i].name);
	draw_set_color(c_white);
	draw_set_valign(fa_top)
}
