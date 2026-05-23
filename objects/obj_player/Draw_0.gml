draw_sprite_ext(sprite_index,image_index,x,y,xscale,yscale,rotation,image_blend,image_alpha)
if instance_exists(obj_enemy_par){
draw_line(x,y,instance_nearest(x,y,obj_enemy_par).x,instance_nearest(x,y,obj_enemy_par).y)
}