#include "global.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 4657 (Kunai with Chain); names from the Konami card id (YGOPRODeck)

s32 EffectCut4657(struct CardEffectArgs *args) {
    s16 v0;
    s16 v1;
    if (CARD_EFFECT_ARGS_EVENT_IS(args, CARD_EFFECT_EVENT_ATTACK_DECLARED)) {
        v0 = args->unk_4 & 0xFF;
        v1 = args->unk_4 >> 8;
        if (F_0800E874(v0, v1) != 0) {
            if (F_0800E8D0(v0, v1) == 0 && args->player != v0) ChangeBattlePosition(v0, v1, 0, 0);
        }
    }
    return 0;
}
