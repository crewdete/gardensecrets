var _back = is_halfway() ? TILE / 2 : 0;
draw_sprite(sprite_index, 0, x - dir_x[facing] * _back, y - dir_y[facing] * _back);
