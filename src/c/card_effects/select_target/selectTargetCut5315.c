#include "global.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

/* used only by cut card 5315 (Double Snare); names from the Konami card id (YGOPRODeck) */
s32 SelectTargetCut5315(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            AskQuestion(str_select_1_card_on_the_field_as_a_target);
            EffectContext.select_target_step++;
            break;
        default:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
            } else if (PickFieldLocation(PICK_BOTH(PICK_FIELD))) {
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
