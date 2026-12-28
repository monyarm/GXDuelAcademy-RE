#include "global.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 5011 (Seal of the Ancients); names from the Konami card id (YGOPRODeck)

s32 ConditionCut5011(struct CardEffectArgs *args) {
    s32 one;
    s32 slot;
    if (CanPayLifePoints(args->player, args->location, 1000) == 0) {
        return 0;
    } else {
        slot = 0;
        one = 1;
        do {
            if (GetMonsterCardNumber(one - (args->player), slot) != 0) {
                if (IsMonsterFaceUp(one - (args->player), slot) == 0) return 1;
            }
            slot = slot + 1;
        } while (slot <= 10);
        return 0;
    }
}
