#include "global.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 4657 (Kunai with Chain); names from the Konami card id (YGOPRODeck)

s32 ConditionCut4657(struct CardEffectArgs *args) {
    s32 player;
    s32 slot;
    if (CARD_EFFECT_ARGS_EVENT_IS(args, CARD_EFFECT_EVENT_ATTACK_DECLARED)) {
        player = CARD_EFFECT_ARGS_ATTACKER_PLAYER(args);
        slot = CARD_EFFECT_ARGS_ATTACKER_SLOT(args);
        if (GetMonsterCardNumber(player, slot) != 0 && IsMonsterInDefensePosition(player, slot) == 0 &&
            args->player != player) {
            return 1;
        }
    }
    if (F_08010C10(args->player, 1, 0) > 0) {
        return 1;
    } else {
        return 0;
    }
}
