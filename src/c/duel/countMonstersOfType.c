#include "global.h"

s32 CountMonstersOfType(u32 a0, u32 a1) {
    return CountOtherMonstersOfType(a0, a1, 255);
}
