#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

struct DuelistOverlay
{
    u8 pad[0x1B];
    u8 byte_1B;
    u8 byte_1C;
    u8 rest[0x2B08 - 0x1D];
};

s32 ConditionARivalAppears(u8 *param_1, u32 a1) {
    struct DuelistOverlay *args = (struct DuelistOverlay *)&Duelist;
    s32 player = (u32)(*param_1 << 31) >> 31;
    u32 a = args[player].byte_1B >> 7;
    u32 b = (args[player].byte_1C & 0x3f) << 1;
    u32 v;
    v = b;
    v |= a;
    if (v == 0) return 0;
    return (u16)ConditionCanActivate(param_1, a1);
}
