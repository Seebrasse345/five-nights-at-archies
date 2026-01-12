action_set_relative(1);
archiecam += -1;
{
action_set_relative(0);
action_set_alarm(30, 0);
action_set_relative(1);
}
var __b__;
__b__ = action_if_variable(archiecam, 0, 0);
if __b__
{
{
action_change_object(oC_Cam8a_Button_No, 1);
{
action_set_relative(0);
action_create_object(oArchieDoor, 175, 243);
action_set_relative(1);
}
}
}
action_set_relative(0);
