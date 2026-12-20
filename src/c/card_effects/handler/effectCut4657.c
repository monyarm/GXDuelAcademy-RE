#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectCut4657(struct CardEffectArgs *args) {
    s16 player;
    s16 slot;
    if (CARD_EFFECT_ARGS_EVENT_IS(args, CARD_EFFECT_EVENT_ATTACK_DECLARED)) {
        player = args->unk_4 & 0xFF;
        slot = args->unk_4 >> 8;
        if (GetMonsterCardNumber(player, slot) != 0) {
            if (IsMonsterInDefensePosition(player, slot) == 0 && args->player != player)
                ChangeBattlePosition(player, slot, 0, 0);
        }
    }
    return 0;
}
