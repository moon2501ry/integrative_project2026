// Step do obj_card
in_hand = (!variable_instance_exists(self,"in_hand")) ? false : in_hand;

if (in_hand) {
    var _cam = view_camera[0];
    var _vx  = camera_get_view_x(_cam);
    var _vw  = camera_get_view_width(_cam);

    var _left  = _vx + (_vw/6);     // x do cemitério
    var _right = _vx + (_vw/6)*5;   // x do baralho
    var _mid   = (_left + _right) / 2;
    var _span  = _right - _left;
    var _n     = array_length(global.hand);

    var _i = array_get_index(global.hand, id);   // posição real na mão
    var _step = _span / max(_n - 1, 4);

    x = _mid + (_i - (_n - 1) / 2) * _step;
}