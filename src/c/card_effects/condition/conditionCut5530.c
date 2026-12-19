#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

// used only by cut card 5530 (Reasoning); names from the Konami card id (YGOPRODeck)

s32 ConditionCut5530(struct CardEffectArgs *args, u32 a1) {
    if (Duelist[args->player].deck_count != 0) {
        if (ConditionCanActivate(args, a1) != 0) {
            if (CountEmptyFieldSlots(args->player) != 0) return 1;
        }
    }
    return 0;
}
