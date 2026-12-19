#include "global.h"

// used only by cut card 5153 (Type Zero Magic Crusher); names from the Konami card id (YGOPRODeck)

s32 EffectCut5153(u8 *a0) {
    if (BIT(a0[2], 3) == 0) F_0801ABF0(1 - ((u32)(*a0 << 31) >> 31), 250 << 1);
    return 0;
}
