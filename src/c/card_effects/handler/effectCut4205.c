#include "global.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 4205 (Penguin Knight); names from the Konami card id (YGOPRODeck)

s32 EffectCut4205(struct CardEffectArgs *args) {
    s32 v0;
    if (args->player != 0) {
        v0 = 32804;
    } else {
        v0 = 36;
    }
    QueueAction(v0);
    return 0;
}
