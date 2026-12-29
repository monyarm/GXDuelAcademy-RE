#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/DuelField.h"

s32 TestCardFlag(u32 player, u32 slot, CardFlag16 flag) {
    u32 word = flag / 32;
    u32 bit = MASK_BIT(flag % 32);

    if (Duelist[player].cards[slot].flags[word] & bit) return 1;
    return 0;
}
