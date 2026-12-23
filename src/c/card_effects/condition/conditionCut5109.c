#include "global.h"
#include "structs/CardEffectArgs.h"
#include "card_ids.h"

// used only by cut card 5109 (Return of the Doomed); names from the Konami card id (YGOPRODeck)

s32 ConditionCut5109(struct CardEffectArgs *args) {
    if (CountMonstersInHand(args->player) == 0) {
        return 0;
    } else {
        if ((s32)CountEffectCandidates(args->player, CARD_ORD_5109, 0) > 0) {
            return 1;
        } else {
            return 0;
        }
    }
}
