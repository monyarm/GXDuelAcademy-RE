#include "global.h"

// used only by cut card 6101 (Dark Mimic LV1); names from the Konami card id (YGOPRODeck)

s32 SelectTargetCut6101(s32 *a0, u32 a1) {
    s32 v0;
    if ((*a0 & 523776) != 140 << 7) {
        v0 = 1;
    } else {
        v0 = (u16)SelectTargetGraveyardCard(a0, a1, a0, a1);
    }
    return v0;
}
