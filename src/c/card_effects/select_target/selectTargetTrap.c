#include "global.h"
#include "audio_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

s32 SelectTargetTrap(struct CardEffectArgs *args) {
    s32 player, i;
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (args->player) {
                for (player = 0; player < 2; player++) {
                    for (i = 5; i < 11; i++) {
                        u32 location = DUEL_FIELD->select.field[player][i];
                        if (location != LOCATION_NONE && CallCanTarget(args, location)) {
                            SelectEffectTarget(args, location);
                            return 1;
                        }
                    }
                }
                return 1;
            }
            for (player = 0; player < 2; player++) {
                for (i = 5; i < 11; i++) {
                    u32 location = DUEL_FIELD->select.field[player][i];
                    if (location != LOCATION_NONE && CallCanTarget(args, location)) {
                        AskQuestion(str_select_trap_card_to_destroy);
                        EffectContext.select_target_step++;
                        return 0;
                    }
                }
            }
            return 1;
        default:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
            } else if (PickFieldLocation(PICK_BOTH(PICK_FIELD))) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (CallCanTarget(args, location) && SelectEffectTarget(args, location)) return 1;
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
