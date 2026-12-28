#include "global.h"

/* same code as CountMonstersOfType */
s32 CountMonstersOfType2(u32 player, u32 attribute) {
    return CountOtherMonstersWithAttribute(player, attribute, 255);
}
