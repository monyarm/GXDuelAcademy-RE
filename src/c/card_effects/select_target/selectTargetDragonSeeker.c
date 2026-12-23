#include "global.h"
#include "audio_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

u16 CanTargetDragonSeeker(struct CardEffectArgs *args, u16 target);

s32 SelectTargetDragonSeeker(struct CardEffectArgs *args) {
    char text[128];
    s32 player, i;
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            for (player = 0; player < 2; player++) {
                for (i = 0; i < 5; i++) {
                    u32 location = DUEL_FIELD->select.field[player][i];
                    if (location != LOCATION_NONE && CanTargetDragonSeeker(args, location)) {
                        if (args->player) {
                            SelectEffectTarget(args, location);
                            return 1;
                        }
                        ReplaceStringInTemplate2(text, str_select_5_s_7_monster_to_destroy, type_name_dragon);
                        AskQuestion(text);
                        EffectContext.select_target_step++;
                        return 0;
                    }
                }
            }
            return 1;
        default:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
            } else if (PickFieldLocation(PICK_BOTH(PICK_FACE_UP_MONSTER))) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (CanTargetDragonSeeker(args, location) && SelectEffectTarget(args, location)) return 1;
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
