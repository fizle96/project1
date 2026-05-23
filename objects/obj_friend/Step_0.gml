
if cosm_hsp==0 and cosm_vsp!=0{
image_angle=-lerp(image_angle,(cosm_vsp*10),0.3);
rot_spd=lerp(rot_spd,cosm_vsp*6,0.1);
wheel_rot+=rot_spd;
}
else{
image_angle=lerp(image_angle,(-cosm_hsp*10),0.3);	
rot_spd=lerp(rot_spd,-cosm_hsp*6,0.1);
wheel_rot+=rot_spd;
}
if cosm_hsp!=0{
xscale=sign(cosm_hsp);
}
x+=hsp
y+=vsp

//if timer<16{timer--}else{timer=0}
//y+= 1.025*sin(0.0625*timer+0);
show_debug_message(string(x)+", "+string(xprevious)+", dif: "+string(cosm_hsp));
show_debug_message(string(y)+", "+string(yprevious)+", dif: "+string(cosm_vsp));