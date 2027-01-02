var _x = x + TILE + 2;
var _y = y + 2;
last = !position_meeting(_x, _y, obj_wall_top) && !position_meeting(_x, _y, obj_window) && !position_meeting(_x, _y, obj_door);
