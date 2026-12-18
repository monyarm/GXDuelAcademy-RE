#include "global.h"

// used only by cut card 5109 (Return of the Doomed); names from the Konami card id (YGOPRODeck)

s32 SelectTargetCut5109(u8 *a0) {
    F_08026AA4((u32)(*a0 << 31) >> 31, 1, 1, 0);
    return 1;
}
