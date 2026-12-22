#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetDestructionRing(struct CardEffectArgs *args, u16 target) {
    if (!(LOCATION_CARD(target).zone == ((args->player << 7) & 0x80))) return 0;
    return LOCATION_CARD(target).face_up;
}
