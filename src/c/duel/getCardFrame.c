#include "global.h"
#include "game/card_frame.h"
#include "game/field.h"
#include "structs/DuelField.h"

u16 GetCardFrame(s32 location) {
    u32 card = LOCATION_CARD(location).card;

    if (IS_TOKEN_SLOT((u32)LOCATION_SLOT(location))) return CARD_FRAME_TOKEN;
    switch (CARD_STATS_RACE(card_stats[card])) { EACH_TYPE_FRAME(RETURN_FRAME_OF_TYPE) }
    return CARD_STATS_CATEGORY(card_stats[card]);
}
