if obj_dialog_manager.dialog_active=false and keyboard_check_pressed(vk_space) and distance_to_object(player)<=interaction_range{
	start_dialog(texts,face);
}