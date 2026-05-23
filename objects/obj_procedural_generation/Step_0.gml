
		//directions
		var dx=[1,-1,0,0];
		var dy=[0,0,1,-1];
		//50% chance of not creating a cell(no need but i left it here bc why not)
					var rnd=choose(1,2)
		if room_amt < room_max and array_length(queue)>0{
			/*
			for (var i = 0; i < 30; ++i) {
    for (var j = 0; j < 20; ++j) {
		if rooms[i,j] == 1{
			instance_create_depth(i*320,j*180,1,obj_room);
		}
	}
}
*/
			var cell =	array_last(queue);
			var cell_x = cell[0];
			var cell_y = cell[1];
			var i = choose(0,1,2,3)
				var neigh_x=cell_x+dx[i]
				var neigh_y=cell_y+dy[i]
				var neigh_count = 0;
				
				
				var j = choose(0,1,2,3)
				for (var n = 0; n < 4; ++n) {
				    					var nnx = neigh_x+dx[n];
					var nny = neigh_y+dy[n];
				if rooms[nnx,nny]=1{
					neigh_count += 1
				}
				}

			    if   rooms[cell_x+dx[i],cell_y+dy[i]]==0 and neigh_count<2 {
					array_push(queue,[cell_x+dx[i],cell_y+dy[i]])
					rooms[cell_x+dx[i],cell_y+dy[i]]=1
					room_amt++;
					
					var coord_key = string(cell_x+dx[i])+","+string(cell_y+dy[i])
					randomize();
					room_data[$ coord_key]=new create_room([cell_x+dx[i],cell_y+dy[i]],room_assets[irandom_range(0,(array_length(room_assets)-1))],random_get_seed(),false)
				
			}
			else{
				array_push(dead_end,[cell_x+dx[i],cell_y+dy[i]])
				
			}
			var run_once=false;
							if room_amt >= room_max and run_once==false{
								
			boss=array_last(queue);
			var coord_key = string(boss[0])+","+string(boss[1])
					
					obj_procedural_generation.room_data[$ coord_key].room_asset=biome_current.bossrm;
				
			run_once=true;
		}
		

			
			
		
			
		}
		if room_amt = room_max-1{
					build_room();
					
					
		}
		

if array_length(dead_end)>0{
		
		}
		

