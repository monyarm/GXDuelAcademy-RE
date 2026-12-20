#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 4991 (Earthshaker); names from the Konami card id (YGOPRODeck)

s32 EffectCut4991(struct CardEffectArgs *args) {
    s32 v0;
    s32 v1;
    s32 v2;
    if (!CARD_EFFECT_ARGS_NEGATED(args) && CARD_EFFECT_ARGS_TARGET_COUNT(args) == 1) {
        v0 = 0;
        do {
            if (v0 != 0) {
                v2 = args->player;
            } else {
                v2 = OPPONENT(args->player);
            }
            v1 = 0;
            do {
                if (GetMonsterCardNumber(v2, v1) != 0) {
                    if (IsMonsterFaceUp(v2, v1) != 0) F_08015A40(v2, v1);
                }
                v1 = v1 + 1;
            } while (v1 <= 4);
            v0 = v0 + 1;
        } while (v0 <= 1);
    }
    return 0;
}
