#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"

/* the links to a card that last only for a turn: kind 4, and kind 13 for a card of the player whose turn it is not */
void EndLinksOfTurn(u16 location) {
    s32 i, j;

    for (i = 0; i < LOCATION_CARD(location).linked_by_count;) {
        s32 kind = LINK_KIND(LOCATION_CARD(location).linked_by[i]);
        u16 linked = (u8)LOCATION_CARD(location).linked_by[i];
        s32 ends = 0;

        switch (kind) {
            case 4:
                ends = 1;
                break;
            case 10:
                break;
            case 13:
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
