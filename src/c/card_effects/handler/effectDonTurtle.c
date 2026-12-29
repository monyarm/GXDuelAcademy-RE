#include "global.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/text.h"

s32 ConditionOnSummon(struct CardEffectArgs *args, u32 target);

/* Special Summons any number of Don Turtles from the hand, asked for one by one */
enum EffectHandlerStep EffectDonTurtle(struct CardEffectArgs *args, u32 target)
{
    char text[256];
    s32 i;

    switch (EffectContext.handler_step) {
        case 128:
            EffectContext.handler_counter = 0;
            EffectContext.handler_step--;
        case 127:
            if (!ConditionOnSummon(args, target)) return EFFECT_HANDLER_STEP_DONE;
            for (i = 0; i < Duelist[args->player].hand_count; i++) {
                EffectContext.handler_location = Duelist[args->player].hand[i];
                if (card_number_to_id[LOCATION_CARD(EffectContext.handler_location).card] ==
                    CARD_DON_TURTLE) {
                    if (args->player == 1) {
                        PromptState.answer = 1;
                        return 126;
                    }
                    if (EffectContext.handler_counter == 0) {
                        ReplaceStringInTemplate2(text, str_will_you_special_summon_5_s_7_to_the_fie,
                                                 GetCardNameFromOrdId((u16)CardIdToNumber(CARD_DON_TURTLE)));
                        AskYesOrNoQuestion(text);
                    } else {
                        AskYesOrNoQuestion(str_will_you_special_summon_another_monster);
                    }
                    return 126;
                }
            }
            if (args->player != 1) AskQuestion(str_there_is_no_card_you_can_special_summon);
            return 10;
        case 126:
            if (PromptState.answer == 0) return EFFECT_HANDLER_STEP_DONE;
            RecordSpecialSummonAskPosition(args->player, EffectContext.handler_location, 1, 0);
            EffectContext.handler_counter++;
            return 127;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
