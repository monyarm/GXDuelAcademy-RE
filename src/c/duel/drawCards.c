#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"

void QueueActionParams(enum Action, u16, u16);
s32 FindCardInZones(enum CardId card, s32 exclude, u16 players, enum ZoneMask zones,
                    enum CardStateMask states, s32 first_only, u8 *found);
s32 QueueHighlightCard(u32 player, u8 location);
s32 MoveCardToGraveyard(u32 player, u32 location, u16 reason);

/* unless the opponent's Protector of the Sanctuary forbids it outside the Draw Phase */
s32 DrawCards(s32 player, s32 count) {
    u8 protector;

    if (count > 0) {
        if ((DUEL_FIELD->select.turn_player != player || DUEL_FIELD->select.phase != PHASE_DRAW) &&
            FindCardInZones(CARD_PROTECTOR_OF_THE_SANCTUARY, LOCATION_NONE, PLAYER_MASK(OPPONENT(player)),
                            ZONE_MASK_MONSTER, STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 1, &protector)) {
            QueueHighlightCard(OPPONENT(player), protector);
        } else {
            QueueActionParams(PLAYER_ACTION(player, ACTION_DRAW), 1, count);
            return 1;
        }
    }
    return 0;
}

/* the first copy of the card; 0 when there is none */
s32 SendHandCardToGraveyard(s32 player, u16 card) {
    s32 i;

    for (i = 0; i < Duelist[player].hand_count; i++) {
        u32 location = Duelist[player].hand[i];
        u16 number = LOCATION_U8_CARD(location).card;

        if (card_number_to_id[number] == card) {
            MoveCardToGraveyard(player, location, 0);
            return 1;
        }
    }
    return 0;
}
