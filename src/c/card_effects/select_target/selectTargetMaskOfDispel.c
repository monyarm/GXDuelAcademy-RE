#include "global.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

s32 SelectTargetMaskOfDispel(struct CardEffectArgs *args) {
    if (args->origin == ORIGIN_FACE_UP && args->event == STANDBY_PHASE) return 1;
    switch (EffectContext.select_target_step) {
        case 0:
            AskQuestion(str_select_1_card_on_the_field_as_a_target);
            args->target_count = 0;
            EffectContext.select_target_step++;
            break;
        default:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
            } else if (PickFieldLocation(PICK_BOTH(PICK_FACE_UP_SPELL))) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (CanTargetMaskOfDispel(args, location) && SelectEffectTarget(args, location)) return 1;
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
