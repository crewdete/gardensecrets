global.tk_h = array_create(256, false); global.tk_p = array_create(256, false);
function tk_check(_k) { return global.tk_h[_k]; }
function tk_pressed(_k) { return global.tk_p[_k]; }
function tk_clear(_k) { global.tk_p[_k] = false; }
