#include "global.h"
#include "audio_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "game/duel.h"
#include "game/gfx.h"

u16 CanTargetBlastJuggler(struct CardEffectArgs *args, u16 target);
s32 SelectEffectTarget(struct CardEffectArgs *args, u32 target);

/* picks the 2 monsters to destroy */
s32 SelectTargetBlastJuggler(struct CardEffectArgs *args) {
    s32 player, i;
    s32 count;
    u32 location;
    s32 is_new;
    s32 k;

    if (args->player == 1) return 1;
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            count = 0;
            for (player = 0; player <= 1; player++)
                for (i = 0; i <= 4; i++)
                    if (CanTargetBlastJuggler(args, DUEL_FIELD->select.field[player][i])) {
                        count++;
                        if (count > 1) {
                            AskQuestion(str_select_monster_to_destroy);
                            EffectContext.select_target_step++;
                            return 0;
                        }
                    }
            return 1;
        case 1:
            if (PickFieldLocation(PICK_BOTH(PICK_FACE_UP_MONSTER))) {
                location = DUEL_FIELD->select.picked_location;
                if (CanTargetBlastJuggler(args, location)) {
                    is_new = 1;
                    for (k = 0; k < args->target_count; k++)
                        if (location == args->targets[k]) is_new = 0;
                    if (is_new) {
                        SelectEffectTarget(args, location);
                        if (args->target_count <= 1) {
                            EffectContext.select_target_step++;
                            return 0;
                        }
                        return 1;
                    }
                }
                PlaySfx(SOUND_ERROR);
            }
            return 0;
        case 2:
            AskQuestion(str_select_2nd_monster_to_destroy);
            EffectContext.select_target_step = 1;
            return 0;
    }
    return 0;
}
