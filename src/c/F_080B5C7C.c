#include "global.h"
#include "game/card.h"

s32 F_080B5C4C(u16 card);
s32 F_080B5C64(u16 card);
s32 F_080B5C34(u16 card);
s32 F_080B5C1C(u16 card);

/* looks the card up in the related_cards_ table of its kind */
s32 F_080B5C7C(u16 card) {
    s32 found;

    switch ((s32)CARD_STATS_RACE(card_stats[card])) {
        case TYPE_SPELL:
        case TYPE_TRAP:
            if (CARD_STATS_SUBTYPE(card_stats[card]) == SUBTYPE_RITUAL) found = F_080B5C4C(card);
            else found = F_080B5C64(card);
            break;
        default:
            switch (CARD_STATS_CATEGORY(card_stats[card])) {
                case CATEGORY_RITUAL:
                    found = F_080B5C34(card);
                    break;
                case CATEGORY_FUSION:
                    found = F_080B5C1C(card);
                    break;
                default:
                    found = F_080B5C64(card);
                    break;
            }
    }
    return found;
}
