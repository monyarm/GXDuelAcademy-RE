#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectMassDriver(struct CardEffectArgs *args) {
    if (!args->negated && LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_SPELL_TRAP &&
        CARD_EFFECT_ARGS_TARGET_COUNT(args) == 1)
        InflictDamage(OPPONENT(args->player), 400);
    return 0;
}
