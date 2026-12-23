#include "global.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

// used only by cut card 5246 (Spiritualism); names from the Konami card id (YGOPRODeck)
#ifdef REGION_JP
#define PROMPT_TEXT 0x14
#else
#define PROMPT_TEXT 0x1C
#endif
s32 SelectTargetCut5246(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            AskQuestion(str_there_are_6_d_7_remaining + PROMPT_TEXT);
            args->target_count = 0;
            EffectContext.select_target_step++;
            break;
        default:
            if (!(SysState.keys_pressed & KEY_B)) {
                PickFieldLocation(PICK_OPPONENT(PICK_SPELL_TRAP));
            } else {
                EffectContext.select_target_step = 0;
            }
            break;
    }
    return 0;
}
