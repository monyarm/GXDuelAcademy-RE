#include "global.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

s32 SelectTargetBESCrystalCore(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            AskQuestion(str_select_opponents_monster_to_switch_to_d);
            EffectContext.select_target_step++;
            break;
        default:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
            } else if (PickFieldLocation(PICK_OPPONENT(PICK_FACE_UP | PICK_ATTACK))) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (CallCanTarget(args, location) && SelectEffectTarget(args, location)) {
                    return 1;
                }
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
