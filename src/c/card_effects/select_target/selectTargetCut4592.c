#include "global.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

// used only by cut card 4592 (Greenkappa); names from the Konami card id (YGOPRODeck)
s32 SelectTargetCut4592(struct CardEffectArgs *args, u32 target) {
    if (args->player) return 1;
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (!(u16)ConditionCut4592(args, target)) return 1;
            AskQuestion(str_select_1st_card_to_destroy);
            EffectContext.select_target_step++;
            return 0;
        case 1:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
                return 0;
            } else if (PickEffectTarget(args, PICK_BOTH(PICK_FACE_DOWN_SPELL_TRAP), 0, NULL)) {
                EffectContext.select_target_step++;
                return 0;
            }
            return 0;
        case 2:
            AskQuestion(str_select_2nd_card_to_destroy);
            EffectContext.select_target_step++;
            return 0;
        case 3:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
                return 0;
            } else if (PickEffectTarget(args, PICK_BOTH(PICK_FACE_DOWN_SPELL_TRAP), 1, NULL)) {
                EffectContext.select_target_step++;
                return 0;
            }
            return 0;
    }
    return 0;
}
