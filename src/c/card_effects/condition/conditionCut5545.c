#include "global.h"

// used only by cut card 5545 (Narrow Pass); names from the Konami card id (YGOPRODeck)

s32 ConditionCut5545(void) {
    if ((s32)CountMonsters(0) <= 2) {
        if ((s32)CountMonsters(1) <= 2) return 1;
    }
    return 0;
}
