#include "global.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "structs/SysState.h"

s32 SelectTargetSeveralMonsters(struct CardEffectArgs *args) {
    if (args->player) {
        s32 location = PickMonsterToDestroyForAi(args, 1, -1);
        args->target_count = 0;
        if (location != LOCATION_NONE && SelectEffectTarget(args, location)) {
            s32 second = PickMonsterToDestroyForAi(args, 1, location);
            if (second != LOCATION_NONE) SelectEffectTarget(args, second);
        }
        return 1;
    }
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (!CountCardInZones(0, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_MONSTER, 15, 0)) {
                AskQuestion(str_there_is_no_card_that_can_be_the_target);
                return 1;
            }
            AskYesOrNoQuestion(str_will_you_return_a_monster_to_the_hand);
            EffectContext.select_target_step++;
            return 0;
        case 1:
            if (!PromptState.answer) return 1;
            AskQuestion(str_select_monster_to_return_to_the_hand);
            EffectContext.select_target_step++;
            return 0;
        case 2:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step -= 2;
                return 0;
            }
            if (PickFieldLocation(PICK_BOTH(PICK_MONSTER))) {
                u32 location = DUEL_FIELD->select.picked_location;
                s32 count = args->target_count;
                s32 i;
                for (i = 0; i < count; i++) {
                    if (location == args->targets[i]) {
                        PlaySfx(SOUND_ERROR);
                        return 0;
                    }
                }
                if (SelectEffectTarget(args, location)) {
                    if (CountCardInZones(0, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_MONSTER, 15, 0) ==
                        count + 1)
                        return 1;
                    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                        case CARD_PENGUIN_SOLDIER:
                            if (count > 0) return 1;
                            EffectContext.select_target_step++;
                            return 0;
                        case CARD_HADE_HANE:
                            if (count > 1) return 1;
                            EffectContext.select_target_step++;
                            return 0;
                    }
                    return 1;
                }
                PlaySfx(SOUND_ERROR);
            }
            return 0;
        case 3:
            AskYesOrNoQuestion(str_will_you_return_another_monster_to_the_h);
            EffectContext.select_target_step = 1;
            return 0;
    }
    return 0;
}
