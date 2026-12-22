#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 EffectDelinquentDuo(struct CardEffectArgs *args) {
    if (!args->negated && EffectContext.handler_step == 128 &&
        Duelist[OPPONENT(args->player)].hand_count != 0) {
        SetTargetSelectRequest(OPPONENT(args->player), 4, 0, 0);
        return 127;
    }
    return 0;
}
