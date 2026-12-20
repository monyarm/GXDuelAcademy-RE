#include "global.h"
#include "game/duel.h"

struct Struct0
{
    union
    {
        u16 half;
        u8 byte;
    } field_0;
};
s32 EffectGrayWing(struct Struct0 *a0) {
    s32 action;
    if ((1 & a0->field_0.byte) != 0) {
        action = ACTION_PLAYER_1 | ACTION_TAKE_CONTROL;
    } else {
        action = ACTION_TAKE_CONTROL;
    }
    QueueActionParams(action, (u32)(a0->field_0.half << 23) >> 24, 14);
    return 0;
}
