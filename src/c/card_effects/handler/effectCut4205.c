#include "global.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 4205 (Penguin Knight); names from the Konami card id (YGOPRODeck)

s32 EffectCut4205(struct CardEffectArgs *args) {
    s32 action;
    if (args->player != 0) {
        action = 32804;
    } else {
        action = 36;
    }
    QueueAction(action);
    return 0;
}
