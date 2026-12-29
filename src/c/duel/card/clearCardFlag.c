#include "global.h"
#include "structs/Duelist.h"

void ClearCardFlag(u32 player, u32 zone, CardFlag16 flag) {
    u32 word = flag / 32;
    u32 bit = MASK_BIT(flag % 32);

    Duelist[player].cards[zone].flags[word] &= ~bit;
}
