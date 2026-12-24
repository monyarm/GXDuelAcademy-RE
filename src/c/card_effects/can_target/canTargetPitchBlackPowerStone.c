#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetPitchBlackPowerStone(struct CardEffectArgs *args, u16 target) {
    if (!(u16)TestCardFlagAt(args->location, CARD_FLAG_ACTIVATED)) return 1;
    if (target == LOCATION_NONE) return 0;
    if (IS_TOKEN_SLOT(LOCATION_SLOT(target))) return 0;
    if (!LOCATION_CARD(target).face_up) return 0;
    if (args->location == target) return 0;
    return (u16)CanPlaceSpellCounter(target);
}
