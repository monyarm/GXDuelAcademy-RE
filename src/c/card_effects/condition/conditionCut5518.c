#include "global.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 5518 (A Man with Wdjat); names from the Konami card id (YGOPRODeck)

extern u16 card_total_number;

s32 ConditionCut5518(struct CardEffectArgs *args) {
    s32 v0;
    s32 v1;
    s32 result;
    v1 = 0;
    v0 = 1;
    do {
        if ((s32)GetMonsterCardNumber(v0 - (args->player), v1) <= (s32)card_total_number) {
            if (GetMonsterCardNumber(v0 - (args->player), v1) != 0) {
                if (IsMonsterFaceUp(v0 - (args->player), v1) == 0) {
                    result = 1;
                    return result;
                }
            }
        }
        v1 = v1 + 1;
    } while (v1 <= 10);
    result = 0;
    return result;
}
