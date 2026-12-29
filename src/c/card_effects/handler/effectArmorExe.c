#include "global.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardListParams.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "game/text.h"

/* removes a Spell Counter from the player's field to keep this card, which is destroyed when there is none */
enum EffectHandlerStep EffectArmorExe(struct CardEffectArgs *args)
{
    char text[128];
    s32 i;
    s32 counters;
    u32 location;

    switch (EffectContext.handler_step) {
        case 128:
            counters = 0;
            for (i = 0; i <= 9; i++) {
                location = DUEL_FIELD->select.field[args->player][i];

                if (location == LOCATION_NONE || IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) continue;
                if (LOCATION_U8_CARD(location).spell_counters) {
                    counters += LOCATION_U8_CARD(location).spell_counters;
                    if (args->player == 1) goto remove;
                }
            }
            if (counters > 0) {
                ReplaceNumberInTemplate(text, str_select_card_in_the_list_and_remove_6_d_7, 1);
                AskQuestion(text);
                return 127;
            }
            DestroyCard(args->player, args->location, args->location);
            break;
        case 127:
            StartEffectCardList(EFFECT_LIST_EMPTY, 0);
            for (i = 0; i <= 9; i++) {
                u32 location = DUEL_FIELD->select.field[args->player][i];

                if (location == LOCATION_NONE || IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) continue;
                if (LOCATION_U8_CARD(location).spell_counters) AddLocationToCardList(location);
            }
            OpenEffectCardList(1, LIST_REMOVE_COUNTERS);
            return 126;
        case 126:
            for (i = 0; i < CardListParams.chosen_count; i++)
                QueueActionParams(ACTION_REMOVE_SPELL_COUNTERS, DuelState.chosen[i].location, 1);
            break;
    }
    return EFFECT_HANDLER_STEP_DONE;
remove:
    QueueActionParam(ACTION_PLAYER_1 | ACTION_REFRESH_SELECTED_CARD, location);
    QueueActionParams(ACTION_PLAYER_1 | ACTION_REMOVE_SPELL_COUNTERS, location, 1);
    return EFFECT_HANDLER_STEP_DONE;
}
