#include "global.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "game/card.h"
#include "game/duel.h"

s32 ConditionAgido(struct CardEffectArgs *args, u32 target);
s32 Random(void);

/* rolls a die and Special Summons a Fairy whose Level is the number (6: 6 or higher) from the Graveyard */
s32 EffectAgido(struct CardEffectArgs *args, u32 target) {
    if (args->negated) return 0;
    switch (EffectContext.handler_step) {
        case 128:
            if (!ConditionAgido(args, target)) break;
            args->targets[0] = Random() % 6 + 1;
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_ROLL_DIE), args->targets[0]);
            if (CountEffectCandidates(args->player, CARD_AGIDO, args->targets[0]) > 0) return 127;
            QueueActionParams(ACTION_SHOW_MESSAGE, (u16)(u32)str_there_is_no_card_you_can_special_summon,
                              (u32)str_there_is_no_card_you_can_special_summon >> 16);
            break;
        case 127:
            if (args->player == 1) {
                if (PickListCardForAi(LOCATION_CARD(args->location).card, args->targets[0])) return 124;
                break;
            }
            AskYesOrNoQuestion(str_will_you_special_summon_a_monster_to_the);
            return 126;
        case 126:
            if (PromptState.answer == 0) break;
            if (REGION_JP) AskYesOrNoQuestion(str_select_monster_in_the_list_to_special_su_3);
            else AskQuestion(str_select_monster_in_the_list_to_special_su_3);
            return 125;
        case 125:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card],
                                 args->targets[0]);
            return 124;
        case 124:
            RecordSpecialSummonAskPosition(args->player, DuelState.chosen[0].location, 1, 0);
            return 123;
    }
    return 0;
}
