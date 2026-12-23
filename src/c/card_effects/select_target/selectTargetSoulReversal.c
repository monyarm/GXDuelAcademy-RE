#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 SelectTargetSoulReversal(struct CardEffectArgs *args) {
    char text[256];
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            ReplaceNumberInTemplate(text, str_select_6_d_7_cards_in_the_list_to_return, 1);
            AskQuestion(text);
            EffectContext.select_target_step++;
            return 0;
        case 1:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card],
                                 EffectContext.unk_7C0_18);
            EffectContext.select_target_step++;
            return 0;
    }
    AddEffectTarget(args, DuelState.chosen[0].location);
    QueueActionParam(2, DuelState.chosen[0].location);
    return 1;
}
