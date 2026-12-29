#include "global.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "game/card.h"
#include "game/duel.h"

u16 ConditionMokeyMokeyKing(struct CardEffectArgs *args, u32 target);

/* Special Summons as many Mokey Mokeys from the Graveyard as fit */
enum EffectHandlerStep EffectMokeyMokeyKing(struct CardEffectArgs *args, u32 target)
{
    char text[256];
    s32 i;
    u32 location;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            if (!ConditionMokeyMokeyKing(args, target)) break;
            if (CountEmptyFieldSlots(args->player) == 0) break;
            ReplaceStringInTemplate2(text, str_will_you_special_summon_5_s_7_to_the_fie,
                                     GetCardNameFromOrdId((u16)CardIdToNumber(CARD_MOKEY_MOKEY)));
            AskYesOrNoQuestion(text);
            return 127;
        case 127:
            if (PromptState.answer == 0) break;
        case 126:
            if (CountEmptyFieldSlots(args->player) == 0) return EFFECT_HANDLER_STEP_DONE;
            SWITCH_LOCATIONS_IN_PILE(i, location, args->player, graveyard) {
                case CARD_MOKEY_MOKEY:
                    RecordSpecialSummonAskPosition(args->player, location, 1, 4);
                    return 126;
            }
            break;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
