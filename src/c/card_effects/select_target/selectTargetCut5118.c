#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

/* used only by cut card 5118 (De-Fusion); names from the Konami card id (YGOPRODeck) */
s32 SelectTargetCut5118(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            AskQuestion(str_select_fusion_monster_to_return_to_the_d);
            EffectContext.select_target_step++;
            break;
        default:
            if (!(SysState.keys_pressed & KEY_B)) {
                PickFieldLocation(PICK_BOTH(PICK_MONSTER));
            } else {
                EffectContext.select_target_step = 0;
            }
            break;
    }
    return 0;
}
