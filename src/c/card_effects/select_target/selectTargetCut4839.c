#include "global.h"
#include "audio_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

// used only by cut card 4839 (Two-Pronged Attack); names from the Konami card id (YGOPRODeck)
s32 SelectTargetCut4839(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            AskQuestion(str_select_your_1st_monster);
            args->target_count = 0;
            EffectContext.select_target_step++;
            break;
        case 1:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
            } else if (PickFieldLocation(PICK_MONSTER) &&
                       SelectEffectTarget(args, DUEL_FIELD->select.picked_location)) {
                EffectContext.select_target_step++;
            }
            return 0;
        case 2:
            AskQuestion(str_select_your_2nd_monster);
            EffectContext.select_target_step++;
            return 0;
        case 3:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
                return 0;
            } else if (PickFieldLocation(PICK_MONSTER)) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (args->targets[0] == location) {
                    PlaySfx(SOUND_ERROR);
                } else if (SelectEffectTarget(args, location)) {
                    EffectContext.select_target_step++;
                    return 0;
                }
            }
            return 0;
        case 4:
            AskQuestion(str_select_opponents_monster_to_destroy);
            EffectContext.select_target_step++;
            return 0;
        case 5:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
                return 0;
            }
            if (!PickEffectTarget(args, PICK_OPPONENT(PICK_MONSTER), 0, NULL)) return 0;
            return 1;
        default:
            return 1;
    }
    return 0;
}
