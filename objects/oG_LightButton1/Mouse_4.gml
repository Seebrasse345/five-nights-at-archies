// Can't use lights when power is out
if (global.power_out) {
    exit;
}

with (oG_Darkness1) {
action_kill_object();
}
action_sprite_set(sG_LightButton_On, 0, 1);

// Update global light state
global.left_light_on = true;
