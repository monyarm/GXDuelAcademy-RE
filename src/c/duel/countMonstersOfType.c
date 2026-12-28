#include "global.h"

s32 CountMonstersOfType(u32 player, u32 race) {
    return CountOtherMonstersOfType(player, race, 255);
}
