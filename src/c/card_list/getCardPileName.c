#include "global.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardListParams.h"

const char *GetCardPileName(u16 location) {
    if (CardListParams.purpose == LIST_SHOWN) {
        switch (LIST_PILE(CardListParams.pile)) {
            case EFFECT_LIST_FUSION_DECK:
                return str_fusion_deck;
            case EFFECT_LIST_DECK:
                return str_deck_2;
            case EFFECT_LIST_GRAVEYARD:
                if (LIST_PILE_PLAYER(CardListParams.pile)) return str_opponents_graveyard;
                return str_your_graveyard;
            case EFFECT_LIST_REMOVED:
                if (LIST_PILE_PLAYER(CardListParams.pile)) return str_opponents_cards_removed_from_play;
                return str_your_cards_removed_from_play;
            case EFFECT_LIST_HAND:
                return str_hand;
        }
    }
    if (BIT(location, 7)) {
        switch (LOCATION_SLOT(location)) {
            case ZONE_GRAVEYARD:
                return str_opponents_graveyard;
            case ZONE_REMOVED:
                return str_opponents_cards_removed_from_play;
            case ZONE_FUSION_DECK:
                return str_fusion_deck;
            case ZONE_DECK:
                return str_deck_2;
            case ZONE_HAND:
                return str_hand;
            case ZONE_MONSTER:
            case ZONE_SPELL_TRAP:
            case ZONE_FIELD:
                return subtype_name_field;
        }
    } else {
        switch (LOCATION_SLOT(location)) {
            case ZONE_GRAVEYARD:
                return str_your_graveyard;
            case ZONE_REMOVED:
                return str_your_cards_removed_from_play;
            case ZONE_FUSION_DECK:
                return str_fusion_deck;
            case ZONE_DECK:
                return str_deck_2;
            case ZONE_HAND:
                return str_hand;
            case ZONE_MONSTER:
            case ZONE_SPELL_TRAP:
            case ZONE_FIELD:
                return subtype_name_field;
        }
    }
    return NULL;
}
