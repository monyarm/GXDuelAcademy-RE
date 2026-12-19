#include "global.h"

// used only by cut card 6102 (Dark Mimic LV3); names from the Konami card id (YGOPRODeck)

s32 EffectCut6102(u16 *a0) {
    s32 v0;
    v0 = 1;
    if (TestCardFlagAt((u32)(*a0 << 23) >> 24, 14) << 16 != 0) v0 = 2;
    F_0801B28C((u32)((u8)*a0 << 31) >> 31, v0);
    return 0;
}
