#include "global.h"
#include "game/link_duel.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/AiState.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

s32 SwitchControl(u32 location, u32 taken_zones);

/* the last step of a turn: monsters whose time is over, or whose card effect lasted for this turn, leave the field;
   returns 1 at the end */
s32 FinishTurn(void) {
    s32 player, i;
    u8 turn_player = DUEL_FIELD->select.turn_player; /* unused */

    switch (DUEL_FIELD->select.phase_state) {
        case 0: {
            s32 taken_zones;

            CleanupCardActions();
            taken_zones = 0;
            for (player = 0; player <= 1; player++) {
                for (i = 0; i <= 4; i++) {
                    s32 destroy = 0;
                    u32 location = DUEL_FIELD->select.field[player][i];

                    if (location != LOCATION_NONE) {
                        if (LOCATION_CARD(location).lifetime != 0) {
                            QueueActionParams(ACTION_SET_LIFETIME, (u16)location,
                                              (u16)(LOCATION_CARD(location).lifetime - 1));
                            if (LOCATION_CARD(location).lifetime == 1) destroy = 1;
                        }
                        if (CountLinkedCardsNamed(location, CARD_LIMITER_REMOVAL, 1,
                                                  MASK_BIT(CARD_LINK_THIS_TURN)))
                            destroy = 1;
                        if (CountLinkedCardsNamed(location, CARD_SUMMONER_OF_ILLUSIONS, 1,
                                                  MASK_BIT(CARD_LINK_THIS_TURN)))
                            destroy = 1;
                        if (CountLinkedCardsNamed(location, CARD_ORD_5838, 1, MASK_BIT(CARD_LINK_THIS_TURN)))
                            destroy = 1;
                        if (!destroy && TestCardFlagAt(location, CARD_FLAG_CONTROL_RETURNS)) {
                            s32 zone;

                            QueueActionParams(PLAYER_ACTION(player, ACTION_CLEAR_CARD_FLAG), location,
                                              CARD_FLAG_CONTROL_RETURNS);
                            zone = SwitchControl(location, taken_zones);
                            if (zone) {
                                taken_zones |= zone;
                            } else {
                                destroy = 1;
                                if (card_number_to_id[LOCATION_U8_CARD(location).card] ==
                                        CARD_MATAZA_THE_ZAPPER &&
                                    LOCATION_U8_CARD(location).face_up)
                                    destroy = 0;
                            }
                        }
                        if (!destroy &&
                            CountLinkedCardsNamed(location, CARD_MAGICAL_SCIENTIST, 1,
                                                  MASK_BIT(CARD_LINK_THIS_TURN)) &&
                            LOCATION_U8_CARD(location).face_up)
                            SendCardToGraveyard(location, CARD_DESTINATION_DECK_TOP, LOCATION_NONE);
                    }
                    if (destroy)
                        SendCardToGraveyard(location, CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                                            LOCATION_NONE);
                }
            }
            ProcessCardActions();
            DUEL_FIELD->select.phase_state++;
            return 0;
        }
        case 1:
            QueueAction(PLAYER_ACTION(DUEL_FIELD->select.turn_player, ACTION_FINISH_TURN));
            QueueAction(PLAYER_ACTION(DUEL_FIELD->select.turn_player, ACTION_SHOW_TURN_PASS));
            for (player = 0; player <= 1; player++) {
                if (Duelist[player].countdown_active)
                    QueueActionParam(ACTION_SHOW_FINAL_COUNTDOWN, Duelist[player].countdown_turns + 1);
            }
            DUEL_FIELD->select.phase_state++;
            return 0;
        default:
            if (!SysState.duel_linked && !DUEL_FIELD->select.turn_player) {
                AiState.phase = 0;
                AiState.step = 0;
            }
            if (SysState.duel_linked) QueueDuelCommandNoArgs(DUEL_COMMAND_TURN_FINISHED);
            DUEL_FIELD->select.turn++;
            return 1;
    }
}
