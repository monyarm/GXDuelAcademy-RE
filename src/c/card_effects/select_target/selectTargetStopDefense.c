#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

s32 SelectTargetStopDefense(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            AskQuestion(str_select_opponents_monster_to_switch_to_a);
            EffectContext.select_target_step++;
            break;
        default:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
            } else if (PickFieldLocation(PICK_OPPONENT(PICK_FACE_DOWN | PICK_FACE_UP | PICK_DEFENSE))) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (SelectEffectTarget(args, location)) {
                    return 1;
                }
            }
            break;
    }
    return 0;
}
