#include "global.h"
#include "structs/DuelQuote.h"
#include "structs/DuelState.h"

void ClearShownQuote(enum QuoteSituation situation) {
    u16 mask = MASK_BIT(situation);

    DuelState.shown_quotes &= ~mask;
}
