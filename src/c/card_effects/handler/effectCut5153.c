#include "global.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 5153 (Type Zero Magic Crusher); names from the Konami card id (YGOPRODeck)

s32 EffectCut5153(struct CardEffectArgs *args) {
    if (BIT(args->unk_2, 3) == 0) InflictDamage(1 - (args->player), 250 << 1);
    return 0;
}
