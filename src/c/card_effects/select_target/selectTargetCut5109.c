#include "global.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 5109 (Return of the Doomed); names from the Konami card id (YGOPRODeck)

s32 SelectTargetCut5109(struct CardEffectArgs *args) {
    PromptDiscard(args->player, 1, 1, 0);
    return 1;
}
