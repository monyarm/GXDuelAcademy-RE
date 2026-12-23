#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectWitchDoctorOfChaos(struct CardEffectArgs *args) {
    if (CARD_EFFECT_ARGS_TARGET_COUNT(args) == 1 && CanTargetWitchDoctorOfChaos(args, args->target))
        BanishCard(args->player, args->target, LOCATION_CARD(args->location).card);
    return 0;
}
