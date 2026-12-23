#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 SelectTargetSpiritualEarthArtKurogane(struct CardEffectArgs *args) {
    char text[128];
    switch (EffectContext.select_target_step) {
        case 0:
            if (!CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                       args->targets[0])) {
                args->target_count = 0;
                return 1;
            }
            AskQuestion(str_select_monster_in_the_list_to_special_su);
            EffectContext.select_target_step++;
            return 0;
        case 1:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card],
                                 args->targets[0]);
            EffectContext.select_target_step++;
            return 0;
        case 2:
            QueueActionParam(2, DuelState.chosen[0].location);
            EffectContext.select_target_step++;
            return 0;
    }
    args->target_count = 0;
    AddEffectTarget(args, DuelState.chosen[0].location);
    return 1;
}
