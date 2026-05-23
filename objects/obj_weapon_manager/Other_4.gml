/*for (var i = 0; i < array_length(weapons); ++i) {
    if weapons[i,0]="WITH PLAYER" or weapons[i]="SHOOTING"{
		var inst = instance_create_layer(obj_player.x,obj_player.y,"lyr_instances",obj_weapon_par);
		inst.state="WITH PLAYER";
		inst.item=weapons[i,1]
		array_delete(weapons,i,1);
	}
}
*/
for (var i = 0; i < array_length(inv); ++i) {
    var inst=instance_create_layer(obj_player.x,obj_player.y,"lyr_instances",obj_weapon_par);
	inst.item=inv[i]
	inst.state="WITH PLAYER";
}
