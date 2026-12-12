in_hand = (!variable_instance_exists(self,"in_hand")) ? false : in_hand;
if in_hand{
	x = (camera_get_view_width(view_camera[0])/array_length(global.hand)+2)*(hand_id+1)	
}