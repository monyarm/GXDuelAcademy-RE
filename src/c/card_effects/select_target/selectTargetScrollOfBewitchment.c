#include "global.h"
#include "audio_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

s32 SelectTargetScrollOfBewitchment(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            AskQuestion(str_select_monster_to_equip);
            args->target_count = 0;
            EffectContext.select_target_step++;
            return 0;
        case 1:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
                return 0;
            }
            if (PickFieldLocation(PICK_BOTH(PICK_FACE_UP_MONSTER))) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (CanTargetEquip(args, location)) {
                    if (SelectEffectTarget(args, location)) EffectContext.select_target_step++;
                } else {
                    PlaySfx(SOUND_ERROR);
                }
            }
            return 0;
        case 2:
            SetTargetSelectRequest(args->player, REQUEST_ATTRIBUTE, args->targets[0],
                                   LOCATION_CARD(args->targets[0]).attribute);
            EffectContext.select_target_step++;
            return 0;
    }
    AddEffectTarget(args, DUEL_FIELD->select.answers[0]);
    return 1;
}
