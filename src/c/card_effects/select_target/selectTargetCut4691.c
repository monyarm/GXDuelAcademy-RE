#include "global.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

u16 CanTargetCut4691(struct CardEffectArgs *args, u16 target);

s32 SelectTargetCut4691(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            AskQuestion(str_select_1_face_down_defense_position_mons);
            EffectContext.select_target_step++;
            break;
        default:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
            } else if (PickFieldLocation(PICK_BOTH(PICK_FACE_DOWN | PICK_DEFENSE))) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (CanTargetCut4691(args, location) && SelectEffectTarget(args, location)) {
                    return 1;
                }
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
