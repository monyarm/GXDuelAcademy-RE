#include "global.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 SelectTargetCut5331(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            AskQuestion(str_select_monster_to_turn_face_down);
            EffectContext.select_target_step++;
            break;
        default:
            if (PickFieldLocation(PICK_BOTH(PICK_FACE_UP_MONSTER))) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (CanTargetCut5331(args, location) && SelectEffectTarget(args, location)) {
                    return 1;
                }
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
