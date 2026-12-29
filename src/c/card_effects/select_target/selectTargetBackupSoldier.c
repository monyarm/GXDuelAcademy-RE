#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardListParams.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 SelectTargetBackupSoldier(struct CardEffectArgs *args) {
    char text[256];
    s32 i;
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (args->player) {
                CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card], 0);
                for (i = 0; i < 3; i++) AddEffectTarget(args, GetCardListLocation(i));
                return 1;
            }
            ReplaceNumberInTemplate(text, str_select_up_to_6_d_7_cards_in_the_list_to_2, 3);
            AskQuestion(text);
            EffectContext.select_target_step++;
            return 0;
        case 1:
            CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            OpenEffectCardList(3, LIST_CHOOSE_SOME);
            EffectContext.select_target_step++;
            return 0;
    }
    for (i = 0; i < CardListParams.chosen_count; i++) AddEffectTarget(args, DuelState.chosen[i].location);
    return 1;
}
