function build_room(){
	
			var ddx=[1,-1,0,0];
		var ddy=[0,0,1,-1];
	var xx=obj_procedural_generation.current_room[0];
				var yy=obj_procedural_generation.current_room[1];
				var offsets_x = [room_width-16,0,room_width/2,room_width/2];
				var offsets_y = [room_height/2,room_height/2,room_height-16,0];
				for (var u = 0; u < 4; ++u) {
				    var neigh_xx= xx+ddx[u];
					var neigh_yy= yy+ddy[u];
					if  !((obj_procedural_generation.current_room[0] == obj_procedural_generation.boss[0]) && (obj_procedural_generation.current_room[1] == obj_procedural_generation.boss[1])) {
					if obj_procedural_generation.rooms[neigh_xx,neigh_yy]==0{
							var inst=instance_create_layer(offsets_x[u],offsets_y[u],"lyr_instances",obj_wall);
							if ddx[u]!=0{
							inst.image_xscale = 1
							inst.image_yscale =abs(ddx[u])*15;
							inst.y-=16*(inst.image_yscale-1)/2
							}
							else{
								inst.image_yscale =1;
								inst.image_xscale=abs(ddy[u])*15;
								inst.x-=16*(inst.image_xscale-1)/2
							}
							
							
			
					}
					if obj_procedural_generation.rooms[neigh_xx,neigh_yy]==1{

						var warp=	instance_create_layer(offsets_x[u],offsets_y[u],"lyr_instances",obj_warp);
						if ddx[u]!=0{
							warp.image_xscale = 1
							warp.image_yscale =abs(ddx[u])*15;
							warp.y-=16*(warp.image_yscale-1)/2
							}
							else{
								warp.image_yscale =1;
								warp.image_xscale=abs(ddy[u])*15;
								warp.x-=16*(warp.image_xscale-1)/2
							}
						warp.dx=ddx[u];
						warp.dy=ddy[u];
			
					}
					}
					else{
						var inst=instance_create_layer(offsets_x[u],offsets_y[u],"lyr_instances",obj_wall);
							if ddx[u]!=0{
							inst.image_xscale = 1
							inst.image_yscale =abs(ddx[u])*15;
							inst.y-=16*(inst.image_yscale-1)/2
							}
							else{
								inst.image_yscale =1;
								inst.image_xscale=abs(ddy[u])*15;
								inst.x-=16*(inst.image_xscale-1)/2
							}
							
					}
				}
	
}