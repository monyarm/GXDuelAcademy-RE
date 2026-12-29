#include "global.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

/* Gradius' Option is summoned beside a Gradius: 1 once that is chosen */
s32 TargetGradius(u32 player) {
    char text[256];

    switch (DUEL_FIELD->select.summon_cost_step) {
        case 0:
            if (CountCardInZones(CARD_GRADIUS, LOCATION_NONE, (u16)MASK_BIT(player), 1, 14, 1) == 0) {
                DUEL_FIELD->select.command_running = 0;
                break;
            }
            if (player != 0) {
                DUEL_FIELD->select.command_running = 0;
                return 0;
            } else {
                ReplaceStringInTemplate2(text, str_select_5_s_7_as_a_target,
                                         GetCardNameFromOrdId((u16)CardIdToNumber(CARD_GRADIUS)));
                AskQuestion(text);
                DUEL_FIELD->select.summon_cost_step++;
            }
            break;
        default:
            if (PickFieldLocation(224 << player * 16)) {
                u32 location = DUEL_FIELD->select.picked_location;

                if (location != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(location)) &&
                    card_number_to_id[LOCATION_U8_CARD(location).card] == CARD_GRADIUS) {
                    QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_SELECTED_CARD), location);
                    QueueActionParams3(PLAYER_ACTION(player, ACTION_LINK_CARD), DuelState.command_location,
                                       location, CARD_LINK_WHILE_ON_FIELD);
                    return 1;
                }
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
