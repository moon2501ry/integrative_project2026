moveh_control(self,true,obj_floor);
movev_gravity(self,obj_floor,true);
if spdh != 0{
	image_xscale = sign(spdh);
	sprite_index = spr_player_walk;
}else{
	sprite_index = spr_player_idle;
}