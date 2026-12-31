#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);

/* How many of the cards linked to a card are `card`. It should only count links of the given kinds (bits by enum
   CardLink) and, with check_negated, no negated cards, but the original never looks at `counts`: it counts them all. */
s32 CountLinkedCardsNamed(s32 location, CardId16 card, u16 check_negated, u16 link_kinds) {
    s32 count = 0;
    s32 i;

    for (i = 0; i < LOCATION_CARD(location).linked_by_count; i++) {
        s32 linked = LOW_BYTE(LOCATION_CARD(location).linked_by[i]);
        s32 kind = LINK_KIND(LOCATION_CARD(location).linked_by[i]);
        s32 counts = link_kinds & MASK_BIT(kind);

        if (check_negated) counts = !TestCardFlagAt(linked, CARD_FLAG_NEGATED);
        if (card_number_to_id[LOCATION_CARD(linked).card] == card) count++;
    }
    return count;
}
