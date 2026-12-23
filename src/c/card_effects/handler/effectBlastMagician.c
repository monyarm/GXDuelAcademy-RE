#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectBlastMagician(struct CardEffectArgs *args) {
    u32 count = args->targets[0];
    u8 location = args->targets[1];
    if (!args->negated && (LOCATION_U8_CARD(location).zone & 0x7F) == ZONE_MONSTER &&
        LOCATION_U8_CARD(location).face_up && LOCATION_U8_CARD(location).atk <= count * 700)
        DestroyCard(args->player, location, args->location);
    return 0;
}
