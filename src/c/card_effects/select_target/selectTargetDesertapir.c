#include "global.h"
#include "audio_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

s32 SelectTargetDesertapir(struct CardEffectArgs *args) {
    s32 player, i;
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (args->player) {
                for (player = 0; player < 2; player++) {
                    for (i = 0; i < 5; i++) {
                        u32 location = DUEL_FIELD->select.field[player][i];
                        if (CanTargetDesertapir(args, location)) {
                            SelectEffectTarget(args, location);
                            return 1;
                        }
                    }
                }
                return 1;
            }
            AskQuestion(str_select_monster_to_switch_to_face_down_de);
            EffectContext.select_target_step++;
            break;
        default:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
            } else if (PickFieldLocation(PICK_BOTH(PICK_FACE_UP_MONSTER))) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (CallCanTarget(args, location) && SelectEffectTarget(args, location)) return 1;
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
