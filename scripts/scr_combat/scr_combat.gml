#macro list_cards [ \
	{"Name":"Sócrates","Life":10,"Attack":10}, \
	{"Name":"Platão","Life":15,"Attack":5} \
	{"Name":"Aristóteles","Life":20,"Attack":10} \
]

function combat_init(){
	other.in_combat = true;
	cam_setcoord(obj_cam,0,0,false,noone,noone);
	var instance = instance_create_layer(0,0,"Battle",obj_battle);
}

function combat_draw(){
	draw_text(0,0,"Em Combate");
	draw_sprite(spr_card,3,(camera_get_view_width(view_camera[0])/6)*2,224)
	draw_sprite(spr_card,3,(camera_get_view_width(view_camera[0])/6)*3,224)
	draw_sprite(spr_card,3,(camera_get_view_width(view_camera[0])/6)*4,224)
}

function combat(deck){
	#region Player
	if !variable_instance_exists(other,"instance_baralho"){ // Criação dos Baralhos
		var x_baralho = (camera_get_view_width(view_camera[0])/6)*5;
		other.instance_baralho = instance_create_layer(x_baralho,224,"Battle",obj_card);
		variable_instance_set(other.instance_baralho,"sprite_index",spr_card);
		variable_instance_set(other.instance_baralho,"image_index",0);
	};
	if !variable_global_exists("baralho"){ // Distribuição de Baralhos
		var _deck = deck
		global.baralho = ds_stack_create()
		repeat(array_length(_deck)){
			randomise()
			var card = irandom(array_length(_deck)-1);
			ds_stack_push(global.baralho,_deck[card]);
			array_delete(_deck,card,1);
			show_debug_message("Deck: "+string(_deck));
		}
	};
	
	if !variable_instance_exists(other,"instance_cemiterio"){ // Criação do Cemitério
		var _x = (camera_get_view_width(view_camera[0])/6);
		other.instance_cemiterio = instance_create_layer(_x,224,"Battle",obj_card);
		variable_instance_set(other.instance_cemiterio,"sprite_index",spr_card);
		variable_instance_set(other.instance_cemiterio,"image_index",1);
	};
	
	global.hand = (!variable_global_exists("hand")) ? [] : global.hand; // Mão
	with other.instance_baralho{ // Ao clicar no baralho
		if mouse_check_button_pressed(mb_left) and position_meeting(mouse_x,mouse_y,self) and (ds_stack_size(global.baralho)>=1){
			show_debug_message("Baralho: "+string(global.baralho)) // Debug
			var _card = ds_stack_pop(global.baralho);
			var instance_card = instance_create_layer(0,320,"Battle",obj_card);
			variable_instance_set(instance_card,"sprite_index",spr_card);
			variable_instance_set(instance_card,"image_index",_card+4);
			variable_instance_set(instance_card,"in_hand",true);
			variable_instance_set(instance_card,"hand_id",array_length(global.hand)-1);
			array_push(global.hand,instance_card);
		}
	};
	
	
	#endregion
}