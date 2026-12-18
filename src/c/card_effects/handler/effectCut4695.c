#include "global.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 4695 (Reverse Trap); names from the Konami card id (YGOPRODeck)

s32 EffectCut4695(struct CardEffectArgs *a0) {
    if (a0->unk_2 & 8) return 0;
    return 0;
}
