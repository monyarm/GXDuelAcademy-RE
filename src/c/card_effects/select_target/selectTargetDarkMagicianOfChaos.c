#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

#ifdef REGION_JP
#define SPELL_TEXT 0x3476
#else
#define SPELL_TEXT 0x3360
#endif

s32 SelectTargetDarkMagicianOfChaos(struct CardEffectArgs *args) {
    char text[512];
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            ReplaceStringInTemplate2(text, str_will_you_add_5_s_7_card_from_your_gravey,
                                     str_will_you_add_5_s_7_card_from_your_gravey + SPELL_TEXT);
            AskYesOrNoQuestion(text);
            EffectContext.select_target_step++;
            return 0;
        case 1:
            if (!PromptState.answer) return 1;
            AskQuestion(str_select_spell_card_in_the_list_to_add_to);
            EffectContext.select_target_step++;
            return 0;
        case 2:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            EffectContext.select_target_step++;
            return 0;
        case 3:
            QueueActionParam(2, DuelState.chosen[0].location);
            EffectContext.select_target_step++;
            return 0;
    }
    AddEffectTarget(args, DuelState.chosen[0].location);
    return 1;
}
