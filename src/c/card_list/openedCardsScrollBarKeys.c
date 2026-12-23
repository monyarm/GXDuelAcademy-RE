#include "global.h"
#include "audio_ids.h"
#include "game/card_list.h"
#include "structs/PackOpening.h"
#include "structs/SysState.h"

void F_080D4984(void);

DEFINE_SCROLL_BAR_KEYS(OpenedCardsScrollBarKeys, {
    F_080D4984();
    PackOpening.unk_17A4_9 = 0;
})
