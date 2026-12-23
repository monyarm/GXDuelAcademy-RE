#include "global.h"
#include "audio_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

// name: low confidence, shared by Amazon Archer; Hysteric Fairy
s32 SelectTargetTwoTributes(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            AskQuestion(str_select_your_monster_to_offer);
            args->target_count = 0;
            EffectContext.select_target_step++;
            return 0;
        case 1:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
                return 0;
            } else if (PickFieldLocation(PICK_MONSTER) &&
                       SelectEffectTarget(args, DUEL_FIELD->select.picked_location)) {
                EffectContext.select_target_step++;
                return 0;
            }
            return 0;
        case 2:
            AskQuestion(str_select_another_monster_to_offer);
            EffectContext.select_target_step++;
            return 0;
        case 3:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
                return 0;
            } else if (PickFieldLocation(PICK_MONSTER)) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (location != args->targets[0] && SelectEffectTarget(args, location)) return 1;
                PlaySfx(SOUND_ERROR);
            }
            return 0;
    }
    return 0;
}
