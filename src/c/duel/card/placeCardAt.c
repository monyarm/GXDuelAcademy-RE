#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "game/insert_into_deck.h"

void AddCardToHand(s32 player, u8 location);
void AddCardToGraveyard(u8 location);
void AddCardToRemoved(u8 location);
void RefreshCardStats(u8 location);

/* puts a card into a zone or pile (place: CARD_PLACE); the caller has taken it out of where it was */
void PlaceCardAt(u8 location, u16 place) {
    s32 player = LOCATION_PLAYER(location);
    s32 slot = LOCATION_SLOT(location);
    enum Zone from_zone = PLACE_ZONE(Duelist[player].cards[slot].zone);
    s32 to_player = PLACED_PLAYER(place);
    s32 zone = PLACED_ZONE(place);
    s32 index = PLACED_INDEX(place);
    s32 face_up = PLACED_FACE_UP(place);
    s32 defense_position = PLACED_DEFENSE(place);

    if (from_zone != ZONE_MONSTER) Duelist[player].cards[slot].spell_counters = 0;
    if (zone != ZONE_MONSTER) Duelist[player].cards[slot].spell_counters = 0;
    if (IS_TOKEN_SLOT(LOCATION_SLOT(location))) {
        switch (zone) {
            case ZONE_MONSTER:
            case ZONE_SPELL_TRAP:
            case ZONE_FIELD:
            case ZONE_NONE:
                break;
            default: /* a Token that leaves the field is gone */
                LOCATION_CARD(location).zone = LOCATION_NONE;
                LOCATION_CARD(location).card = 0;
                return;
        }
    }
    switch (zone) {
        case ZONE_NONE:
            Duelist[player].cards[slot].zone = to_player << 7 | ZONE_NONE;
            break;
        case ZONE_MONSTER:
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
            Duelist[player].cards[slot].zone = to_player << 7 | zone;
            Duelist[player].cards[slot].zone_index = index;
            Duelist[player].cards[slot].face_up = face_up;
            Duelist[player].cards[slot].defense_position = defense_position;
            DUEL_FIELD->select.field[to_player][zone + index] = location;
            ClearCardFlagAt(location, CARD_FLAG_UNK_4);
            break;
        case ZONE_HAND:
            Duelist[player].cards[slot].lifetime = 0;
            AddCardToHand(to_player, location);
            ClearCardFlagAt(location, CARD_FLAG_UNK_4);
            break;
        case ZONE_DECK:
            Duelist[player].cards[slot].lifetime = 0;
            InsertIntoDeck(to_player, index, location);
            ClearCardFlagAt(location, CARD_FLAG_UNK_4);
            break;
        case ZONE_FUSION_DECK:
            Duelist[player].cards[slot].lifetime = 0;
            InsertIntoFusionDeck(to_player, index, location);
            ClearCardFlagAt(location, CARD_FLAG_UNK_4);
            break;
        case ZONE_GRAVEYARD:
            Duelist[player].cards[slot].lifetime = 0;
            AddCardToGraveyard(location);
            break;
        case ZONE_REMOVED:
            Duelist[player].cards[slot].lifetime = 0;
            AddCardToRemoved(location);
            break;
    }
    RefreshCardStats(location);
}
