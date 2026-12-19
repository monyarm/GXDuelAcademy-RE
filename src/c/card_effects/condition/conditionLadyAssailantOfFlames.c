#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

struct Elem0
{
    u8 _pad0[28];
    u16 field_28;
    u8 _pad1[10986];
};
s32 ConditionLadyAssailantOfFlames(struct CardEffectArgs *args) {
    struct Elem0 *p0;
    p0 = (struct Elem0 *)&Duelist;
    if ((u32)(p0[args->player].field_28 << 19) >> 25 <= 2) {
        return 0;
    } else {
        return 1;
    }
}
