#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectNinjaGrandmasterSasuke(struct CardEffectArgs *args) {
    if ((LOCATION_CARD(args->location).zone & 0x7F) == ZONE_MONSTER &&
        LOCATION_CARD(args->unk_6).zone == PLAYER_ZONE(OtherPlayer(args->player), ZONE_MONSTER) &&
        LOCATION_CARD(args->unk_6).defense_position && LOCATION_CARD(args->unk_6).face_up)
        DestroyCard(args->player, args->unk_6, args->location);
    return 0;
}
