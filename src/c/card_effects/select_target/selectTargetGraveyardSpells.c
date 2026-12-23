#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 SelectTargetGraveyardSpells(struct CardEffectArgs *args) {
    char text[256];
    s32 i;
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            ReplaceNumberInTemplate(text, str_select_6_d_7_cards_in_the_list_to_return, 2);
            AskQuestion(text);
            EffectContext.select_target_step++;
            return 0;
        case 1:
            ClearZoneEffects(6, 0);
            CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                  0xFFFF);
            OpenEffectCardList(2, 1);
            EffectContext.select_target_step++;
            return 0;
    }
    for (i = 0; i < 2; i++) {
        AddEffectTarget(args, DuelState.chosen[i].location);
        QueueActionParam(2, DuelState.chosen[i].location);
    }
    return 1;
}
