#include "global.h"

s32 FindEmptySpellTrapZone(u32 player) {
    return FindFreeSpellTrapZone(player, 0);
}
