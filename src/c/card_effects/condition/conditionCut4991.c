#include "global.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 4991 (Earthshaker); names from the Konami card id (YGOPRODeck)

s32 ConditionCut4991(struct CardEffectArgs *args) {
    s32 one;
    s32 slot;
    s32 result;
    slot = 0;
    one = 1;
    do {
        if (GetMonsterCardNumber(one - (args->player), slot) != 0) {
            if (IsMonsterFaceUp(one - (args->player), slot) != 0) {
                result = 1;
                return result;
            }
        }
        slot = slot + 1;
    } while (slot <= 4);
    result = 0;
    return result;
}
