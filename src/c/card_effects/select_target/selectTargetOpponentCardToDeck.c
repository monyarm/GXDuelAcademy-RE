#include "global.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

s32 SelectTargetOpponentCardToDeck(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            AskQuestion(str_select_1_card_on_opponents_field_to_ret);
            EffectContext.select_target_step++;
            break;
        default:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
            } else if (PickFieldLocation(PICK_OPPONENT(PICK_FIELD))) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (CallCanTarget(args, location) && SelectEffectTarget(args, location)) {
                    return 1;
                }
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
