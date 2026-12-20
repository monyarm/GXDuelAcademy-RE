#include "global.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 5011 (Seal of the Ancients); names from the Konami card id (YGOPRODeck)

s32 ConditionCut5011(struct CardEffectArgs *args) {
    s32 v0;
    s32 v1;
    if (CanPayLifePoints(args->player, args->location, 1000) == 0) {
        return 0;
    } else {
        v1 = 0;
        v0 = 1;
        do {
            if (GetMonsterCardNumber(v0 - (args->player), v1) != 0) {
                if (IsMonsterFaceUp(v0 - (args->player), v1) == 0) return 1;
            }
            v1 = v1 + 1;
        } while (v1 <= 10);
        return 0;
    }
}
