#include "global.h"
#include "game/card.h"

s32 FindRelatedRitualSpell(u16 card);
s32 FindOtherRelatedCards(u16 card);
s32 FindRelatedRitualMonster(u16 card);
s32 FindRelatedFusion(u16 card);

/* from the related_cards_ table of its kind */
s32 GetRelatedCards(u16 card) {
    s32 found;

    switch ((s32)CARD_STATS_RACE(card_stats[card])) {
        case TYPE_SPELL:
        case TYPE_TRAP:
            if (CARD_STATS_SUBTYPE(card_stats[card]) == SUBTYPE_RITUAL) found = FindRelatedRitualSpell(card);
            else found = FindOtherRelatedCards(card);
            break;
        default:
            switch (CARD_STATS_CATEGORY(card_stats[card])) {
                case CATEGORY_RITUAL:
                    found = FindRelatedRitualMonster(card);
                    break;
                case CATEGORY_FUSION:
                    found = FindRelatedFusion(card);
                    break;
                default:
                    found = FindOtherRelatedCards(card);
                    break;
            }
    }
    return found;
}
