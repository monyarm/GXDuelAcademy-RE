#include "global.h"
#include "structs/DuelState.h"

void F_080086EC(u32 n) {
    u16 mask = MASK_BIT(n);

    DuelState.shown_quotes &= ~mask;
}
