#include "global.h"
#include "card_ids.h"

s32 GetFieldInEffect(void);

s32 IsUmiInEffect(void) {
    s32 field = GetFieldInEffect();

    if (field == CARD_UMI || field == CARD_A_LEGENDARY_OCEAN) return 1;
    return 0;
}
