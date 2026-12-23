#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/DuelField.h"

s32 TestCardFlag(u32 player, u32 slot, u16 flag) {
    u32 word = flag >> 5;
    u32 bit = 1 << (flag & 31);

    if (Duelist[player].cards[slot].flags[word] & bit) return 1;
    return 0;
}
