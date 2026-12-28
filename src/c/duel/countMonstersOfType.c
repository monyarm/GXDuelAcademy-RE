#include "global.h"
#include "game/duel.h"

s32 CountMonstersOfType(u32 player, u32 race) {
    return CountOtherMonstersOfType(player, race, LOCATION_NONE);
}
