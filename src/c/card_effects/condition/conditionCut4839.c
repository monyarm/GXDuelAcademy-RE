#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 4839 (Two-Pronged Attack); names from the Konami card id (YGOPRODeck)

s32 ConditionCut4839(struct CardEffectArgs *args) {
    if ((s32)CountMonsters(args->player) > 1) {
        if ((s32)CountMonsters(OPPONENT(args->player)) > 0) return 1;
    }
    return 0;
}
