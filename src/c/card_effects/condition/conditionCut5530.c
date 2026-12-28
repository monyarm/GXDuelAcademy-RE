#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

// used only by cut card 5530 (Reasoning); names from the Konami card id (YGOPRODeck)

s32 ConditionCut5530(struct CardEffectArgs *args, u32 target) {
    if (Duelist[args->player].deck_count != 0) {
        if (ConditionCanActivate(args, target)) {
            if (HasEmptyFieldSlots(args->player)) return 1;
        }
    }
    return 0;
}
