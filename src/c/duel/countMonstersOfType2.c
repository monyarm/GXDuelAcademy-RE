#include "global.h"

/* same code as CountMonstersOfType */
s32 CountMonstersOfType2(u32 a0, u32 a1) {
    return CountOtherMonstersWithAttribute(a0, a1, 255);
}
