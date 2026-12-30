#include "global.h"
#include "audio_ids.h"
#include "game/card_list.h"
#include "structs/PackOpening.h"
#include "structs/SysState.h"

void DarkenOtherRows(void);

DEFINE_SCROLL_BAR_KEYS(OpenedCardsScrollBarKeys, {
    DarkenOtherRows();
    PackOpening.mode = LIST_MODE_CARDS;
})
