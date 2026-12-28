#include "global.h"
#include "structs/DuelState.h"

void ClearShownQuote(u32 quote) {
    u16 mask = MASK_BIT(quote);

    DuelState.shown_quotes &= ~mask;
}
