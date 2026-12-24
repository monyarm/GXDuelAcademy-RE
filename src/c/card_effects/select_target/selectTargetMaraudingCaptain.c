#include "global.h"
#include "audio_ids.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

s32 SelectTargetMaraudingCaptain(struct CardEffectArgs *args, u32 target) {
    s32 i;
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (!ConditionOnSummon(args, target)) return 1;
            for (i = 0; i < (s32)Duelist[args->player].hand_count; i++) {
                u32 location = Duelist[args->player].hand[i];
                if (CanSpecialSummonLowLevelFromHand(args, location)) {
                    if (args->player) {
                        SelectEffectTarget(args, location);
                        return 1;
                    }
                    AskYesOrNoQuestion(str_will_you_special_summon_a_monster_to_the);
                    EffectContext.select_target_step++;
                    return 0;
                }
            }
            AskQuestion(str_there_is_no_card_you_can_special_summon);
            return 1;
        case 1:
            if (!PromptState.answer) return 1;
            AskQuestion(str_select_monster_card_in_your_hand);
            EffectContext.select_target_step++;
            return 0;
        case 2:
            if (PickFieldLocation(PICK_HAND)) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (CanSpecialSummonLowLevelFromHand(args, location) && SelectEffectTarget(args, location))
                    return 1;
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
