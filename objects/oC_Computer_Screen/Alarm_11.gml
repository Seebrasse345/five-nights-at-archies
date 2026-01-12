action_set_relative(1);
computer += -1;
{
action_set_relative(0);
action_set_alarm(30, 11);
action_set_relative(1);
}
var __b__;
__b__ = action_if_variable(computer, 0, 0);
if __b__
{
{
__b__ = action_if_dice(2);
if __b__
{
{
sprite_index = choose(sC_Blank_Screen, sComp1, sComp2, sComp3, sComp4, sComp5, sComp6, sComp7, sComp8, sComp9, sComp10, sComp11, sComp12, sComp13, sComp14, sComp15, sComp16, sComp17, sComp18, sComp19, sComp20, sComp21);
image_speed = 0;

}
}
else
{
action_sprite_set(sC_Blank_Screen, 0, 1);
}
{
action_set_relative(0);
computer = 15;
action_set_relative(1);
}
}
}
action_set_relative(0);
