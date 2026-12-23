#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

/* links a card to another, which lists it; Ground Collapse and Ojama King are linked to zones and list them */
void LinkCardOrZone(u32 player, u16 kind, u16 location, u16 target) {
    LOCATION_CARD(location).link_target = target;
    LOCATION_CARD(location).link_kind = kind;
    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        case CARD_GROUND_COLLAPSE:
        case CARD_OJAMA_KING:
            if (LOCATION_CARD(location).linked_by_count < 16u) {
                LOCATION_CARD(location).linked_by[LOCATION_CARD(location).linked_by_count] =
                    (u8)target | (u8)kind << 8;
                LOCATION_CARD(location).linked_by_count++;
            }
            break;
        default:
            if (LOCATION_CARD(target).linked_by_count < 16u) {
                LOCATION_CARD(target).linked_by[LOCATION_CARD(target).linked_by_count] =
                    (u8)location | (u8)kind << 8;
                LOCATION_CARD(target).linked_by_count++;
            }
            break;
    }
}
