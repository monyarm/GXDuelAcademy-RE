#include "global.h"
#include "game/duel.h"
#include "audio_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

// used only by cut card 5153 (Type Zero Magic Crusher); names from the Konami card id (YGOPRODeck)
s32 CostCut5153(struct CardEffectArgs *args) {
    switch (EffectContext.cost_step) {
        case 0:
            AskQuestion(str_select_spell_card_to_discard_from_your_h);
            EffectContext.cost_step++;
            break;
        case 1:
            if (PickFieldLocation(PICK_HAND)) PlaySfx(SOUND_ERROR);
            break;
    }
    return 0;
}
