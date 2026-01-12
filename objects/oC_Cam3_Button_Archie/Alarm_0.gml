/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 5F0B13D5
/// @DnDArgument : "code" "action_set_relative(1);$(13_10)archiecam += -1;$(13_10){$(13_10)action_set_relative(0);$(13_10)action_set_alarm(30, 0);$(13_10)action_set_relative(1);$(13_10)}$(13_10)var __b__;$(13_10)__b__ = action_if_variable(archiecam, 0, 0);$(13_10)if __b__$(13_10){$(13_10){$(13_10)action_change_object(oC_Cam3_Button_No, 1);$(13_10)with (oC_Cam8a_Button_No) {$(13_10)action_change_object(oC_Cam8a_Button_Archie, 1);$(13_10)}$(13_10)}$(13_10)}$(13_10)action_set_relative(0);$(13_10)"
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
action_change_object(oC_Cam3_Button_No, 1);
with (oC_Cam8a_Button_No) {
action_change_object(oC_Cam8a_Button_Archie, 1);
}
}
}
action_set_relative(0);