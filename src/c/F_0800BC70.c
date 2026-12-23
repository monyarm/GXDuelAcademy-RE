#include "global.h"
#include "structs/EndingScreen.h"
#include "game/steps.h"

extern struct
{
    u16 unk_0_0:1;
    u16 step:8;
    u8 unk_2[6];
} UnkRam_02028210;

DEFINE_RUN_STEPS_BY_INDEX(F_0800BC70, duel_end_steps, UnkRam_02028210.step, )
