#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"

/* a link until the end of the opponent's next turn ends in the turn of the linked card's opponent */
void EndLinksOfTurn(u16 location) {
    s32 i, j;

    for (i = 0; i < LOCATION_CARD(location).linked_by_count;) {
        s32 kind = LINK_KIND(LOCATION_CARD(location).linked_by[i]);
        u16 linked = (u8)LOCATION_CARD(location).linked_by[i];
        s32 ends = 0;

        switch (kind) {
            case CARD_LINK_THIS_TURN:
                ends = 1;
                break;
            case CARD_LINK_FOR_GOOD:
                break;
            case CARD_LINK_UNTIL_NEXT_TURN_ENDS:
                if (LOCATION_PLAYER(LOCATION_CARD(linked).zone) == 1 - DUEL_FIELD->select.turn_player)
                    ends = 1;
                break;
        }
        if (ends) {
            LOCATION_CARD(location).linked_by_count--;
            for (j = i; j < LOCATION_CARD(location).linked_by_count; j++)
                LOCATION_CARD(location).linked_by[j] = LOCATION_CARD(location).linked_by[j + 1];
            if (linked != LOCATION_NONE && LOCATION_CARD(linked).link_target == location) {
                LOCATION_CARD(linked).link_target = LOCATION_NONE;
                LOCATION_CARD(linked).link_kind = 0;
            }
        } else {
            i++;
        }
    }
}
