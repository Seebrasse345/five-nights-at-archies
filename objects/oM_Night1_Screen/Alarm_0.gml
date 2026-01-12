action_set_relative(1);
Nightscreen += -1;
{
action_set_relative(0);
action_set_alarm(30, 0);
action_set_relative(1);
}
var __b__;
__b__ = action_if_variable(Nightscreen, 0, 0);
if __b__
{
{
{
action_set_relative(0);
action_create_object(oFadeToNextRoom, 0, 0);
action_set_relative(1);
}
}
}
action_set_relative(0);
