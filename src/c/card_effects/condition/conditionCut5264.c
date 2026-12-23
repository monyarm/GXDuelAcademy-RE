#include "global.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 5264 (Skull Lair); names from the Konami card id (YGOPRODeck)

s32 ConditionCut5264(struct CardEffectArgs *args, u32 a1) {
    s32 v0;
    s32 v1;
    if (a1 == 0) {
        if (CanBanishFromGraveyard(args->player) != 0) {
            if (CountMonstersInGraveyard(args->player) != 0) {
                v0 = 0;
                do {
                    v1 = 0;
                    do {
                        GetMonsterCardNumber(v0, v1);
                        IsMonsterFaceUp(v0, v1);
                        v1 = v1 + 1;
                    } while (v1 <= 4);
                    v0 = v0 + 1;
                } while (v0 <= 1);
            }
        }
    }
    return 0;
}
