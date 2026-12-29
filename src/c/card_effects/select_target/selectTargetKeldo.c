#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 SelectTargetKeldo(struct CardEffectArgs *args, u32 target) {
    char text[256];
    s32 i;
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (!ConditionGraveyardHasTwoMonsters(args, target)) return 1;
            if (args->player) {
                CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card], 0);
                for (i = 0; i < 2; i++) AddEffectTarget(args, GetCardListLocation(i));
                return 1;
            }
            ReplaceNumberInTemplate(text, str_select_6_d_7_cards_in_the_list, 2);
            AskQuestion(text);
            EffectContext.select_target_step++;
            return 0;
        case 1:
            CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            OpenEffectCardList(2, LIST_CHOOSE);
            EffectContext.select_target_step++;
            return 0;
    }
    for (i = 0; i < 2; i++) AddEffectTarget(args, DuelState.chosen[i].location);
    return 1;
}
