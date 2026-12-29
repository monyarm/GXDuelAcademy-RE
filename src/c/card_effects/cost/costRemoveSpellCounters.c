#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardListParams.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/EffectContext.h"

s32 CostRemoveSpellCounters(struct CardEffectArgs *args) {
    char text[128];
    s32 count;
    s32 i;
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_MEGA_TON_MAGICAL_CANNON:
            count = 10;
            break;
        case CARD_MIRACLE_RESTORING:
        case CARD_ANTI_SPELL:
            count = 2;
            break;
        default:
            return 1;
    }
    switch (EffectContext.cost_step) {
        case 0:
            ReplaceNumberInTemplate(text, str_select_card_in_the_list_and_remove_6_d_7, count);
            AskQuestion(text);
            EffectContext.cost_step++;
            return 0;
        case 1:
            StartEffectCardList(EFFECT_LIST_EMPTY, 0);
            for (i = 0; i < 10; i++) {
                u32 location = DUEL_FIELD->select.field[args->player][i];
                if (location != LOCATION_NONE && !IS_TOKEN_SLOT(LOCATION_SLOT(location)) &&
                    LOCATION_U8_CARD(location).spell_counters)
                    AddLocationToCardList(location);
            }
            OpenEffectCardList(count, LIST_REMOVE_COUNTERS);
            EffectContext.cost_step++;
            return 0;
        case 2:
            for (i = 0; i < CardListParams.chosen_count; i++)
                RemoveSpellCounters(DuelState.chosen[i].location, DuelState.chosen[i].count);
            EffectContext.cost_step++;
            return 0;
    }
    return 1;
}
