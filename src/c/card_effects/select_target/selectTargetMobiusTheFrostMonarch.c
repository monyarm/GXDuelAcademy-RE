#include "global.h"
#include "audio_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "structs/SysState.h"

s32 SelectTargetMobiusTheFrostMonarch(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (args->player) {
                s32 player, i;
                for (player = 0; player < 2; player++) {
                    for (i = 0; i < 11; i++) {
                        u32 location = DUEL_FIELD->select.field[player][i];
                        if (CallCanTarget(args, location)) {
                            SelectEffectTarget(args, location);
                            if (args->target_count == 2) return 1;
                        }
                    }
                }
                return 1;
            }
            AskYesOrNoQuestion(str_will_you_destroy_a_spell_trap_card_on_th);
            EffectContext.select_target_step++;
            return 0;
        case 1:
        case 4:
            if (!PromptState.answer) return 1;
            AskQuestion(str_select_spell_trap_card_to_destroy);
            EffectContext.select_target_step++;
            return 0;
        case 2:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
                return 0;
            }
            if (PickFieldLocation(PICK_BOTH(PICK_FIELD))) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (CallCanTarget(args, location) && SelectEffectTarget(args, location)) {
                    s32 player, i;
                    for (player = 0; player < 2; player++) {
                        for (i = 5; i < 11; i++) {
                            u32 other = DUEL_FIELD->select.field[player][i];
                            if (other != LOCATION_NONE && other != location && CallCanTarget(args, other)) {
                                EffectContext.select_target_step++;
                                return 0;
                            }
                        }
                    }
                    return 1;
                }
                PlaySfx(SOUND_ERROR);
                break;
            }
            break;
        case 3:
            AskYesOrNoQuestion(str_will_you_destroy_another_spell_trap_card);
            EffectContext.select_target_step++;
            return 0;
        case 5:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
                return 0;
            }
            if (PickFieldLocation(PICK_BOTH(PICK_FIELD))) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (CallCanTarget(args, location) && args->targets[0] != location &&
                    SelectEffectTarget(args, location))
                    return 1;
                PlaySfx(SOUND_ERROR);
                break;
            }
            return 0;
    }
    return 0;
}
