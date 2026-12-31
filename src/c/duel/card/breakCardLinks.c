#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"

void UnlinkCard(u32 location);

/* its own and those of the cards linked to it */
void BreakCardLinks(u16 location) {
    s32 i, j;

    UnlinkCard(location);
    for (i = 0; i < LOCATION_CARD(location).linked_by_count;) {
        s32 ends = 0;

        switch (LINK_KIND(LOCATION_CARD(location).linked_by[i])) {
            case CARD_LINK_EQUIP:
            case CARD_LINK_UNION:
            case CARD_LINK_WHILE_ON_FIELD:
            case CARD_LINK_THIS_TURN:
            case CARD_LINK_ABSORBED:
            case CARD_LINK_UNK_7:
            case CARD_LINK_FOR_GOOD:
            case CARD_LINK_SERKET_GAIN:
            case CARD_LINK_ZOMBYRA_LOSS:
            case CARD_LINK_UNK_14:
            case CARD_LINK_POWER_BOND:
                ends = 1;
                break;
        }
        if (ends) {
            LOCATION_CARD(location).linked_by_count--;
            for (j = i; j < LOCATION_CARD(location).linked_by_count; j++)
                LOCATION_CARD(location).linked_by[j] = LOCATION_CARD(location).linked_by[j + 1];
        } else {
            i++;
        }
    }
}
