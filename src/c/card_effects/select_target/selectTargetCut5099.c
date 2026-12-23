#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

s32 SelectTargetCut5099(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            AskQuestion(str_select_opponents_monster_to_offer_2);
            EffectContext.select_target_step++;
            return 0;
        default:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
                return 0;
            }
            if (PickFieldLocation(PICK_OPPONENT(PICK_MONSTER))) {
                u32 location = DUEL_FIELD->select.picked_location;
                SelectEffectTarget(args, location);
                return 1;
            }
            break;
    }
    return 0;
}
