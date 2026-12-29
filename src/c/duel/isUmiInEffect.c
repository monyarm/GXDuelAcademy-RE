#include "global.h"
#include "card_ids.h"

enum CardId GetFieldInEffect(void);

s32 IsUmiInEffect(void) {
    enum CardId field = GetFieldInEffect();

    if (field == CARD_UMI || field == CARD_A_LEGENDARY_OCEAN) return 1;
    return 0;
}
