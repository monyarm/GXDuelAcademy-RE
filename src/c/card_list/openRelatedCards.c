#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/RelatedCards.h"

struct RelatedCards *F_080B5C7C(u16 card);
u16 FindRelatedCardsInList(struct RelatedCards *related, u16 player, u16 copy, u16 card);
u16 F_080B5CEC(struct RelatedCards *related, u16 player, u16 copy, u16 card);

/* prepares the "Related Cards" of a card; 0 if none of them can be shown */
u32 OpenRelatedCards(u16 player, u16 copy, u16 card) {
    struct RelatedCards *related = F_080B5C7C(card);

    if (related != NULL) {
        CardListScreen.related_card = (player & 1) << 13 | (copy & 1) << 12 | (card & 0xFFF);
        CardListScreen.related = related;
        CardListScreen.related_index = 0;
        switch (related->kind) {
            case RELATED_CARDS_PARTNER:
                break;
            case RELATED_CARDS_ANY_OF:
                if (!FindRelatedCardsInList(related, player, copy, card)) return 0;
                break;
            default:
                if (!F_080B5CEC(related, player, copy, card)) return 0;
                break;
        }
        CardListScreen.unk_18EE_3 = 1;
    }
    return 1;
}
