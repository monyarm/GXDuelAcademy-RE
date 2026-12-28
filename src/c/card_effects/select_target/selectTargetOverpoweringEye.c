#include "global.h"
#include "structs/TargetSelect.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 CanTargetOverpoweringEye(struct CardEffectArgs *args, u32 target);

s32 SelectTargetOverpoweringEye(struct CardEffectArgs *args) {
    s32 i;
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (args->player) {
                u32 location = FindAiEffectTarget(args, 1, -1);
                args->target_count = 0;
                if (location != LOCATION_NONE) SelectEffectTarget(args, location);
                return 1;
            }
            for (i = 0; i < 5; i++) {
                u32 location = TargetSelect.field[args->player][i];
                if (location != LOCATION_NONE && (u16)CanTargetOverpoweringEye(args, location)) {
                    AskQuestion(str_select_1_monster_as_a_target);
                    EffectContext.select_target_step++;
                    return 0;
                }
            }
            break;
        default:
            if (!PickEffectTarget(args, PICK_FACE_UP_MONSTER, 0, CanTargetOverpoweringEye)) {
                return 0;
            }
            break;
    }
    return 1;
}
