grid=mp_grid_create(0,0,40,40,16,16);
mp_grid_add_instances(grid,obj_wall,false);
path=path_add();

if mp_grid_path(grid,path,xstart,ystart,obj_player.x,obj_player.y,true){
path_start(path,2,3,true);
}