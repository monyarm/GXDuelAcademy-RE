#include "global.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "game/card.h"
#include "game/duel.h"

s32 ConditionKingsKnight(struct CardEffectArgs *args, u32 target);

/* Special Summons a Jack's Knight from the Deck */
enum EffectHandlerStep EffectKingsKnight(struct CardEffectArgs *args, u32 target)
{
    char text[256];
    s32 i;
    u8 location;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            if (!ConditionKingsKnight(args, target)) break;
            ReplaceStringInTemplate2(text, str_will_you_special_summon_5_s_7_to_the_fie,
                                     GetCardNameFromOrdId((u16)CardIdToNumber(CARD_JACKS_KNIGHT)));
            if (args->player == 1) {
                PromptState.answer = 1;
                return 126;
            }
            AskYesOrNoQuestion(text);
            return 127;
        case 127:
            if (PromptState.answer == 0) return EFFECT_HANDLER_STEP_DONE;
            else return 126;
        case 126:
            SWITCH_LOCATIONS_IN_PILE(i, location, args->player, deck) {
                case CARD_JACKS_KNIGHT:
                    RecordSpecialSummonAskPosition(args->player, location, 1, 0);
                    return 10;
            }
            return EFFECT_HANDLER_STEP_DONE;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
