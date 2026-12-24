#include "global.h"
#include "card_ids.h"

s32 IsUmiInEffect(void) {
    s32 v0;
    v0 = F_08011270();
    if (v0 == CARD_UMI || v0 == CARD_A_LEGENDARY_OCEAN) {
        return 1;
    } else {
        return 0;
    }
}
