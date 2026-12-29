#include "global.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

s32 PickFieldLocation(enum PickMask mask);

/* no caller; B asks again */
s32 AskForTrapToForce(struct CardEffectArgs *args) {
    u32 step = EffectContext.select_target_step;

    if (step == 0) {
        args->target_count = 0;
        AskQuestion(str_select_trap_card_to_activate_by_force);
        EffectContext.select_target_step++;
    } else if (!(SysState.keys_pressed & KEY_B)) {
        PickFieldLocation(PICK_BOTH(PICK_FACE_DOWN_SPELL_TRAP));
    } else {
        EffectContext.select_target_step = 0;
    }
    return 0;
}
