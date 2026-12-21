#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

struct DuelistOverlay
{
    u8 pad[0x1B];
    u8 byte_1B;
    u8 byte_1C;
    u8 rest[0x2B08 - 0x1D];
};

s32 ConditionHeavySlump(u8 *param_1) {
    struct DuelistOverlay *args = (struct DuelistOverlay *)&Duelist;
    s32 player = (u32)(*param_1 << 31) >> 31;
    s32 opp = 1 - player;
    u32 a = args[opp].byte_1B >> 7;
    u32 b = (args[opp].byte_1C & 0x3f) << 1;
    u32 v;
    v = b;
    v |= a;
    if (v > 7) return 1;
    return 0;
}
