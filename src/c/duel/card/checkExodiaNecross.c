#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "card_predicates/exodia_piece_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"

void CleanupCardActions(void);
void ProcessCardActions(void);
void SendCardToGraveyard(s32 location, CardDestination16 destination, u16 source);

/* Exodia Necross is destroyed when not all five pieces are in its controller's Graveyard */
void CheckExodiaNecross(void) {
    s32 player, i, j;

    CleanupCardActions();
    for (player = 0; player < 2; player++) {
        for (i = 0; i < 5; i++) {
            s32 location = DUEL_FIELD->select.field[player][i];

            if (location != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(location)) &&
                LOCATION_CARD(location).face_up) {
                switch (card_number_to_id[LOCATION_CARD(location).card]) {
                    case CARD_EXODIA_NECROSS: {
                        s32 found = 0;

                        for (j = 0; j < Duelist[player].graveyard_count; j++) {
                            s32 card = Duelist[player].graveyard[j];

                            if (card != location) {
                                switch (card_number_to_id[LOCATION_CARD(card).card]) {
                                    EXODIA_PIECE_MARK_CASES(found)
                                }
                            }
                        }
                        if (found != EXODIA_PIECE_ALL)
                            SendCardToGraveyard(location,
                                                CARD_MOVE_BY(player & 1) | CARD_MOVE_BY_ITSELF |
                                                    CARD_DESTINATION_GRAVEYARD,
                                                location);
                        break;
                    }
                }
            }
        }
        /* it is looked for among the Spells and Traps too, but nothing happens to it there */
        for (i = 5; i < 11; i++) {
            s32 location = DUEL_FIELD->select.field[player][i];

            if (location != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(location)) &&
                LOCATION_CARD(location).face_up) {
                switch (card_number_to_id[LOCATION_CARD(location).card]) {
                    case CARD_EXODIA_NECROSS:
                        break;
                }
            }
        }
    }
    ProcessCardActions();
}
