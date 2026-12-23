#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 SelectTargetPrimalSeed(struct CardEffectArgs *args) {
    s32 i;
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            AskQuestion(str_select_2_cards_in_the_list_to_add_to_you);
            EffectContext.select_target_step++;
            return 0;
        case 1:
            ClearZoneEffects(6, 0);
            CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            OpenEffectCardList(2, 1);
            EffectContext.select_target_step++;
            return 0;
    }
    for (i = 0; i < 2; i++) {
        QueueActionParam(2, DuelState.chosen[i].location);
        AddEffectTarget(args, DuelState.chosen[i].location);
    }
    return 1;
}
