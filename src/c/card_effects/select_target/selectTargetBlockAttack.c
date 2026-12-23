#include "global.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

s32 CanTargetBlockAttack(struct CardEffectArgs *args, u32 target);

s32 SelectTargetBlockAttack(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            AskQuestion(str_select_opponents_monster_to_switch_to_d);
            args->target_count = 0;
            EffectContext.select_target_step++;
            return 0;
        default:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
                return 0;
            }
            if (PickEffectTarget(args, PICK_OPPONENT(PICK_FACE_DOWN | PICK_FACE_UP | PICK_ATTACK), 0,
                                 CanTargetBlockAttack))
                return 1;
            break;
    }
    return 0;
}
