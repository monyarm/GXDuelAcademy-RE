#include "global.h"
#include "card_ids.h"

// used only by cut card 5109 (Return of the Doomed); names from the Konami card id (YGOPRODeck)

s32 ConditionCut5109(u8 *a0) {
    if (F_08011A88((u32)(*a0 << 31) >> 31) == 0) {
        return 0;
    } else {
        if ((s32)F_0805AEB0((u32)(*a0 << 31) >> 31, CARD_ORD_5109, 0) > 0) {
            return 1;
        } else {
            return 0;
        }
    }
}
