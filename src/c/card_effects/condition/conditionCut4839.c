#include "global.h"

// used only by cut card 4839 (Two-Pronged Attack); names from the Konami card id (YGOPRODeck)

s32 ConditionCut4839(u8 *a0) {
    if ((s32)F_08010BEC((u32)(*a0 << 31) >> 31) > 1) {
        if ((s32)F_08010BEC(1 - ((u32)(*a0 << 31) >> 31)) > 0) return 1;
    }
    return 0;
}
