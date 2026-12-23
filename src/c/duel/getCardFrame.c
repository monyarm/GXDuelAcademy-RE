#include "global.h"
#include "game/card.h"
#include "game/field.h"
#include "structs/DuelField.h"

u16 GetCardFrame(s32 location) {
    u32 card = LOCATION_CARD(location).card;

    if (IS_TOKEN_SLOT((u32)LOCATION_SLOT(location))) return CARD_FRAME_TOKEN;
    switch (CARD_STATS_RACE(card_stats[card])) {
        case TYPE_SPELL:
            return CARD_FRAME_SPELL;
        case TYPE_TRAP:
            return CARD_FRAME_TRAP;
    }
    return CARD_STATS_CATEGORY(card_stats[card]);
}
