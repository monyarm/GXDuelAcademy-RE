#include "global.h"
#include "structs/Duelist.h"

void ClearCardFlag(u32 player, u32 zone, u16 flag) {
    u32 word = flag >> 5;
    u32 bit = 1 << (flag & 31);

    Duelist[player].cards[zone].flags[word] &= ~bit;
}
