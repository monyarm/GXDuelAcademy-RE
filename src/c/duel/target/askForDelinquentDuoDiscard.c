#include "global.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "game/action.h"
#include "game/discard.h"

s32 Random(void);

/* Delinquent Duo: one card of the hand is discarded by chance and a second one of the player's choice */
s32 AskForDelinquentDuoDiscard(u32 player) {
    s32 i;
    u32 location, card;

    switch (DUEL_FIELD->select.action_step) {
        case 0:
            switch (Duelist[player].hand_count) {
                case 0:
                    return 1;
                case 1:
                    MoveCardToGraveyard(player, Duelist[player].hand[0], LOCATION_NONE);
                    return 1;
                case 2:
                    CleanupCardActions();
                    SendCardToGraveyard(Duelist[player].hand[0], CARD_DESTINATION_GRAVEYARD, LOCATION_NONE);
                    SendCardToGraveyard(Duelist[player].hand[1], CARD_DESTINATION_GRAVEYARD, LOCATION_NONE);
                    ProcessCardActions();
                    return 1;
            }
            card = Random() % Duelist[player].hand_count;
            location = Duelist[player].hand[card];
            QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_SELECTED_CARD), location);
            DUEL_FIELD->select.answers[0] = location;
            DUEL_FIELD->select.action_step++;
            return 0;
        case 1:
            if (player) {
                DuelState.chosen[0].location = PickDiscardForAi(0, DUEL_FIELD->select.answers[0]);
                DUEL_FIELD->select.action_step++;
                return 0;
            }
            StartEffectCardList(EFFECT_LIST_EMPTY, 0);
            for (i = 0; i < Duelist[player].hand_count; i++) {
                location = Duelist[player].hand[i];
                if (location != DUEL_FIELD->select.answers[0]) AddLocationToCardList(location);
            }
            if (!GetCardListCount()) {
                DiscardCard(OPPONENT(player), DUEL_FIELD->select.answers[0], 1);
                return 1;
            }
            OpenEffectCardList(1, LIST_CHOOSE);
            DUEL_FIELD->select.action_step++;
            return 0;
    }
    QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_SELECTED_CARD), DuelState.chosen[0].location);
    DUEL_FIELD->select.answers[1] = DuelState.chosen[0].location;
    CleanupCardActions();
    for (i = 0; i < 2; i++)
        SendCardToGraveyard(DUEL_FIELD->select.answers[i], CARD_DESTINATION_GRAVEYARD, LOCATION_NONE);
    ProcessCardActions();
    return 1;
}
