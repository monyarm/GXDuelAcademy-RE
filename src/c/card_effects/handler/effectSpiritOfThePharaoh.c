#include "global.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/text.h"

s32 ConditionCanActivate(struct CardEffectArgs *args, u32 target);

/* Special Summons up to 4 Zombies of Level 2 or lower from the Graveyard, asked for one by one */
enum EffectHandlerStep EffectSpiritOfThePharaoh(struct CardEffectArgs *args, u32 target)
{
    char text[256];

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            EffectContext.handler_counter = 0;
            EffectContext.handler_step--;
        case 127:
            if (!ConditionCanActivate(args, target)) return EFFECT_HANDLER_STEP_DONE;
            if (NoEmptyFieldSlots(args->player)) return EFFECT_HANDLER_STEP_DONE;
            if (CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                      0) == 0)
                return EFFECT_HANDLER_STEP_DONE;
            ReplaceStringInTemplate2(text, str_will_you_special_summon_5_s_7_monster_to, type_name_zombie);
            AskYesOrNoQuestion(text);
            return 126;
        case 126:
            if (PromptState.answer == 0) return EFFECT_HANDLER_STEP_DONE;
            AskQuestion(str_select_monster_in_the_list_to_special_su);
            return 125;
        case 125:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            return 124;
        case 124:
            RecordSpecialSummonAskPosition(args->player, DuelState.chosen[0].location, 1, 0);
            return 123;
        case 123:
            QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
            if (++EffectContext.handler_counter <= 3) return 127;
            return EFFECT_HANDLER_STEP_DONE;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
