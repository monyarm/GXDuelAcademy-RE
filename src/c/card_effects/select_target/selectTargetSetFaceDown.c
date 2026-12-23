#include "global.h"
#include "structs/TargetSelect.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 SelectTargetSetFaceDown(struct CardEffectArgs *args) {
    s16 step = EffectContext.select_target_step;
    s32 player, i;
    if (step == 0) {
        args->target_count = 0;
        for (player = 0; player < 2; player++) {
            for (i = 0; i < 5; i++) {
                u32 location = TargetSelect.field[player][i];
                if (location != LOCATION_NONE && CallCanTarget(args, location)) {
                    if (args->player) {
                        SelectEffectTarget(args, location);
                        return 1;
                    }
                    AskQuestion(str_select_monster_to_turn_face_down);
                    EffectContext.select_target_step++;
                    return 0;
                }
            }
        }
        return 1;
    }
    if (PickFieldLocation(PICK_BOTH(PICK_FACE_UP_MONSTER))) {
        u32 location = DUEL_FIELD->select.picked_location;
        if (CallCanTarget(args, location) && SelectEffectTarget(args, location)) return 1;
    }
    return 0;
}
