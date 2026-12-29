#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectBlastMagician(struct CardEffectArgs *args)
{
    u32 count = args->targets[0];
    u8 location = args->targets[1];
    if (!args->negated && PLACE_ZONE(LOCATION_U8_CARD(location).zone) == ZONE_MONSTER &&
        LOCATION_U8_CARD(location).face_up && LOCATION_U8_CARD(location).atk <= count * 700)
        DestroyCard(args->player, location, args->location);
    return EFFECT_HANDLER_STEP_DONE;
}
