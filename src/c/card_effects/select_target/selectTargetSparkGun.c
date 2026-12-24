#include "global.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

s32 SelectTargetSparkGun(struct CardEffectArgs *args, u32 target) {
    if (args->origin == ORIGIN_FACE_UP) {
        switch (EffectContext.select_target_step) {
            case 0:
                args->target_count = 0;
                AskQuestion(str_select_monster_to_change_position);
                EffectContext.select_target_step++;
                return 0;
            default:
                if (SysState.keys_pressed & KEY_B) {
                    EffectContext.select_target_step = 0;
                    return 0;
                }
                if (PickFieldLocation(PICK_BOTH(PICK_FACE_UP_MONSTER))) {
                    u32 location = DUEL_FIELD->select.picked_location;
                    if (CallCanTarget(args, location) && SelectEffectTarget(args, location)) return 1;
                    PlaySfx(SOUND_ERROR);
                }
                return 0;
        }
    }
    return (u16)SelectTargetEquip(args, target);
}
