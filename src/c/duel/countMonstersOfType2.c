#include "global.h"
#include "game/duel.h"

/* same code as CountMonstersOfType */
s32 CountMonstersOfType2(u32 player, u32 attribute) {
    return CountOtherMonstersWithAttribute(player, attribute, LOCATION_NONE);
}
