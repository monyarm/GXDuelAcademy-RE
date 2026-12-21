#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

struct DuelistOverlay
{
    u8 pad[0x2AF0];
    u8 byte;
    u8 rest[0x2B08 - 0x2AF1];
};

u32 ConditionBurstStreamOfDestruction(u8 *param_1) {
    struct DuelistOverlay *args = (struct DuelistOverlay *)&Duelist;
    s32 player = (u32)(*param_1 << 31) >> 31;
    if ((s32)(args[player].byte << 29) < 0) return 0;
    return 1;
}
