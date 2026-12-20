#include "global.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 4991 (Earthshaker); names from the Konami card id (YGOPRODeck)

s32 ConditionCut4991(struct CardEffectArgs *args) {
    s32 v0;
    s32 v1;
    s32 result;
    v1 = 0;
    v0 = 1;
    do {
        if (GetMonsterCardNumber(v0 - (args->player), v1) != 0) {
            if (IsMonsterFaceUp(v0 - (args->player), v1) != 0) {
                result = 1;
                return result;
            }
        }
        v1 = v1 + 1;
    } while (v1 <= 4);
    result = 0;
    return result;
}
